"""ME Technical Paper II (General Subject Knowledge), TRADITIONAL MEDICINE (Sowa Rigpa): NEW questions, batch 9.
Written by Claude (not from a real paper) FROM THE FOUNDER'S TEXTBOOK Tshadpa_Sowa (Faculty of Traditional Medicine, in Dzongkha/Choeke),
PDF pages 3-77: Gyud-zhi Oral Instruction Tantra chapters 12-14 (general treatment of heat disorders, heat-cold key points, ri-thang mtshams).
Every question is answerable from the textbook passage named in its explanation (book and PDF page). Own words, no copied sentences.
EVERY answer must be checked by a Drungtsho before publishing.
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
BATCH = "ME Paper II (Technical, Traditional Medicine): new questions, batch 9"
GROUP_TAG = "tmnew9"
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
ISS = ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Tshadpa_Sowa (founder's reference, in Dzongkha) - a Drungtsho MUST check before publishing.",
       "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Tshadpa_Sowa (ftm.edu.bt)"]
D = []
def q(stem, right, wrong, exp):
    D.append((stem, right, wrong, exp))

# ---- Chapter 12: general treatment of heat disorders (PDF p.3-20)
S = "Source: Tshadpa_Sowa PDF p."
q("ཚ་བ་སྤྱི་བཅོས་པའི་ལེའུ་ནང་ གཞུང་དོན་དངོས་བཤད་པའི་རྣམ་པ་ག་ཚད་ལུ་ བཀོད་དེ་ཡོད་ག།","བརྒྱད།",["དྲུག","བདུན","དགུ"],"Eight topics: reason for study, cause, condition, essence, etymology, divisions, signs, treatment. "+S+"3")
q("ཚ་བའི་ནད་ཀྱི་རྒྱུ་ལུ་ རིང་རྒྱུ་དང་ འདི་ག་འདི་གཉིས་ཨིན་ན།","ཉེ་རྒྱུ།",["གཙོ་རྒྱུ།","རྐྱེན་རྒྱུ།","ཕྱི་རྒྱུ།"],"Heat disease has two kinds of cause: far cause (ring rgyu) and near cause (nye rgyu). "+S+"3")
q("ཉོན་མོངས་དུག་ལྔ་ལས་ མ་རིག་པའི་དབང་གིས་ཉོན་མོངས་དུག་ལྔར་སྨིན་པ་ལས་ མཁྲིས་པ་སྐྱེད་པའི་རྒྱུ་ཅི་ཨིན་ན།","ཞེ་སྡང་།",["ཆགས་པ།","གཏི་མུག","ང་རྒྱལ།"],"Of the five poisons, aversion (zhe-sdang) is what increases mkhris-pa. "+S+"4")
q("ཚ་བའི་ནད་ཀྱི་ཉེ་རྒྱུ་ཡང་དག་འདི་ག་འདི་ཨིན་ན།","རྣམ་པར་མ་གྱུར་པའི་མཁྲིས་པ།",["རྣམ་པར་གྱུར་པའི་བད་ཀན།","རྣམ་པར་མ་གྱུར་པའི་རླུང།","རྣམ་པར་གྱུར་པའི་ཁྲག"],"The near cause is unchanged (rnam-par ma-gyur-pa) mkhris-pa having the seven qualities. "+S+"4")
q("ཚ་བའི་རྐྱེན་ལུ་ དུས་དང་གདོན་དང་ ཟས་དང་འདི་ག་འདི་བཅས་བཞི་ཡོད་ག།","སྤྱོད་ལམ།",["ཉལ་གཟིམ།","རོ་དྲུག","ཁྲུས་གསོ།"],"The four conditions are time, spirits, food and behaviour (spyod-lam). "+S+"5")
q("ཚ་བའི་ནད་འབྱུང་བའི་དུས་ཀྱི་རྐྱེན་ལས་ ཁྱད་པར་དུ་བཤད་མི་དུས་གཉིས་འདི་ག་འདི་ཨིན་ན།","སྟོན་དང་དཔྱིད།",["དབྱར་དང་དགུན།","དཔྱིད་དང་དབྱར།","སྟོན་དང་དགུན།"],"Autumn heat (ston-tshad) and spring heat (dpyid-tshad) are the special seasonal conditions. "+S+"5")
q("ཚ་བའི་གདོན་གྱི་རྐྱེན་ནང་ དཔྲལ་བའི་མིག་ལས་བྱུང་བའི་ཁྲོས་པའི་གདོན་འདི་ག་འདི་ཨིན་ན།","དྲག་པོ་མིག་གསུམ་པ།",["ཀླུ།","ས་བདག","གཟའ།"],"The text names the wrathful three-eyed Drag-po, whose angry forehead eye brought disease. "+S+"5")
q("སྤྱོད་ལམ་གྱི་རྐྱེན་ནང་ ཚ་བ་སློང་མི་འདི་ག་འདི་ཨིན་ན།","མི་ཐེག་པའི་ཁུར་འཁུར་བ།",["བསིལ་སར་ངལ་གསོ་བ།","ཡུན་རིང་སྡོད་པ།","མཚན་མོ་གཉིད་ལོག་པ།"],"Heavy, violent activity such as carrying a load beyond one's strength brings on heat. "+S+"6")
q("ཚ་བ་ཟེར་མི་དེའི་ངོ་བོ་འདི་ག་འདི་ཨིན་ན།","མཁྲིས་པའི་མེ་དྲོད་ཐང་ལས་ལྷག་པ།",["བད་ཀན་གྱི་གྲང་བ་ཆེ་བ།","རླུང་གི་འགུལ་བ་མང་བ།","ཁྲག་གི་ཚད་ཉུང་བ།"],"The essence of heat is mkhris-pa's fire-heat rising beyond its normal measure (thang). "+S+"7")
q("ཚ་བ་ཟེར་བའི་མིང་བཏགས་པའི་རྒྱུ་མཚན་འདི་ག་འདི་ཨིན་ན།","གནོད་བྱ་སྲེག་པ།",["ལུས་གྲང་བ།","ཁ་སྐམ་པ།","ལྕི་བ།"],"It is called heat because it burns (bsreg) what it harms. "+S+"8")
q("ཚ་བས་གནོད་པའི་ཡུལ་ལུ་ ལུས་ཟུངས་བདུན་དང་ ཅི་བཅས་བཅུ་ཡོད་ག།","དྲི་མ་གསུམ།",["ཉེས་པ་གསུམ།","དབང་པོ་ལྔ།","སྙིང་དང་མཆིན།"],"The ten objects harmed are the seven body constituents and the three excretions. "+S+"8")
q("ཚ་བ་ཉེས་པས་དབྱེ་བ་ན་ རླུང་དང་མཁྲིས་པ་དང་བད་ཀན་དང་ ཁྲག་དང་འདི་ག་འདི་རྣམ་པ་ལྔ་ཨིན་ན།","ཆུ་སེར།",["དྲི་མ།","སྣུམ་པ།","རྐང་།"],"By humour there are five: rlung, mkhris-pa, bad-kan, blood and chu-ser. "+S+"8")
q("ཚ་བའི་གནས་སྐབས་ཀྱི་དབྱེ་བ་ནང་ མ་སྨིན་པ་དང་ རྒྱས་པ་དང་ སྟོངས་པ་དང་ གབ་པ་དང་ རྙིངས་པ་དང་ འདི་ག་འདི་དྲུག་ཨིན་ན།","རྙོགས་པ།",["འགྲམས་པ།","འཁྲུགས་པ།","རིམས་པ།"],"The six stages: immature, developed, emptied, hidden, chronic, disturbed (rnyogs-pa). "+S+"9")
q("ཚ་བ་རིགས་ཀྱིས་དབྱེ་བ་ན་ འགྲམས་དང་འཁྲུགས་དང་རིམས་དང་ འདི་ག་འདི་བཅས་བཞི་ཨིན་ན།","དུག",["སྟོངས།","གབ།","རྙིངས།"],"By type: gram, 'khrugs, rims and dug (poison heat). "+S+"9")
q("ཚ་བའི་གསང་རྟགས་བརྟག་པའི་ཆུ་བཞི་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སྒྲུབ་ཀྱི་ཆུ།",["ཟས་ཀྱི་ཆུ།","སྨན་གྱི་ཆུ།","སྤྱོད་ལམ་གྱི་ཆུ།"],"The four tests are food-water, medicine-water, treatment-water and behaviour-water. "+S+"10")
q("ཚ་བའི་ནང་རྟགས་ཀྱི་རྩ་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","མགྱོགས་པ་དང་རྒྱས་པ་དང་གྲིམས་པ།",["འདར་བ་དང་ཕྲ་བ་དང་ཐུང་བ།","དལ་བ་དང་བརྟན་པ་དང་སྲ་བ།","ཟུར་ཏེ་ཆད་པ་དང་མེད་པ།"],"The heat pulse is fast, full and tight (mgyogs, rgyas, grims). "+S+"10")
q("རླུང་གི་ཚད་པའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","གཡལ་བ་དང་འདར་བ་དང་གཉིད་ཡེར་བ།",["ཁ་ཁ་བ་དང་མིག་ཆུ་སེར་བ།","ལུས་ལྕི་བ་དང་ཟས་འཇུ་དཀའ་བ།","གཡོ་སྐྲངས་དང་ཟ་འཕྲུག"],"Rlung heat: trembling, shivering, restless sleep and aching body. "+S+"11")
q("མཁྲིས་པའི་ཚད་པའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","ཁ་ཁ་བ་དང་མིག་ཆུ་སེར་བ།",["གཡལ་བ་དང་འདར་བ།","ལུས་ལྕི་བ་དང་རྨོངས་པ།","མིག་ཆུ་དམར་ཞིང་གཟེར་འདྲིལ།"],"Mkhris-pa heat: bitter mouth and yellowish tears. "+S+"11")
q("བད་ཀན་གྱི་ཚ་བའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","ལུས་ལྕི་བ་དང་ཤེས་པ་རྨོངས་པ་དང་ཟས་འཇུ་དཀའ་བ།",["ཁ་ཁ་བ་དང་མིག་ཆུ་སེར་བ།","གཡལ་འདར་དང་གཉིད་ཡེར།","མིག་ཆུ་དམར་ཞིང་གཟེར་འདྲིལ།"],"Bad-kan heat: heaviness, dullness of mind, poor digestion. "+S+"11")
q("མིག་ཆུ་དམར་ཞིང་ ནད་གཟེར་ས་ག་ཨིན་རུང་ འདྲིལ་བའི་རྟགས་ཡོད་པ་འདི་ ཚ་བ་ག་འདི་ཨིན་ན།","ཁྲག་གི་ཚ་བ།",["ཆུ་སེར་གྱི་ཚ་བ།","བད་ཀན་གྱི་ཚ་བ།","རླུང་གི་ཚ་བ།"],"Red tears and a pain that is tight and gathered point to blood heat. "+S+"11")
q("མ་སྨིན་པའི་ཚ་བའི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","ཕྲུམ་སེར་དང་གྲང་ཤུམ་བྱེད་པ།",["རྔུལ་མང་བ།","སྣ་ཁྲག་འབྱུང་བ།","ཚད་རྟགས་ཀུན་རྫོགས་པ།"],"Immature heat gives shivering and chills. "+S+"12")
q("སྟོངས་པའི་ཚ་བ་འདི་ ག་འདི་བསྟེན་ན་ནད་འཕེལ་བར་བཤད་ག།","བསིལ་བའི་གཉེན་པོ།",["དྲོད་བཅུད།","སྦྱང་སྨན།","ཟས་སྤྱོད་འཚམ་པ།"],"Emptied heat is eased merely by using a cooling antidote. "+S+"12")
q("རྙོགས་པའི་ཚ་བའི་རྟགས་འདི་ག་འདི་ཨིན་ན།","རྔུལ་མང་བ་དང་སྣ་ཁྲག་འབྱུང་བ།",["གྲང་ཤུམ་ཆེ་བ།","ཟས་མི་འཇུ་བ།","རྩ་འདར་བ།"],"Disturbed heat: heavy sweat, hair standing, nosebleed and an agitated face. "+S+"13")
q("རིམས་ཚད་ཀྱི་རྟགས་འདི་ག་འདི་ཨིན་ན།","མགོ་ན་བ་དང་ཟ་ཟི་དང་གྲང་ཤུམ།",["ཟེར་བ་དང་ལུད་པ་དང་དབུགས་མི་བདེ།","སྤྱོད་ལམ་དྲག་པོའི་རྗེས་ན་བ།","ནད་རྟགས་མ་ངེས་པ་དང་སྣ་མང་།"],"Rims (epidemic) heat: headache, tingling pain and chills. "+S+"13")
q("འཁྲུགས་ཚད་ཀྱི་རྟགས་གསུམ་འདི་ག་འདི་ཨིན་ན།","གཟེར་བ་དང་ལུད་པ་དང་དབུགས་མི་བདེ་བ།",["མགོ་ན་དང་ཟ་ཟི་དང་གྲང་ཤུམ།","རྔུལ་མང་དང་སྣ་ཁྲག་དང་གདོང་གཡོ།","གཡལ་འདར་དང་གཉིད་ཡེར།"],"'Khrugs heat: pain, sputum and uneasy breathing. "+S+"13")
q("འཆི་བའི་རྟགས་ལུ་ རྩ་རྒྱུད་ཀྱི་རྟགས་འདི་ག་འདི་ཨིན་ན།","འདར་བ་དང་སྤུན་བ་དང་སྡོད་པ་དང་འཚུབ་པ།",["སྦོམ་ཞིང་མཁྲང་བ།","མགྱོགས་པ་དང་རྒྱས་པ།","གྲིམས་པ་ཁོ་ན།"],"A pulse that is trembling, swollen, stagnant or turbulent is a sign of death. "+S+"13")
q("འཆི་བའི་རྟགས་ལུ་ གཏར་བའི་ཁྲག་རྟགས་འདི་ག་འདི་ཨིན་ན།","ཁྲག་མེད་པ་དང་མཚལ་འདྲ་བའམ་ཆད་པོ་ནག་པོའི་རྩིགས།",["ཁྲག་དམར་པོ་འཁྱིལ་བ།","ཁྲག་མང་པོ་ཐིགས་པ།","ཁྲག་ལྡན་པ་སླ་བ།"],"No blood, vermilion-like or black thick clots when bled signal death. "+S+"14")
q("ལུས་ཟུངས་བཟང་བའི་དར་མའི་ཚ་བ་ ག་ཅི་སྦེ་བཅོས་དགོས་པ་ཨིན་ན།","དགྲ་ལྟར་བསད།",["གཉེན་ལྟར་བསྟེན།","བུ་ལྟར་གསོ།","ངང་གིས་གདོན།"],"A strong youth's heat is attacked like an enemy; middle/child like a friend; weak/old like a child. "+S+"16-17")
q("རླུང་གི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།","འབྲོས་འདེད་ཚུལ།",["ཟགས་བཅད་ཚུལ།","མགོ་སྤུར་ཚུལ།","སྦྱང་སྐེམ་ཚུལ།"],"Rlung heat is treated by 'escape-and-entice' ('bros-'dred); mkhris by cutting the flood; bad-kan by head-peeling; blood by bleeding; chu-ser by purge-and-dry. "+S+"17")
q("མཁྲིས་པའི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།","ཟགས་བཅད་ཚུལ།",["འབྲོས་འདེད་ཚུལ།","ཤེད་དམད་ཚུལ།","སྦྱང་སྐེམ་ཚུལ།"],"Mkhris heat: cut the flow like damming a flood (zags-bcad). "+S+"17")
q("ཁྲག་གི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།","ཤེད་དམད་ཚུལ།",["ཟགས་བཅད་ཚུལ།","འབྲོས་འདེད་ཚུལ།","སྦྱང་སྐེམ་ཚུལ།"],"Blood heat: venesection to reduce its force (shed dmad). "+S+"17")
q("ཆུ་སེར་གྱི་ཚ་བ་ ཚུལ་ག་འདི་དང་བཅོས་དགོས་པ་ཨིན་ན།","སྦྱང་སྐེམ་ཚུལ།",["ཟགས་བཅད་ཚུལ།","ཤེད་དམད་ཚུལ།","མགོ་སྤུར་ཚུལ།"],"Chu-ser heat: first purge then dry (sbyang-skem). "+S+"17")
q("རང་རྒྱུད་ཅན་གྱི་ཚ་བ་ ག་འདི་ཚུལ་གྱིས་བཅོས་པར་བཤད་ག།","རྐྱང་པ་འདེད་པའི་ཚུལ།",["གང་མཐོ་གཉའ་ནས་མནན་པ།","བསྡོངས་ནས་བཅད་པ།","ཐབས་མེད་པར་བཞག་པ།"],"Own-continuum heat: draw out the single humour; other-continuum: press down the highest, from its neck. "+S+"18")
q("མ་སྨིན་པའི་ཚ་བ་ ག་འདི་ཐབས་ཀྱིས་བཅོས་པར་བཤད་ག།","སྨིན་པར་བྱས་ལ་ལམ་དུ་གཞུག",["འབར་བའི་མེ་ལྟར་བསད།","ཞེན་པའི་རྩི་དང་དབྲལ།","རང་སར་སྐམ།"],"Immature heat: ripen it and set it on the path. "+S+"18")
q("གབ་ཚད་ལུ་ གྲང་བའི་མགོ་སྤུར་བཤུ་བ་ལུ་ བཟོ་སྦྱོར་འདི་ག་འདི་བཤད་ག།","སེ་འབྲུ་བཞི་པ།",["ག་བུར།","ཨ་རུ་ར།","རྒྱ་མཚན།"],"Hidden heat: peel the cold covering with se-'bru bzhi-pa. "+S+"20")
# ---- spreading heat, time, food, behaviour, medicines (PDF p.21-32)
q("ཚ་བ་བྱེར་བ་(འཕོ་བ)་ལུ་ རང་བཞིན་གྱིས་བྱེར་བ་དང་ དུས་ལས་འདས་པའི་བྱེར་བ་དང་ འདི་ག་འདི་བཅས་གསུམ་ཡོད་ག།","རྐྱེན་གྱིས་བྱེར་བ།",["ཕྱི་ལས་བྱེར་བ།","རྒྱུད་ཀྱིས་བྱེར་བ།","གདོན་གྱིས་བྱེར་བ།"],"Three kinds of spreading: natural, caused by conditions (food, behaviour), and beyond-time. "+S+"21")
q("ཚ་བ་བྱེར་བའི་སྣ་ཁྲིད་འདི་ག་ཅི་ཨིན་ན།","རླུང་།",["མཁྲིས་པ།","བད་ཀན།","ཁྲག"],"Rlung leads (sna-khrid) every spreading and carries it into the channels. "+S+"21")
q("བྱེར་བ་མ་བསྡུས་པར་གཉེན་པོ་སྤྲད་ན་ འདི་ག་འདི་དང་འདྲ་བར་བཤད་ག།","མེ་སྟེང་ལུ་ཆུ་བླུག་པ།",["ཤིང་ལུ་མེ་བསྣན་པ།","ཆུ་ལུ་ཆུ་བླུག་པ།","རི་ལུ་ཁུར་འཁུར་བ།"],"Giving the antidote to unbound, spreading disease is like pouring water on a fire. "+S+"21")
q("ཚ་བ་དུས་ལས་འདའ་བའི་ནད་བཞི་ལས་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","ཟས་མང་བས་འདའ་བ།",["ངོ་བོ་ཉིད་ཀྱིས་འདའ་བ།","སྦྱོར་བ་དམན་པས་འདའ་བ།","སྦྱོར་བ་ལོག་པས་འདའ་བ།"],"The four: by its own nature, by deficient, by excessive and by wrong application. "+S+"22")
q("ཚ་བའི་དངོས་པོ་གཞོམ་པའི་གཉེན་པོ་ཐབས་ག་ཚད་ཨིན་ན། (ཟས། སྤྱོད་ལམ། སྨན། དཔྱད)","བཞི།",["གསུམ།","ལྔ།","དྲུག"],"Four: food, behaviour, medicine and external therapy. "+S+"24")
q("ཚ་བ་ལུ་ཕན་པའི་ཟས་སྐོམ་བསྟེན་ཐབས་ག་ཚད་ཡོད་ག།","བཅུ་གཅིག",["བདུན","དགུ","བཅུ་གཉིས།"],"Eleven ways of using beneficial food and drink. "+S+"24")
q("མ་སྨིན་པའི་ཚ་བ་ལམ་དུ་གཞུག་པའི་ཟས་འདི་ག་འདི་ཨིན་ན།","བཅུད་མེད་འཇུ་སླ་བསིལ་བའི་ཕྱེ་ཐུག་ལ་སོགས་པ།",["ཤ་མར་དང་ཆང་རྙིང་པ།","བུ་རམ་དང་སྒོག་པ།","ཕག་ཤ་དང་ཁྲག"],"Light, easily digested, cool foods (thin flour gruel etc.) bring immature heat onto the path. "+S+"24")
q("སྟོངས་པའི་ཚ་བ་ལུ་ བཅུད་ཀྱིས་དགང་བའི་ཟས་འདི་ག་འདི་ཨིན་ན།","རི་དྭགས་ཤ་དང་ཞོ་དང་མར་དཀར།",["ཆུ་གྲང་དང་རྗེན་པ།","ཤ་ཆང་རྙིང་པ།","སྒོག་པ་དང་ལན་ཚྭ།"],"Emptied heat is filled with nourishing food such as game meat, curd and fresh butter. "+S+"24")
q("གྲང་བས་ཕོ་བའི་མེ་དྲོད་ཉམས་པ་ལུ་ མེ་དྲོད་གསོ་བའི་ཟས་འདི་ག་འདི་ཨིན་ན།","ལུག་གཡག་གི་ཤ་དང་ཞུན་མར།",["ཆུ་གྲང་དང་ཞོ་དར།","ཁུར་ཚོད་དང་སྦྲང་རྩི།","བསིལ་ཡང་ཁོ་ན།"],"Mutton/yak meat, melted butter and mild chang restore the digestive heat. "+S+"24")
q("སྨན་གྱིས་ཚ་བ་བཅོས་པ་ལུ་ ཞི་བྱེད་དང་ འདི་ག་འདི་གཉིས་ཡོད་ག།","སྦྱང་བྱེད།",["བསྡུ་བྱེད།","འགོག་བྱེད།","སྐམ་བྱེད།"],"Medicine is of two kinds: pacifying and purging. "+S+"25")
q("ཞི་བྱེད་སྨན་ལུ་ ཐང་དང་ཕྱེ་མ་དང་ འདི་ག་འདི་གསུམ་ཡོད་ག།","སྨན་མར།",["རིལ་བུ།","སྤོས།","བཅུད་ལེན།"],"Pacifying medicines: decoction (thang), powder (phye-ma) and medicinal butter (sman-mar). "+S+"25")
q("ཚ་བའི་ཐང་ག་ཚད་བཤད་དེ་ཡོད་ག། (སྨིན། དབྱེ། སྡུད། གསོད། སད། དགུག སྐམ)","བདུན།",["བཞི།","ལྔ།","དགུ"],"Seven decoctions: ripening, separating, gathering, killing, awakening, drawing and drying. "+S+"26")
q("སྨིན་ཐང་ནང་ ཏིག་ཏ་གསུམ་པས་ ནད་ག་འདི་སྨིན་པར་བྱེད་ག།","མཁྲིས་ཚད།",["བད་རླུང།","ཁྲག་ཚད།","ཆུ་སེར།"],"Tig-ta (three) ripens mkhris heat; ma-nu (four) ripens bad-kan and rlung; the three fruits ripen blood heat. "+S+"26")
q("སྨིན་ཐང་ནང་ འབྲས་བུ་གསུམ་གྱི་ཐང་གིས་ ནད་ག་འདི་སྨིན་པར་བྱེད་ག།","ཁྲག་ཚད།",["བད་རླུང།","མཁྲིས་ཚད།","རིམས་ཚད།"],"The three-fruit decoction ripens blood heat. "+S+"26")
q("གསོད་ཐང་ནང་ དེ་བ་ལྔ་ཐང་གིས་ ཚ་བ་ག་འདི་འཇོམས་པར་བཤད་ག།","རིམས་ནད་རྒྱས་པ།",["དུག་ཚད་རྒྱས་པ།","རྙིངས་ཚད།","འགྲམས་ཚད།"],"De-ba five decoction destroys developed rims disease; hong-len five: gram/'khrugs; 'om-thang fifteen: poison heat. "+S+"27")
q("རྙིངས་ཚད་རོལ་དུ་གསོད་པའི་ཐང་འདི་ག་འདི་ཨིན་ན།","ཐང་ཆེན་བཅུ་པ།",["འོམ་ཐང་བཅོ་ལྔ།","དེ་བ་ལྔ་ཐང་།","སྐམ་ཐང་དགུ་པ།"],"Thang-chen of ten kills chronic heat. "+S+"27")
q("སེང་ལྡེང་དགུ་པའི་སྐམ་ཐང་གིས་ ཚ་བ་ག་འདི་སྐེམ་པར་བཤད་ག།","རྙོགས་ཚད།",["གབ་ཚད།","རིམས་ཚད།","འགྲམས་ཚད།"],"Seng-ldeng ninefold drying decoction dries disturbed heat. "+S+"28")
q("རྩི་སྦྱོར་ནང་ ཚ་བ་རབ་ལུ་ གཙོ་བོ་ཨིན་མི་སྨན་འདི་ག་འདི་ཨིན་ན།","ག་བུར།",["ཙནྡན།","གི་ཝཾ།","ཨ་གར།"],"Camphor is chief for the severest heat, sandalwood for middling and gi-wam for the mildest. "+S+"29")
q("རྩི་སྦྱོར་ནང་ ཚ་བ་འབྲིང་ལུ་ གཙོ་བོ་ཨིན་མི་སྨན་འདི་ག་འདི་ཨིན་ན།","ཙནྡན།",["ག་བུར།","གི་ཝཾ།","ཨུཏྤལ།"],"Sandalwood is chief for middling heat. "+S+"29")
q("ཚ་བ་ཐ་མ་ལུ་ རྩི་སྦྱོར་གྱི་གཙོ་བོ་འདི་ག་འདི་ཨིན་ན།","གི་ཝཾ།",["ག་བུར།","ཙནྡན་དཀར་པོ།","ཀ་ཀོ་ལ།"],"Gi-wam (bezoar) is chief for the mildest heat. "+S+"29")
q("སྦྱོང་བྱེད་ཀྱི་ཚ་བ་ལུ་ སྨིན་པའི་དུས་སུ་ ཚ་བ་ཀུན་ལུ་ཕན་ཤོས་འདི་ག་འདི་ཨིན་ན།","ཁྲུས།",["དམར་ཆེན།","མེ་བཙའ།","རྔུལ་དབྱུང་།"],"In the ripe stage, bathing is best; for heat in the hollow organs purgation is chief. "+S+"31")
q("མ་སྨིན་པའི་ཚ་བ་ལུ་ སྦྱོང་བྱེད་བྱས་ན་ ག་ཅི་འབྱུང་བར་བཤད་ག།","བྱེར་ཏེ་འགྲོ་བ།",["ཐལ་ཁྲད་མེད་པར་ཞི་བ།","ལུས་སྟོབས་འཕེལ་བ།","ནད་ཐམས་ཅད་གསོ་བ།"],"Purging unripe heat makes it spread. "+S+"31")
q("སྦྱང་བྱེད་ཀྱི་སྔོན་འགྲོ་ལུ་ ནད་རྙིང་པ་རྒྱས་ཚད་མ་ཨིན་མི་ལུ་ བྱ་དགོས་མི་འདི་ག་འདི་ཨིན་ན།","ཁྲུས་དང་བསྐུ་མཉེ།",["ཁྲག་འདོན།","མེ་བཙའ།","ཆང་འཐུང་།"],"Preliminary for chronic non-developed disease: bathing and anointing/massage. "+S+"32")
q("སྦྱངས་རྗེས་ལུ་ ཚ་བ་ཐང་ལུ་དྲོད་བསྟེན་ན་ ག་ཅི་དང་འདྲ་བར་བཤད་ག།","སྣོད་དུ་དུག་གཡོས་པ།",["ཆུ་ལུ་ཆུ་བླུག་པ།","འབྲས་ལུ་ཆུ་བསྣན་པ།","མེ་ལུ་ཤིང་བསྣན་པ།"],"Using heating things after purging is like stirring up poison in a vessel. "+S+"32")
# ---- external therapies, 24 miscellaneous ailments, ch.13 heat/cold confusion, ch.14 ri-thang-mtshams (PDF p.33-77)
q("ཚ་བ་ལུ་ཚུད་མི་ དཔྱད་ཀྱི་བཅོས་ཐབས་འདི་ག་འདི་མ་ཨིན་ན།","འབྲས་ཕྱེ་བྱིན་པ།",["གཏར་བ།","རྔུལ་དབྱུང་བ།","ཆུ་ལྕག་བྲབ་པ།"],"The six external therapies are venesection, sweating, steaming/fomentation, medicinal bath (lums), water-wheel and moxa/fire. "+S+"33")
q("གཏར་གྱི་བཅོས་ཐབས་ཀྱིས་ ག་ཅི་སྦྱང་བར་བཤད་ག།","རྩ་ལམ་གྱི་ཁྲག་ངན།",["ཟས་ཀྱི་དྭངས་མ།","ཁུ་བ།","རུས་པའི་རྐང་།"],"Venesection cleanses bad blood from the channels. "+S+"33")
q("ཚ་བ་ལུ་གཏར་དུ་མི་རུང་བའི་རྣམ་པ་ག་ཚད་ཡོད་ག།","བདུན།",["གསུམ།","ལྔ།","དགུ"],"Seven conditions of heat are unsuitable for venesection. "+S+"33")
q("སྟོངས་ཚད་ལུ་གཏར་ན་ ག་ཅི་སྐྱེ་བར་བཤད་ག།","རླུང་འཕྱོ་བ་དང་ཟུག་གཟེར།",["ལུས་སྟོབས་འཕེལ།","ཁ་སྐམ་ཞི།","ཟས་འཇུ་བ།"],"Bleeding emptied heat lets rlung roam and gives pain. "+S+"33")
q("དཔྱད་ཀྱི་རྔུལ་དབྱུང་ནང་ རྔུལ་མི་དབྱུང་མི་ནད་འདི་ག་འདི་ཨིན་ན།","མ་སྨིན་པ་སྟོབས་ཆེན་གྱི་ནད།",["རྒྱས་པའི་ཚ་བ།","ཤ་ལྤགས་ཀྱི་ཚད་པ།","རིམས་ཚད།"],"Do not sweat strong unripe disease or a weakened person. "+S+"34")
q("བསིལ་དུགས་འདི་ ནད་ག་འདི་ལུ་སྤང་བར་བཤད་ག།","མ་སྨིན་པ་དང་རླུང་དང་ལྡན་པ།",["རྒྱས་ཚད་རྐྱང་པ།","ཁྲག་གཟེར།","རྒྱུ་གཟེར།"],"Cold fomentation is avoided in unripe heat and heat joined with rlung. "+S+"35")
q("སྨྱོ་བ་ཟེར་མི་འདི་གི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","ཆལ་ཆོལ་སྨྲ་ཞིང་ཁྲོ་ཚུལ་སྟོན།",["དྲན་པ་ཉམས་ཏེ་སྨྲར་མི་འདོད།","ཉིན་མཚན་གཉིད་མི་འབྱུང་།","ཁ་སྐམས་པ།"],"Madness: incoherent talk and show of anger. "+S+"37")
q("ལྐུགས་པ་ཟེར་མི་འདི་གི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","དྲན་པ་ཉམས་ཏེ་སྨྲར་མི་འདོད་པ།",["ཆལ་ཆོལ་སྨྲ་བ།","ཉིན་མཚན་གཉིད་མི་འབྱུང་བ།","མིག་ཚག་པ།"],"Mutism: loss of memory and unwillingness to speak. "+S+"37")
q("ཡེར་བ་ཟེར་མི་འདི་གི་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","ཉིན་མཚན་གཉིས་ཀ་གཉིད་མི་འབྱུང་བ།",["དྲན་པ་ཉམས་པ།","ཁྲོ་ཚུལ་སྟོན་པ།","གཉིད་མང་བ།"],"Yer-ba is sleeplessness by day and night. "+S+"37")
q("ཡེར་བ་ལུ་ ཚ་ཡེར་དང་ འདི་ག་འདི་གཉིས་ཡོད་ག།","རླུང་ཡེར།",["གྲང་ཡེར།","བད་ཀན་ཡེར།","ཁྲག་ཡེར།"],"Insomnia is of two kinds: heat-yer and rlung-yer. "+S+"38")
q("སྨྱོ་ལྐུགས་ཀྱི་ནད་ལུ་ ཚ་བའི་རྩ་རྟགས་དང་ རླུང་གི་རྩ་རྟགས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","རྩ་གྲིམས་པ་ནི་ཚ་བ་ རྩ་སྟོངས་པ་ནི་རླུང།",["རྩ་སྟོངས་པ་ནི་ཚ་བ་ རྩ་གྲིམས་པ་ནི་རླུང།","རྩ་གྲིམས་པ་ནི་རླུང་ རྩ་འདར་བ་ནི་ཚ་བ།","རྩ་སྡོད་པ་ནི་ཚ་བ་ རྩ་འཚུབ་པ་ནི་རླུང།"],"Tight pulse points to heat; hollow pulse to rlung. "+S+"38")
q("ཚ་འཁྲུ་(ཚ་བས་འཁྲུ་བ)་ཟེར་མི་འདི་ ག་འདི་འདྲ་བའི་རྟགས་ཨིན་ན།","དུད་ཁུ་དམར་སེར་ལ་དྲི་ཆེ་ཞིང་ཆུ་ལ་འབྱིང་བ།",["རྩམ་པ་འདྲ་ལ་ལྦུ་བ་ཅན།","ཆུ་འདྲ་དྲི་མེད།","དཀར་པོ་ཡག་ཆེ།"],"Hot diarrhoea: soot-like or red-yellow, strong smell, sinks in water. "+S+"43")
q("ཚ་གྲང་གལ་མདོའི་ལེའུ་ནང་ ནད་ཐམས་ཅད་མདོར་བསྡུས་ན་ གང་གཉིས་སུ་འདུ་བར་བཤད་ག།","ཚ་བ་དང་གྲང་བ།",["རླུང་དང་བད་ཀན།","ཁྲག་དང་མཁྲིས་པ།","གསར་པ་དང་རྙིང་པ།"],"All diseases condense into heat and cold. "+S+"46")
q("ཚ་གྲང་འཁྲུལ་གཞི་བརྟག་པའི་ ངོས་འཛིན་བརྟག་ཐབས་ག་ཚད་ཡོད་ག།","བཅུ།",["བདུན།","དགུ།","བཅུ་གཉིས།"],"Ten ways of identification: cause/trigger, place, season, nature, age, site, time of day, after eating, habit, urine. "+S+"48")
q("ཟས་འཇུ་བའི་གནས་སྐབས་ནང་ དང་པོའི་རོ་མངར་ལྦུ་བ་ཅན་ལས་ ཉེས་པ་ག་འདི་འཕེལ་ག།","བད་ཀན།",["རླུང།","མཁྲིས་པ།","ཁྲག"],"First stage (sweet foam) gives bad-kan; middle (sour) mkhris-pa; last (bitter) rlung. "+S+"48")
q("ཉིན་ཞག་གི་དུས་ཚོད་ནང་ ཉིན་གུང་དང་མཚན་གུང་ལུ་ ཉེས་པ་ག་འདི་འཕེལ་བར་བཤད་ག།","མཁྲིས་པ།",["རླུང།","བད་ཀན།","ཁྲག"],"Mkhris-pa rises at midday and midnight; rlung at dusk and dawn; bad-kan at evening and early morning. "+S+"48")
q("གྲང་བའི་ཆུ་གཅིན་འདི་ ག་ཅི་འདྲ་ཡོད་པ་ཨིན་ན།","སྔོན་པོ་དྲི་རླངས་ཆུང་ལ་ཀུ་ཡ་སྲབ།",["དམར་པོ་དྲི་ཆེ་ལ་ཀུ་ཡ་མཐུག","སེར་པོ་དྲི་ཆེ།","ནག་པོ་རླངས་ཆེ།"],"Cold urine: bluish, little smell and steam, thin foam. "+S+"53")
q("ལྟར་སྣང་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","ཟས་ཀྱི་ལྟར་སྣང་།",["རྟགས་ཀྱི་ལྟར་སྣང་།","གོམས་པའི་ལྟར་སྣང་།","བཅོས་སྐྱེད་ཀྱི་ལྟར་སྣང་།"],"The five do not include a separate food illusion. "+S+"54")
q("ནད་གཞིའི་མིང་གི་ལྟར་སྣང་འཁྲུལ་སོ་འདི་ ག་འདི་གིས་བསལ་བར་བཤད་ག།","རྟགས།",["གོམས་པ།","ཆུ།","ཀུ་ཡ།"],"Name illusions are resolved by signs; sign illusions by treatment; treatment by habit; habit by effect; effect by urine; urine colour by foam. "+S+"66")
q("ཚ་བའི་རི་ཐང་མཚམས་ཀྱི་ལེའུ་འདི་ རྒྱུད་བཞི་ཀྱི་ལེའུ་ག་ཚད་པ་ཨིན་ན།","བཅུ་བཞི་པ།",["བཅུ་གསུམ་པ།","བཅུ་ལྔ་པ།","བཅུ་དྲུག་པ།"],"Ri-thang mtshams is the 14th chapter. "+S+"67-77")
q("རི་ཐང་མཚམས་ཟེར་མི་འདི་ ཚད་པ་ཟད་མཚམས་ལུ་ གང་སྐྱེ་བའི་མཚམས་ཨིན་ན།","གྲང་རླུང་།",["ཚད་པ་གསར་པ།","ཟས་མི་འཇུ་བ།","ཁྲག་གི་ནད།"],"It is the boundary where heat ends and cold rlung rises. "+S+"68")
q("ཞུ་འཁྱགས་ཟེར་བའི་དཔེ་ གང་དང་འདྲ་བར་བཤད་ག།","དགུན་ཆུ་འཁྱགས་པ་ཉི་མའི་འོད་ཀྱིས་ཞུ་ཡང་སླར་འཁྱགས་པ།",["ཆུ་གོང་ལས་འབབ་པ།","མེ་ཤི་བ།","རླུང་འཚུབ་པ།"],"Like winter ice melted by the sun yet freezing again. "+S+"68")
q("རླུང་གི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","ཟས་ཀྱིས་སྔུན་ནས་བསུ་ཞིང་རླུང་སྣ་གླན་པ།",["འཕྲང་ལ་བསྒུག་པ།","ཕྱི་རྗེས་བཅད་པ།","ཐོག་བབས་བསད་པ།"],"Rlung: meet it early with food and calm the rlung; mkhris: wait at the pass; bad-kan: cut afterwards. "+S+"68")
q("མཁྲིས་པའི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","འཕྲང་ལ་བསྒུག་པ།",["སྔུན་ནས་བསུ་བ།","ཕྱི་རྗེས་བཅད་པ།","རྒྱུན་སྦྱོང་།"],"Mkhris-pa zhu-'khyags is waited for at the pass. "+S+"68")
q("བད་ཀན་གྱི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་ཁྱད་པར་འདི་ག་འདི་ཨིན་ན།","ཚ་བ་ཟད་ངེས་པའི་ཕྱི་རྗེས་བཅད་པ།",["སྔུན་ནས་བསུ་བ།","འཕྲང་ལ་བསྒུག་པ།","ཐོག་བབས་སུ་བསད་པ།"],"Bad-kan: cut the later part after heat is surely finished. "+S+"68")
q("རླུང་གི་ཞུ་འཁྱགས་འཁྲུལ་སོ་ཆེ་བའི་རྒྱུ་མཚན་འདི་ག་འདི་ཨིན་ན།","མི་གསལ་བ་དང་འབྱུང་སླ་བ།",["ནད་ཆེ་བ།","སྨན་མེད་པ།","ལུས་ཤེད་ཆུང་བ།"],"Rlung zhu-'khyags is unclear and arises easily, so confusion is great. "+S+"70")
q("རླུང་གི་ཞུ་འཁྱགས་ལུ་ ལྕེ་སྟེང་གི་རྟགས་འདི་ག་འདི་ཨིན་ན།","སྐམ་ཡང་དམར་ལ་ཤིན་ཏུ་རྩུབ།",["སེར་པོའི་གཡོགས་ཅན།","དཀར་པོ་གཤེར་བ།","སྔོན་པོ་རློན་པ།"],"Tongue dry, red and very rough. "+S+"70")
q("མཁྲིས་པའི་ཞུ་འཁྱགས་འབྱུང་བའི་ནད་པ་འདི་ ག་འདི་ཨིན་ན།","ན་ཚོད་དར་མ་ཁྲག་མཁྲིས་ཆེ་བ།",["ལོ་རྒས་པ།","བྱིས་པ་བད་ཀན་ཆེ་བ།","མི་མེད་པར་གཅིག་པ།"],"A youth with strong blood and mkhris-pa. "+S+"73")
q("མཁྲིས་པའི་ཞུ་འཁྱགས་སུ་སླེབས་པའི་རྟགས་འདི་ག་འདི་ཨིན་ན།","དོན་མེད་རྔུལ་འབྱུང་ཞིང་ཆུ་མདོག་དམར་སེར།",["རྩ་བྱིང་དལ་ཞིང་ཆུ་སྔོན་པོ།","སྐྲ་རྩ་སེང་ཞིང་ཁ་ཟས་མི་འཇུ།","རྐང་བོལ་སྐྲངས་པ།"],"Unexplained sweating, urine red-yellow, no tingling at sleep, comfortable breathing. "+S+"74")
q("བད་ཀན་གྱི་ཞུ་འཁྱགས་ལུ་ བཅོས་ཐབས་འདི་ག་འདི་ཨིན་ན།","ཤ་ཆང་དྲོད་བཅུད་ལྷུག་པར་བཏང་བ།",["ཟས་ཉུང་ངུ་ནས་བྲིད་པ།","བསིལ་སྨན་དྲག་པོ་བཏང་།","ཁྲག་འདོན།"],"Meat, alcohol and warm nourishing food may be given freely. "+S+"77")
q("བད་ཀན་གྱི་ཞུ་འཁྱགས་ལུ་ མེ་དྲོད་བསྐྱེད་པའི་ཐབས་འདི་ག་འདི་ཨིན་ན།","རྒྱམ་ཚྭ་གསུམ་ཐང་ངམ་སེ་འབྲུ་བཞི་པ།",["འབྲས་བུ་གསུམ་ཐང་།","ཏིག་ཏ་གསུམ་ཐང་།","ག་བུར་རྒྱལ་བློན།"],"Gyam-tsha three decoction, se-'bru four or rgod-ma-kha powder to kindle digestion. "+S+"77")

Q = []
rng = random.Random(20261209)
for i, (stem, right, wrong, exp) in enumerate(D):
    opts = [right] + list(wrong)
    rng.shuffle(opts)
    Q.append(dict(key=f"TM9_{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(right),
                  exp=exp + " (Claude's answer: a Drungtsho must check it.)", issues=ISS))

W = []
def w(stem, model):
    W.append((stem, model))
w("ཚ་བའི་ནད་ཀྱི་རྐྱེན་བཞི་གང་ཨིན་ན་བཀོད་ཞིནམ་ལས་ རེ་རེའི་དཔེར་བརྗོད་གཅིག་བྲིས།","རྐྱེན་བཞི་ནི་དུས་དང་གདོན་དང་ཟས་དང་སྤྱོད་ལམ་ཨིན། དུས་ཀྱི་རྐྱེན་ལུ་སྟོན་ཚད་དང་དཔྱིད་ཚད། གདོན་ལུ་དྲག་པོ་ཁྲོས་པ་དང་མ་མོ་མཁའ་འགྲོ། ཟས་ལུ་ཤ་དང་ཆང་དང་བུ་རམ་དང་ཚ་སྐྱུར་ལན་ཚྭའི་རོ། སྤྱོད་ལམ་ལུ་མི་ཐེག་པའི་ཁུར་འཁུར་བ་དང་གཡང་དུ་ལྷུང་བ་ལ་སོགས་དྲག་ཤུལ་གྱི་ལས། (Tshadpa_Sowa PDF p.5-6)")
w("ཚ་བའི་གནས་སྐབས་དྲུག་གི་མིང་བཀོད་ཞིནམ་ལས་ མ་སྨིན་པ་དང་རྙོགས་པའི་རྟགས་གྲལ་རེ་བྲིས།","མ་སྨིན་པ། རྒྱས་པ། སྟོངས་པ། གབ་པ། རྙིངས་པ། རྙོགས་པ་དྲུག། མ་སྨིན་པའི་ཚ་བ་ལུ་ཕྲུམ་སེར་དང་གྲང་ཤུམ་བྱེད། རྙོགས་པའི་ཚད་པ་ལུ་རྔུལ་མང་། བ་སྤུ་བརྩེ། སྣ་ཁྲག་འབྱུང་། གདོང་གཡོ། (Tshadpa_Sowa PDF p.9, 12-13)")
w("དཔྱད་ཀྱི་བཅོས་ཐབས་དྲུག་གི་མིང་བཀོད་ཞིནམ་ལས་ གཏར་དང་རྔུལ་དབྱུང་གི་ལས་ཀ་བྲིས།","དྲུག་ནི་གཏར། རྔུལ། དུགས། ལུམས། ཆུ། མེ། གཏར་གྱིས་རྩ་ལམ་གྱི་ཁྲག་ངན་སྦྱང་། རྔུལ་དབྱུང་གིས་ཚད་པའི་རླངས་པ་བ་སྤུ་ནས་ཕྱིར་དབྱུང་། (Tshadpa_Sowa PDF p.32-34)")
w("ཚ་བ་ཉེས་པས་དབྱེ་བ་ལྔ་བཀོད་ཞིནམ་ལས་ རླུང་དང་མཁྲིས་པའི་ཚ་བ་བཅོས་ཚུལ་གྱི་ཁྱད་པར་བྲིས།","ལྔ་ནི་རླུང་། མཁྲིས་པ། བད་ཀན། ཁྲག ཆུ་སེར། རླུང་གི་ཚ་བ་འབྲོས་འདེད་ཚུལ། མཁྲིས་པའི་ཚ་བ་ཟགས་བཅད་ཚུལ། བད་ཀན་མགོ་སྤུར། ཁྲག་ཤེད་དམད། ཆུ་སེར་སྦྱང་སྐེམ། (Tshadpa_Sowa PDF p.8, 17)")
w("ཚ་གྲང་གལ་མདོའི་ལེའུ་ནང་ ངོས་འཛིན་བརྟག་ཐབས་བཅུ་པོའི་མིང་བཀོད།","རྒྱུ་རྐྱེན། ཡུལ། དུས། རང་བཞིན། ན་ཚོད། གནས་ས། ཉིན་ཞག། ཐས་ཟོས། གོམས་པ། ཆུ་གཅིན་བཅུ་ཨིན། (Tshadpa_Sowa PDF p.48)")
w("ཚ་གྲང་འཁྲུལ་གཞིའི་ལྟར་སྣང་ལྔ་བཀོད་ཞིནམ་ལས་ རིམ་པ་བཞིན་བསལ་ཚུལ་མདོར་བསྡུས་བྲིས།","ལྔ་ནི་ནད་གཞི་(མིང)། རྟགས། བཅོས་ཐབས། གོམས་པ། བཅོས་སྐྱེད་ཀྱི་ལྟར་སྣང་། མིང་གི་འཁྲུལ་སོ་རྟགས་ཀྱིས། རྟགས་ཀྱི་འཁྲུལ་སོ་བཅོས་ཀྱིས། བཅོས་ཀྱི་འཁྲུལ་སོ་གོམས་པས། གོམས་པའི་འཁྲུལ་སོ་བཅོས་སྐྱེད་ཀྱིས། བཅོས་སྐྱེད་ཀྱི་འཁྲུལ་སོ་ཆུས་བསལ། ཆུ་མདོག་གི་འཁྲུལ་སོ་ཀུ་ཡས་བསལ། (Tshadpa_Sowa PDF p.54, 66)")
w("རི་ཐང་མཚམས་ཀྱི་འཕྲང་གསུམ་གྱི་མིང་བཀོད་ཞིནམ་ལས་ རླུང་དང་བད་ཀན་གྱི་ཞུ་འཁྱགས་བཅོས་ཚུལ་གྱི་ཁྱད་པར་བྲིས།","འཕྲང་གསུམ་ནི་རླུང་གི་ཞུ་འཁྱགས། མཁྲིས་པའི་ཞུ་འཁྱགས། བད་ཀན་གྱི་ཞུ་འཁྱགས། རླུང་ལུ་ཟས་ཀྱིས་སྔུན་ནས་བསུ་ཞིང་རླུང་སྣ་གླན། མཁྲིས་པ་འཕྲང་ལ་བསྒུག་། བད་ཀན་ཚ་བ་ཟད་ངེས་པའི་ཕྱི་རྗེས་བཅད། (Tshadpa_Sowa PDF p.68)")
w("རི་ཐང་མཚམས་ཟེར་བའི་མིང་གི་དོན་དང་ ཞུ་འཁྱགས་ཟེར་བའི་དཔེ་བྲིས།","རི་ཟད་ནས་ཐང་དུ་སླེབས་མཚམས་ལྟར་ཚད་པ་ཟད་ཅིང་གྲང་རླུང་སྐྱེ་བའི་མཚམས། དགུན་ཆུ་འཁྱགས་པ་ཉི་འོད་ཀྱིས་ཞུ་ཡང་སླར་འཁྱགས་པ་ལྟར། ཚད་པ་ཞིའི་རྗེས་གྲང་བར་ལྡོག་ན་སླར་འཁྲུལ་སོ་སྐྱེ། (Tshadpa_Sowa PDF p.68)")

Q.extend([])
for i, (stem, model) in enumerate(W):
    Q.append(dict(key=f"TD9_{i + 1}", new=True, type="descriptive", marks=3, topic=TOPIC, stem=stem + " (སྐུགས་ ༣)",
                  key_points=[("Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude's outline is only a guide)", 3)],
                  model="Outline (Claude, to be confirmed by a Drungtsho): " + model, issues=ISS))

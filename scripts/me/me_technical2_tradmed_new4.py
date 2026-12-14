"""ME Technical Paper II (General Subject Knowledge), TRADITIONAL MEDICINE (Sowa Rigpa): NEW questions, batch 4.
Written by Claude from the Faculty of Traditional Medicine textbook Tsawa_do_and_druba_lue (founder's reference, in
Dzongkha/Choeke), PDF pages 7-60: Explanatory Tantra chapters 1-4 (summary, formation of the body in the womb, similes of
the body, body measures, bones, joints, channels and vital points). Own words; every question is answerable from the passage
cited in its explanation. All are drafts: a Drungtsho MUST check them before publishing.
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
BATCH = "ME Paper II (Technical, Traditional Medicine): new questions, batch 4"
GROUP_TAG = "tmnew4"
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


B = "Tsawa_do_and_druba_lue"
def pq(stem, right, wrong, note, p):
    q(stem, right, wrong, note + " Source: " + B + " PDF p." + str(p) + ".")

# ---- conception: causes and conditions (ch.2)
pq("མངལ་དུ་ལུས་ཆགས་པའི་རྒྱུ་ཚོགས་ཚུལ་ལུ་ དཔེ་གང་གིས་བསྟན་ཡི་ག།","གཙུབ་ཤིང་དང་གཏན་པ་ཚོགས་པ་ལས་མེ་འབྱུང་བ།",["ས་ལས་མྱུ་གུ་སྐྱེ་བ།","ཆུ་ལས་རྫིང་བུ་ཆགས་པ།","ཉི་མའི་འོད་ཀྱིས་ཁ་བྱེ་བ།"],"Conception is compared to fire arising when the fire-sticks and their helpers come together.",9)
pq("ཕ་མའི་ཁུ་ཁྲག་ལ་སྐྱོན་མེད་པ་དང་ འབྱུང་བ་ལྔ་ཚོགས་པ་ལས་ མངལ་ཆགས་པར་ གཞན་ག་འདི་ཚོགས་དགོཔ་ཨིན་ན།","ལས་དང་ཉོན་མོངས་ཀྱིས་བསྐུལ་བའི་བར་དོའི་རྣམ་ཤེས།",["སྨན་གྱི་རོ་དྲུག་གི་བཅུད།","ཉི་མའི་འོད་ཟེར་གྱི་དྲོད།","ཟླ་བའི་དྭངས་མ་གཅིག་པུ།"],"Besides faultless semen and blood and the elements, the intermediate-state consciousness driven by karma and afflictions must be present.",9)
pq("ཁུ་ཁྲག་ལ་ རླུང་གི་སྐྱོན་ཡོད་ན་ གཟུགས་ཅན་ག་འདྲ་འབྱུང་ག།","རེག་བྱ་རྩུབ་པ་དང་ ཁ་དོག་ནག་པོ་དང་ རོ་བསྐ་བ།",["རོ་སྐྱུར་ཞིང་ མདོག་སེར་པོ།","ཁ་དོག་སྐྱ་ཞིང་ འབྱར་བ་དང་རོ་མངར་བ།","ཁ་དོག་དམར་ཞིང་ དྭངས་པ།"],"Semen/blood spoiled by rlung is rough, dark and astringent.",10)
pq("ཁུ་ཁྲག་ལ་ མཁྲིས་པའི་སྐྱོན་ཡོད་ན་ གཟུགས་ཅན་ག་འདྲ་འབྱུང་ག།","རོ་སྐྱུར་བ་དང་ མདོག་སེར་པོ་དང་ དྲི་མ་ངན་པ།",["རེག་བྱ་རྩུབ་ཅིང་ ཁ་དོག་ནག་པོ།","ཁ་དོག་སྐྱ་ཞིང་ རེག་བྱ་བསིལ་བ།","ཁ་དོག་དམར་ཞིང་ དྲི་མ་མེད་པ།"],"Semen/blood spoiled by mkhris-pa is sour, yellow and foul-smelling.",10)
pq("ཁུ་ཁྲག་ལ་ ཉེས་པ་ཚུ་འདུས་ཏེ་ གང་འདྲ་འགྱུར་བའི་སྐྱོན་ཅན་ཅིག་ གསོ་མི་ནུས་པར་བཤད་ག།","བཤང་གཅི་དང་འདྲ་བ།",["རྣག་གི་རྣམ་པ་ཅན།","མདུད་པའི་རྣམ་པ་ཅན།","དུམ་བུ་དུམ་བུར་ཆད་པ།"],"A mixture that looks like faeces and urine cannot be cured and cannot serve as seed.",11)
pq("བད་ཀན་དང་མཁྲིས་པ་གཉིས་ཀྱི་སྐྱོན་གྱིས་ ཁུ་ཁྲག་ག་འདྲ་འགྱུར་ག།","མདུད་པ་ཅན་སྟེ་གོང་བུ་གཅིག་ཏུ་འདྲིལ་བ།",["དུམ་བུ་དུམ་བུར་ཆད་པ།","རྣག་སྨིན་པ་ལྟར་རྙོགས་པ།","རོ་མྱགས་པ་ལྟར་རུལ་བ།"],"Bad-kan plus mkhris makes it knotted, gathered into lumps.",11)
pq("བད་རླུང་གི་སྐྱོན་གྱིས་ ཁུ་ཁྲག་ག་འདྲ་འགྱུར་ག།","དུམ་བུ་དུམ་བུར་ཆད་དེ་གཅིག་ཏུ་མི་འདུ་བ།",["མདུད་པ་ཅན་གྱི་གོང་བུ།","རྣག་སྨིན་པ་ལྟར་རྙོགས་པ།","བཤང་གཅི་དང་འདྲ་བ།"],"Bad-kan with rlung breaks it into pieces that do not unite.",11)
pq("ཕ་མ་གཉིས་ཀྱི་ཁུ་ཁྲག་སྐྱོན་མེད་ཀྱང་ ལས་མ་འཛོམ་ན་ ག་ཅི་འབྱུང་ག།","བར་དོའི་རྣམ་ཤེས་མངལ་དུ་མི་འཇུག་པ།",["ཟླ་མཚན་ཡུན་རིང་འཛག་པ།","ཁུ་བ་རྩུབ་ཅིང་ནག་པ།","མཚེ་མ་སྐྱེ་བ།"],"If the karma of parents and the being does not meet, consciousness does not enter the womb even when everything else is present.",12)
pq("འབྱུང་བ་ལྔ་ནང་ ས་མེད་ན་ མངལ་གྱི་ལུས་འདི་ག་འདྲ་འགྱུར་ག།","སྲ་བའི་རྟེན་མེད་པས་ལུས་མི་འགྲུབ་པ།",["གཅིག་ཏུ་སྡུད་མི་ནུས་པ།","མི་སྨིན་པར་རུལ་ཞིང་མྱགས་པ།","འཕེལ་བར་མི་འགྱུར་བ།"],"Without the earth element the body cannot be formed (it is mainly built of earth).",12)
pq("འབྱུང་བ་ལྔ་ནང་ ཆུ་མེད་ན་ མངལ་གྱི་ལུས་འདི་ག་འདྲ་འགྱུར་ག།","ཕྱེ་ཐལ་སྐམ་པོ་ལྟར་གཅིག་ཏུ་སྡུད་མི་ནུས་པ།",["སྲ་བའི་རྟེན་མེད་པ།","རུལ་ཞིང་མྱགས་པ།","འཕེལ་བའི་གོ་མི་ཕྱེད་པ།"],"Without water the body cannot be held together, like dry flour or ash.",13)
pq("འབྱུང་བ་ལྔ་ནང་ ནམ་མཁའ་མེད་ན་ མངལ་གྱི་ལུས་ལ་ ག་ཅི་མི་འབྱུང་ག།","འཕེལ་བའི་གོ་སྐབས།",["གཤེར་བའི་རང་བཞིན།","སྲ་བའི་རང་བཞིན།","དྲོ་བའི་རང་བཞིན།"],"Without the space element there is no room for the body to grow.",14)
pq("སྐྱོན་མེད་ཀྱི་ཁུ་བ་ནི་ ཁྱད་ཆོས་ག་འདི་དང་ལྡན་ག།","དཀར་ཞིང་ལྕི་བ་དང་ རོ་མངར་བ་དང་ བསྐ་བ་མང་བ།",["ནག་ཅིང་རྩུབ་པ་དང་ རོ་བསྐ་བ།","སེར་ཞིང་ཚ་བ་དང་ རོ་སྐྱུར་བ།","སྐྱ་ཞིང་ཁ་ཆུ་མང་བ།"],"Good semen is white, heavy, sweet and abundant, like butter or honey.",14)
pq("བཟང་པོའི་ཟླ་མཚན་གྱི་ཁྲག་ནི་ ག་འདྲ་ཡོད་ག།","རི་བོང་གི་ཁྲག་ལྟར་དམར་ཞིང་ གོས་ལ་འགོས་ན་བཀྲུས་པས་དག་པ།",["ནག་ཅིང་དྲི་མ་ངན་པ།","སྐྱ་ཞིང་འབྱར་བ།","རྣག་ལྟར་རྙོགས་ཤིང་མི་དག་པ།"],"Good menstrual blood is red like a hare's blood and washes clean from cloth.",14)
pq("བུད་མེད་ཀྱི་ཟླ་མཚན་འཛག་པའི་ལོ་ཚད་ག་ཚད་ལས་ག་ཚད་ཚུན་ཨིན་ན།","ལོ་བཅུ་གཉིས་ལས་ལྔ་བཅུའི་བར།",["ལོ་བཅུ་ལས་བཞི་བཅུའི་བར།","ལོ་བཅུ་དྲུག་ལས་དྲུག་བཅུའི་བར།","ལོ་བཅུ་གཉིས་ལས་བཞི་བཅུའི་བར།"],"Menstruation normally occurs from age 12 until about 50.",15)
pq("ཞག་བཅུ་གཉིས་འདས་ནས་མངལ་གྱི་ཁ་ཟུམ་པ་འདི་ དཔེ་ག་འདི་གིས་བསྟན་ག།","ཉི་མ་ནུབ་པས་པདྨའི་ཁ་ཟུམ་པ།",["ཉི་མ་ཤར་བས་པདྨ་ཁ་བྱེ་བ།","ཆུ་ཁ་ཟུམ་པ།","མེ་ཏོག་འཁྲུག་པ།"],"The womb closing after twelve days is compared to a lotus closing at sunset.",17)
pq("མའི་ཟླ་མཚན་ཤས་ཆེ་བ་ལས་ ག་ཅི་སྐྱེ་བར་འགྱུར་ག།","བུ་མོ།",["བུ་ཕོ།","མ་ནིང་།","སྐྱེ་བ་མི་འབྱུང་པ།"],"More menstrual blood than semen gives a girl.",18)
pq("ཁུ་བ་དང་ཟླ་མཚན་ཆ་མཉམ་པ་ལས་ ག་ཅི་སྐྱེ་བར་འགྱུར་ག།","མ་ནིང་།",["བུ་ཕོ།","བུ་མོ།","མཚེ་མ་གཉིས།"],"Equal semen and blood gives a ma-ning (neuter / dual-sex) child.",18)
pq("མཚེ་མ་སྐྱེ་བའི་རྒྱུ་གཙོ་བོ་ག་འདི་ཨིན་ན།","ཁུ་ཁྲག་འདྲེས་པ་རླུང་གི་བྱེད་པས་དུམ་བུར་གྱེས་པ།",["ཁུ་བ་འབའ་ཞིག་མང་བ།","ཟླ་མཚན་ཟད་པ།","ཟས་ཀྱི་བཅུད་ཆུང་བ།"],"Twins arise when rlung splits the mixed semen and blood into two or more parts.",18)
pq("མངལ་ཆགས་པའི་སྔ་རྟགས་ག་འདི་ཨིན་ན།","འདོད་པ་ངོམས་ཤིང་ ལུས་སྙོམ་ལྕི་བ།",["ཟས་ལ་མི་དགའ་བ་དང་ལུས་ཡང་བ།","ཟླ་མཚན་ཁྲག་མང་པོ་འཛག་པ།","ལུས་ཀྱི་སྙིང་འཕར་མི་འབྱུང་བ།"],"Early signs: desire is satisfied and the body feels sluggish and heavy.",21)
pq("མངལ་ནང་གི་ཕྲུ་གུའི་རུས་པ་དང་ཀླད་པ་ཚུ་ ག་ནས་འབྱུང་ག།","ཕའི་ཁུ་བ།",["མའི་ཟླ་མཚན།","མའི་ཟས་ཀྱི་དྭངས་མ།","ཕ་མའི་ཁམས་མེད་པ།"],"The father's semen produces bones, brain and spinal cord.",22)
pq("མངལ་ནང་གི་ཕྲུ་གུའི་ཤ་དང་ཁྲག་དང་དོན་སྣོད་ཚུ་ ག་ནས་འབྱུང་ག།","མའི་ཟླ་མཚན།",["ཕའི་ཁུ་བ།","ཕའི་རླུང།","ཕྲུ་གུའི་རྣམ་ཤེས་ཁོ་ན།"],"The mother's menstrual blood produces flesh, blood and the internal organs.",22)
pq("ས་ཁམས་ཀྱི་ཡོན་ཏན་ལས་ ལུས་ཀྱི་ག་འདི་འབྱུང་ག།","ཤ་དང་རུས་པ་ལ་སོགས་པའི་སྲ་བ་དང་ སྣའི་དབང་པོ།",["ཁྲག་དང་ལྕེའི་དབང་པོ།","དྲོད་དང་མིག་གི་དབང་པོ།","དབུགས་དང་པགས་པ།"],"Earth gives hard parts such as flesh and bone, and the organ of smell (nose).",24)
pq("ཆུ་ཁམས་ཀྱི་ཡོན་ཏན་ལས་ ལུས་ཀྱི་ག་འདི་འབྱུང་ག།","ཁྲག་དང་ ལྕེའི་དབང་པོ།",["ཤ་དང་སྣའི་དབང་པོ།","དྲོད་དང་མིག་གི་དབང་པོ།","བུ་ག་དང་རྣ་བ།"],"Water gives blood and moisture, and the organ of taste (tongue).",24)
pq("ནམ་མཁའ་ཁམས་ཀྱི་ཡོན་ཏན་ལས་ ལུས་ཀྱི་ག་འདི་འབྱུང་ག།","ལུས་ཀྱི་བུ་ག་ཚུ་དང་ རྣ་བའི་དབང་པོ།",["དྲོད་དང་མིག་གི་དབང་པོ།","ཁྲག་དང་ལྕེའི་དབང་པོ།","པགས་པ་དང་དབུགས།"],"Space gives the hollows and openings of the body and the organ of hearing (ear).",24)
pq("མངལ་ནང་གི་ལུས་འཕེལ་བའི་རྒྱུ་གཙོ་བོ་ག་འདི་ཨིན་ན།","ལྟེ་བ།",["སྙིང་།","སྒལ་ཚིགས།","མགྲིན་པ།"],"The navel of the child, joined to the mother's channels, is the main means of growth.",25)
pq("མངལ་ནང་ལུས་འཕེལ་བའི་ཚུལ་ལུ་ དཔེ་ག་འདི་བཀོད་དེ་ཡོད་ག།","རྫིང་ནས་ཡུར་བས་ཆུ་དྲངས་ཏེ་ ཞིང་གི་ལོ་ཏོག་སྐྱེད་པ།",["རླུང་གིས་མེ་འབར་བ།","ཆུ་ལས་ཤིང་སྐྱེ་བ།","ཉི་མའི་འོད་ཀྱིས་ཁྱུག་པ་ཐིམ་པ།"],"The mother's essence reaches the child through the navel like water led from a pond by a canal to a field.",25)
pq("མངལ་ནང་གི་ལུས་འདི་ བདུན་ཕྲག་གཉིས་པ་ལ་ ག་འདྲ་འགྱུར་ག།","ནུར་ནུར་པོ།",["འོ་མའི་རུ་མ་བླུགས་པ་ལྟ་བུ།","ཞོ་ཆགས་ཟིན་པ་ལྟ་བུ།","མཁྲང་འགྱུར།"],"In the second week it becomes nur-nur-po (a slightly thick form).",26)
pq("མངལ་ནང་གི་ལུས་འདི་ བདུན་ཕྲག་གསུམ་པ་ལ་ ག་འདྲ་འགྱུར་ག།","ཞོ་ཆགས་ཟིན་པ་ལྟ་བུ།",["འོ་མར་རུ་མ་བླུགས་པ་ལྟ་བུ།","ནུར་ནུར་པོ།","སྲ་ཞིང་མཁྲང་བ།"],"In the third week it looks like curd that has set.",26)
pq("བདུན་ཕྲག་དང་པོ་ལ་ ལས་ཀྱི་རླུང་གང་ཐོག་མར་འབྱུང་ག།","སྲོག་གི་རླུང།",["ཀུན་ཏུ་སྡུད་པ།","མཛོད་ཀ།","ཡང་དག་པར་བསྐྱེད་པ།"],"The first of the karmic rlung to act is the life-rlung (srog rlung); the next weeks have other named rlung.",26)
pq("ཕྲུ་གུ་ཕོ་མོའི་ཆ་ལས་ ལྟེ་བསྒྱུར་ཐབས་བསྟེན་དགོ་པའི་དུས་ག་འདི་ཨིན་ན།","བདུན་ཕྲག་གསུམ་པ་དང་བཞི་པ་སྟེ་ཕོ་མོའི་མཚན་མ་གསལ་བའི་སྔོན།",["བདུན་ཕྲག་སོ་བརྒྱད་པ།","ཟླ་བ་བཅུ་པ།","བཙའ་བའི་ཉིན།"],"The changing method is done in weeks 3-4, before the sex marks become clear.",26)
pq("ལྟེ་བསྒྱུར་གྱི་ཚེ་ ལྕགས་ཀྱི་བུའི་གཟུགས་མེ་ལ་བསྲེགས་ཏེ་ བཀྲུ་མི་འོ་མ་ག་འདི་ཨིན་ན།","ཕོ་བེའུ་ཡོད་པའི་བ་མོའི་འོ་མ།",["ལུག་གི་འོ་མ།","མ་རའི་འོ་མ།","རྟའི་འོ་མ།"],"The red-hot iron image is dipped in milk from a cow with a male calf.",27)
pq("ལྟེ་བསྒྱུར་ཐབས་ལུ་ ལྕགས་ཀྱི་བུའི་གཟུགས་བྱ་བའི་ཉིན་ སྐར་མ་ག་འདི་བབས་ཏེ་ཡོད་དགོ།","སྐར་མ་རྒྱལ།",["སྨིན་དྲུག","མགོ","ཐ་སྐར།"],"The image is made and heated on the day of the star rgyal (Pushya).",27)
pq("མངལ་སྐྱོང་མའི་སྤང་བྱ་ག་འདི་ཨིན་ན།","ཉིན་གཉིད་ལོག་པ་དང་ མཚན་མོ་གཉིད་མི་ལོག་པ།",["དུས་ལ་ཚད་ལྡན་ཟ་བ།","གཉིད་ཚད་ལྡན་ལོག་པ།","སེམས་ཁྲལ་མེད་པར་བསྡད་པ།"],"Sleeping by day and staying awake at night are to be avoided during pregnancy.",28)
pq("བུད་མེད་སྦྲུམ་མས་ཟས་ལ་ཆགས་པ་མ་བྱིན་པར་བཀག་ན་ ག་འདི་འབྱུང་སྲིད་ག།","མངལ་འཇིག་པ་དང་གཟུགས་མི་སྡུག་པ་སྐྱེ་བ།",["ཤེས་རབ་ཆེར་འཕེལ་བ།","ཕྲུ་གུ་མྱུར་དུ་བཙའ་བ།","ལུས་ཀྱི་མདོག་དམར་བ།"],"Refusing the mother's cravings can lead to miscarriage or a malformed child.",30)
pq("མངལ་གནས་ཀྱི་རྟགས་ལུ་ བུད་མེད་དེ་ཟས་ཀྱི་རོ་ག་འདི་ལ་དགའ་ག།","རོ་སྐྱུར་བ།",["རོ་ཚ་བ།","རོ་ཁ་བ།","རོ་ལན་ཚྭ།"],"The pregnant woman often craves sour tastes.",30)
pq("བདུན་ཕྲག་ལྔ་པ་ལ་ མངལ་ནང་གི་ལུས་ཀྱི་ག་འདི་ཐོག་མར་ཆགས་ག།","ལྟེ་བ།",["སྙིང་།","མགོ་བོ།","སྒལ་ཚིགས།"],"The navel forms first, in week five.",30)
pq("བདུན་ཕྲག་དགུ་པ་ལ་ ག་འདི་ཆགས་ག།","ལུས་དབྱིབས་ཁོག་པ་སྟོད་སྨད།",["དཔུང་པ་དང་དཔྱི་རུས།","སོར་མོ་ཉི་ཤུ།","སྐྲ་དང་བ་སྤུ།"],"In week nine the shape of the trunk, upper and lower, appears.",32)
pq("ཡན་ལག་ལྔ་པོ་ཆགས་པའི་དུས་ལ་ རུས་སྦལ་དང་འདྲ་བས་ གནས་སྐབས་ག་འདི་ཟེར་ག།","རུས་སྦལ་གྱི་གནས་སྐབས།",["ཉའི་གནས་སྐབས།","ཕག་གི་གནས་སྐབས།","སྦྲུལ་གྱི་གནས་སྐབས།"],"The stage when the five limbs form is called the tortoise stage.",33)
pq("དབང་པོ་རིམ་པར་དོད་པ་དང་ མི་གཙང་བའི་རོ་ཟ་བའི་སྐབས་ལ་ གནས་སྐབས་ག་འདི་ཟེར་ག།","ཕག་གི་གནས་སྐབས།",["ཉའི་གནས་སྐབས།","རུས་སྦལ་གྱི་གནས་སྐབས།","བྱ་གི་གནས་སྐབས།"],"The stage in which the sense organs become distinct is called the pig stage.",34)
pq("བདུན་ཕྲག་ཉི་ཤུ་པ་ལ་ ག་འདི་ཆགས་ག།","རུས་པ་དང་རྐང་མར།",["ཤ་དང་ཚིལ།","ཆུ་བ་དང་རྒྱུས་པ།","པགས་པ།"],"Week twenty: the bones and marrow form.",34)
pq("བདུན་ཕྲག་ཉེར་དྲུག་པ་ལ་ ག་འདི་འབྱུང་ག།","སེམས་ཀྱི་དྲན་པ་གསལ་བ།",["རླུང་གི་རྒྱུ་བ།","སྐྲ་དང་བ་སྤུ་སྐྱེ་བ།","པགས་པ་གཡོགས་པ།"],"Week twenty-six: memory becomes clear (past lives can be recalled).",34)
pq("ཟླ་བ་དགུ་པའི་བདུན་ཕྲག་སོ་དྲུག་པ་ལ་ ཕྲུ་གུའི་སེམས་ལ་ག་འདི་འབྱུང་ག།","མངོན་པར་མི་དགའ་བའི་སྐྱོ་བའི་འདུ་ཤེས།",["དགའ་བའི་འདུ་ཤེས།","ཆགས་པའི་འདུ་ཤེས་ཁོ་ན།","འདུ་ཤེས་མེད་པ།"],"In week thirty-six the child feels weariness and dislike for its place.",35)
pq("བདུན་ཕྲག་སོ་བརྒྱད་པ་ལ་ ཕྲུ་གུའི་མགོ་ག་འདྲ་འགྱུར་ག།","མགོ་འཇུག་ལོག་སྟེ་མངལ་གྱི་སྒོར་ཕྱོགས་པ།",["མགོ་གྱེན་དུ་བལྟ་བ།","མགོ་གཡས་སུ་ཁ་བལྟ་བ།","མགོ་ཁྲུགས་པ།"],"In week thirty-eight the head turns down towards the exit.",35)
pq("བཙའ་བ་ལེགས་པར་བཙས་པའི་ཟླ་བ་ག་ཚད་ཨིན་ན།","ཟླ་བ་བཅུ་དང་བཅུ་གཅིག་དང་བཅུ་གཉིས།",["ཟླ་བ་བརྒྱད་དང་དགུ།","ཟླ་བ་དྲུག་དང་བདུན།","ཟླ་བ་བཅུ་གསུམ་དང་བཅུ་བཞི།"],"A birth in the tenth, eleventh or twelfth month is regarded as a good birth.",35)
pq("བུ་ཕོ་སྐྱེ་བའི་རྟགས་ག་འདི་ཨིན་ན།","དཀུ་གཡས་མཐོ་ཞིང་ ནུ་ཞོ་གཡས་པ་སྔར་འབྱུང་བ།",["དཀུ་གཡོན་མཐོ་ཞིང་ ནུ་ཞོ་གཡོན་པ་སྔར་འབྱུང་བ།","དཀུ་དབུས་མཐོ་བ།","དཀུ་མཐའ་གཉིས་མཐོ་བ།"],"Boy: the right side is carried higher and the right breast gives milk first.",36)
pq("མཚེ་མ་སྐྱེ་བའི་རྟགས་ག་འདི་ཨིན་ན།","ལྟོ་བའི་དབུས་དམའ་ཞིང་ མཐའ་གཉིས་མཐོ་བ།",["ལྟོ་བའི་དབུས་མཐོ་བ།","དཀུ་གཡས་ཁོ་ན་མཐོ་བ།","ལྟོ་བ་ཧྲིལ་པོ་ཟླུམ་པ།"],"Twins: the middle of the belly is low and the two sides are high.",37)
pq("བྱིས་པ་མྱུར་དུ་བཙའ་བའི་རྟགས་ག་འདི་ཨིན་ན།","དཀུ་ལྷོད་ཅིང་ལུས་ཀྱི་སྨད་ལྕི་བ་དང་ གཅིན་མང་བ།",["དཀུ་མཐོ་ཞིང་ལུས་ཡང་བ།","ཟས་ལ་དགའ་ཞིང་ཉལ་མང་བ།","ལུས་རྩུབ་ཅིང་གཉིད་ཉུང་བ།"],"Signs of near birth: the belly drops, the lower body is heavy and urination is frequent.",37)
# ---- similes of the body (ch.3)
pq("དཔྱི་རུས་གཉིས་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","རྩིག་པའི་འགྲམ་གཞི།",["གསེར་གྱི་དོང་ཙེ།","མཆོང་གི་ཀ་བ།","ཁང་པའི་སྒོ།"],"The two hip bones are likened to the foundation of a wall.",38)
pq("སྒལ་ཚིགས་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","གསེར་གྱི་དོང་ཙེ་བརྩེགས་པ།",["རྩིག་པའི་འགྲམ་གཞི།","སྒོའི་རྟ་བབས།","དར་དཔྱངས་བཏགས་པ།"],"The spine is likened to golden finials piled one upon another.",38)
pq("སྲོག་པ་རྩ་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","མཆོང་གི་ཀ་བ།",["དུད་ཁུང་།","སྐར་ཁུང་།","ཆུ་ཁུང་།"],"The life channel is likened to the central pillar (ka-ba).",38)
pq("ཚངས་པའི་བུ་ག་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","དུད་ཁུང་ཕྱེ་བ།",["སྐར་ཁུང་གཏོད་པ།","ཆུ་ཁུང་བཞག་པ།","སྒོའི་རྟ་བབས།"],"The Brahma aperture (crown) is likened to a smoke-hole opened in the roof.",39)
pq("རྣ་བ་གཡས་གཡོན་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","ཁྱུང་མགོ་འགྱིང་བ།",["དར་དཔྱངས་བཏགས་པ།","སྐར་ཁུང་གཏོད་པ།","དུད་ཁུང་ཕྱེ་བ།"],"The two ears are likened to raised heads of garuda (khyung).",39)
pq("རྐང་པ་གཉིས་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","སྒོའི་རྟ་བབས།",["དར་དཔྱངས་བཏགས་པ།","ཆུ་ཁུང་བཞག་པ།","དུད་ཁུང་ཕྱེ་བ།"],"The two legs are likened to door steps.",39)
pq("སྙིང་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","རྒྱལ་པོ་གདན་ལ་བཞུགས་པ།",["བཙུན་མོ་ཆེ་ཆུང་།","ཕྱི་བློན་གྱད་པ།","ནོར་གྱི་བང་མཛོད།"],"The heart is likened to a king seated on his throne.",40)
pq("བསམ་སེའུ་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","ནོར་གྱི་བང་མཛོད།",["ཁ་ཟས་གཡོས་པའི་ཁོག་མ།","ཆུའི་རྫ་མ་བཀང་བ།","བཙུན་མོའི་གཡོག"],"The womb (bsam-se'u) is likened to a treasury of jewels.",40)
pq("ལྒང་ཕུག་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","ཆུའི་རྫ་མ་བཀང་བ།",["ཁ་ཟས་གཡོས་པའི་ཁོག་མ།","ནོར་གྱི་བང་མཛོད།","རྒྱལ་པོའི་སྲས།"],"The urinary bladder is likened to a pot filled with water.",40)
pq("ལུས་ཀྱི་གཉན་པའི་གནད་ལུ་ དཔེ་ག་འདི་བཀོད་ཡི་ག།","རྒྱལ་པོས་མངའ་བསྐུར་བའི་ཕོ་ཉ་བ་མང་པོ།",["རྒྱལ་པོའི་ཕྱི་བློན།","ཁང་པའི་སྒོ་བརྡུང་བ།","ཞིང་གི་ཡུར་བ།"],"The vital points are compared to many messengers sent out by the king (the heart).",39)
# ---- body measures (ch.4)
pq("རླུང་གི་ལྡང་ཚད་ནི་ གང་ཙམ་ཨིན་ན།","རང་རང་གི་ལྒང་ཕུག་གང།",["རང་གི་གསང་སྒྲོ་གང།","རང་གི་སྙིམ་པ་གསུམ།","རང་གི་ཁྱོར་བ་གང།"],"The measure of rlung is one bladder-full of the person.",41)
pq("བད་ཀན་གྱི་ལྡང་ཚད་ནི་ གང་ཙམ་ཨིན་ན།","རང་གི་སྙིམ་པ་གསུམ།",["རང་གི་ལྒང་ཕུག་གང།","རང་གི་གསང་སྒྲོ་གང།","རང་གི་སྙིམ་པ་གཅིག།"],"The measure of bad-kan is three of the person's own handfuls.",41)
pq("ཁྲག་དང་ཕྱི་སའི་ལྡང་ཚད་རེ་རེ་ནི་ ག་ཚད་ཨིན་ན།","སྙིམ་པ་བདུན།",["སྙིམ་པ་བཞི།","སྙིམ་པ་གཉིས།","སྙིམ་པ་བཅུ།"],"Blood and faeces measure seven handfuls each.",42)
pq("ལུས་ཀྱི་རུས་པའི་རིགས་མི་འདྲ་བ་ག་ཚད་ཡོད་ག།","ཉི་ཤུ་རྩ་གསུམ།",["བཅུ་གཉིས།","སུམ་ཅུ་རྩ་གཉིས།","བཞི་བཅུ།"],"There are twenty-three different kinds of bone.",42)
pq("སོའི་གྲངས་ནི་སྤྱིར་ ག་ཚད་ཨིན་ན།","སུམ་ཅུ་རྩ་གཉིས།",["ཉི་ཤུ་རྩ་བཞི།","ཉི་ཤུ་རྩ་བརྒྱད།","བཞི་བཅུ།"],"Ordinary people have thirty-two teeth.",42)
pq("ལུས་ཀྱི་ཚིགས་ཕྲན་དང་ཚིགས་ཆེན་བསྡོམས་པའི་གྲངས་ག་ཚད་ཨིན་ན།","ཉིས་བརྒྱ་དང་བཅུ།",["ཉིས་བརྒྱ།","སུམ་བརྒྱ་དྲུག་ཅུ།","བརྒྱ་དང་ཉི་ཤུ།"],"The Gyud-zhi gives 210 joints in all.",43)
pq("ལུས་ཀྱི་རྒྱུས་པའི་གྲངས་ག་ཚད་ཡོད་ག།","དགུ་བརྒྱ།",["བཅུ་དྲུག","སུམ་བརྒྱ་དྲུག་ཅུ།","བདུན་བརྒྱ།"],"The sinews number nine hundred: three hundred in the trunk and three hundred in each pair of limbs.",44)
pq("ལུས་ཀྱི་སྐྲའི་ཉག་མ་ག་ཚད་ཡོད་པར་བཤད་ག།","ཉི་ཁྲི་ཆིག་སྟོང་།",["བཅུ་གཉིས་སྟོང་།","སུམ་ཁྲི།","ཉི་ཤུ་རྩ་བཞི།"],"The hair strands are given as 21,000.",44)
pq("དོན་ལྔའི་ནང་ ལུས་ཀྱི་ཡན་ལག་འདི་ག་འདི་ཚུད་ག།","མཆེར་པ།",["ཕོ་བ།","ལྒང་པ།","མཁྲིས་པ།"],"The five solid organs are heart, lungs, liver, spleen and kidneys; the spleen is one of them.",44)
pq("སྣོད་དྲུག་གི་ནང་ ལུས་ཀྱི་ཡན་ལག་འདི་ག་འདི་ཚུད་ག།","བསམ་སེའུ།",["སྙིང་།","མཁལ་མ།","གློ་བ།"],"The six hollow organs are stomach, intestines, large intestine, gallbladder, bladder and womb/seminal vessel (bsam-se'u).",44)
pq("སྐྱེས་པ་ལ་ ལུས་ཀྱི་བུ་ག་སྒོ་ག་ཚད་ཡོད་ག། བུད་མེད་ལ་ག་ཚད་ཡོད་ག།","སྐྱེས་པ་ལ་དགུ། བུད་མེད་ལ་བཅུ་གཉིས།",["སྐྱེས་པ་ལ་བཅུ། བུད་མེད་ལ་བཅུ་གཉིས།","སྐྱེས་པ་ལ་དགུ། བུད་མེད་ལ་བཅུ།","སྐྱེས་པ་ལ་བརྒྱད། བུད་མེད་ལ་དགུ།"],"Men have nine orifices; women have twelve.",45)
pq("འཛམ་གླིང་གི་མི་རྣམས་ཀྱི་རང་ལུས་ཀྱི་ཚད་ནི་ སྤྱིར་ག་ཚད་ཨིན་ན།","རང་གི་འདོམ་གང་གྲུ་བཞི།",["རང་གི་འདོམ་གང་གསུམ།","རང་གི་ཁྲུ་གཉིས།","རང་གི་འདོམ་གང་དྲུག"],"A person's height is about four of his own arm-spans.",45)
# ---- channels (ch.4)
pq("ལུས་ཀྱི་རྩའི་གྲངས་སྤྱིར་བཏང་ག་ཚད་ཨིན་ན།","བདུན་ཁྲི་ཉིས་སྟོང་།",["བཅུ་གཉིས་སྟོང་།","སུམ་ཁྲི་དྲུག་སྟོང་།","བརྒྱད་ཁྲི།"],"The body is said to have 72,000 channels.",45)
pq("རྩའི་རིགས་བཞི་ནང་ ག་འདི་ཚུད་ག།","ཚེའི་རྩ།",["མཆོག་གི་རྩ།","སྟོབས་ཀྱི་རྩ།","སྦས་པའི་རྩ།"],"The four kinds are the first-formed, the existence ('srid), the connecting and the life channels; the last is one of them.",45)
pq("ལྟེ་བ་ལས་གསུམ་དུ་གྱེས་པའི་རྩ་ནང་ གྱེན་ལ་སོང་བ་ལས་ ག་འདི་ཆགས་ག།","ཀླད་པ།",["སྙིང་།","མཆིན་པ།","གསང་བ།"],"Of the three branches of the first-formed channel the upward one forms the brain.",46)
pq("ལྟེ་བ་ལས་ཐུར་དུ་ཟུག་པའི་རྩ་ལས་ ག་འདི་ཆགས་ག།","གསང་བ།",["ཀླད་པ།","སྲོག་རྩ།","མཆིན་པ།"],"The downward branch forms the secret (sexual) organ.",46)
pq("ཉོན་མོངས་གསུམ་ནང་ གཏི་མུག་ཅི་ལ་བརྟེན་ནས་གནས་ག།","ཀླད་པ།",["སྙིང་།","མཆིན་པ།","གསང་བ།"],"Ignorance (gti-mug) rests on the brain; bad-kan is its product and lies in the upper body.",46)
pq("ཞེ་སྡང་ཅི་ལ་བརྟེན་ནས་གནས་པར་བཤད་ག།","སྲོག་རྩ་དང་ཁྲག",["ཀླད་པ།","གསང་བ།","རུས་པ།"],"Anger rests on the life channel and blood, and gives rise to mkhris-pa in the middle body.",47)
pq("འདོད་ཆགས་ཅི་ལ་བརྟེན་ནས་གནས་པར་བཤད་ག།","ཕོ་མོའི་གསང་བ།",["ཀླད་པ།","སྙིང་།","མཆིན་པ།"],"Desire rests on the secret place and gives rise to rlung in the lower body.",47)
pq("སྲིད་པའི་རྩ་བོ་ཆེ་ནང་ ཀླད་པར་སྲིད་པ་དེ་གིས་ ག་ཅི་བྱེད་ག།","དབང་པོ་རྣམས་ཡུལ་ལ་འཆར་བར་བྱེད་པ།",["དྲན་པ་གསལ་བར་བྱེད་པ།","ལུས་ཀྱི་ཕུང་པོ་ཆགས་པར་བྱེད་པ།","རིགས་རྒྱུད་འཕེལ་བར་བྱེད་པ།"],"The existence channel in the brain makes the senses perceive their objects.",48)
pq("སྲིད་པའི་རྩ་བོ་ཆེ་ནང་ སྙིང་ལ་སྲིད་པ་དེ་གིས་ ག་ཅི་བྱེད་ག།","དྲན་པ་དང་རྣམ་ཤེས་གསལ་བར་བྱེད་པ།",["དབང་པོ་ཡུལ་ལ་འཆར་བ།","ལུས་ཀྱི་ཕུང་པོ་ཆགས་པར་བྱེད་པ།","རིགས་རྒྱུད་འཕེལ་བར་བྱེད་པ།"],"The existence channel in the heart keeps memory and consciousness clear.",48)
pq("སྲིད་པའི་རྩ་བོ་ཆེ་ནང་ ལྟེ་བ་ལ་སྲིད་པ་དེ་གིས་ ག་ཅི་བྱེད་ག།","ལུས་ཀྱི་ཕུང་པོ་ཆགས་པར་བྱེད་པ།",["དབང་པོ་ཡུལ་ལ་འཆར་བ།","དྲན་པ་གསལ་བར་བྱེད་པ།","རིགས་རྒྱུད་འཕེལ་བར་བྱེད་པ།"],"The existence channel at the navel builds the body aggregates.",48)
pq("འབྲེལ་བའི་རྩ་ནི་ གཙོ་བོ་ རིགས་ག་ཚད་ཡོད་ག།","གཉིས། (དཀར་པོ་དང་ནག་པོ།)",["གསུམ།","བཞི།","ལྔ།"],"There are two main connecting channels, white and black.",49)
pq("སྲོག་རྩ་ནག་པོ་ལས་གྱེས་པའི་ཤ་ཁྲག་འཕེལ་བྱེད་ཀྱི་རྩ་ཆེན་ག་ཚད་ཨིན་ན།","ཉི་ཤུ་རྩ་བཞི།",["བཅུ་དྲུག","བརྒྱད།","བདུན་ཅུ་རྩ་བདུན།"],"The life channel gives 24 great channels that nourish flesh and blood.",49)
pq("སྨན་པས་གཏར་བར་རུང་བའི་རྩ་ག་ཚད་ཡོད་པར་བཤད་ག།","བདུན་ཅུ་རྩ་བདུན།",["བཅུ་དྲུག","བརྒྱ་དང་བཅུ་གཉིས།","བརྒྱ་དང་བརྒྱད་ཅུ་དགུ།"],"There are 77 channels suitable for venesection (gtar).",49)
pq("གཏར་བར་མི་རུང་བའི་ གཉན་པའི་རྩ་གནད་ག་ཚད་ཨིན་ན།","བརྒྱ་དང་བཅུ་གཉིས།",["བདུན་ཅུ་རྩ་བདུན།","བརྒྱ་དང་བརྒྱད་ཅུ་དགུ།","ཉི་ཤུ་རྩ་བཞི།"],"There are 112 dangerous vital channels that must not be pierced.",49)
pq("རྩ་དཀར་ཐམས་ཅད་བསྐྱེད་པའི་གཞི་ལ་ རྩ་ཡི་རྒྱ་མཚོ་ཆེན་པོར་བཤད་པ་ག་འདི་ཨིན་ན།","ཀླད་པ།",["སྙིང་།","མཆིན་པ།","ལྟེ་བ།"],"The brain is called the great ocean of channels, the source of all white channels.",55)
pq("བྱ་བ་བྱེད་པའི་ཆུ་རྩ་ (དཀར་རྩ་) གི་གྲངས་ག་ཚད་ཨིན་ན།","བཅུ་དགུ།",["བཅུ་དྲུག","ཉི་ཤུ་རྩ་བཞི།","བཅུ་གསུམ།"],"There are nineteen working white channels.",55)
pq("སྲོག་གི་རླུང་དང་དབུགས་ནི་ ཉིན་ཞག་གཅིག་ལ་ ཕལ་ཆེར་ག་ཚད་རྒྱུ་ག།","ཉིས་ཁྲི་ཆིག་སྟོང་དྲུག་བརྒྱ།",["ཉིས་ཁྲི།","བཅུ་གཉིས་སྟོང་།","སུམ་ཁྲི་དྲུག་སྟོང་།"],"About 21,600 breaths pass in one day and night.",59)
pq("གཉན་པའི་གནད་ཀྱི་རིགས་ག་ཚད་ཡོད་ག།","བདུན།",["གསུམ།","ལྔ།","དགུ།"],"The seven kinds: flesh, fat, bone, vessel, sinew, organ and channel vital points.",60)
pq("ཤའི་གནད་ག་ཚད་ཡོད་པར་བཤད་ག།","བཞི་བཅུ་རྩ་ལྔ།",["བརྒྱད།","སུམ་ཅུ་རྩ་གཉིས།","བཅུ་གསུམ།"],"There are 45 flesh vital points.",60)
pq("གཉན་པའི་གནད་ཀྱི་ནང་ ཤ་གནད་ལུ་རྨ་སྐྱེས་ན་ གཙོ་བོར་ག་ཅི་འབྱུང་ག།","སྐྲངས་པ།",["ཡན་ལག་འཇའ་བ།","སྲོག་འདོར་བ།","ཟུག་ཆེ་བ།"],"Injury to a flesh vital point mainly causes swelling.",60)
pq("རུས་པའི་གནད་ལུ་རྨ་སྐྱེས་ན་ གཙོ་བོར་ག་ཅི་འབྱུང་ག།","ཟུག་ཆེ་བ།",["སྐྲངས་པ།","ཡན་ལག་འཇའ་བ།","སྲོག་འདོར་བ།"],"Injury to a bone vital point mainly causes severe pain.",60)
pq("ཆུ་བ་དང་རྒྱུས་པའི་གནད་ལུ་རྨ་སྐྱེས་ན་ གཙོ་བོར་ག་ཅི་འབྱུང་ག།","ཡན་ལག་འཇའ་བ།",["སྐྲངས་པ།","ཟུག་ཆེ་བ།","ཟླ་མཚན་འཛག་པ།"],"Injury to the vessel or sinew points causes the limbs to become paralysed or stiff.",60)
pq("རྩ་དང་ཚིལ་དང་དོན་སྣོད་ཀྱི་གནད་ལུ་རྨ་སྐྱེས་ན་ གཙོ་བོར་ག་ཅི་འབྱུང་ག།","སྲོག་འདོར་བ།",["སྐྲངས་པ།","ཟུག་ཆེ་བ།","ཡན་ལག་འཇའ་བ།"],"Injury to channel, fat and organ points usually ends in death.",60)
pq("གཉན་པའི་གནད་རིགས་བདུན་ནང་ ཤིན་ཏུ་གཉན་པ་འདི་ག་འདི་ཨིན་ན།","རྩ་དང་ཚིལ་དང་དོན་སྣོད།",["ཆུ་བ་དང་རྒྱུས་པ།","ཤ་དང་རུས་པ།","ཤ་དང་ཚིལ།"],"Channel, fat and organ points are the most dangerous; vessels and sinews are middling; flesh and bone are least.",60)

# ---- written questions
W = []
def w(stem, model):
    W.append((stem, model))
w("མངལ་དུ་སེམས་ཅན་ཆགས་པའི་རྒྱུ་དང་རྐྱེན་ཚུ་ མདོར་བསྡུས་བྲིས།","ཕ་མའི་ཁུ་བ་དང་ཟླ་མཚན་ལ་རླུང་མཁྲིས་བད་ཀན་གྱི་སྐྱོན་མེད་པ། ལས་དང་ཉོན་མོངས་ཀྱིས་བསྐུལ་བའི་བར་དོའི་རྣམ་པར་ཤེས་པ། འབྱུང་བ་ལྔ་ཚང་ཞིང་ཚོགས་པ། དཔེ་ནི་གཙུབ་ཤིང་དང་གཏན་པ་ལ་སོགས་པ་ཚོགས་པས་མེ་འབྱུང་བ་ལྟར། ལས་མ་འཛོམ་ན་རྣམ་ཤེས་མི་འཇུག (Tsawa_do_and_druba_lue PDF p.9-12)")
w("འབྱུང་བ་ལྔ་མ་ཚང་ན་ ལུས་ཆགས་པར་ག་འདྲ་གེགས་འབྱུང་ག་ ཁམས་རེ་རེ་ལུ་བྲིས།","ས་མེད་ན་ལུས་མི་འགྲུབ། ཆུ་མེད་ན་ཕྱེ་ཐལ་ལྟར་སྡུད་མི་ནུས། མེ་མེད་ན་མི་སྨིན་པར་རུལ་ཞིང་མྱགས། རླུང་མེད་ན་འཕེལ་བར་མི་འགྱུར། ནམ་མཁའ་མེད་ན་འཕེལ་བའི་གོ་སྐབས་མི་ཕྱེད། (PDF p.12-14)")
w("ཁུ་ཁྲག་ལ་སྐྱོན་ཡོད་པའི་རྟགས་དང་ གསོ་ཐུབ་མི་ཐུབ་ཀྱི་ཁྱད་པར་བྲིས།","རླུང་གིས་རྩུབ་ནག་རོ་བསྐ། མཁྲིས་པས་རོ་སྐྱུར་མདོག་སེར་དྲི་ངན། བད་ཀན་གྱིས་སྐྱ་འབྱར་རོ་མངར་བསིལ། ཁྲག་རུལ། བད་རླུང་དུམ་བུར་ཆད། ཁྲག་མཁྲིས་རྣག་འདྲ། བད་མཁྲིས་མདུད་པ་ཅན། རླུང་མཁྲིས་སྐམ་ཟད། ཐམས་ཅད་འདུས་པའི་བཤང་གཅི་འདྲ་བ་གསོ་མི་རུང་། (PDF p.10-11)")
w("བུ་ཕོ་དང་བུ་མོ་དང་མ་ནིང་འགྱུར་ཚུལ་དང་ མངལ་ནང་བཞུགས་པའི་རྟགས་བྲིས།","ཁུ་བ་མང་ན་བུ་ཕོ། ཟླ་མཚན་མང་ན་བུ་མོ། ཆ་མཉམ་ན་མ་ནིང་། རླུང་གིས་དུམ་བུར་གྱེས་ན་མཚེ་མ། བུ་ཕོ་ལ་དཀུ་གཡས་མཐོ་ནུ་ཞོ་གཡས་སྔ། བུ་མོ་ལ་སྐྱེས་པ་ཕྲད་འདོད་གླུ་གར་རྒྱན་ལ་དགའ། དབུས་མཐོ་ན་མ་ནིང་། དབུས་དམའ་མཐའ་མཐོ་ན་མཚེ་མ། (PDF p.17-18, 36-37)")
w("མངལ་ནང་གི་ལུས་འཕེལ་ཚུལ་ ཟླ་བ་དང་པོ་ནས་གསུམ་པའི་བར་བྲིས།","བདུན་ཕྲག་དང་པོར་འོ་མར་རུ་མ་བླུགས་པ་ལྟར། གཉིས་པར་ནུར་ནུར་པོ། གསུམ་པར་ཞོ་ཆགས་པ་ལྟར། བཞི་པར་གོར་གོར་མེར་མེར་ནར་ནར་པོ། ལྔ་པར་ལྟེ་བ། དྲུག་པར་སྲོག་རྩ། བདུན་པར་མིག། བརྒྱད་པར་མགོ། དགུ་པར་ཁོག་པ་སྟོད་སྨད། དེ་ནི་ཉའི་གནས་སྐབས། (PDF p.25-32)")
w("ལུས་ཀྱི་ཡན་ལག་ལྔ་ལུ་ ཁང་པའི་དཔེ་བཀོད་པ་ཚུ་ ལྔ་བྲིས།","དཔྱི་རུས་རྩིག་པའི་འགྲམ་གཞི། སྒལ་ཚིགས་གསེར་གྱི་དོང་ཙེ། སྲོག་རྩ་མཆོང་གི་ཀ་བ། ཚངས་པའི་བུ་ག་དུད་ཁུང་། དབང་པོ་སྒོ་ལྔ་སྐར་ཁུང་། རྣ་བ་ཁྱུང་མགོ། ལག་པ་དར་དཔྱངས། རྐང་པ་སྒོའི་རྟ་བབས། (PDF p.38-39)")
w("རླུང་མཁྲིས་བད་ཀན་དང་ ཁྲག་དང་ཕྱི་སའི་ལྡང་ཚད་ཚུ་ བྲིས།","རླུང་རང་གི་ལྒང་ཕུག་གང། བད་ཀན་སྙིམ་པ་གསུམ། ཁྲག་དང་ཕྱི་ས་སྙིམ་པ་བདུན་རེ། གཅིན་དང་ཆུ་སེར་སྙིམ་པ་བཞི་རེ། ཞག་དང་ཚིལ་སྙིམ་པ་དོ་རེ། ཁུ་བ་དང་མདངས་ཁྱོར་བ་རེ། ཀླད་པ་སྙིམ་པ་གང་། (PDF p.41-42)")
w("གཉན་པའི་གནད་རིགས་བདུན་གྱི་མིང་དང་ རེ་རེ་ལུ་རྨ་སྐྱེས་ན་འབྱུང་བའི་གནོད་པ་བྲིས།","ཤ་ ཚིལ་ རུས་པ་ ཆུ་བ་ རྒྱུས་པ་ དོན་སྣོད་ རྩ་གནད་དང་བདུན། ཤ་གནད་སྐྲངས། རུས་གནད་ཟུག་ཆེ། ཆུ་བ་རྒྱུས་པ་ཡན་ལག་འཇའ། རྩ་ཚིལ་དོན་སྣོད་སྲོག་འདོར། (PDF p.60)")
Q = []
rng = random.Random(20261204)
for i, (stem, right, wrong, exp) in enumerate(D):
    opts = [right] + list(wrong)
    rng.shuffle(opts)
    Q.append(dict(key=f"TM4_{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(right),
                  exp=exp + " (Claude's answer: a Drungtsho must check it.)", issues=ISS))
for i, (stem, model) in enumerate(W):
    Q.append(dict(key=f"TD4_{i + 1}", new=True, type="descriptive", marks=3, topic=TOPIC, stem=stem + " (སྐུགས་ ༣)",
                  key_points=[("Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude's outline is only a guide)", 3)],
                  model="Outline (Claude, to be confirmed by a Drungtsho): " + model, issues=ISS))

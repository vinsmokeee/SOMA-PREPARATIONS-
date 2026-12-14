"""ME Technical Paper II (General Subject Knowledge), TRADITIONAL MEDICINE (Sowa Rigpa): NEW questions, batch 7.
Written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder's reference, in Dzongkha/Choeke), PDF pages 46-87:
medicinal plants and their effects, animal-derived medicines, the eight medicine groups, taste/potency combinations.
EVERY question and answer must be checked by a Drungtsho before publishing.
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
BATCH = "ME Paper II (Technical, Traditional Medicine): new questions, batch 7"
GROUP_TAG = "tmnew7"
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
ISS = ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Jorwa_mengi_ned (founder's reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Jorwa_mengi_ned (ftm.edu.bt)"]
D = []
def q(stem, right, wrong, exp):
    D.append((stem, right, wrong, exp))

def qq(stem, right, wrong, exp, p):
    q(stem, right, wrong, exp + " Source: Jorwa_mengi_ned PDF p.%s" % p)

# ---- taste combinations (rasa) and potency combinations
qq("རོ་གཉིས་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།","༡༥",["༡༠","༢༠","༦"],"Two-taste combinations total 15 (sweet 5, sour 4, salty 3, bitter 2, hot 1).",85)
qq("རོ་གསུམ་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།","༢༠",["༡༥","༡༠","༦"],"Three-taste combinations total 20 (sweet 10, sour 6, salty 3, bitter 1).",86)
qq("རོ་བཞི་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།","༡༥",["༢༠","༡༠","༡"],"Four-taste combinations total 15 (sweet 10, sour 4, salty 1).",86)
qq("རོ་ལྔ་སྦྱར་བའི་སྦྱོར་བ་ཁྱོན་བསྡོམས་ག་ཚད་ཨིན་ན།","༦",["༡༥","༡༠","༢༠"],"Five-taste combinations total 6 (sweet 5, sour 1).",86)
qq("རོ་དྲུག་ཆ་ཚང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཨིན་ན།","༡",["༦","༡༥","༢༠"],"There is only one six-taste combination.",87)
qq("རོ་སྡེབས་སྦྱོར་བ་ཁྱོན་བསྡོམས་ (རྐྱང་པ་མ་གཏོགས་པ་) ག་ཚད་ཨིན་ན།","༥༧",["༦༣","༧༤","༢༠"],"The combined tastes total 57 (15+20+15+6+1); with the 6 single tastes they make 63.",87)
qq("རོ་རྐྱང་པ་དྲུག་དང་ རོ་སྡེབས་སྦྱོར་བ་བསྡོམས་པའི་རོ་སྦྱོར་ག་ཚད་ཨིན་ན།","༦༣",["༥༧","༧༤","༡༥"],"57 combinations plus 6 single tastes give 63.",87)
qq("འཕེལ་ཟད་ཀྱི་གཉེན་པོར་སྦྱོར་དགོ་མི་གྲངས་ག་ཚད་ཨིན་ན།","༧༤",["༦༣","༥༧","༡༠༠"],"The 63 taste combinations are used against 74 types of increase and decrease.",87)
qq("རོ་གཉིས་སྦྱོར་ནང་ མངར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག","༥",["༤","༣","༦"],"Sweet joins sour, salty, bitter, hot and astringent in two-taste combinations: 5.",85)
qq("རོ་གཉིས་སྦྱོར་ནང་ སྐྱུར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག","༤",["༥","༣","༢"],"Sour combines with salty, bitter, hot and astringent: 4.",85)
qq("རོ་གཉིས་སྦྱོར་ནང་ ལན་ཚྭ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག","༣",["༤","༥","༢"],"Salty combines with bitter, hot and astringent: 3.",85)
qq("རོ་གསུམ་སྦྱོར་ནང་ མངར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག","༡༠",["༦","༣","༡༥"],"Three-taste combinations beginning with sweet number 10.",86)
qq("རོ་གསུམ་སྦྱོར་ནང་ སྐྱུར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག","༦",["༡༠","༣","༡"],"Three-taste combinations beginning with sour number 6.",86)
qq("རོ་བཞི་སྦྱོར་ནང་ མངར་བ་དང་སྦྱར་བའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག","༡༠",["༤","༡","༦"],"Four-taste combinations beginning with sweet number 10 (sour 4, salty 1).",86)
qq("ནུས་པར་སྦྱོར་བའི་ཐབས་གཉིས་ཀྱི་མིང་ག་འདི་ཨིན་ན།","ཞི་བྱེད་དང་སྦྱོང་བྱེད།",["ཚ་བ་དང་གྲང་བ།","རོ་དང་རྗེས་རོ།","མངར་བ་དང་ཁ་བ།"],"Potency combinations are of two kinds: pacifying and purging.",87)
qq("ཞི་བྱེད་སྨན་སྦྱོར་ལྔ་ལུ་ སྨན་ཆང་དང་འབྲི་ཏ་གཉིས་བསྣན་པ་ཅིན་ ག་ཚད་འགྱུར་ག","༧",["༦","༨","༩"],"Five pacifying forms plus medicinal wine and 'bri-ta (khanda) make seven.",87)
qq("ཞི་བྱེད་སྨན་སྦྱོར་ལྔའི་ནང་ མི་ཚུདཔ་ག་འདི་ཨིན་ན།","ནི་རུ་ཧ།",["ཐང་།","ཕྱེ་མ།","རིལ་བུ།"],"The five pacifying forms: decoction, powder, pill, paste (lde-gu) and medicinal butter. Enema (ni-ru-ha) belongs to purging.",87)
qq("སྦྱོང་བྱེད་ཀྱིས་ ཉེས་པ་གསུམ་ག་སེལ་ཞིནམ་ཁྱད་པར་དུ་ག་དེ་རྩ་བ་ནས་འབྱིན་ག","འདུས་པའི་མགོ་ནད།",["གློ་ནད།","མཆིན་ནད།","མིག་ནད།"],"Purging clears all three humours and especially draws out combined-humour head disease from the root.",87)
qq("སྨན་གྱི་སྡེ་ཚན་དང་སྦྱར་ཐབས་བསྟན་པའི་ལེའུ་འདི་ ལེའུ་ག་ཚད་པ་ཨིན་ན།","༢༡ པ།",["༢༠ པ།","༢༢ པ།","༡༩ པ།"],"The chapter on medicine groups and methods of combining is chapter 21.",81)
qq("ཚ་ཚད་སེལ་བའི་སྨན་སྡེ་ཚན་ཚུ་ག་ཚད་ཡོད་ག","༨",["༦","༥","༡༠"],"Eight groups: general heat, mkhris, blood, epidemic, poison, lung, rlung and bad-kan heat.",81)
qq("ཚ་གྲང་གཉིས་ཀ་སེལ་བའི་སྨན་སྡེ་ཚན་ཚུ་ག་ཚད་ཡོད་ག","༦",["༣","༤","༨"],"Six groups: ascites, worms, diarrhoea-stopping, diuretic, emetic and purgative.",84)
qq("ཚ་བ་ཐུན་མོང་དུ་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཙནྡན་དཀར་པོ།",["ཨ་ག་རུ།","པི་པི་ལིང༌།","ཨ་ཀྲོང༌།"],"White sandalwood is in the general heat group; aguru is in the rlung group, pippali in the bad-kan cold group, a-krong in the lung group.",81)
qq("ཁྲག་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཧོང་ལེན།",["ཨ་ཀྲོང༌།","སྒོག་སྐྱ།","ཐང་ཕྲོམ།"],"Hong-len is in the blood-heat group.",82)
qq("མཁྲིས་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","གཡའ་ཀྱི་མ།",["སྒོག་སྐྱ།","ཐང་ཕྲོམ།","ལྕེ་ཚ།"],"G.ya'-kyi-ma is in the mkhris-heat group.",82)
qq("རིམས་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","པར་པ་ཏ།",["ཀ་ཀོ་ལ།","ཨ་ག་རུ།","ཐང་ཕྲོམ།"],"Par-pa-ta is in the epidemic-heat group.",82)
qq("དུག་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","སྟག་ཤ།",["ཨ་ག་རུ།","ཀ་ཀོ་ལ།","དབྱི་མོང༌།"],"Stag-sha is in the poison group.",82)
qq("གློ་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཨ་ཀྲོང༌།",["ཀ་པེད།","སྲུབ་ཀ།","ལྕེ་ཚ།"],"A-krong is in the lung-disease group.",83)
qq("རླུང་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཨ་ག་རུ།",["ཙནྡན་དཀར་པོ།","ཀ་པེད།","ད་ཏྲིག"],"Aguru is in the rlung-heat group.",83)
qq("བད་ཀན་ཚད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","བསེ་ཡབ།",["ཧོང་ལེན།","གི་ཝཾ།","ཨ་ཀྲོང༌།"],"Bse-yab is in the bad-kan-heat group.",83)
qq("བད་རླུང་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཁ་རུ་ཚྭ།",["ཙནྡན་དཀར་པོ།","ཀ་པེད།","ཨ་ཀྲོང༌།"],"Kha-ru-tsha is in the bad-rlung (cold) group.",83)
qq("བད་ཀན་གྲང་བ་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཟི་ར་ནག་པོ།",["ཙནྡན་དཀར་པོ།","ཧོང་ལེན།","ཨ་ཀྲོང༌།"],"Black cumin is in the bad-kan cold group.",83)
qq("རླུང་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཛཱ་ཏི།",["ཙནྡན་དཀར་པོ།","ཀ་པེད།","ཧོང་ལེན།"],"Dza-ti (nutmeg) is in the rlung-disease group.",84)
qq("ཆུ་སེར་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཐལ་ཀ།",["ཀ་པེད།","ཤིང་ཀུན།","ཁྲོན་བུ།"],"Thal-ka is in the ascites (chu-ser) group.",84)
qq("སྲིན་ནད་སེལ་བའི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཐང་ཕྲོམ།",["ཀ་པེད།","ཙནྡན་དཀར་པོ།","མཛོ་མོ།"],"Thang-phrom is in the worm group.",84)
qq("འཁྲུ་གཅོད་ཀྱི་སྨན་སྡེ་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ད་ཏྲིག",["ཐང་ཕྲོམ།","ཨ་ག་རུ།","གི་ཝཾ།"],"Da-trig is in the diarrhoea-stopping group.",84)
qq("ཆུ་སྨན་ (ཆུ་སྐྱེད་) ཀྱི་སྡེ་ཚན་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཉི་དགའ།",["ཀ་པེད།","ཐང་ཕྲོམ།","ཐར་ནུ།"],"Nyi-dga' (lcam-pa leaves) is in the diuretic group.",84)
qq("སྐྱུགས་སྨན་གྱི་སྡེ་ཚན་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","རི་ཤོ།",["ཐང་ཕྲོམ།","ད་ཏྲིག","ཙན་དན།"],"Ri-sho is in the emetic group.",84)
qq("འཁྲུ་སྨན་ (བཤལ་སྨན་) གྱི་སྡེ་ཚན་ནང་ཚུདཔ་ག་འདི་ཨིན་ན།","ཐར་ནུ།",["རི་ཤོ།","ད་ཏྲིག","ཐང་ཕྲོམ།"],"Thar-nu is in the purgative group.",85)
qq("སྨན་རྟ་གསུམ་ནང་ བུ་རམ་གྱིས་ག་དེ་སེལ་ག","གྲང་བ་དང་རླུང་ནད།",["ཁྲག་དང་མཁྲིས་པའི་ཚ་བ།","ཆུ་སེར་དང་བད་ཀན།","སྲིན་ནད།"],"Molasses (bu-ram) is the medicine-carrier for cold and rlung diseases.",80)
qq("སྨན་རྟ་གསུམ་ནང་ ཀ་ར་གྱིས་ག་དེ་སེལ་ག","ཁྲག་དང་མཁྲིས་པ་ལས་གྱུར་པའི་ཚ་བ།",["གྲང་བ་དང་རླུང་ནད།","ཆུ་སེར་དང་བད་ཀན།","སྲིན་ནད།"],"Sugar (ka-ra) carries medicine for blood and mkhris heat.",80)
qq("སྨན་རྟ་གསུམ་ནང་ སྦྲང་རྩིས་ག་དེ་སེལ་ག","ཆུ་སེར་དང་བད་ཀན།",["ཁྲག་དང་མཁྲིས་པ།","གྲང་བ་དང་རླུང་ནད།","སྲིན་ནད།"],"Honey (sbrang-rtsi) carries medicine for chu-ser and bad-kan.",80)
qq("སྨན་རྟ་ཟེར་མི་འདི་ག་ཚད་ཡོད་ག","༣",["༢","༤","༦"],"Three medicine-carriers: molasses, sugar and honey.",80)
# ---- plants
qq("ཤིང་གཞན་ལ་འཁྲིལ་ནས་སྐྱེ་ཞིནམ་ མཆིན་པའི་ནད་སེལ་མི་སྨན་འདི་ག་འདི་ཨིན་ན།","དོང་ག",["ཀ་པེད།","ད་ཏྲིག","སྨག"],"Dong-ga grows twining on other trees and clears liver diseases.",46)
qq("ཀ་པེད་ཀྱི་འབྲས་བུ་ གང་དང་འདྲ་ག","བྱིས་པའི་ཐོད་པ།",["ར་མགོ།","ལུག་ཤིག་གི་སྒོ་ང༌།","སྲན་ཆུང༌།"],"The ka-ped fruit resembles a child's skull.",46)
qq("ཀ་པེད་ཀྱིས་གཙོ་བོར་སེལ་མི་ནད་འདི་ག་འདི་ཨིན་ན།","རྨ་དང་གློ་ནད།",["མིག་ནད་དང་རྣ་ནད།","མཁལ་ནད་དང་ཆུ་འགགས།","མགོ་ཆག་དང་རུས་ཆག"],"Ka-ped heals wounds and lung disease.",46)
qq("ད་ཏྲིག་གི་འབྲས་བུ་ གང་དང་འདྲ་ག","ལུག་ཤིག་གི་སྒོ་ང༌།",["བྱིས་པའི་ཐོད་པ།","ར་མགོ།","ཏིལ།"],"The da-trig fruit is like a sheep-louse egg.",46)
qq("ད་ཏྲིག་གིས་ག་དེ་གཅོད་ག","འཁྲུ་བ།",["ཆུ་འགགས།","མིག་ནད།","ཆུ་སེར།"],"Da-trig stops diarrhoea.",46)
qq("ཧོང་ལེན་གྱིས་གཙོ་བོར་སེལ་མི་ནད་ཀྱི་རིགས་ག་འདི་ཨིན་ན།","ཁྲག་གི་ནད།",["མིག་ནད།","སྐྱུག་པ།","རྣ་བའི་ནད།"],"Hong-len dries blood and clears blood-heat disorders.",47)
qq("སྲོ་ལོ་དང་སུག་འདྲས་ཀྱིས་ག་ཚད་སེལ་ག","གློའི་ཚད་པ།",["མཆིན་ཚད།","མཁལ་ཚད།","སྙིང་ཚད།"],"Sro-lo and sug-'dra clear lung heat.",47)
qq("ཕང་མའི་འབྲས་བུས་ག་ཚད་སེལ་ག","སྙིང་ཚད།",["གློ་ཚད།","མཁལ་ཚད།","མཆིན་ཚད།"],"The phang-ma fruit clears heart heat.",66)
qq("བྲེ་གས་ག་ཚད་སེལ་ག","གློ་དང་མཁལ་མའི་ཚ་བ།",["མིག་གི་ནད།","སྙིང་གི་ཚད།","མཆིན་པའི་ཚད།"],"Bre-ga clears heat of the lungs and kidneys.",48)
qq("ཨ་ཀྲོང་གིས་ག་ཚད་སེལ་ག","གློའི་ཚད་པ།",["མཆིན་ཚད།","སྙིང་ཚད།","མཁལ་ཚད།"],"A-krong clears lung heat.",47)
qq("གཡའ་ཀྱི་མས་ག་དེ་ཞི་བ་དང་སྦྱོང་བར་བྱེད་ག","མཁྲིས་པ།",["བད་ཀན།","རླུང་།","རྣག་ཁྲག།"],"G.ya'-kyi-ma pacifies and purges mkhris.",47)
qq("བྱི་ཚེར་གྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","རིམས་དུག་དང་མཁལ་མའི་ཚ་བ།",["སྙིང་ཚད་དང་གློ་ཚད།","མིག་ནད་དང་རྣ་ནད།","ཁྲག་ཤོར་དང་རུས་ཆག"],"Byi-tser clears epidemic poison and kidney heat.",48)
qq("བྱ་པོ་ཙི་ཙིས་ག་དེ་གཅོད་ག","བུད་མེད་ཀྱི་ཟླ་མཚན་འཛག་པ།",["སྐྱུག་པ།","འཁྲུ་བ།","རྣ་བའི་ནད།"],"Bya-po-tsi-tsi stops excess menstrual bleeding.",47)
qq("རྒྱལ་པོ་རེ་རལ་ཟེར་མི་འདི་ཐ་སྙད་གཞན་ག་འདི་ཨིན་ན།","ལྡུམ་བུ་རེ་རལ།",["བྲག་སྤོས།","བྲག་སྐྱ་ཧ་བོ།","སྤང་སྤོས།"],"Rgyal-po re-ral is ldum-bu re-ral.",65)
qq("བཙུན་མོ་རེ་རལ་ཟེར་མི་སྨན་འདི་ག་འདི་ཨིན་ན།","བྲག་སྤོས།",["བྲག་སྐྱ་ཧ་བོ།","ལྡུམ་བུ་རེ་རལ།","སྤང་སྤོས།"],"Btsun-mo re-ral is brag-spos.",65)
qq("བློན་པོ་རེ་རལ་ཟེར་མི་སྨན་འདི་ག་འདི་ཨིན་ན།","བྲག་སྐྱ་ཧ་བོ།",["བྲག་སྤོས།","ལྡུམ་བུ་རེ་རལ།","སྤང་སྤོས།"],"Blon-po re-ral is brag-skya ha-bo.",65)
qq("རྩ་བ་ལྔ་ཟེར་མི་ནང་ མི་ཚུདཔ་ག་འདི་ཨིན་ན།","ཧོང་ལེན།",["ལྕ་བ།","ར་མཉེ།","ཉེ་ཤིང༌།"],"The five roots: lcha-ba, nye-shing, ra-mnye, a-sho-gandha and the gze-ma fruit.",74)
qq("ལྕ་བ། ཉེ་ཤིང༌། ར་མཉེ། ཨ་ཤོ་གནྡྷ་བཞི་ལུ་ ག་འདི་བསྣན་པ་ཅིན་ རྩ་བ་ལྔ་སྦེ་ཟེར་ག","གཟེ་མའི་འབྲས་བུ།",["དབྱི་མོང༌།","ཐང་ཕྲོམ།","ལྕེ་ཚ།"],"Adding the gze-ma fruit to the four roots makes the five roots.",74)
qq("གཟེ་མས་གཙོ་བོར་ག་དེ་སེལ་ག","གཅིན་སྲི་བ།",["མིག་ནད།","སྐྱུག་པ།","སྙིང་ཚད།"],"Gze-ma relieves retention of urine, kidney and rlung disorders.",74)
qq("ཨ་ཤོ་གནྡྷས་ལུས་ཀྱི་ག་ཚན་གྱི་གྲང་རླུང་སེལ་ག","སྨད་ཀྱི་",["སྟོད་ཀྱི་","མགོ་བོའི་","མིག་གི་"],"A-sho-gandha warms the lower body and clears cold rlung of the lower part.",74)
qq("ཚེར་སྔོན་གྱིས་རུས་པ་ཆག་པ་གསོ་ཞིནམ་ ག་དེ་འདེགས་ག","ལྷ་བ།",["ཁྲག","སྐྲ།","སྨིན་མ།"],"Tsher-sngon heals fractured bones and lifts the callus (lha-ba).",54)
qq("རུས་པ་ཆག་པ་གསོ་ཞིནམ་ལྷ་བ་འདེགས་མི་ཚེར་མ་ཅན་གྱི་སྨན་འདི་ག་འདི་ཨིན་ན།","ཚེར་སྔོན།",["ཨ་བྱག།","སྲོ་ལོ།","ཀ་པེད།"],"Tsher-sngon (thorny) heals bone fractures; a-byag is for head fractures.",54)
qq("ཨ་བྱག་གིས་མགོ་ཆག་གསོ་ཞིནམ་ ག་དེ་སྐེམ་ག","ཆུ་སེར།",["སྐྱུག་པ།","མིག་ནད།","སྐྲ།"],"A-byag heals head fractures and dries chu-ser.",54)
qq("ཡུ་མོ་མདེའུ་འབྱིན་གྱིས་ག་དེ་འབྱིན་ག","མདེའུ་དང་ཟུག་རྔུ།",["ཆུ་སེར་དང་རྣག།","སྲིན་ནད།","སྐྲ་དང་སེན་མོ།"],"Yu-mo mde'u-'byin draws out arrows/splinters and sharp pain, and a dead fetus.",51)
qq("སྤང་རྒྱན་དཀར་པོས་ག་དེ་སེལ་ག","གྲེ་བའི་དུག་ཚད།",["མིག་ནད།","སྙིང་ནད།","རྣ་ནད།"],"White spang-rgyan clears throat poison and epidemic heat.",53)
qq("འབམ་པོས་ག་དེ་འཇོམས་ག","སྐྲངས་པ་དང་ལྷོག་པ།",["མིག་ནད།","སྐྱུག་པ།","སྙིང་ནད།"],"'Bam-po subdues swelling and lhog-pa and breaks up internal abscesses.",63)
qq("ཆུ་མ་རྩི་ཡིས་ག་དེ་སྦྱོང་ག","ཆུ་སེར་དང་དམུ་ཆུ།",["སྙིང་ཚད།","མིག་ནད།","སྐྲ་བ།"],"Chu-ma-rtsi purges chu-ser and dmu-chu.",63)
qq("ཟངས་རྩི་བས་ཁྱད་པར་དུ་ག་དེ་སེལ་ག","མིག་སེར།",["རྣ་ནད།","ཁྲག་ཤོར།","སྐྱུག་པ།"],"Zangs-rtsi-ba clears mkhris disorders, especially yellow eyes.",67)
qq("ཨུག་ཆོས་ཀྱིས་ག་དེ་སེལ་ག","རྣ་བའི་ནད།",["མིག་ནད།","སྙིང་ནད།","མཁལ་ནད།"],"Ug-chos clears ear disease and cleans the ear.",68)
qq("ཞིམ་ཐིག་ལེས་སེལ་མི་ནད་འདི་ག་འདི་ཨིན་ན།","མིག་གི་ནད་དང་ལིང་ཐོག",["རྣ་ནད།","སྙིང་ནད།","མཁལ་ནད།"],"Zhim-thig-le clears eye disease and eye opacity (ling-thog).",59)
qq("ལུག་རུ་སྨུག་པོའི་ཁྱད་ཆོས་ག་འདི་ཨིན་ན།","སྐྲ་སྐྱེད་ཅིང་སྐྲ་དཀར་ནག་པོར་གཏོང་།",["སྐྲ་ཐལ་ཅིང་སྐྱུག་པ་སྐྱེད།","རྣ་བ་ཁ་འབྱེད།","མིག་སེར་སྐྱེད།"],"Purple lug-ru grows hair and turns white hair black, and collects poison.",55)
qq("ཐར་ནུ་བསྲེགས་པའི་ཐལ་བས་ག་དེ་གཅོད་ག","སྐྱུག་པ།",["འཁྲུ་བ།","ཆུ་འགགས།","མིག་ནད།"],"The ash of burnt thar-nu stops vomiting.",72)
qq("གྲ་མའི་རྩ་བས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","ཤ་ཚད་དང་རྩ་ཚད།",["མིག་ནད།","རྣ་ནད།","སྐྱུག་པ།"],"Gra-ma root clears flesh heat and vessel heat.",66)
qq("མཛོ་མོས་ག་དེ་འཇུ་ག","ཁྲག་འཁྱགས།",["ཤ་བ།","རྣག་ཆུ།","སྐྲ།"],"Mdzo-mo dissolves clotted blood and clears blood heat.",66)
qq("འདམ་བུ་ཀ་རས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","མཆིན་ཚད་དང་རུས་ཚད།",["མིག་ནད་དང་རྣ་ནད།","སྐྱུག་པ་དང་འཁྲུ་བ།","སྐྲ་དང་སེན་མོའི་ནད།"],"'Dam-bu-ka-ra clears liver heat, bone heat and lung disease from weapon wounds.",60)
qq("ཤུ་མོ་ཟ་ཡིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","གློའི་རྣག་དང་འཁྲུ་བ།",["མིག་ནད།","རྣ་ནད།","སྐྱུག་པ།"],"Shu-mo-za clears lung pus and diarrhoea.",61)
qq("གང་ག་ཆུང་གིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","དུག་དང་ཚད་པའི་འཁྲུ་བ།",["མིག་ནད་དང་རྣ་ནད།","སྐྲ་དང་སེན་མོའི་ནད།","ཁྲག་ཤོར།"],"Gang-ga-chung stops poison- and heat-caused diarrhoea.",51)
qq("བྱ་རྒོད་སྤོས་ཀྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","འབྱུང་པོའི་གདོན་དང་དུག་རིམས།",["མིག་ནད་དང་རྣ་ནད།","འཁྲུ་བ་དང་སྐྱུག་པ།","མཁལ་ནད་དང་ཆུ་འགགས།"],"Bya-rgod-spos clears spirit afflictions, poison and epidemics.",51)
qq("ལྕམ་པའི་འབྲས་བུས་ག་དེ་སེལ་ག","ཆུ་འགགས་དང་འཁྲུ་བ།",["མིག་ནད།","ཁྲག་ཤོར།","སྐྲ་ནད།"],"Lcam-pa fruit clears urine retention, thirst and diarrhoea.",65)
# ---- animal products
qq("སྲོག་ཆགས་ལས་བྱུང་བའི་སྨན་གྱི་སྡེ་ཚན་ཚུ་ག་ཚད་ཨིན་ན།","༡༣",["༡༠","༡༢","༡༥"],"Thirteen kinds: horn, bone, flesh, blood, gall, fat, brain, skin, nail, hair/feather, water, dung and whole body.",74)
qq("སྲོག་ཆགས་ལས་བྱུང་བའི་སྨན་བཅུ་གསུམ་ནང་ མི་ཚུདཔ་ག་འདི་ཨིན་ན།","ལོ་མ།",["རྭ།","ཚིལ།","སྤུ།"],"Leaves are plant medicine; horn, fat and hair are among the 13 animal products.",74)
qq("བསེ་རུའི་རྭས་ག་དེ་སྐེམ་ག","བྱང་ཁོག་གི་རྣག་ཁྲག་དང་ཆུ་སེར།",["མིག་གི་རྣག།","རྣ་བའི་རྣག།","ཁ་ནང་གི་ཆུ།"],"Rhinoceros horn dries pus-blood and chu-ser of the chest cavity.",74)
qq("རྒོད་གཡག་ (འབྲོང་) གི་རྭས་ག་དེ་བྱེད་ག","ལུས་ཀྱི་དྲོད་སྐྱེད་ཅིང་སྐྲན་ནད་བཤིག",["ལུས་བསིལ་ཞིནམ་སྐྲན་སྐྱེད།","མིག་ནད་སྐྱེད།","རྣ་བ་ཁ་འབྱེད།"],"Wild yak horn raises body heat and breaks tumours.",75)
qq("གཉན་གྱི་རྭས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","རིམས་ནད།",["མིག་ནད།","སྐྱུག་པ།","སྙིང་ནད།"],"Gnyan horn clears epidemic disease.",74)
qq("དུར་ཁྲོད་ནང་གི་མིའི་ཐོད་པའི་རུས་པས་ག་དེ་སྐེམ་ག","ཆུ་སེར།",["སྐྱུག་པ།","ཟུག་རྔུ།","མིག་ནད།"],"A human skull from a cremation ground dries chu-ser.",75)
qq("ལུག་གི་རུས་པས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","རླུང་ནད་ཐམས་ཅད།",["མིག་ནད།","སྲིན་ནད།","བད་ཀན་སྨུག་པོ།"],"Sheep bone clears all rlung diseases.",75)
qq("ཕག་པའི་རུས་པས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","བད་ཀན་སྨུག་པོ།",["རླུང་ནད།","ཆུ་འགགས།","སྐྱུག་པ།"],"Pig bone clears bad-kan smug-po.",75)
qq("སྟག་གི་རུས་པས་ག་དེ་འགུགས་ག","ལྷ་བ།",["སྐྲ།","ཁྲག","ཆུ་སེར།"],"Tiger bone draws the bone callus (lha-ba).",75)
qq("ཟེར་མོའི་རུས་པས་ག་དེ་གཅོད་ག","ཁྲག་ཤོར།",["སྐྱུག་པ།","འཁྲུ་བ།","ཆུ་འགགས།"],"Porcupine bone stops bleeding.",75)
qq("སྤྲེའུའི་རུས་པས་ག་དེ་འབྱིན་ག","བུ་མ་",["སྐྲ།","སྨིན་མ།","ཟུག་རྔུ།"],"Monkey bone helps expel the afterbirth/fetus.",75)
qq("བྱ་རྒོད་ཀྱི་ཤས་ག་དེ་འཇིག་ག","ལྦ་བ།",["སྐྲ།","རྣ་ནད།","ཆུ་སེར།"],"Vulture flesh increases heat and destroys goitre (lba-ba).",76)
qq("རྨ་བྱའི་ཤས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","མཁྲིས་པའི་ནད་དང་དུག་ནད།",["བད་ཀན་དང་ཆུ་སེར།","རླུང་དང་རྣ་ནད།","མིག་ནད་དང་སྐྲ་ནད།"],"Peacock flesh clears mkhris disease and poison.",76)
qq("སྦྲུལ་གྱི་ཚིལ་བུས་ག་དེ་ཕྱི་ལ་འབྱིན་ག","མདེའུ།",["ཆུ་སེར།","རྣག་ཁྲག།","སྐྲ།"],"Snake fat draws out arrows/splinters.",77)
qq("མིའི་ཚིལ་བུས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","རླུང་ནད་མཐའ་དག",["བད་ཀན་སྨུག་པོ།","འཁྲུ་བ།","མིག་ནད།"],"Human fat clears rlung diseases and ulcers.",77)
qq("འཕྱི་བའི་མཆིན་པས་ག་དེ་སྦྱོར་ག","རུས་པ་གས་པ་དང་ཆག་པ།",["ཆུ་འགགས།","མིག་ནད།","སྲིན་ནད།"],"Liver of 'phyi-ba joins cracked and broken bones.",76)
qq("ར་ཡི་མཆིན་པས་ཁྱད་པར་དུ་ག་ལ་ཕན་ག","མིག",["རྣ་བ།","ཁ་སྣ།","སྙིང་།"],"Goat liver is best for the eyes.",76)
qq("སྤྱང་ཀིའི་ལྕེས་ག་དེ་འཇོམས་ག","ལྕེ་སྐྲངས།",["མིག་སྐྲངས།","རྣ་སྐྲངས།","སྙིང་སྐྲངས།"],"Wolf tongue clears tongue swelling.",76)
qq("ཕག་པའི་ལྕེས་ག་དེ་འགོག་ག","རུས་མཛེར།",["ཆུ་འགགས།","འཁྲུ་བ།","སྐྱུག་པ།"],"Pig tongue stops bone sores (rus-mdzer).",76)
qq("ཁྱིའི་ལྕེས་ག་དེ་འདྲུབ་ག","རྨ།",["མིག་ནད།","རྣ་ནད།","སྙིང་ནད།"],"Dog tongue heals wounds.",76)
qq("བོང་བུའི་ལྕེས་ག་དེ་གཅོད་ག","འཁྲུ་བ།",["སྐྱུག་པ།","ཆུ་འགགས།","རྣག་ཁྲག"],"Donkey tongue stops diarrhoea.",76)
qq("བོང་བུའི་ཁྲག་གིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","གྲུམ་བུ་དང་ཚིགས་མིག་གི་ཆུ་སེར།",["མིག་ནད།","རྣ་ནད།","སྐྱུག་པ།"],"Donkey blood clears nodules (gru-bu) and joint fluid.",77)
qq("ར་ཡི་ཁྲག་གིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","རེག་དུག་དང་འབྲུམ་ནག",["མིག་ནད།","རྣ་ནད།","སྐྱུག་པ།"],"Goat blood clears contact poison, black boils and smug-po.",77)
qq("རའི་ཀླད་པས་ག་དེ་གསོ་ག","ཆུ་བ་དང་རྒྱུས་པ་ཆད་པ།",["མིག་ནད།","སྙིང་ནད།","ཁྲག་ཤོར།"],"Goat brain heals severed channels and sinews.",78)
qq("ལུག་གི་ཀླད་པས་ག་དེ་གསོ་ག","མགོ་འཁོར་བ།",["སྐྲངས་པ།","རྒྱུ་གཟེར།","ཆུ་སེར།"],"Sheep brain heals dizziness.",78)
qq("རི་བོང་གི་ཀླད་པས་ཁྱད་པར་དུ་ག་དེ་སེལ་ག","རྒྱུ་གཟེར།",["མིག་ནད།","ལྷོག་པ།","སྐྲངས་པ།"],"Rabbit brain especially clears rgyu-gzer.",78)
qq("མཁྲིས་པའི་རིགས་ཐམས་ཅད་ཀྱི་ནུས་པ་ག་འདི་ཨིན་ན།","རུལ་པ་གཅོད་ཅིང་མིག་ལ་ཕན།",["རུལ་པ་སྐྱེད་ཅིང་རྣ་བ་ལ་ཕན།","སྐྲ་སྐྱེད་ཅིང་སྐྲངས་པ་འཕེལ།","གྲང་བ་སྐྱེད་ཅིང་སྐྱུག་པ་སྐྱེད།"],"Gall of animals closes vessel mouths, stops rotting, heals flesh, clears poison and helps the eyes.",77)
qq("རྟའི་སྦངས་ཀྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","སྲིན་ནད།",["མིག་ནད།","སྙིང་ནད།","རྣ་ནད།"],"Horse dung clears worm disease, mkhris-rlung and vomiting.",79)
qq("རི་བོང་གི་བྲུན་གྱིས་ག་དེ་ཐུར་དུ་སྦྱོང་ག","དམུ་ཆུ།",["ཁྲག","རྣག་སྣ།","སྐྲ།"],"Rabbit dung purges dmu-chu downwards and helps wounds.",79)
qq("བ་ཆུ་ནང་ ཁྱད་པར་གྱི་མཆོག་ཁ་དོག་ག་འདི་ཨིན་ན།","དམར་ཟལ།",["དཀར་པོ།","ནག་པོ།","སེར་པོ།"],"The best cow urine is that of the red cow; any other cow's also works.",79)
qq("བ་ཆུས་སྦྱོང་མི་འདི་ག་འདི་ཨིན་ན།","ཆུ་སེར་དང་ཚད་རྙིང་།",["མིག་ནད།","རྣ་ནད།","སྐྲ་ནད།"],"Cow urine purges chu-ser and old heat.",79)
qq("བོང་བུ་ནག་པོ་ལོ་གཅིག་སོང་བའི་ལག་གཡས་པའི་རྨིག་པས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","ཆུ་འགགས་དང་རིམས་ནད།",["མིག་ནད།","སྙིང་ནད།","སྐྲ་ནད།"],"The right fore-hoof of a one-year-old black donkey clears urine retention and epidemic disease.",78)
qq("འུག་པའི་སྒྲོས་ག་དེ་སེལ་ག","དམུ་ཆུ།",["ཆུ་འགགས།","སྐྱུག་པ།","མིག་ནད།"],"Owl feather clears dmu-chu.",78)
qq("རྨ་བྱའི་མདོངས་ཀྱིས་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","དུག་དང་གློ་རྣག",["མིག་ནད།","སྐྲ་ནད།","སེན་མོའི་ནད།"],"Peacock tail eye clears poison, lung pus, ear disease and spirits.",78)

# ---- written questions (3 marks)
W = []
def w(stem, model):
    W.append((stem, model + " (Source: Jorwa_mengi_ned PDF pp.80-87 or as stated.)"))
w("རོ་གཉིས་སྦྱོར། རོ་གསུམ་སྦྱོར། རོ་བཞི་སྦྱོར། རོ་ལྔ་སྦྱོར་གྱི་གྲངས་དང་ སྦྱོར་བ་ཁྱོན་བསྡོམས་བྲིས།","རོ་གཉིས་སྦྱོར་བཅོ་ལྔ། རོ་གསུམ་སྦྱོར་ཉི་ཤུ། རོ་བཞི་སྦྱོར་བཅོ་ལྔ། རོ་ལྔ་སྦྱོར་དྲུག རོ་དྲུག་སྦྱོར་གཅིག་སྟེ་རོ་སྡེབས་ལྔ་བཅུ་རྩ་བདུན། རོ་རྐྱང་པ་དྲུག་དང་བསྡོམས་པ་ན་དྲུག་ཅུ་རྩ་གསུམ། འཕེལ་ཟད་བདུན་ཅུ་རྩ་བཞིའི་གཉེན་པོར་སྦྱོར།")
w("ཚ་ཚད་སེལ་བའི་སྨན་སྡེ་ཚན་བརྒྱད་ཀྱི་མིང་བྲིས།","ཚ་བ་ཐུན་མོང་། མཁྲིས་ཚད། ཁྲག་ཚད། རིམས་ཚད། དུག་ཚད། གློ་ཚད། རླུང་ཚད། བད་ཀན་ཚད་སེལ་བའི་སྨན་སྡེ་ཚན་བརྒྱད།")
w("ཚ་གྲང་གཉིས་ཀ་སེལ་བའི་སྨན་སྡེ་ཚན་དྲུག་གི་མིང་བྲིས།","ཆུ་སེར་སེལ་བ། སྲིན་ནད་སེལ་བ། འཁྲུ་གཅོད། ཆུ་སྨན། སྐྱུགས་སྨན། འཁྲུ་སྨན་བཅས་དྲུག")
w("ནུས་པར་སྦྱོར་བའི་ཐབས་གཉིས་དང་ ཞི་བྱེད་ཀྱི་སྨན་སྦྱོར་ལྔའི་མིང་བྲིས།","ཞི་བྱེད་དང་སྦྱོང་བྱེད་གཉིས། ཞི་བྱེད་ལྔ་ནི་ཐང་། ཕྱེ་མ། རིལ་བུ། ལྡེ་གུ། སྨན་མར་ཨིན། སྨན་ཆང་དང་འབྲི་ཏ་བསྣན་པས་བདུན། སྦྱོང་བྱེད་ནི་འཇམ་རྩི། བཤལ། སྐྱུགས། ནི་རུ་ཧ། སྣ་སྦྱོངས།")
w("རྩ་བ་ལྔ་ཟེར་མི་འདི་གིས་ག་འདི་ཚུདཔ་ཨིན་ན་བྲིས།","ལྕ་བ། ཉེ་ཤིང༌། ར་མཉེ། ཨ་ཤོ་གནྡྷ་བཞི་དང་ གཟེ་མའི་འབྲས་བུ་བསྣན་པས་རྩ་བ་ལྔ་ཨིན།")
w("རེ་རལ་གསུམ་གྱི་མིང་དང་ རེ་རེ་ལུ་ཟེར་མི་སྨན་བྲིས།","རྒྱལ་པོ་རེ་རལ་ནི་ལྡུམ་བུ་རེ་རལ། བཙུན་མོ་རེ་རལ་ནི་བྲག་སྤོས། བློན་པོ་རེ་རལ་ནི་བྲག་སྐྱ་ཧ་བོ་ཨིན།")
w("སྨན་རྟ་གསུམ་གྱི་མིང་དང་ རེ་རེས་སེལ་མི་ནད་བྲིས།","བུ་རམ་ནི་གྲང་བ་དང་རླུང་ནད་སེལ། ཀ་ར་ནི་ཁྲག་དང་མཁྲིས་པའི་ཚ་བ་སེལ། སྦྲང་རྩི་ནི་ཆུ་སེར་དང་བད་ཀན་སེལ་བའི་སྨན་རྟ་ཨིན།")
w("སྲོག་ཆགས་ལས་བྱུང་བའི་སྨན་བཅུ་གསུམ་གྱི་མིང་དང་ དཔེ་རེ་བྲིས།","རྭ། རུས་པ། ཤ། ཁྲག མཁྲིས་པ། ཚིལ། ཀླད་པ། པགས་པ། སེན་མོ། སྤུ། ཆུ། བྲུན། ལུས་བུབས་རིལ་བཅུ་གསུམ། དཔེར་ན་བསེ་རུའི་རྭས་བྱང་ཁོག་གི་རྣག་ཁྲག་སྐེམ། ལུག་གི་རུས་པས་རླུང་ནད་སེལ། བྱ་རྒོད་ཀྱི་ཤས་ལྦ་བ་འཇིག་པ་སོགས།")

Q = []
rng = random.Random(20261207)
for i, (stem, right, wrong, exp) in enumerate(D):
    opts = [right] + list(wrong)
    rng.shuffle(opts)
    Q.append(dict(key=f"TM7_{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(right),
                  exp=exp + " (Claude's answer: a Drungtsho must check it.)", issues=ISS))
for i, (stem, model) in enumerate(W):
    Q.append(dict(key=f"TD7_{i + 1}", new=True, type="descriptive", marks=3, topic=TOPIC, stem=stem + " (སྐུགས་ ༣)",
                  key_points=[("Answer marked by a Drungtsho against the textbook (Claude's outline is only a guide)", 3)],
                  model="Outline (Claude, to be confirmed by a Drungtsho): " + model, issues=ISS))

"""ME Technical Paper II (General Subject Knowledge), TRADITIONAL MEDICINE (Sowa Rigpa): NEW questions, batch 1.
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). Only core, textbook-level Sowa
Rigpa facts that Claude is confident of are used (Four Tantras structure, three humours and their qualities, five elements,
six tastes, seven body constituents, three excretions, five sub-types of each humour, three poisons, diagnosis, medicines).
Stems and options are in Dzongkha/Choeke like the real paper; explanations are in English for the Drungtsho.
EVERY answer must be checked by a Drungtsho before publishing. Web check (search summary only): Four Tantras = 156 chapters
(Root 6, Explanatory 31, Oral Instruction 92, Subsequent 27 by arithmetic), tree of 3 roots, 9 stems, 47 branches, 224 leaves.
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
BATCH = "ME Paper II (Technical, Traditional Medicine): new questions, batch 1"
GROUP_TAG = "tmnew1"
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
ISS = ["Traditional Medicine: written by Claude from standard Sowa Rigpa textbook knowledge in Dzongkha/Choeke - a Drungtsho MUST check the question and answer before publishing.",
       "Source (search summary only): Tibetan Buddhist Encyclopedia, Gyushi/Rgyud bzhi pages https://www.tibetanbuddhistencyclopedia.com/en/wiki/Gyushi"]
D = []
def q(stem, right, wrong, exp):
    D.append((stem, right, wrong, exp))

# ---- Four Tantras
q("རྒྱུད་བཞི་ནང་ རྩ་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།","༦",["༣༡","༩༢","༢༧"],"The Root Tantra has 6 chapters.")
q("རྒྱུད་བཞི་ནང་ བཤད་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།","༣༡",["༦","༩༢","༢༧"],"The Explanatory Tantra has 31 chapters.")
q("རྒྱུད་བཞི་ནང་ མན་ངག་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།","༩༢",["༦","༣༡","༢༧"],"The Oral Instruction Tantra has 92 chapters.")
q("རྒྱུད་བཞི་ནང་ ཕྱི་མ་རྒྱུད་ལུ་ལེའུ་ག་ཚད་ཡོད་ག།","༢༧",["༦","༣༡","༩༢"],"The Subsequent Tantra has 27 chapters (156 - 6 - 31 - 92).")
q("རྒྱུད་བཞི་ཧྲིལ་པོའི་ལེའུ་གྱངས་བསྡོམས་ག་ཚད་ཨིན་ན།","༡༥༦",["༡༢༠","༡༣༥","༡༦༠"],"The whole Gyud-zhi has 156 chapters.")
q("རྒྱུད་བཞི་ལས་ གཉིས་པ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","བཤད་རྒྱུད།",["རྩ་རྒྱུད།","མན་ངག་རྒྱུད།","ཕྱི་མ་རྒྱུད།"],"Order of the Four Tantras: Root, Explanatory, Oral Instruction, Subsequent.")
q("རྒྱུད་བཞི་ལས་ གསུམ་པ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","མན་ངག་རྒྱུད།",["རྩ་རྒྱུད།","བཤད་རྒྱུད།","ཕྱི་མ་རྒྱུད།"],"The third tantra is the Oral Instruction Tantra.")
q("རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ རྩ་བ་ག་ཚད་ཡོད་ག།","༣",["༩","༤༧","༢༢༤"],"The tree metaphor has 3 roots, 9 stems (trunks), 47 branches and 224 leaves.")
q("རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ ཤིང་སྡོང་ག་ཚད་ཡོད་ག།","༩",["༣","༤༧","༢༢༤"],"The tree has 9 stems (trunks).")
q("རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ ལག་པ་ག་ཚད་ཡོད་ག།","༤༧",["༣","༩","༢༢༤"],"The tree has 47 branches.")
q("རྩ་རྒྱུད་ནང་ སྨན་པའི་ཤིང་དཔེར་བཟུམ་ལུ་ འདབ་མ་ག་ཚད་ཡོད་ག།","༢༢༤",["༣","༩","༤༧"],"The tree has 224 leaves.")
# ---- three humours: qualities
q("རླུང་གི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","རྩུབ་པ།",["ལྕི་བ།","ཚ་བ།","གཤེར་བ།"],"Rlung is rough, light, cold, subtle, hard and mobile.")
q("མཁྲིས་པའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","ཚ་བ།",["གྲང་བ།","ལྕི་བ།","རྩུབ་པ།"],"Mkhris-pa is hot (also sharp, oily, light, fetid, fluid).")
q("བད་ཀན་གྱི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","གྲང་བ།",["ཚ་བ།","ཡང་བ།","རྣོན་པ།"],"Bad-kan is cool/cold, heavy, oily, blunt, smooth, firm and sticky.")
q("ཉེས་པ་གསུམ་ནང་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","རླུང།",["ཁྲག།","ཤ།","རུས་པ།"],"The three nyes-pa (humours) are rlung, mkhris-pa and bad-kan; blood, flesh and bone are body constituents.")
q("ཉེས་པ་གསུམ་ལས་ མཆིན་པ་ལུ་གནས་མི་འདི་ག་འདི་ཨིན་ན།","མཁྲིས་པ།",["རླུང།","བད་ཀན།","ཁྲག།"],"Mkhris-pa has its main seat in the middle of the body (liver and gall-bladder region).")
# ---- three poisons
q("ཆགས་སྡང་གཏི་མུག་གསུམ་ལས་ ཆགས་པའི་ཉོན་མོངས་ཀྱིས་ ཉེས་པ་ག་འདི་འཁྲུངས་ག།","རླུང།",["མཁྲིས་པ།","བད་ཀན།","ཁྲག།"],"Attachment (desire) gives rise to rlung disorders.")
q("ཆགས་སྡང་གཏི་མུག་གསུམ་ལས་ ཞེ་སྡང་གིས་ ཉེས་པ་ག་འདི་འཁྲུངས་ག།","མཁྲིས་པ།",["རླུང།","བད་ཀན།","ཁྲག།"],"Anger (aversion) gives rise to mkhris-pa disorders.")
q("ཆགས་སྡང་གཏི་མུག་གསུམ་ལས་ གཏི་མུག་གིས་ ཉེས་པ་ག་འདི་འཁྲུངས་ག།","བད་ཀན།",["རླུང།","མཁྲིས་པ།","ཁྲག།"],"Ignorance (confusion) gives rise to bad-kan disorders.")
# ---- five elements
q("སྨན་དཔྱད་ནང་ འབྱུང་བ་ལྔ་ལས་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","ཤིང།",["ས།","ཆུ།","མེ།"],"The five elements are earth, water, fire, wind and space (not wood).")
q("ས་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","སྲ་བ།",["གཤེར་བ།","ཚ་བ།","གཡོ་བ།"],"Earth: solid and heavy; it forms the body's hard parts.")
q("ཆུ་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","གཤེར་བ།",["སྲ་བ།","ཚ་བ།","གཡོ་བ།"],"Water: moist and fluid.")
q("མེ་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","ཚ་བ།",["སྲ་བ།","གཤེར་བ།","གཡོ་བ།"],"Fire: hot.")
q("རླུང་འབྱུང་བའི་ཁྱད་ཆོས་འདི་ག་འདི་ཨིན་ན།","གཡོ་བ།",["སྲ་བ།","གཤེར་བ།","ཚ་བ།"],"Wind: light and mobile.")
# ---- six tastes
q("ར་བ་དྲུག་ལས་ མངར་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།","ས་དང་ཆུ།",["ས་དང་མེ།","ཆུ་དང་མེ།","མེ་དང་རླུང།"],"Sweet arises from earth and water.")
q("རོ་དྲུག་ལས་ སྐྱུར་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།","ས་དང་མེ།",["ས་དང་ཆུ།","ཆུ་དང་མེ།","མེ་དང་རླུང།"],"Sour arises from earth and fire.")
q("རོ་དྲུག་ལས་ ལན་ཚྭ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།","ཆུ་དང་མེ།",["ས་དང་ཆུ།","ས་དང་མེ།","མེ་དང་རླུང།"],"Salty arises from water and fire.")
q("རོ་དྲུག་ལས་ ཁ་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།","ཆུ་དང་རླུང།",["ས་དང་ཆུ།","ས་དང་མེ།","ཆུ་དང་མེ།"],"Bitter arises from water and wind.")
q("རོ་དྲུག་ལས་ ཚ་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།","མེ་དང་རླུང།",["ས་དང་ཆུ།","ས་དང་མེ།","ཆུ་དང་མེ།"],"Pungent (hot taste) arises from fire and wind.")
q("རོ་དྲུག་ལས་ བསྐ་བ་འདི་ འབྱུང་བ་ག་འདི་གཉིས་ལས་འཁྲུངས་ག།","ས་དང་རླུང།",["ས་དང་ཆུ།","ཆུ་དང་མེ།","མེ་དང་རླུང།"],"Astringent arises from earth and wind.")
q("རླུང་ནད་ཞི་བར་བྱེད་པའི་རོ་འདི་ག་འདི་ཨིན་ན།","མངར་བ། སྐྱུར་བ། ལན་ཚྭ།",["ཚ་བ། ཁ་བ། བསྐ་བ།","མངར་བ། ཁ་བ། བསྐ་བ།","སྐྱུར་བ། ཚ་བ། ཁ་བ།"],"Sweet, sour and salty tastes pacify rlung.")
q("མཁྲིས་པའི་ནད་ཞི་བར་བྱེད་པའི་རོ་འདི་ག་འདི་ཨིན་ན།","མངར་བ། ཁ་བ། བསྐ་བ།",["མངར་བ། སྐྱུར་བ། ལན་ཚྭ།","ཚ་བ། སྐྱུར་བ། ལན་ཚྭ།","སྐྱུར་བ། ཚ་བ། ཁ་བ།"],"Sweet, bitter and astringent tastes pacify mkhris-pa.")
q("བད་ཀན་གྱི་ནད་ཞི་བར་བྱེད་པའི་རོ་འདི་ག་འདི་ཨིན་ན།","ཚ་བ། ཁ་བ། བསྐ་བ།",["མངར་བ། སྐྱུར་བ། ལན་ཚྭ།","མངར་བ། ཁ་བ། བསྐ་བ།","མངར་བ། སྐྱུར་བ། ཁ་བ།"],"Pungent, bitter and astringent tastes pacify bad-kan.")
# ---- seven constituents, three excretions
q("ལུས་ཟུངས་བདུན་ལས་ ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།","ཁྲག།",["ཤ།","ཚིལ།","རུས་པ།"],"Order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid.")
q("ལུས་ཟུངས་བདུན་ལས་ ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།","ཤ།",["ཚིལ།","རུས་པ།","རྐང།"],"After blood comes flesh.")
q("ལུས་ཟུངས་བདུན་ལས་ ཤ་འི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།","ཚིལ།",["ཁྲག།","རུས་པ།","རྐང།"],"After flesh comes fat.")
q("ལུས་ཟུངས་བདུན་ལས་ ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།","རུས་པ།",["ཤ།","ཁྲག།","རྐང།"],"After fat comes bone.")
q("ལུས་ཟུངས་བདུན་ལས་ རུས་པའི་རྗེས་ལུ་སྐྱེ་མི་འདི་ག་འདི་ཨིན་ན།","རྐང།",["ཚིལ།","ཤ།","ཁུ་བ།"],"After bone comes marrow.")
q("ལུས་ཟུངས་བདུན་ལས་ མཐའ་མ་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","ཁུ་བ།",["ཁྲག།","རུས་པ།","རྐང།"],"The seventh constituent is the regenerative fluid (khu-ba).")
q("དྲི་མ་གསུམ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","ཁྲག།",["བཤང་བ།","གཅིན།","རྔུལ།"],"The three excretions are faeces, urine and sweat.")
q("ལུས་ཀྱི་རུས་པ་ག་ཚད་ཡོད་པའི་ཚུལ་དུ་ སྨན་དཔྱད་ནང་བཤད་དེ་ཡོད་ག།","༣༦༠",["༢༠༦","༡༢༠","༤༢༠"],"The Gyud-zhi counts 360 bones (including teeth and nails in the traditional count).")
# ---- sub-types of the humours
q("རླུང་ལྔ་ནང་ ཟས་འཇུ་བ་ལུ་མེ་དང་མཉམ་དུ་ཕན་མི་རླུང་འདི་ག་འདི་ཨིན་ན།","མེ་མཉམ།",["སྲོག་འཛིན།","གྱེན་རྒྱུ།","ཁྱབ་བྱེད།"],"Fire-accompanying wind (me-mnyam) aids digestion.")
q("རླུང་ལྔ་ནང་ བཤང་གཅིན་དང་ཁུ་བ་ལ་སོགས་པ་ཕར་སེལ་བའི་རླུང་འདི་ག་འདི་ཨིན་ན།","ཐུར་སེལ།",["སྲོག་འཛིན།","གྱེན་རྒྱུ།","མེ་མཉམ།"],"Downward-clearing wind (thur-sel) expels faeces, urine, semen and menses.")
q("རླུང་ལྔ་ནང་ ལུས་ཧྲིལ་པོ་ལུ་ཁྱབ་པའི་རླུང་འདི་ག་འདི་ཨིན་ན།","ཁྱབ་བྱེད།",["སྲོག་འཛིན།","ཐུར་སེལ།","མེ་མཉམ།"],"Pervading wind (khyab-byed) moves through the whole body, controlling movement.")
q("རླུང་ལྔ་ནང་ མགོ་བོ་ལུ་གནས་ཏེ་ ཟས་འཛིན་པ་དང་ཕྱི་རླུང་འབྱུང་བ་ལ་སོགས་པ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།","སྲོག་འཛིན།",["ཐུར་སེལ།","གྱེན་རྒྱུ།","ཁྱབ་བྱེད།"],"Life-sustaining wind (srog-'dzin) has its seat in the head/upper chest and governs swallowing, breathing and clear senses.")
q("མཁྲིས་པ་ལྔ་ནང་ ཟས་འཇུ་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།","ཞུ་བྱེད།",["མཐོང་བྱེད།","མདོག་གསལ།","སྒྲུབ་བྱེད།"],"Digestive mkhris-pa (zhu-byed) digests food in the stomach region.")
q("མཁྲིས་པ་ལྔ་ནང་ མིག་གི་མཐོང་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།","མཐོང་བྱེད།",["ཞུ་བྱེད།","མདོག་གསལ།","སྒྲུབ་བྱེད།"],"Sight-giving mkhris-pa (mthong-byed) is in the eyes.")
q("མཁྲིས་པ་ལྔ་ནང་ པགས་པའི་མདོག་གསལ་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།","མདོག་གསལ།",["ཞུ་བྱེད།","མཐོང་བྱེད།","སྒྲུབ་བྱེད།"],"Complexion-clearing mkhris-pa (mdog-gsal) is in the skin.")
q("བད་ཀན་ལྔ་ནང་ ལྕེ་ལུ་གནས་ཏེ་ རོ་མྱོང་བ་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།","མྱོང་བྱེད།",["རྟེན་བྱེད།","སྨིན་བྱེད།","འབྱོར་བྱེད།"],"Tasting bad-kan (myong-byed) is on the tongue.")
q("བད་ཀན་ལྔ་ནང་ ཚིགས་ལུ་གནས་ཏེ་ ཚིགས་ཀྱི་འགུལ་སྐྱོད་ལུ་ཕན་མི་འདི་ག་འདི་ཨིན་ན།","འབྱོར་བྱེད།",["རྟེན་བྱེད།","སྨིན་བྱེད།","མྱོང་བྱེད།"],"Connecting bad-kan ('byor-byed) lubricates the joints.")
# ---- diagnosis
q("ནད་དཔྱད་ཀྱི་ཐབས་གསུམ་ལུ་ བལྟ་བ། རེག་པ། དྲི་བ་ཟེར་མི་འདི་ག་ཚད་ཨིན་ན།","༣",["༢","༤","༥"],"Diagnosis uses three methods: looking (tongue, urine), touching (pulse) and questioning.")
q("ནད་དཔྱད་ནང་ རྩ་བརྟག་པའི་སྐབས་ ཕྱག་ཟུར་མཛུབ་མོ་ག་ཚད་བཀལ་ག།","༣",["༢","༤","༥"],"The physician places three fingers on the radial pulse.")
q("ཆུ་གཅིན་གྱི་མདོག་དམར་སེར་ཅན་དང་ དྲི་ཞིམ་པོ་ཆེ་བ། རླངས་པ་མང་པོ་ཡོད་པའི་ནད་འདི་ག་འདི་གི་རྟགས་ཨིན་ན།","མཁྲིས་པའི་ནད།",["རླུང་གི་ནད།","བད་ཀན་གྱི་ནད།","ནད་མེད།"],"Mkhris-pa urine is reddish-yellow, strong-smelling and steams a lot.")
q("ཆུ་གཅིན་དཀར་པོ་དང་ དྲི་དང་རླངས་པ་ཉུང་བ་ཡོད་པའི་ནད་འདི་ག་འདི་གི་རྟགས་ཨིན་ན།","བད་ཀན་གྱི་ནད།",["རླུང་གི་ནད།","མཁྲིས་པའི་ནད།","ནད་མེད།"],"Bad-kan urine is whitish with little smell and little steam.")
q("ཆུ་གཅིན་ཆུ་འདྲ་དང་ སྔོ་མདོག་ཅན་ ཁུ་ཡུག་མང་མི་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།","རླུང།",["མཁྲིས་པ།","བད་ཀན།","ཁྲག།"],"Rlung urine is watery, bluish and bubbly.")
q("ལྕེ་ལུ་སེར་པོ་གཡོགས་ཏེ་ཡོད་པ་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།","མཁྲིས་པ།",["རླུང།","བད་ཀན།","ཁྲག།"],"A yellow-coated tongue points to mkhris-pa.")
q("ལྕེ་དམར་ཞིང་སྐམ་པ་དང་རྩུབ་པ་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།","རླུང།",["མཁྲིས་པ།","བད་ཀན།","ཁྲག།"],"A red, dry, rough tongue points to rlung.")
q("ལྕེ་དཀར་པོ་དང་གཤེར་བ་ཡོད་པ་འདི་ ཉེས་པ་ག་འདི་གི་རྟགས་ཨིན་ན།","བད་ཀན།",["རླུང།","མཁྲིས་པ།","ཁྲག།"],"A white, moist, sticky tongue points to bad-kan.")
# ---- causes of illness
q("ནད་ཀྱི་རྩ་བའི་རྒྱུ་ཅི་ཨིན་ན།","མ་རིག་པ།",["ཡིད་ཆེས།","སྤྱོད་ལམ་ལེགས་པ།","ཟས་བཟང་པོ།"],"The root cause of illness is ignorance (ma-rig-pa).")
q("མཁྲིས་པའི་ནད་ཀྱི་རྒྱུ་འདི་ག་འདི་ཨིན་ན།","ཁྲོ་བ་མང་བ་དང་ ཚ་བའི་ཟས་དང་ཆང་མང་པོ་འཐུང་བ།",["ཉལ་མང་བ་དང་ གྲང་བའི་ཟས་མང་པོ་ཟ་བ།","ཟས་ཡང་རྩུབ་པ་དང་ གཉིད་ཉུང་བ།","འགྲོ་འགུལ་ལེགས་པ།"],"Anger, hot/spicy food and alcohol aggravate mkhris-pa.")
q("བད་ཀན་གྱི་ནད་ཀྱི་རྒྱུ་འདི་ག་འདི་ཨིན་ན།","ཉལ་མང་བ་དང་ ལྕི་བ་དང་གྲང་བའི་ཟས་མང་པོ་ཟ་བ།",["ཁྲོ་བ་མང་བ་དང་ ཆང་མང་པོ་འཐུང་བ།","ཟས་ཡང་རྩུབ་པ་དང་ གཉིད་ཉུང་བ།","འགྲོ་འགུལ་མང་བ།"],"Too much sleep, heavy and cold food and lack of exercise aggravate bad-kan.")
q("རླུང་གི་ནད་ཀྱི་རྒྱུ་འདི་ག་འདི་ཨིན་ན།","ཟས་ཡང་རྩུབ་པ་དང་ གཉིད་ཉུང་བ་དང་ སེམས་ཁྲལ་མང་བ།",["ཉལ་མང་བ་དང་ ལྕི་བའི་ཟས་མང་པོ་ཟ་བ།","ཁྲོ་བ་མང་བ་དང་ ཆང་མང་པོ་འཐུང་བ།","སྣུམ་པའི་ཟས་ལེགས་པོ་ཟ་བ།"],"Light/rough food, lack of sleep and worry aggravate rlung.")
q("མངལ་ནང་ཕྲུ་གུ་གནས་པའི་བདུན་ཕྲག་ག་ཚད་ཨིན་ན་ཟེར་ གཡུ་ཐོག་རྒྱུད་བཞི་ནང་བཤད་ག།","༣༨",["༢༨","༤༨","༣༠"],"The Gyud-zhi describes 38 weeks of gestation.")
# ---- medicines and people
q("སྨན་གྱི་རྒྱལ་པོ་ཟེར་མི་འདི་ག་འདི་ཨིན་ན།","ཨ་རུ་ར།",["བ་རུ་ར།","སྐྱུ་རུ་ར།","ཀ་ཀོ་ལ།"],"A-ru-ra (chebulic myrobalan) is called the king of medicines.")
q("འབྲས་བུ་གསུམ་ལུ་ ཨ་རུ་ར་དང་ བ་རུ་ར་དང་ འདི་ག་འདི་ཨིན་ན།","སྐྱུ་རུ་ར།",["ཀ་ཀོ་ལ།","གུར་གུམ།","འབྲས་རྒྱ།"],"The three fruits are a-ru-ra, ba-ru-ra and skyu-ru-ra.")
q("སྨན་གྱི་སངས་རྒྱས་ཟེར་མི་འདི་ག་འདི་ཨིན་ན།","སངས་རྒྱས་སྨན་བླ།",["འོད་དཔག་མེད།","ཤཱཀྱ་ཐུབ་པ།","བྱམས་པ།"],"The Medicine Buddha (Sangye Menla) is the Buddha of healing.")
q("འབྲུག་ནང་ སྲོལ་རྒྱུན་སྨན་དཔྱད་བྱེད་མི་སྨན་པ་ལུ་ མིང་ག་འདི་ཟེར་ག།","དྲུང་འཚོ།",["སློབ་དཔོན།","ཚོགས་དཔོན།","དྲུང་ཡིག"],"A traditional-medicine physician in Bhutan is called a Drungtsho.")

Q = []
rng = random.Random(20261206)
for i, (stem, right, wrong, exp) in enumerate(D):
    opts = [right] + list(wrong)
    rng.shuffle(opts)
    Q.append(dict(key=f"TM{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(right),
                  exp=exp + " (Claude's answer: a Drungtsho must check it.)", issues=ISS))

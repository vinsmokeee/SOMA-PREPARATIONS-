"""ME Technical Paper II (General Subject Knowledge), TRADITIONAL MEDICINE (Sowa Rigpa): NEW questions, batch 8.
Written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (PDF pages 3-90, founder's reference, in
Choeke/Dzongkha), in Claude's own words. Stems and options are in Dzongkha/Choeke; explanations are in English for the Drungtsho.
EVERY answer must be checked by a Drungtsho before publishing. Source page is recorded in each explanation.
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
BATCH = "ME Paper II (Technical, Traditional Medicine): new questions, batch 8"
GROUP_TAG = "tmnew8"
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
ISS = ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder's reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"]
D = []
def q(stem, right, wrong, exp):
    D.append((stem, right, wrong, exp))

W = []
def w(stem, model):
    W.append((stem, model))
S = "Source: Zhejed_mengi_dho PDF p."

# ---- PDF p.3-12: treatment groups and decoctions (Oral Instruction Tantra, chapter 3)
q("ཞི་བྱེད་སྨན་གྱི་སྡེ་ཚན་ལྔ་ལས་ ཐང་དང་ཕྱེ་མ་ རིལ་བུ་ ལྡེ་གུ་གི་རྗེས་སུ་ལྔ་པ་འདི་ག་འདི་ཨིན་ན།","སྨན་མར།",["ཐལ་སྨན།","སྨན་ཆང་།","ཁཎྜ།"],"The five basic pacifying groups are decoction, powder, pill, medicinal paste and medicated butter; ash, candy and medicinal wine are added later. "+S+"3")
q("ཞི་བྱེད་སྨན་གྱི་སྡེ་ཚན་ཆ་ཚང་ (རིན་ཆེན་དང་སྔོ་སྦྱོར་བཅས་) ག་ཚད་ཡོད་ག།","༡༠",["༥","༨","༡༢"],"Five basic groups + ash, candy, wine = 8; + precious compounds = 9; + blue compounds = 10. "+S+"3")
q("སྦྱོང་བྱེད་ཀྱི་ལས་ལྔ་པོ་གི་སྔོན་འགྲོར་ བྱེད་དགོ་མི་འདི་ག་འདི་ཨིན་ན།","སྣུམ་འཆོས།",["གཏར་ག","མེ་བཙས།","དུགས།"],"Oiling (snum-chos) is the preliminary before the purgative therapies. "+S+"3")
q("མཁྲིས་ནད་སོགས་ ཐུར་དུ་སྦྱོང་བའི་ལས་འདི་ག་འདི་ཨིན་ན།","བཤལ།",["སྐྱུགས།","སྣ་སྨན།","འཇམ་རྩི།"],"Purgation (bshal) clears mkhris-type disease downward; emesis (skyugs) draws bad-kan upward. "+S+"3")
q("གྲང་བའི་ནད་ཀྱི་སྟོབས་གཞོམ་པའི་ཕྱི་དཔྱད་འདི་ག་འདི་ཨིན་ན།","མེ་བཙས།",["གཏར་ག","ཐུར་མ།","འཇམ་རྩི།"],"Moxibustion (me-btsas) breaks the strength of cold disease; bloodletting is for hot disease. "+S+"3")
q("མཁྲིས་པ་ཤས་ཆེ་བའི་ལྡན་འདུས་ནད་ཀྱི་གཉེན་པོར་ བཀོད་མི་ཕྱི་དཔྱད་འདི་ག་འདི་ཨིན་ན།","ལུམས།",["དུགས།","བྱུག་པ།","གཏར་ག"],"Bath (lums) is the antidote for combined disease with much mkhris; compress (dugs) for bad-kan, ointment (byug-pa) for rlung. "+S+"3")
q("རྒྱས་བཤད་ལུ་ ཞི་བྱེད་དང་སྦྱོང་བྱེད་ དཔྱད་རྣམས་བསྡོམས་པའི་ལག་ལེན་གྱི་སྦྱོར་བ་ག་ཚད་ཨིན་ན།","༢༣",["༡༨","༢༡","༢༥"],"Extended: 10 pacifying + 7 purgative + 6 external = 23; condensed it is 18. "+S+"3")
q("ཚ་སེལ་གྱི་ཐང་གི་སྡེ་ཚན་ (གནས་ རིགས་ ཁ་འཐོར་ ཆིག་ཐང་) བསྡོམས་པ་ག་ཚད་ཨིན་ན།","༥༤",["༤༥","༦༡","༧༧"],"Cooling decoctions: 18 by site + 8 by type + 11 scattered + 17 single-herb = 54. "+S+"4-8")
q("ཚ་སེལ་དང་གྲང་སེལ་གྱི་ཐང་ཆ་ཚང་བསྡོམས་པ་ག་ཚད་ཨིན་ན།","༧༧",["༥༤","༦༦","༨༨"],"54 cooling + 23 warming decoctions = 77. "+S+"11")
q("མགོའི་ནད་མཐའ་དག་སེལ་བའི་ཚ་སེལ་ཐང་འདི་ག་འདི་ཨིན་ན།","ཏིག་ཏ་གསུམ་ཐང་།",["ལྕགས་ཕྱེ་ལྔ་ཐང་།","ཙན་དན་གསུམ་ཐང་།","སྲོ་ལོ་བཞི་ཐང་།"],"The three-tigta decoction (old skull, dragon bone/tigta, etc.) relieves all head diseases. "+S+"5")
q("མིག་གི་ནད་མཐའ་དག་སེལ་བའི་ཐང་འདི་ག་འདི་ཨིན་ན།","ལྕགས་ཕྱེ་ལྔ་ཐང་།",["ཏིག་ཏ་གསུམ་ཐང་།","ཀ་པེད་དྲུག་ཐང་།","བ་སྤྲུ་གསུམ་ཐང་།"],"Iron-powder five decoction (iron powder, skyer-pa bark, three fruits) clears eye disease. "+S+"5")
q("སྙིང་གི་ཚ་བ་འཇོམས་པའི་ཐང་འདི་ག་འདི་ཨིན་ན།","ཙན་དན་གསུམ་ཐང་།",["སྲོ་ལོ་བཞི་ཐང་།","བྲག་ཞུན་ལྔ་ཐང་།","ཨ་རུ་བཞི་ཐང་།"],"White sandal, dza-ti and snying-zho-sha make the three-sandal decoction for heart heat. "+S+"5")
q("རྒྱ་སྣག་གཉིས་ཐང་ལུ་ ཕོ་བའི་ཚད་པ་སེལ་ཐབས་སུ་ ག་འདི་གི་དྲི་ཆུ་བཏབ་ག།","ལོ་བརྒྱད་ལོན་པའི་བུ་ཕོ།",["ལོ་ལྔ་ལོན་པའི་བུ་མོ།","ལོ་བཅུ་གཉིས་ལོན་པའི་བུ་ཕོ།","ལོ་ཉི་ཤུ་ལོན་པའི་སྐྱེས་པ།"],"Urine of an eight-year-old boy is added to rgya-snag for stomach heat. "+S+"6")
q("ཐང་གི་སྦྱོར་བ་བསྐོལ་པའི་སྐབས་ ཁུ་བ་ཆ་གསུམ་ལས་ ག་ཚད་ལུས་པའི་བར་བསྐོལ་དགོ་པ་ཨིན་ན།","སུམ་གཅིག",["སུམ་གཉིས།","ཕྱེད།","བཞི་ཆ་གཅིག"],"Boil the liquid until two parts are gone and one third remains. "+S+"12")
q("ཚ་གྲང་འདྲེས་པའི་ནད་ལུ་ ཐང་ག་དེ་སྦེ་བཏང་དགོ་པ་ཨིན་ན།","དྲོ་འཇམ་ཙམ།",["ཚ་མོ།","གྲང་མོ།","ཁ་བ་སྦོར།"],"Mixed hot-cold disease takes the decoction lukewarm; hot-disease decoctions cold, cold-disease ones warm. "+S+"12")
q("ཚ་སེལ་གྱི་ཐང་ནི་ ག་དེ་སྦེ་ཡོད་པའི་སྐབས་བཏང་དགོ་པ་ཨིན་ན།","གྲང་མོ།",["ཚ་མོ།","དྲོ་འཇམ།","ཁ་བ་སྦོར།"],"Cooling decoctions are taken cold, warming decoctions hot. "+S+"12")
q("སྨན་སྐམ་པོའི་གཞལ་ཚད་ལུ་ ཞོ་ག་ཚད་ལུ་ སྲང་གཅིག་འགྱུར་ག།","༨",["༤","༡༠","༡༦"],"Eight zho make one srang (Brang-tis verse quoted in the text). "+S+"11")
q("སྨན་རློན་པོའི་གཞལ་ཚད་འདི་ སྨན་སྐམ་པོ་གི་ག་ཚད་འགྱུར་ཨིན་ན།","ཉིས་འགྱུར།",["ཕྱེད།","སུམ་འགྱུར།","བཞི་འགྱུར།"],"Moist medicine is measured at double the dry quantity. "+S+"11")
q("ཆུ་དང་འོ་མ་གཤོར་བའི་ཚད་ལུ་ སྲང་བཞི་འདི་ ག་འདི་ཨིན་ན།","སྙིམ་པ་གང་།",["ཁྱོར་བ་གང་།","བྲེ་གང་།","ཞོ་གང་།"],"Two srang = one khyor; four srang = one snyim (handful). "+S+"11")
q("སྒོག་སྐྱ་གཉིས་ཐང་ལུ་ སྒོག་སྐྱ་སྲང་བཞི་ལུ་ ཆུ་ག་ཚད་འགྱུར་བཏབ་ག།","བརྒྱད་འགྱུར།",["བཞི་འགྱུར།","དྲུག་འགྱུར།","བཅུ་འགྱུར།"],"Garlic 4 srang is boiled in eight times water, then cooked again in milk, for rlung diseases. "+S+"10")
q("ཤིང་ཀུན་གསུམ་ཐང་ལུ་ ཁ་རུ་ཚྭ་བཏབ་པ་འདི་ ནད་ག་འདི་སེལ་ཐབས་ཨིན་ན།","སྙིང་རླུང་།",["མཆིན་ཚད།","གློ་ཚད།","མིག་སེར།"],"Shing-kun three-decoction with khar-tsa relieves heart-rlung. "+S+"9")
q("སྒྲོན་ཤིང་བཞི་ཐང་གིས་ ནད་ག་འདི་སེལ་ག།","རླུང་རིམས་དང་ཁ་གདོང་གཡོ་བ།",["ཁྲག་ཚད་སྐྱུགས་པ།","མིག་སེར།","ཆུ་འགགས་པ།"],"Four-sgron-shing decoction treats rlung-rims, cold rlung and facial palsy. "+S+"9")
q("སྙིང་འདར་ཞིང་མ་ཞུ་བ་དང་ཤེད་ཆུང་བའི་ངལ་ནད་སེལ་མི་ཐང་འདི་ག་འདི་ཨིན་ན།","ད་ལིས་གསུམ་ཐང་།",["སུག་སྨེལ་གསུམ་ཐང་།","ཤིང་ཚ་ལྔ་ཐང་།","སེ་འབྲུ་ལྔ་ཐང་།"],"Three-da-lis decoction (da-lis, sug-smel, sga-smug) treats heart palpitation, indigestion and fatigue. "+S+"9-10")
q("སོག་ཚིགས་ཀྱི་ཆིག་ཐང་གིས་ ག་འདི་འཇུ་བར་བྱེད་ག།","ཆང་མ་ཞུ་བ།",["ཤ་མ་ཞུ་བ།","འབྲས་མ་ཞུ་བ།","ཁ་ཟས་མ་ཞུ་བ།"],"Sog-tsig single decoction digests alcohol; sog-yu decoction digests meat. "+S+"11")
q("རྒྱལ་པོ་ལྟ་བུའི་ཚ་སེལ་ཕྱེ་མའི་སྦྱོར་སྡེ་ནང་ རྒྱལ་པོའི་གོ་གནས་ལུ་ག་འདི་བཀོད་ག།","ག་བུར།",["གུར་ཀུམ།","ཙན་དན་དཀར་པོ།","ཅུ་གང་།"],"Camphor is the king of cooling powders; gur-kum the minister; the eight-chief formulas the lord; scattered ones the commoners. "+S+"13")
q("ཚ་སེལ་ཕྱེ་མའི་སྡེ་ཚན་རྣམ་པ་བཞི་ནང་ གུར་ཀུམ་བདུན་པ་སོགས་ ག་འདི་དང་འདྲ་བ་ཨིན་ན།","བློན་པོ།",["རྒྱལ་པོ།","རྗེའུ།","དམངས།"],"Gur-kum seven etc. are the 'minister' group. "+S+"13")
q("ཤེལ་ག་བུར་ཕལ་ཆེར་ ཡུལ་ག་ཕྱོགས་ལས་འབྱུང་ག།","རྒྱ་གར།",["རྒྱ་ནག","བོད།","ནེ་པཱལ།"],"Shel-gabur (white, ice-like, very cooling) mostly comes from India; mang-gabur mostly from China. "+S+"13-14")
q("ག་བུར་གྱི་རིགས་གསུམ་ནང་ ཁ་དོག་དཀར་ལ་ཆུ་འཁྱགས་པ་འདྲ་ཞིང་ཤིན་ཏུ་བསིལ་མི་འདི་ག་འདི་ཨིན་ན།","ཤེལ་ག་བུར།",["མང་ག་བུར།","སྟག་ཟིལ་ག་བུར།","ཅུ་གང་།"],"Three camphors: mang (yellow), stag-zil (yellowish, coarser), shel (white, translucent, coolest). "+S+"13-14")
q("ག་བུར་སྦྱར་བའི་ཐབས་ལུ་ མདོར་བསྡུ་ན་རྣམ་པ་ག་ཚད་འདུ་ག།","༦",["༣","༤","༡༣"],"Camphor is compounded in 13 ways, condensed into six (giant, hero, queen, escort, general, king). "+S+"14")
q("ག་བུར་ལུ་ ཅུ་གང་གི་འབྲེལ་བ་མ་བསྒྱུར་ན་ ག་བུར་གྱི་ནུས་པ་ག་དེ་སྦེ་འགྱུར་ག།","རྩུབ་པས་ཚ་བར་ལྡོག",["བསིལ་བ་དང་མཉམ་འཕེལ།","སྣུམ་པར་འགྱུར།","ནུས་པ་མེད་པར་འགྱུར།"],"Without chu-gang, camphor's rough potency reverses into heat (quoted verse). "+S+"13")
q("ག་བུར་རྒྱལ་བློན་ལྔ་པ་འབྱུང་བའི་ཆེད་ ག་བུར་རྒྱལ་བློན་གསུམ་པ་ལུ་ ག་འདི་བསྣན་ག།","གུར་ཀུམ་དང་གི་ཝཾ།",["གླ་རྩི་དང་དོམ་མཁྲིས།","ཧོང་ལེན་དང་ཏིག་ཏ།","ཀ་ར་དང་གངས་ཆུ།"],"Adding gur-kum and gi-wam gives the five; adding la-tsi and dom-khris gives the seven. "+S+"15")
q("ག་བུར་རྒྱལ་བློན་གསུམ་པ་ནང་ ཚུད་མི་རྫས་ག་འདི་ཨིན་ན།","བོང་ང་དཀར་པོ།",["གུར་ཀུམ།","གླ་རྩི།","ཧོང་ལེན།"],"Camphor, white sandal (for khrugs) and white bong-nga (for rims) with sugar and snow-water. "+S+"15")
q("ག་བུར་བཅུ་བཞི་པ་ (རིན་ཆེན་ཞགས་པ) ལས་ ནད་ག་འདི་སེལ་ག།","རིམས་རྒྱས་པའི་ལུས་ལྕི་དྲན་ཉམས་འབོག་ལྐུགས།",["ཁ་དང་མིག་ནད།","སྙིང་རླུང་།","ཆུ་སེར།"],"Camphor-14 (precious noose) treats advanced rims with heaviness, memory loss, drowsiness and mutism. "+S+"16")
q("ག་བུར་བདུན་པ་ནང་ ཀ་ར་དཀར་པོ་ག་ཚད་འགྱུར་སྦྱར་ག།","བཞི་འགྱུར།",["གཉིས་འགྱུར།","དྲུག་འགྱུར།","བརྒྱད་འགྱུར།"],"Seven-camphor takes white sugar four-fold; the 25-camphor takes six-fold. "+S+"16")
# ---- PDF p.16-24: camphor-25, minister (gur-kum), lord (eight chiefs), scattered powders
q("ག་བུར་ཉི་ཤུ་རྩ་ལྔ་པའི་སྦྱོར་བ་ནང་ ཚ་བ་རྐྱང་པའི་ནད་ལུ་ ག་འདི་གིས་ཁ་བསྒྱུར་ག།","འབྲས་བུ་གསུམ།",["ཚ་བ་གསུམ།","བསིལ་གསུམ།","རྒྱ་ཚོས།"],"Pure heat: the three fruits adjust the taste; for heat mixed with cold, the three hots (sga, pippali, pho-ba-ris) are used. "+S+"16")
q("ག་བུར་ཉི་ཤུ་རྩ་ལྔ་པ་འདི་ ཚད་པའི་ཁྱད་པར་ག་འདི་གི་གཏིང་ནས་འདོན་མི་ལུ་མཆོག་ཨིན་ན།","ཚད་རྙིང་བྱེར་བ།",["རྒྱུ་ལོང་གི་ཚད་པ་གསར་པ།","རླུང་ཚད་གསར་པ།","མིག་གི་ནད་ཆུང་ཆུང་།"],"It is compared to a mighty king and drives out old, deep-seated heat. "+S+"16")
q("བློན་པོ་གུར་ཀུམ་གྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།","༤༢",["༢༨","༣༥","༥༦"],"Fourteen gur-kum-sevens + fourteen sandal-eights + fourteen camphor-nines = 42. "+S+"18")
q("གུར་ཀུམ་བདུན་པའི་སྦྱོར་བ་ཚུ་ནང་ མི་འགྱུར་བའི་གཙོ་བོ་གསུམ་འདི་ག་འདི་ཨིན་ན།","གུར་ཀུམ། ཅུ་གང་། གི་ཝཾ།",["ག་བུར། ཙན་དན། ཅུ་གང་།","ཏིག་ཏ། བ་ཤ་ཀ། ཧོང་ལེན།","ཨ་རུ་ར། ལི་ཤི། གསེར་མེ་ཏོག"],"Kashmir gur-kum, chu-gang and gi-wam are the fixed three in every gur-kum-seven; other herbs vary by organ. "+S+"17")
q("ཚ་བའི་ནད་ཚབས་ཆེན་པོ་ཤིན་ཏུ་སྟོབས་ཆེ་བ་ (རབ་) སེལ་མི་སྦྱོར་བ་འདི་ག་འདི་ཨིན་ན།","ག་བུར་དགུ་པ།",["གུར་ཀུམ་བདུན་པ།","ཙན་དན་བརྒྱད་པ།","ཨ་རུ་བདུན།"],"Gur-kum-7 handles mild heat, sandal-8 medium, camphor-9 severe heat. "+S+"19")
q("གུར་ཀུམ་བདུན་པ་ལུ་ ཏིག་ཏ་ གསེར་གྱི་མེ་ཏོག་ དུག་མོ་ཉུང་ བོང་ང་དཀར་པོ་བསྣན་པའི་ཚེ་ ག་འདི་སེལ་ག།","མཁྲིས་པའི་ཚད་པ།",["རུས་པའི་ཚད་པ།","རླུང་གི་ཚད་པ།","གློ་བའི་ཚད་པ།"],"That variant is for mkhris heat; the book lists a different add-on set for each organ or tissue. "+S+"18")
q("གུར་ཀུམ་བདུན་པ་ལུ་ ཨུཏྤལ་ བ་ཤ་ཀ་ པྲི་ཡང་ཀུ་ བྲག་ཞུན་བསྣན་པའི་སྦྱོར་བ་འདི་ ནད་ག་འདི་སེལ་ག།","མཆིན་པའི་ཚད་པ།",["མཁལ་མའི་ཚད་པ།","སྙིང་གི་ཚད་པ།","མཆེར་པའི་ཚད་པ།"],"Utpal, bashaka, priyangu and brag-zhun added: liver heat. "+S+"17")
q("གུར་ཀུམ་བདུན་པ་ལུ་ སྤྱི་ཞུར་ འདམ་བུ་ སྦལ་རྒྱབ་ གངས་ཐིགས་བསྣན་པའི་སྦྱོར་བ་འདི་ ག་འདི་ལུ་ཕན་ག།","རུས་པའི་ཚད་པ།",["རྩའི་ཚད་པ།","ཕོ་བའི་ཚད་པ།","མཁལ་མའི་ཚད་པ།"],"Spyi-zhur, 'dam-bu, sbal-rgyab and gangs-thigs added: bone heat. "+S+"17-18")
q("ཨ་གར་བརྒྱད་པའི་སྦྱོར་བ་ལུ་ ཀ་ར་དཀར་པོ་ག་ཚད་འགྱུར་སྦྱར་ག།","སུམ་འགྱུར།",["ཉིས་འགྱུར།","བཞི་འགྱུར།","ལྔ་འགྱུར།"],"A-gar eight (black agaru, dza-ti, snying-zho-sha, chu-gang, spos-dkar, ru-rta, a-ru-ra, naga-gesar) takes sugar three-fold; used for heart injured by a weapon. "+S+"20")
q("ཨ་རུ་བཅུ་པའི་སྦྱོར་བ་འདི་ ཆུ་སྲི་རྐེད་འཁོར་བའི་ནད་ལུ་ ཨེབ་འཛིན་ལུ་ ག་འདི་གི་ཚད་པ་སེལ་ག།","མཁལ་མ།",["མཆེར་པ།","མཆིན་པ།","གློ་བ།"],"A-ru ten treats kidney heat (low-back pain, urine disorder, weak legs); a-ru seven treats spleen. "+S+"20-22")
q("ཅོང་ཞི་དང་ སེ་འབྲུ་ སུག་སྨེལ་ པི་པི་ལིང་ མ་ནུ་ གུར་ཀུམ་ ཀ་ར་བཅས་ཀྱི་ཅོང་ཞི་དྲུག་པ་ལུ་ ཅོང་ཞི་ག་དེ་སྦེ་སྦྱར་ག།","མཛོ་མོའི་འོ་མའི་འདམ་བཏགས་པའི་གྲིབ་སྐམ།",["ཆུ་ལུ་བཙོས་ཏེ་ཉི་མའི་སྐམ།","མར་ལུ་བཤལ་ཏེ་མེའི་སྐམ།","ཆང་ལུ་བཅུག་ཏེ་ཉི་མའི་སྐམ།"],"Calcite (cong-zhi) is kneaded in dzo-mo milk and dried in the shade; the six treats bad-kan chest heat and water vomiting. "+S+"21-22")
q("རྗེའུ་གཙོ་བོ་བརྒྱད་པ་ནང་ བསིལ་གྱི་གཙོ་བོ་གཉིས་འདི་ག་འདི་ཨིན་ན།","གི་ཝཾ་དང་ཙན་དན་དཀར་པོ།",["ཅུ་གང་དང་གུར་ཀུམ།","ཏིག་ཏ་དང་བ་ཤ་ཀ།","ཧོང་ལེན་དང་བོང་ང་དཀར་པོ།"],"Chiefs: cooling gi-wam + white sandal; juice chu-gang + gur-kum; decoction tigta + bashaka; blue hong-len + white bong-nga. "+S+"19-20")
q("རྗེའུ་གཙོ་བོ་བརྒྱད་པ་འདི་ལུ་ ལུད་པ་དམར་པོ་ཡོད་པའི་གློ་ནད་ལུ་ ག་འདི་བསྣན་ག།","མཚལ་དང་དོམ་མཁྲིས།",["ཤིང་མངར་དང་ཨ་ཀྲོང་།","སྟར་བུ་དང་རུ་རྟ།","ལི་ག་དུར་དང་གླ་རྩི།"],"Red sputum: add tsal and dom-khris; abundant sputum: liquorice and a-krong; hard-to-expel: star-bu and ru-rta. "+S+"19-20")
# ---- PDF p.25-32: cooling powder totals, warming powders (se-bru, da-lis, rgod-ma-kha)
q("ཚ་སེལ་ཕྱེ་མའི་སྦྱོར་བ་ཆ་ཚང་ (རྒྱལ་པོ་ བློན་པོ་ རྗེའུ་ དམངས་བཅས་) ག་ཚད་ཨིན་ན།","༩༦",["༧༧","༨༨","༡༠༠"],"13 (king) + 42 (minister) + 10 (lord) + 31 (commoner) = 96 cooling powder formulas. "+S+"26")
q("གྲང་སེལ་ཕྱེ་མའི་སྡེ་ཚན་བཞི་ནང་ རྒྱལ་པོའི་གོ་གནས་ལུ་ཡོད་མི་འདི་ག་འདི་ཨིན་ན།","སེ་འབྲུའི་སྦྱོར་བ།",["ད་ལིསའི་སྦྱོར་བ།","རྒོད་མ་ཁའི་སྦྱོར་བ།","ཁ་རུ་ཚྭའི་སྦྱོར་བ།"],"Warming powders: king = se-bru (long pepper-ginger group), minister = da-lis, lord = rgod-ma-kha, commoner = scattered. "+S+"27")
q("ཚངས་པའི་སྨན་སྦྱོར་བཤད་པའི་ཚིག་ལས་ ཚ་སེལ་དང་གྲང་སེལ་གྱི་གཙོ་བོར་བཤད་མི་ཐོག་མ་གཉིས་འདི་ག་འདི་ཨིན་ན།","གུར་ཀུམ་དང་སེ་འབྲུ།",["ག་བུར་དང་སེ་འབྲུ།","གུར་ཀུམ་དང་སྒ།","ཙན་དན་དང་པི་པི་ལིང་།"],"Quoted: 'Brahma's formulas rely on gur-kum and se-bru'; gur-kum-7 and se-bru-8 are the great formulas. "+S+"26")
q("གྲང་ནད་ཕལ་ཆེར་ ག་འདི་ཉམས་པ་ལས་འབྱུང་བའི་ཕྱིར་ སེ་འབྲུ་གྲང་སེལ་གྱི་གཙོ་བོར་བཤད་ག།","ཕོ་བའི་མེ་དྲོད།",["སྙིང་གི་རླུང་།","མཆིན་པའི་མཁྲིས་པ།","གློ་བའི་བད་ཀན།"],"Most cold disease comes from weak stomach fire, and nothing restores it better than se-bru. "+S+"28")
q("སེ་འབྲུའི་སྦྱོར་བ་གྲངས་ག་ཚད་ལས་ གྲང་སེལ་ཕྱེ་མ་ཀུན་གྱི་རྒྱལ་པོ་བཤད་ག།","སུམ་ཅུ།",["བཅུ་གཉིས།","ཉི་ཤུ།","བཞི་བཅུ།"],"The thirty se-bru formulas are called the king of all warming powders. "+S+"28-30")
q("ད་ལིས་ཀྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།","༡༤",["༡༠","༡༢","༣༠"],"Da-lis, the 'minister', has fourteen formulas. "+S+"32")
q("སེ་འབྲུ་གསུམ་པ་དང་ སེ་འབྲུ་བཞི་པའི་སྦྱོར་བ་ནང་ སེ་འབྲུ་གསུམ་པ་ལུ་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སུག་སྨེལ།",["སེ་འབྲུ།","ཤིང་ཚ།","ཕོ་བ་རིས།"],"Se-bru three = se-bru, shing-tsa, pho-ba-ris in equal parts; sug-smel and pippali join in the four. "+S+"28")
q("སེ་འབྲུ་གསུམ་པ་ལུ་ ཁ་རུ་ཚྭ་བསྣན་པའི་སེ་འབྲུ་བཞི་པའི་ཕན་ཡོན་འདི་ག་འདི་ཨིན་ན།","སྦོ་འཁྲོག་ སྐྲན་ མ་ཞུ་བའི་སྐྱུག་པ་སེལ།",["སྙིང་རླུང་དང་མཁལ་རྐེད་ཀྱི་ནད།","མིག་སེར་དང་མ་ཞུ་བ།","རུས་པ་གས་པ་སྦྱོར།"],"Adding khar-tsa relieves bloating, tumour and vomiting from indigestion. "+S+"28")
q("ཚད་ལྡན་སེ་འབྲུ་ལྔ་པ་ནང་ སེ་འབྲུ་ཞོ་བརྒྱད་ལུ་ སྒ་ཞོ་ག་ཚད་སྦྱར་ག།","ཞོ་བཞི།",["ཞོ་གཉིས།","ཞོ་བརྒྱད།","ཞོ་བཅུ་དྲུག"],"Standard se-bru five: se-bru 8 zho, sga 4 zho, pippali 1 handful, shing-tsa and sug-smel half each. "+S+"29")
q("འུ་སུ་ མ་ནུ་ བསེ་ཡབ་ སླེ་ཏྲེས་ཞོ་རེ་རེ་བསྣན་པའི་སེ་འབྲུ་བརྒྱད་པས་ ག་འདི་སེལ་ག།","སྨུག་པོ་གབ་པ།",["ལྷེན་སྐྲན།","དམུ་རྫིངས།","ཆུ་འགགས་པ།"],"That se-bru-eight clears hidden smug-po and bad-kan smug-po. "+S+"29")
q("སེ་འབྲུའི་ཅུར་ནིས་ཟེར་མི་ཕྱེ་མ་འདི་ སྨན་སྣ་ག་ཚད་ལས་སྦྱར་ག།","༡༡",["༨","༡༠","༡༢"],"Se-bru'i cur-nis is an eleven-ingredient powder for indigestion, iron-like growths and cold disease. "+S+"30")
q("ད་ལིས་དྲུག་པ་ལུ་ ཟི་ར་དཀར་པོ་བསྣན་པའི་ད་ལིས་བདུན་པས་ ནད་ག་འདི་སེལ་ག།","སྟོད་ཚ་སྨད་གྲང་གི་རིགས།",["སྙིང་རླུང་།","ཆུ་འགགས་པ།","ཁ་རུ་ཚྭ་ཆེ་བའི་གྲང་རླུང་།"],"Adding white zi-ra to da-lis six treats upper-hot, lower-cold disorders. "+S+"30-31")
q("རྗེའུ་ལྟ་བུའི་རྒོད་མ་ཁའི་སྦྱོར་བ་འདི་ ག་འདི་གི་མེ་དང་མཚུངས་པའི་མིང་བཏགས་ག།","རྟ་གདོང་གི་མེ།",["རྒྱ་མཚོ་ཆེན་པོའི་ཆུ།","རི་རབ་ཀྱི་མེ།","དུས་མཐའི་མེ།"],"Named after the horse-faced fire at the rim of the ocean, which no water can quench, as cold disease cannot escape this formula. "+S+"31-32")
# ---- PDF p.33-41: scattered powders, how to prepare and take powders, pills (chapter 5)
q("ཤིང་ཀུན་གྱི་ཅུར་ནིས་ཕྱེ་མ་ལུ་ བུར་དཀར་ (བུ་རམ) སྲང་ག་ཚད་སྦྱར་ག།","སྲང་བརྒྱད།",["སྲང་བཞི།","སྲང་དྲུག","སྲང་བཅུ་གཉིས།"],"Shing-kun cur-nis uses brown sugar 8 srang with the spice-powder ingredients. "+S+"34")
q("བྱི་ཏང་བདུན་པ་ལུ་ སྲིན་སྨན་ཚུ་ མགོ་སྲིན་ (མགོའི་སྲིན་བུ) ལུ་ ག་དེ་སྦེ་བཏང་ག།","སྣ་ནས་བདུག་ནི།",["ལྟོར་བཏང་ནི།","ཕྱི་ནས་བྱུག་ནི།","མས་ནས་འཇམ་རྩིར་བཏང་ནི།"],"Gut worms: eaten; head worms: fumigated through the nose; rectal worms: enema; skin worms: smeared outside. "+S+"35")
q("ད་ཏྲིག་བདུན་པ་འདི་ ནད་ག་འདི་གཉིས་ཀ་ལུ་བསྔགས་པ་ཨིན་ན།","ཚ་བའི་འཁྲུ་བ་དང་གྲང་བའི་འཁྲུ་བ།",["མིག་ནད་དང་རྣ་བའི་ནད།","མཆིན་པ་དང་མཆེར་པའི་ནད།","རླུང་སྐྲན་དང་རྒྱུ་ལོང་།"],"Da-trig seven is praised for both hot and cold diarrhoea (sugar if hot, jaggery if cold). "+S+"35")
q("ཚ་སེལ་གྱི་ཕྱེ་མ་ཐམས་ཅད་ལུ་ སྨན་རྟ་ཀ་ར་ སྤྱིར་ག་ཚད་འགྱུར་སྦྱར་ག།","དྲུག་འགྱུར།",["གཉིས་འགྱུར།","བཞི་འགྱུར།","བརྒྱད་འགྱུར།"],"General rule: cooling powders take white sugar six-fold; warming powders take jaggery four-fold. "+S+"36-37")
q("གྲང་སེལ་གྱི་ཕྱེ་མ་ཐམས་ཅད་ལུ་ སྨན་རྟ་ག་འདི་ག་ཚད་འགྱུར་སྦྱར་ག།","བུ་རམ་བཞི་འགྱུར།",["བུ་རམ་དྲུག་འགྱུར།","ཀ་ར་བཞི་འགྱུར།","ཀ་ར་ཉིས་འགྱུར།"],"Warming powders: jaggery (bu-ram) four-fold. "+S+"36-37")
q("སྨན་ཚད་ངེས་པར་མ་བཤད་པའི་ཕྱེ་མའི་སྦྱོར་བ་ནང་ རྫས་ཚུ་ག་དེ་སྦེ་སྦྱར་ག།","ཆ་མཉམ།",["ཐམས་ཅད་ཉིས་འགྱུར།","ཀ་ར་རྐྱང་པ།","གཙོ་བོ་ཕྱེད་ཀ།"],"Where no quantity is given, ingredients are taken in equal parts; the first-named chief may be increased. "+S+"36")
q("ཚ་སེལ་གྱི་ཕྱེ་མ་ཚུ་ ག་འདི་དང་དབུལ་དགོ་པ་ཨིན་ན།","ཆུ་བསིལ་ ཡང་ན་བསྐོལ་གྲང་།",["ཆུ་སྐོལ་ཚ་མོ།","ཆང་།","འོ་མ་ཚ་མོ།"],"Cooling powders are taken with cold water (or boiled-then-cooled water); warming ones with hot boiled water. "+S+"37")
q("གྲང་སེལ་གྱི་ཕྱེ་མ་ཚུ་ ག་འདི་དང་དབུལ་དགོ་པ་ཨིན་ན།","ཆུ་སྐོལ་ཚ་མོ།",["གངས་ཆུ།","ཆུ་བསིལ།","འོ་མ་གྲང་མོ།"],"See previous: warming powders go with hot boiled water. "+S+"37")
q("ཐང་ རིལ་བུ་ ཕྱེ་མ་གསུམ་ལས་ ལུས་ནང་ལུ་ཞུ་བ་མྱུར་ཤོས་འདི་ག་འདི་ཨིན་ན།","ཐང་།",["རིལ་བུ།","ཕྱེ་མ།","ཐལ་སྨན།"],"Decoction is quickest, powder intermediate, pill slowest. "+S+"37")
q("སྨན་གཏོང་བའི་དུས་སུ་ ཟས་ག་འདི་སྤང་དགོ་པ་ཨིན་ན།","རུལ་པོ་དང་སྐྱུར་པོ་ སྔོ་ངད་ཅན།",["འཇམ་པོ་དང་དྲོ་བ།","སྣུམ་པོ་དང་ཚ་མོ།","ཆུ་དང་འོ་མ།"],"Avoid rotten, sour and raw-smelling food (hard to digest) when taking medicine. "+S+"37")
q("ཞི་བྱེད་སྨན་གྱི་སྡེ་ཚན་ནང་ རིལ་བུའི་སྡེ་ཚན་འདི་ རིམ་པ་ག་ཚད་པ་ཨིན་ན།","གསུམ་པ།",["དང་པོ།","གཉིས་པ།","བཞི་པ།"],"Pacifying groups run: decoction, powder, pill, paste, medicated butter; the pill draws out what decoction and powder left. "+S+"37")
q("བྱ་ཁྱུང་ལྔའི་རིལ་བུ་ནང་ རུས་པ་དང་འདྲ་བའི་སྨན་འདི་ག་འདི་ཨིན་ན།","རུ་རྟ།",["ཨ་རུ་ར།","ཤུ་དག་ནག་པོ།","གླ་རྩི།"],"Five-garuda pill: bi-sha = heart, la-tsi = blood, ru-rta = bone, shu-dag = sinew, a-ru-ra = flesh. "+S+"38")
q("ཁྱུང་ལྔའི་རིལ་བུ་འདི་ ནད་ཁྱད་པར་ག་འདི་གཉིས་འཇོམས་པའི་མཆོག་ཨིན་ན།","ཆུ་སེར་དང་མཛེ་ནད།",["མིག་སེར་དང་སྐྲན།","རླུང་ཚད་དང་འཁྲུ་བ།","ཁྲག་སྐྱུགས་དང་སྣ་ཁྲག"],"Besides spirit-borne pains, it is best for chu-ser and leprosy. "+S+"38")
q("ཁྱུང་ལྔ་ལུ་ གུ་གུལ་བསྣན་པའི་ཕན་ཡོན་འདི་ག་འདི་ཨིན་ན།","གག་ལྷོག་ གཉན་གཟེར་ ས་གདོན།",["སྙིང་རླུང་།","དམུ་རྫིངས།","སྐྲན་ཚུ།"],"Guggul added: relieves gag-lhog, gnyan-gzer and earth-spirit illness; da-lis for 'skya-rbab', shing-kun for cold rlung. "+S+"39-40")
q("ཁྱུང་ལྔ་ཁ་སྒྱུར་དང་བཅས་པའི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།","༩",["༥","༧","༡༣"],"The five-garuda pill and its taste-adjusting variants make nine formulas; scattered pills add thirteen. "+S+"38")
q("ཚྭ་རིགས་དང་ཚ་བ་གསུམ་ འབྲས་བུ་གསུམ་ བུ་རམ་གྱིས་དྲིལ་བའི་རིལ་བུ་འདི་ ནད་ག་འདི་ཐལ་བར་རློག་ག།","ལྷེན་སྐྲན་ མངལ་སྐྲན་ ཁྲག་སྐྲན།",["མིག་སེར་ ཤ་མདངས་སེར་པོ།","སྐད་འགགས་ གྲེ་བ་སྐམ་པ།","སྙིང་རླུང་ གློ་ནད།"],"The salt pills (rgya-tsa, rgyam-tsa, etc., with three hots and three fruits, jaggery) dissolve spleen, uterine and blood tumours. "+S+"41")
# ---- PDF p.42-50: pills (cont.), medicinal paste (lde-gu, chapter 6), medicated butter (chapter 7)
q("རིལ་བུའི་སྦྱོར་བ་ཆ་ཚང་ (ཁྱུང་ལྔ་ཁ་སྒྱུར་དགུ་དང་ ཁ་འཐོར་བཅུ་གསུམ་བསྡོམས་པ) ག་ཚད་ཨིན་ན།","༢༢",["༡༣","༡༨","༢༥"],"Nine five-garuda variants + thirteen scattered pills = 22 pill formulas. "+S+"44")
q("ལྡེ་གུའི་སྦྱོར་བ་ཆ་ཚང་ (ཚ་སེལ་དང་གྲང་སེལ་བསྡོམས་པ) ག་ཚད་ཨིན་ན།","༢༠",["༡༥","༡༨","༢༥"],"Fifteen cooling + five warming medicinal pastes = 20. "+S+"48")
q("གྲང་སེལ་གྱི་ལྡེ་གུའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག།","༥",["༣","༡༠","༡༥"],"Warming pastes: iron-powder-eight, mthing-shun, shing-tsa-four, manu-eight and se-bru-ten. "+S+"47-48")
q("ལྡེ་གུ་བཟོ་བའི་སྐབས་ བུ་རམ་ལུ་ ག་དེ་སྦེ་བརྩམས་ནི་ཨིན་ན།","ཆུར་གདུས་ཏེ་མར་གྱི་ལྦུ་བ་དང་སྙིགས་མ་ཕྱུང་།",["ཆུ་མེད་པར་སྐམ་པོ་བཏགས།","ཆང་གི་ནང་བཙོས་ཏེ་སྦྲང་བསྣན།","འོ་མ་ཆེ་བའི་ནང་སྦྱར།"],"Honey has its water removed; jaggery is dissolved in water and the froth and dregs of the butter are removed before mixing. "+S+"47")
q("ལྡེ་གུ་འདི་ ག་དུས་ལུ་བསྟེན་དགོ་པ་ཨིན་ན།","ཐོ་རངས་ཟས་མ་ཟོས་པའི་སྐབས་ཕོ་བའི་བད་ཀན་བྱང་བའི་དུས།",["ཉིན་གུང་ཟས་ཟོས་རྗེས་ལུ།","ནུབ་མོ་ཉལ་བའི་སྔོན་ལུ།","ཟས་དང་མཉམ་དུ།"],"Take it at dawn, before food, when stomach bad-kan has cleared and the medicine is strongest. "+S+"48")
q("གསལ་བྱེད་བདུན་པ་ (འབྲས་བུ་གསུམ་ ཨ་བ་ ལྕགས་ཕྱེ་ གོ་སྙོད་ ཤིང་མངར) ཀྱི་ལྡེ་གུས་ནད་ག་འདི་འཇོམས་ག།","མིག་གི་དམར་ཚག་དང་རབ་རིབ།",["གློ་བའི་རྣག་དང་ལུད་པ།","སྐྱུག་པ་དང་མགོའི་ནད།","ཟླ་མཚན་འཛག་པ།"],"The gsal-byed seven paste treats eye diseases (red inflammation, blurred vision). "+S+"45")
q("མཚལ་ རྒྱ་སྐྱེགས་ དོམ་མཁྲིས་ཀྱི་ལྡེ་གུས་ ཅི་གཅོད་ག།","ཟླ་མཚན་འབྱམས་ནས་འཛག་པ།",["གློ་ནད་དང་འཁྲུ་བ།","མིག་ཚག་དང་རབ་རིབ།","ཆུ་སེར་དང་པགས་ནད།"],"This paste stops continual excessive menstrual bleeding. "+S+"45-46")
q("ཆ་བསྐྱེད་ལྕགས་ཕྱེ་སྤོས་དཀར་བརྒྱད་པའི་ལྡེ་གུས་ནད་ག་འདི་འཇོམས་ག།","མིག་སེར་ སྐྱ་རྦབ་ གཞང་འབྲུམ།",["ལུད་པ་དང་རྣག་ཁྲག།","ཆུ་སྲི་དང་མཁལ་ནད།","དབུགས་མི་བདེ་བ།"],"Iron-powder/spos-dkar eight paste: eye jaundice, skya-rbab and gzhang-'brum. "+S+"46")
q("ཏིག་ཏའི་སྨན་མར་ནང་ རབ་ཀྱི་སྦྱོར་བ་འདི་ ཏིག་ཏ་ག་ཚད་པ་ཨིན་ན།","བདུན་པ།",["དགུ་པ།","བཅུ་གསུམ་པ།","བཅོ་ལྔ་པ།"],"Tigta medicated butter: nine-ingredient base; best = tigta seven, middle = thirteen, lowest = fifteen. "+S+"49")
q("ཏིག་ཏ་བཅུ་གསུམ་པའི་སྨན་མར་གྱིས་ནད་ག་འདི་སེལ་ག།","མཛེ་ནད་ ཤ་བཀྲ་ མེ་དབལ།",["མཆིན་པ་ མཁྲིས་པ་ སྙིང་ཚ་རྙིང་པ།","མིག་འགྲིབ་ རབ་རིབ།","གློ་ནད་ རུས་རླུང་།"],"Tigta thirteen butter treats leprosy, vitiligo, skin sores, abscess, rash, dizziness and thirst. "+S+"48-49")
# ---- PDF p.50-59: medicated butter (cont.), ash medicine (chapter 8)
q("སེང་ལྡེང་དགུ་པའི་སྨན་མར་ནང་ ཆུ་སེར་སྨན་གསུམ་འདི་ག་འདི་ཨིན་ན།","སྤོས་དཀར། ཐལ་ཀ་རྡོ་རྗེ། སོ་མ་ར་ཛ།",["ཏིག་ཏ། ཧོང་ལེན། བ་ཤ་ཀ","ཙན་དན། གུར་ཀུམ། ག་བུར།","སྒ། པི་པི་ལིང་། ཕོ་བ་རིས།"],"Seng-ldeng nine: spos-dkar, thal-ka rdo-rje and so-ma-ra-dza are the three 'chu-ser medicines'; used for leprosy, boils and chu-ser. "+S+"52")
q("སྨན་མར་གྱི་སྦྱོར་བ་ཆ་ཚང་ (ཚ་སེལ་བཅུ་བཞི་དང་གྲང་སེལ་དགུ་བསྡོམས་པ) ག་ཚད་ཨིན་ན།","༢༣",["༡༤","༡༨","༢༠"],"14 cooling + 9 warming medicated butters = 23. "+S+"54")
q("སྨན་མར་གྱི་ཁུ་བ་དྭངས་མ་ཆུ་བྲེ་གསུམ་དུ་བསྡུས་ཏེ་ བཞོས་ཐོག་འོ་མ་ག་ཚད་བླུགས་ག།","བྲེ་བཞི།",["བྲེ་གཅིག།","བྲེ་གསུམ།","བྲེ་དྲུག"],"Concentrate the decoction to three bre of water, add four bre of fresh milk, stir and cook until the water is absorbed into the milk. "+S+"55")
q("གྲང་སེལ་གྱི་སྨན་མར་ལུ་ ག་འདི་གི་མར་རྙིང་པ་སྦྱར་ག།","འབྲི་དང་ལུག་གི་མར་རྙིང་པ།",["བ་དང་མཛོ་མོའི་མར་གསར་པ།","བ་ཡི་མར་ཁུ་ཚ་མོ།","ཞོ་དང་སྦྲང་རྩི།"],"Cooling butters use fresh cow/dzo-mo butter; warming butters use old female-yak or sheep butter. "+S+"55")
q("སྨན་མར་ཆུ་མ་ཆོད་པའི་སྐབས་ གནོད་པ་ག་འདི་འབྱུང་ག།","ཕོ་བས་མི་ཆུན་ཞིང་ནུས་པ་ཆུང་།",["ནུས་པ་ཚིག་འགྲོ།","མར་འཁྱགས་མི་ཐུབ།","སྨན་རྫས་ཆད།"],"Under-cooked butter is not tolerated by the stomach and is weak; over-cooked butter burns its potency. "+S+"55")
q("སྨན་མར་ཆུ་ཆོད་པའི་ཚད་ཀྱི་རྟགས་འདི་ག་འདི་ཨིན་ན།","མེ་ལ་བཅུག་པའི་ཚེ་ཚེག་སྒྲ་མེད་ཅིང་ཚིགས་མ་རིལ་བུར་དྲིལ་དུ་བཏུབ་པ།",["མར་ཁ་དོག་ནག་པོར་འགྱུར་བ།","ཚེག་སྒྲ་ཆེ་ཞིང་ཚིགས་མ་ཚིག་པ།","ཆུ་བྲེ་བཅུ་ཚུན་ཚད་འཐོན་པ།"],"Done when it makes no crackling on the fire and the residue can be rolled into a ball. "+S+"55")
q("སྨན་མར་མ་ཞུ་བའི་སྐབས་ཐང་ག་འདི་བཏང་ག།","རྒྱམ་ཚྭ་བཞི་ཐང་།",["ཏིག་ཏ་གསུམ་ཐང་།","ཙན་དན་གསུམ་ཐང་།","ཨ་རུ་བཞི་ཐང་།"],"If butter is not digested, give the four-rgyam-tsa decoction (rgyam-tsa, a-ru, sga, pippali). "+S+"55")
q("ཨ་བར་སྐྱུར་གསུམ་དང་རྩ་བ་ལྔ་བསྲེས་པའི་སྨན་མར་ལུ་ མིང་ག་འདི་བཏགས་ག།","འབའ་སམ།",["བཟང་པོ་ལྔ།","རིན་ཆེན་ཞགས་པ།","ཀྲི་ཀ་ཧན།"],"Three fruits + five roots in butter is 'ba'-sam', praised for diseases of the upper and lower body. "+S+"53-54")
q("སྒོག་སྐྱའི་སྨན་མར་ (སྒོག་སྐྱ་སྲང་བརྒྱད་དང་འབྲི་མར་ཆ་མཉམ) འདི་ ཞག་བཅུ་གཉིས་ཀྱི་རིང་ ག་འདི་གི་གསེབ་ལུ་བཞག་ག།","ནས་ཀྱི་གསེབ།",["སའི་འོག།","ཆུའི་ནང་།","ཁ་བའི་ནང་།"],"Garlic butter is kept twelve days in a heap of barley to build potency; it clears rlung diseases and serves as a life-extending essence. "+S+"53")
q("བ་སྤྲུའི་སྨན་མར་ (བ་སྤྲུ་ པི་པི་ལིང་གི་རྩ་བ་ འབྲི་མར་) ནད་ག་འདི་ལུ་ཕན་ག།","བུད་མེད་བུ་མི་འབྱུང་བ་དང་སྐྱིགས་བུའི་ནད།",["མཛེ་ནད་དང་ཤ་བཀྲ།","མིག་སེར་དང་རབ་རིབ།","གློ་རྣག་དང་ལུད་པ།"],"Ba-spru butter helps women who cannot conceive and treats hiccup. "+S+"53")
q("ཐལ་སྨན་གྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།","༡༣",["༧","༡༠","༡༥"],"Ash medicine: three general (sharp, mild, medium) plus specific cong-zhi and scattered formulas = 13. "+S+"56")
q("ཐལ་སྨན་ ཁཎྜ་ སྨན་ཆང་གསུམ་ནང་ གྲང་བའི་ནད་ལུ་མཆོག་འདི་ག་འདི་ཨིན་ན།","ཐལ་སྨན།",["ཁཎྜ།","སྨན་ཆང་།","སྨན་མར།"],"Ash medicine is best for cold disease, khanda (candy) for hot disease, wine for rlung with bad-kan or mkhris. "+S+"55")
q("ཐལ་སྨན་ ཁཎྜ་ སྨན་ཆང་གསུམ་ནང་ རླུང་ནད་དང་བད་ཀན་མཁྲིས་པ་དང་ལྡན་པ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།","སྨན་ཆང་།",["ཐལ་སྨན།","ཁཎྜ།","ལྡེ་གུ།"],"See previous. These three were set apart and kept secret. "+S+"55")
q("ཐལ་སྨན་བསྲེག་པའི་སྐབས་ རྫ་མ་ལུ་སྨན་བླུགས་ཞིནམ་ལས་ ཁ་ག་དེ་སྦེ་བཅད་དགོ་པ་ཨིན་ན།","དུ་བ་མི་འཆོར་བར་ཁ་བཅད།",["དུ་བ་འཆོར་བའི་ཁ་གདོད།","ཁ་སྒོ་ཕྱེ་ཏེ་བཞག།","ཁ་ཆུ་རྐྱང་པས་བཅད།"],"The unused clay pot is sealed so no smoke escapes, then burned completely; the ash is cooled and ground. "+S+"57")
q("ཅོང་ཞི་འཕྲུལ་གྱི་ཐལ་སྨན་ཆུང་ངུ་བསྲེག་པའི་སྐབས་ ཚོས་པའི་ཚད་འདི་ག་འདི་ཨིན་ན།","མུ་ཟི་སེར་པོའི་དྲི་མ་སངས་པ།",["ཐལ་བ་དཀར་པོར་གྱུར་པ།","མེ་མདངས་སེར་པོར་འགྱུར་བ།","འཐལ་སྒྲ་ཆེ་བ།"],"Cong-zhi 'phrul small ash is done when the smell of the yellow mu-zi is gone. "+S+"58")
# ---- PDF p.59-68: precious ash, cinnabar ash, bone ash, khanda (chapter 9), medicinal wine (chapter 10)
q("གསེར་ཐལ་བཟོ་བའི་སྐབས་ དང་པོ་གསེར་ག་དེ་སྦེ་བརྡུང་དགོ་པ་ཨིན་ན།","སྦྲང་མའི་གཤོག་པ་ཙམ་སྲབ་པར་བརྡུང་།",["སྲན་མའི་ཚད་མཐུག་པོར་བརྡུང་།","རྡོ་ཕྱེ་ཙམ་ཞིབ་པར་བརྡར།","ཆུ་ནང་ཚ་པོར་ཞུན་གཏོང་།"],"Gold is first beaten as thin as a bee's wing, then ground fine and mixed with tsa-la, black mu-zi and zar-ma before roasting. "+S+"60")
q("མཚལ་ཐལ་བསྲེག་པའི་སྐབས་ རླངས་པ་ཤོར་དུ་མི་རུང་བ་འདི་ ཅིའི་ཕྱིར་ཨིན་ན།","བྱེད་མཁན་ལུ་མཛེ་སོགས་འབྱུང་སྲིད་པའི་ཕྱིར།",["ཐལ་སྨན་གྱི་ཁ་དོག་འགྱུར་བའི་ཕྱིར།","ཆུ་ཚང་མ་སྐམ་འགྲོ་བའི་ཕྱིར།","སྣོད་འགམ་འཁྱག་པའི་ཕྱིར།"],"The vapour of cinnabar can cause leprosy-like illness in the worker, so the joints are sealed with ash and sand. "+S+"61")
q("མཚལ་ཐལ་བསྲེག་པའི་ཚོས་ཚད་འདི་ག་འདི་ཨིན་ན།","འོག་མའི་མཚལ་གྱི་གཤམ་མདོག་སྐྱ་བོར་འགྲོ་བ།",["རླངས་པ་དམར་པོར་འཐོན་པ།","མཚལ་ཐམས་ཅད་ནག་པོར་འགྱུར་བ།","ཆུ་ཚང་མ་སྐམ་ནས་ཁྱེབས་འཐོན་པ།"],"Fire is stopped when the powder in the lower vessel turns bluish grey; it is then bound with mercury. "+S+"61")
q("རུས་ཐལ་ (ཤ་རུ་ དུང་ འགྲོན་བུ་ ཐོད་པ་) ཚུ་ སོལ་མེས་ག་ཚད་ཀྱི་བར་དུ་བསྲེག་དགོ་པ་ཨིན་ན།","དཀར་པོར་མ་སོང་གི་བར།",["ནག་པོར་མ་སོང་གི་བར།","དམར་པོར་མ་སོང་གི་བར།","སྐྱ་བོར་མ་སོང་གི་བར།"],"Bone, conch and skull ash are roasted in a charcoal fire until they have turned white. "+S+"61")
q("ཅོང་ཞི་རྒོད་བཏུལ་ཐལ་བ་བཟོ་བའི་ཚེ་ ཅོང་ཞི་དཀར་པོར་སོང་ཞིནམ་ལས་ ག་འདི་ནང་བསྐྱུར་ག།","ཆང་ ཡང་ན་དར་བ།",["ཆུ་གཙང་མ།","འོ་མ་ཚ་མོ།","སྦྲང་རྩི།"],"Calcite is roasted white and dropped in wine until the crackling stops and the smell is gone; it then turns to powder. "+S+"61")
q("ཁཎྜའི་སྡེ་ཚན་གྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།","༡༧",["༡༠","༡༢","༡༥"],"Khanda: 7 formulas with allies, 9 scattered, and 1 multi-ingredient worm remedy = 17. "+S+"62-65")
q("ཧོང་ལེན་དང་ཆུ་རུག་པའི་ཁཎྜ་ (བདུད་རྩི་ཟབ་བུ) འདི་ གཅེས་སྤྲས་ག་འདི་ལུ་མཆོག་ཨིན་ན།","བཤལ་སྨན།",["སྐྱུགས་སྨན།","སྣ་སྨན།","ཐལ་སྨན།"],"A gentle purgative khanda that does not cause vomiting, nausea or heavy diarrhoea, usable in any season and at any age. "+S+"63-64")
q("མི་དོམ་ ཕག་མཁྲིས་ གླང་མཁྲིས་ གཡག་མཁྲིས་ལ་སོགས་པའི་མཁྲིས་སྣའི་ཁཎྜ་ལུ་ གུར་ཀུམ་ཁ་ཚར་བཏབ་པ་འདིས་ ག་འདི་གཅོད་ག།","སྣ་ཁྲག་ གློ་ཁྲག་ མངལ་ཁྲག་དང་ཁྲག་ཏུ་འཁྲུ་སྐྱུག།",["མིག་ནད་དང་རབ་རིབ།","མཛེ་ནད་དང་ཤ་བཀྲ།","གཟེར་བ་དང་རླུང་ཚད།"],"Mixed galls khanda with gur-kum stops nose, lung and uterine bleeding and blood vomiting/diarrhoea. "+S+"63")
q("བཅད་འབྱོར་ཆེན་མོའི་ཁཎྜ་ནང་ཚུད་མི་བཅད་འབྱོར་གསུམ་འདི་ག་འདི་ཨིན་ན།","ཡུ་གུ་ཤིང་། སྟག་ཤ། རྒུ་དྲུས།",["བྲག་ཞུན། ཨ་རུ་ར། བ་ཤ་ཀ","གླ་རྩི། ག་དུར། ཏིག་ཏ","ཧོང་ལེན། ཆུ་རུག། སྤང་རྒྱན"],"The three 'cut-find' herbs in the great khanda are yu-gu-shing, stag-sha and rgu-drus, with re-skon, etc.; it heals wounds of flesh, bone and head. "+S+"62-63")
q("ཁཎྜ་ཚོས་པའི་ཚད་འདི་ག་འདི་ཨིན་ན།","ཁུ་བ་ཐིགས་པ་གཅིག་རྡོ་སྟེང་བླུགས་ཏེ་གྲང་བའི་ཚེ་དྲིལ་དུ་བཏུབ་པ།",["ཚེག་སྒྲ་ཆེ་ཞིང་ཁུ་བ་ཆུ་ལྟར་འཕྲིན་པ།","ཆུ་ཚང་མ་སྐམ་ནས་ཐལ་བར་འགྱུར་བ།","མེ་མདངས་སེར་པོར་འགྱུར་བ།"],"A drop on a stone that can be rolled into a ball when cool means the khanda is cooked; the burnt edge is not used. "+S+"65")
q("སྨན་ཆང་གི་སྡེ་ཚན་གྱི་སྦྱར་ཐབས་ནང་གསེས་ག་ཚད་ཡོད་ག།","༣",["༢","༤","༥"],"Wine: for rlung-bad-kan cold, for hot rlung-mkhris mixtures, and for cold rlung. "+S+"65")
q("སྦྲང་ཆང་ནང་ཆུ་སེར་རླུང་དང་ལྡན་པ་ལུ་ བུ་རམ་བསྣན་པའི་སྦྲང་ཆང་འདི་ག་འདི་ཨིན་ན།","ཁུག་པ།",["རྐྱང་པ།","ཡོངས་རྫོགས།","པུཥྤ་སྦྲང་ཆང་།"],"Plain honey wine; khug-pa adds jaggery for chu-ser with rlung; yongs-rdzogs adds seng-ldeng for hot chu-ser; flower wine uses flowers. "+S+"66")
q("སྦྲང་ཆང་རྐྱང་པ་བཟོ་བའི་སྐབས་ སྦྲང་རྩི་བྲེ་གང་ལུ་ ཆུ་ག་ཚད་བསྲེས་ནས་བསྐོལ་ག།","བྲེ་དྲུག",["བྲེ་གཅིག","བྲེ་གསུམ","བྲེ་བཅུ"],"Plain honey wine: one bre honey in six bre water, boiled, skimmed, reduced and re-diluted. "+S+"66")
q("སྨན་ཆང་མནན་ཏེ་ ཞག་ག་ཚད་དྲོ་སར་བཞག་ཞིནམ་ལས་ལངས་པ་འདི་ བསྟེན་ག།","ཞག་གསུམ།",["ཞག་གཅིག","ཞག་བདུན","ཞག་བཅུ་གཉིས།"],"The wine is covered and kept warm for three days until the sour smell and froth rise. "+S+"66-67")
q("གཟེ་ཆང་ (གཟེ་མ་ནས་དང་བསྲེས་པའི་ཆང་) གིས་ ནད་ག་འདི་ལུ་ཕན་ག།","རུས་ཚིགས་དང་མཁལ་མའི་རླུང་དང་ཆུ་སེར།",["མིག་དང་རྣ་བའི་ནད།","སྙིང་དང་གློ་བའི་ཚ་བ།","མཆིན་པའི་ཁྲག་ནད།"],"Gze-chang (gze-ma with barley, sweetened with gze-ma water) treats bone-joint and kidney rlung and chu-ser. "+S+"68")
# ---- PDF p.69-77: wine for cold rlung, precious-medicine chapter 11, mercury (dngul-chu) preparation
q("ཟན་ཆང་གི་སྦྱོར་བ་ཡོངས་སུ་ གང་ལ་མཐོང་ཕན་ཆེ་ཤོས་ཨིན་ན།","གྲང་རླུང་དང་མཁལ་རྐེད་གཟེར་བ།",["ཚ་བའི་མིག་ནད།","མཁྲིས་པའི་ཁྲག་འཛག་པ།","སྙིང་གི་ཚ་བ།"],"Zan-chang (with ra-mnye, lca-ba, gze-ma lcam-pa, jaggery, spices and butter) removes cold rlung, especially kidney and waist pain. "+S+"68")
q("སྲོ་ལོའི་ཆང་སྦྱོར་འདི་ ནད་ག་འདི་སེལ་ག།","གློ་ཚད་དང་རླུང་ལྡན།",["མཆིན་ནད་དང་གཅོང་།","ཆུ་སེར་དང་དམུ་ཆུ།","རྒྱུ་གཟེར་དང་མཛེ།"],"Barley (sro-lo) soaked in water and added to barley wine removes lung heat disorders mixed with rlung. "+S+"68")
q("རིན་པོ་ཆེའི་སྡེ་ཚན་ནི་ཞི་བྱེད་ཀྱི་སྡེ་ཚན་གྱི་གྲངས་ལྟར་ ག་ཚད་པ་ཨིན་ན།","དགུ་པ།",["བརྒྱད་པ།","བཅུ་པ།","བདུན་པ།"],"The precious-medicine group is the ninth pacifying group (chapter 11), called the king of all pacifying medicines. "+S+"70")
q("རིན་པོ་ཆེའི་སྦྱོར་བ་འདི་ཞི་བྱེད་གཞན་ཀུན་གྱི་ ག་འདི་ཨིན་ན།","ལོག་གནོན།",["ཐོག་མའི་གཞི།","ཚ་སེལ།","བརྟན་སྦྱོར།"],"It is the 'reverse-suppressor' for cases where decoctions, powders, pills, pastes and butters, taken again and again, fail to clear the disease. "+S+"70")
q("རིན་པོ་ཆེའི་སྦྱོར་བ་ཚ་སྦྱོར་གྱི་ཁྲོད་ དངོས་ཟད་བཞི་པོ་འདི་ག་འདི་ཨིན་ན།","གསེར། དངུལ། ཟངས། ལྕགས།",["གསེར། མཚལ། ཅོང་ཞི། མུ་ཟི།","དངུལ། ཟངས། སྦྲང་རྩི། ཤ་རུ།","ལྕགས། རྒྱ་ཚྭ། ཨ་རུ། བ་བླ།"],"The warm precious preparation uses gold, silver, copper and iron beaten thin, mixed with mercury and muzi. "+S+"71")
q("རིན་ཆེན་ཚ་སྦྱོར་རིལ་བུ་འདི་ སྲན་མ་ག་ཚད་ཙམ་དུ་དྲིལ་དགོས་ཀྱི་ཡོད་ག།","སྲན་མ་འཕོས་པ་ཙམ།",["བྲེ་ལོ་ཙམ།","སྲན་མ་ཆེན་པོ་ཙམ།","ནས་རྡོག་ཙམ།"],"The pill is rolled about the size of a swollen (sprouted) pea after about five days of fine grinding. "+S+"72")
q("རིན་ཆེན་རིལ་བུ་ཐོ་རངས་ལུ་ ལྔ་བདུན་དགུ་ཅེས་ཟེར་མི་འདི་གིས་ག་འདི་སྟོན་ག།","རིལ་བུའི་གྲངས་རིམ་པས་ཆ་བསྐྱེད་པ།",["ཞག་གི་གྲངས།","སྨན་ཆུའི་བྲེ་གྲངས།","ཆང་གི་སྐྱེད་ཚད།"],"The pill count is raised stepwise as five, seven, nine, pushed with wine on an early morning. "+S+"73")
q("རིན་ཆེན་གྲང་སྦྱོར་གྱི་བསྟེན་ཐབས་ཀྱི་རྣམ་པ་ག་ཚད་ཡོད་ག།","དགུ།",["བདུན།","བཅུ།","ལྔ།"],"Nine steps of use: remove the smear, remove poison, smooth-seeking, nose-leading, dissolve, open the vein mouth, vessel-opening, external guarding, strengthening. "+S+"73")
q("དངུལ་ཆུའི་བསྟེན་ཐབས་ནང་ ཚ་བ་གསུམ་དང་དངུལ་ཆུ་གཉིས་ཀྱི་གཡའ་འདོན་ཐབས་ལུ་ ག་འདི་ནང་བླུག་ནས་མཉེ་སྲུབ་བྱེད་ག།","བྱ་བའི་ཁུག་མ་ཡང་ན་ཁ་ཤའི་ཁུག་མ།",["ཟངས་ཀྱི་ཀོང་བུ།","རྡོ་ཡི་སྣོད།","ཤིང་གི་ཡོ་བྱད།"],"Mercury and the three hot spices are rubbed in a sealed hide or fleece bag until the dross appears. "+S+"73")
q("དངུལ་ཆུའི་གཡའ་ཕྱི་བའི་ཚེ་ ཀྵ་ར་རྣམ་པ་ལྔའི་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སྦྲང་རྩི།",["མིའི་དྲི་ཆུ།","ཚ་ལའི་ཆུ།","ཤིང་ཏོག་སྐྱུར་པོའི་ཆུ།"],"The five alkaline washes are human urine, salt-ash water, sour-fruit water and similar; honey is not among them. "+S+"73")
q("དངུལ་ཆུའི་སྣོད་བཏང་བའི་ཚེ་ ཟངས་ཀྱི་ཐལ་བ་བསྡེབ་པའི་ཕྱིར་དོན་ག་འདི་ཨིན་ན།","ལུས་ཀྱི་བ་སྤུའི་ཁུང་བུ་ནས་དངུལ་ཆུ་མི་འཛག་པའི་ཕྱིར།",["མིག་གི་མཐོང་བ་གསལ་བའི་ཕྱིར།","རྒྱུ་མཁྲིས་གཅོད་པའི་ཕྱིར།","རྩ་བའི་ཚ་བ་ཐུང་བའི་ཕྱིར།"],"Without copper ash the mercury does not settle in the body and leaks through the hair pores. "+S+"74")
q("དངུལ་ཆུའི་ཕྱི་སྲུང་ལུ་ ཚ་བ་ཅན་ལུ་ག་འདི་གི་མར་བྱུག་ག།","རྩི་མར།",["ཏིལ་མར།","ཁྱི་མར།","ནུ་མར།"],"External guarding: cold-natured patients are rubbed with sesame oil, hot-natured with butter, to close the hair pores. "+S+"74")
q("དངུལ་ཆུའི་སྦྱོར་བ་ཆིག་ཐུབ་ཀྱི་རྩ་བའི་ཁྲོད་ ཕྲུ་གུ་སྐྱེ་རྒྱུན་གཅོད་པའི་ཞར་བྱུང་སྦྱོར་བ་ལུ་ ག་འདི་མི་ཚུད་ག།","ཨ་རུ་ར།",["གསེར་མ་བཏུལ་བ།","རྒྱ་རུ།","སྟག་གི་ཤ།"],"The birth-cut recipe uses gold, rgya-ru, rgya-skyegs, Chinese salt, snake poison, tiger flesh, bultog and mule dung; arura is not part of it. "+S+"76")

w("ཞི་བྱེད་ཀྱི་སྡེ་ཚན་བཅུ་པོ་ག་འདི་ག་འདི་ཨིན་ན། མཚན་ཁོ་ན་བརྩི་དགོ།","The commentary treats the pacifying medicines in groups: decoctions, powders, pills, pastes (lde-gu), medicated butter, ash, khanda, medicinal wine, precious medicines (ninth) and a final group; a candidate should name the groups in order and say in one line what each is (a Drungtsho to confirm the exact tenth group).")
w("སྨན་ཐང་བཙོ་བའི་ཚུལ་ དང་ཐང་བཙོ་བའི་ཚད་ བཤད་དགོ།","Describe decoction making: the herbs are coarsely ground, soaked, boiled in water and reduced to a stated fraction (the book gives the reduction and temperature rules); cooling decoctions are 54 and warming 23, a total of 77. Give the rule for taking it warm or cool by disease type.")
w("ཕྱེ་མའི་སྦྱོར་བ་ཚུའི་རྣམ་པ་དང་ཕྱེ་མ་བཟོ་བའི་ཚུལ་ ཚུ་བཤད་དགོ།","Powders: 96 cooling powders (13+42+10+31) with the main ingredient sets; grind fine, mix with a vehicle such as sugar or honey in the given ratio, and give in the stated dose with warm or cool water.")
w("རིལ་བུ་དང་ལྡེ་གུ་གི་སྦྱོར་ཚུལ་ ཁྱད་པར་བཤད་དགོ།","Pills (22) are rolled to size from fine powder bound with a binding liquid; pastes (lde-gu, 20 = 15+5) are cooked with jaggery or honey into a thick paste. Compare their making, use and the disease types they suit.")
w("སྨན་མར་གྱི་སྦྱོར་བ་དང་བཟོ་ཐབས་ བཤད་དགོ།","Medicated butter (23 = 14+9): butter is cooked with the herb decoction and the herb powder until the water is gone and the signs of readiness appear; describe the signs, the dose and the cases for which it is used.")
w("ཐལ་སྨན་བཟོ་བའི་སྐབས་ ཐལ་བ་ཚུ་ ག་དེ་སྦེ་བསྲེག་དགོ་པའི་ཚུལ་ བཤད་དགོ། (གསེར་ མཚལ་ རུས་པ་ ཅོང་ཞི་)","Ash (13): gold is beaten thin and roasted with tsa-la and mu-zi; cinnabar is roasted in a sealed vessel until the lower powder turns bluish grey (the vapour is harmful); bone, conch and skull ash are roasted white; calcite is roasted white and quenched in wine.")
w("ཁཎྜའི་སྦྱོར་བ་དང་ཁཎྜ་བཟོ་ཚུལ་ ཚོས་པའི་ཚད་ བཤད་དགོ།","Khanda (17 formulas): the decoction is cooked down with sugar or jaggery; ready when a drop on a stone sets and can be rolled when cool; the burnt edge is not used. Give examples of uses.")
w("སྨན་ཆང་གི་རྣམ་པ་དང་ བཟོ་ཐབས་ བཤད་དགོ།","Medicinal wine: honey wine (1 bre honey to 6 bre water, kept covered and warm for 3 days), bur-chang, ma-chang, gze-chang and bone wine, with the diseases each treats; barley/zan wine for cold rlung.")
Q = []
rng = random.Random(20261206)
for i, (stem, right, wrong, exp) in enumerate(D):
    opts = [right] + list(wrong)
    rng.shuffle(opts)
    Q.append(dict(key=f"TM8_{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(right),
                  exp=exp + " (Claude's answer: a Drungtsho must check it.)", issues=ISS))
for i, (stem, model) in enumerate(W):
    Q.append(dict(key=f"TD8_{i + 1}", new=True, type="descriptive", marks=3, topic=TOPIC, stem=stem + " (སྐུགས་ ༣)",
                  key_points=[("Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude's outline is only a guide)", 3)],
                  model="Outline (Claude, to be confirmed by a Drungtsho): " + model, issues=ISS))

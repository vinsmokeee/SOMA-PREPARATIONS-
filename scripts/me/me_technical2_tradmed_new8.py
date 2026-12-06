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
    {"title": "Section Kha: Written questions (སྡེ་ཚན་ཁ)", "type": "descriptive", "count": 9, "marks_each": 3, "answer_any": None},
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

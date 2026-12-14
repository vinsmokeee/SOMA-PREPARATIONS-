"""ME Technical Paper II (General Subject Knowledge), TRADITIONAL MEDICINE (Sowa Rigpa): NEW questions, batch 2.
Written by Claude (not from a real paper). Built from a small table of core textbook facts that Claude is confident of
(tastes and elements, humours and poisons, element qualities, body constituents, sub-types of the humours with their seats,
eight potencies, ages, treatment order), asked from several directions; plus 24 short-answer sets in the 2025 style
(fill in, true or false, matching). Stems and options are in Dzongkha/Choeke. EVERY answer must be checked by a Drungtsho
before publishing. Facts not web-confirmed (the pulse-organ map, Bhutan founding dates) were left out.
"""
import os, random, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
BATCH = "ME Paper II (Technical, Traditional Medicine): new questions, batch 2"
GROUP_TAG = "tmnew2"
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


import random
rng = random.Random(61206)
TASTE = [("མངར་བ","ས་དང་ཆུ"),("སྐྱུར་བ","ས་དང་མེ"),("ལན་ཚྭ","ཆུ་དང་མེ"),("ཁ་བ","ཆུ་དང་རླུང་"),("ཚ་བ","མེ་དང་རླུང་"),("བསྐ་བ","ས་དང་རླུང་")]
ELQ = [("ས་འབྱུང་བ","སྲ་བ"),("ཆུ་འབྱུང་བ","གཤེར་བ"),("མེ་འབྱུང་བ","ཚ་བ"),("རླུང་འབྱུང་བ","གཡོ་བ"),("ནམ་མཁའ་འབྱུང་བ","ཐོགས་མེད་པ")]
POI = [("རླུང་གི་ནད","ཆགས་པ"),("མཁྲིས་པའི་ནད","ཞེ་སྡང་"),("བད་ཀན་གྱི་ནད","གཏི་མུག")]
SEAT = [("ཞུ་བྱེད་མཁྲིས་པ","ལྟོ་བ"),("མཐོང་བྱེད་མཁྲིས་པ","མིག"),("མདོག་གསལ་མཁྲིས་པ","པགས་པ"),("སྒྱུར་བྱེད་མཁྲིས་པ","མཆིན་པ"),("སྒྲུབ་བྱེད་མཁྲིས་པ","སྙིང་"),("མྱོང་བྱེད་བད་ཀན","ལྕེ"),("འབྱོར་བྱེད་བད་ཀན","ཚིགས"),("ཚིམ་བྱེད་བད་ཀན","མགོ")]
CON = [("ཟས་ཀྱི་དྭངས་མའི་རྗེས་ལུ་སྐྱེ་མི","ཁྲག"),("ཁྲག་གི་རྗེས་ལུ་སྐྱེ་མི","ཤ"),("ཤ་འི་རྗེས་ལུ་སྐྱེ་མི","ཚིལ"),("ཚིལ་གྱི་རྗེས་ལུ་སྐྱེ་མི","རུས་པ"),("རུས་པའི་རྗེས་ལུ་སྐྱེ་མི","རྐང་"),("རྐང་གི་རྗེས་ལུ་སྐྱེ་མི","ཁུ་བ")]
ALLCON = ["ཁྲག","ཤ","ཚིལ","རུས་པ","རྐང་","ཁུ་བ"]
ALLSEAT = [a for _, a in SEAT]
ALLTASTE = [t for t, _ in TASTE]
ALLEL = [a for _, a in TASTE]
# reverse-direction MCQs
for t, e in TASTE:
    others = [x for x in ALLEL if x != e]
    q(f"འབྱུང་བ་{e}་གཉིས་ལས་ འཁྲུངས་པའི་རོ་འདི་ག་འདི་ཨིན་ན།".replace("་གཉིས","་གཉིས"), t, [x for x in ALLTASTE if x != t][:0] or rng.sample([x for x in ALLTASTE if x != t], 3), f"{t} arises from {e} (taste-element table).")
for n, p in POI:
    q(f"{n}་འཁྲུངས་པའི་ཉོན་མོངས་འདི་ག་འདི་ཨིན་ན།", p, [x for _, x in POI if x != p] + ["ང་རྒྱལ།"], f"{n}: arises from {p} (attachment-rlung, anger-mkhris, ignorance-bad-kan).")
for n, a in ELQ:
    q(f"{a}་འདི་ འབྱུང་བ་ག་འདི་གི་ཁྱད་ཆོས་ཨིན་ན།", n, rng.sample([x for x, _ in ELQ if x != n], 3), f"{a} is the quality of {n}.")
for a, b in CON:
    q(f"{a}་འདི་ ལུས་ཟུངས་བདུན་ནང་ག་འདི་ཨིན་ན།", b, rng.sample([x for x in ALLCON if x != b], 3), f"Constituent order: chyle, blood, flesh, fat, bone, marrow, regenerative fluid: {b} follows.")
for a, b in SEAT:
    q(f"{a}་འདི་ ལུས་ཀྱི་ག་འདི་ལུ་གནས་ཡོདཔ་ཨིན་ན།", b, rng.sample([x for x in ALLSEAT if x != b], 3), f"Seat of {a}: {b}.")
# a few direct facts
q("རླུང་ལས་འཁྲུངས་པའི་ནད་ནང་ ཁྱད་ཆོས་རྩུབ་པ་ཡོད་མི་འདི་གིས་ ཉེས་པ་ག་འདི་ངོས་འཛིན་འབད་ཚུགས་ག།","རླུང་།",["མཁྲིས་པ།","བད་ཀན།","ཁྲག"],"Rough is the quality of rlung.")
q("ཚ་བའི་ཁྱད་ཆོས་ཅན་ཨིན་མི་ཉེས་པ་འདི་ག་འདི་ཨིན་ན།","མཁྲིས་པ།",["བད་ཀན།","རླུང་།","ཚིལ"],"Hot is the quality of mkhris-pa.")
q("ལྕི་བའི་ཁྱད་ཆོས་ཅན་ཨིན་མི་ཉེས་པ་འདི་ག་འདི་ཨིན་ན།","བད་ཀན།",["མཁྲིས་པ།","རླུང་།","ཁུ་བ"],"Heavy is the quality of bad-kan.")
q("ལུས་ཟུངས་བདུན་ནང་ ཐོག་མར་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","ཟས་ཀྱི་དྭངས་མ།",["ཁྲག","ཚིལ","ཁུ་བ"],"The first of the seven constituents is the chyle (essence of food).")
q("ལུས་ཟུངས་བདུན་ཟེར་མི་ནང་ ཁུ་བ་འདི་གྲངས་ག་ཚད་པ་ཨིན་ན།","བདུན་པ།",["དྲུག་པ།","ལྔ་པ།","བརྒྱད་པ།"],"The regenerative fluid is the seventh.")
q("ནུས་པ་བརྒྱད་ནང་ ལྕི་བའི་ཁ་གཏད་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","ཡང་བ།",["སྣུམ་པ།","བསིལ་བ།","ཚ་བ།"],"Heavy is opposite to light among the eight potencies.")
q("ནུས་པ་བརྒྱད་ནང་ སྣུམ་པའི་ཁ་གཏད་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","རྩུབ་པ།",["ལྕི་བ།","བསིལ་བ།","ཡང་བ།"],"Oily is opposite to rough.")
q("ནུས་པ་བརྒྱད་ནང་ བསིལ་བའི་ཁ་གཏད་ཨིན་མི་འདི་ག་འདི་ཨིན་ན།","ཚ་བ།",["ལྕི་བ།","སྣུམ་པ།","ཡང་བ།"],"Cool is opposite to hot.")
q("ནད་རིགས་བཞི་བརྒྱ་ར་བཞི་ཟེར་མི་འདི་ ག་ཚད་ཀྱི་གྲངས་ཨིན་ན།","༤༠༤",["༡༠༡","༣༡༣","༥༠༤"],"The Gyud-zhi counts 404 disorders.")
q("ནད་ཆུང་ཀུ་ཅིག་ལུ་ ཐོག་མར་ག་འདི་གིས་བཅོས་དགོཔ་ཨིན་ན།","ཟས་དང་སྤྱོད་ལམ།",["གཏར་དང་མེ་བཙའ།","སྨན་དྲག་པོ།","བཤལ་དང་སྐྱུགས།"],"Treatment begins with diet and behaviour, then medicine, then external therapy.")
q("ཆུང་ཀུའི་དུས་ལུ་ ཉེས་པ་ག་འདི་ཤུགས་ཆེ་བ་ཨིན་ན།","བད་ཀན།",["མཁྲིས་པ།","རླུང་།","ཁྲག"],"Childhood: bad-kan predominates.")
q("བར་མའི་ན་ཚོད་ལུ་ ཉེས་པ་ག་འདི་ཤུགས་ཆེ་བ་ཨིན་ན།","མཁྲིས་པ།",["བད་ཀན།","རླུང་།","ཁྲག"],"Middle age: mkhris-pa predominates.")
q("རྒས་པའི་དུས་ལུ་ ཉེས་པ་ག་འདི་ཤུགས་ཆེ་བ་ཨིན་ན།","རླུང་།",["བད་ཀན།","མཁྲིས་པ།","ཁྲག"],"Old age: rlung predominates.")
q("རིག་གནས་ཆེན་མོ་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སྙན་ངག",["སྒྲ་རིག་པ།","གཏན་ཚིགས་རིག་པ།","གསོ་བ་རིག་པ།"],"Poetry is one of the five minor sciences; grammar, logic and medicine are major sciences.")
q("འབྲུག་ནང་ སོ་རིག་ཟེར་མི་འདི་ ག་འདི་གི་མིང་ཐུང་ཀུ་ཨིན་ན།","གསོ་བ་རིག་པ།",["སྒྲུང་རིག","སྐར་རྩིས།","རིག་འཛིན།"],"Sorig is short for gso-ba rig-pa, the science of healing.")
q("ཁྲག་འདོན་ཐབས་འདི་ ཁྱད་པར་དུ་ནད་ག་འདི་ལུ་ཕན་ག།","ཚ་བའི་ནད།",["གྲང་བའི་ནད།","རླུང་ནད་ཡོངས།","ནད་ག་ར།"],"Bloodletting is mainly for hot disorders.")
q("མེ་བཙའ་འདི་ ཁྱད་པར་དུ་ནད་ག་འདི་ལུ་ཕན་ག།","རླུང་དང་བད་ཀན་གྱི་གྲང་བའི་ནད།",["མཁྲིས་པའི་ཚ་བའི་ནད།","ཁྲག་གི་ཚ་ནད།","ནད་ག་ར།"],"Moxibustion is mainly for cold rlung and bad-kan disorders.")
q("དབུ་མ་དང་ ག་འདི་གཉིས་ཀྱིས་ རྩ་གསུམ་འགྲིག་ག།","རོ་མ་དང་རྐྱང་མ།",["དཀར་པོ་དང་ནག་པོ།","སྲོག་དང་ཚེ།","ཆུ་དང་མེ།"],"The three main channels are the central, roma and kyangma channels.")
q("ཚང་ལྔ་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","ལྟོ་བ།",["སྙིང་།","མཆིན་པ།","མཁལ་མ།"],"The five solid organs are heart, lungs, liver, spleen and kidneys; the stomach is a hollow organ.")
q("སྣོད་དྲུག་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།","སྙིང་།",["ལྟོ་བ།","གཅིན་ཕོ།","རྒྱུ་མ་ཆེན།"],"The heart is a solid organ, not one of the six hollow organs.")
import itertools
def lett(n): return "ཀཁགངཅཆཇ"[n]
def num(n): return "༡༢༣༤༥༦༧༨༩"[n]
def pick(r, grp, k=5): return r.sample(grp, k)
Q = []
r2 = random.Random(2026120601)
for i, (stem, right, wrong, exp) in enumerate(D):
    opts = [right] + list(wrong)
    r2.shuffle(opts)
    Q.append(dict(key=f"TM2_{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(right),
                  exp=exp + " (Claude's answer: a Drungtsho must check it.)", issues=ISS))
# ---- short-answer sets
KP = lambda t: [(t + " - Drungtsho to confirm the key", 5)]
FILL = ("བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ས་སྟོང་ཚུ་ལུ་ འོས་འབབ་དང་བསྟུན་པའི་ཚིག་བཀོད་ཞིནམ་ལས་ དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)")
TF = ("བཀོད་རྒྱ། འོག་ལུ་ཡོད་པའི་ཚིག་དོན་ཚུ་ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ཨིན་པ་ཅིན་ཨིན་རྟགས་ [ཨ] བཀལ་ནི་དང་མིན་པ་ཅིན་མིན་རྟགས་ [མ] བཀལ་ཏེ་དྲི་བའི་ཨང་དང་འཁྲིལ་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)")
MT = ("བཀོད་རྒྱ། གཤམ་ལུ་འཁོད་ཡོད་མི་ཚུ་མཐུན་སྒྲིག་འབད་ཞིནམ་ལས། ཨང་རྟགས་དང་ཀ་རྟགས་ཚུ་ཅིག་ཁར་འགྲིགས་ཏེ་ལན་ཤོག་ནང་བྲིས། (༡x༥=༥)")
def fill_item(g, s, a):
    return {"T": f"{s}་འདི་ འབྱུང་བ་/ཁྱད་ཆོས་/གནས་ས་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།"}
FACTS = [("taste", TASTE, "{s}་འདི་ འབྱུང་བ་____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།", "{s}་འདི་ འབྱུང་བ་{a}་ལས་འཁྲུངས་ཡོདཔ་ཨིན།"),
         ("poison", POI, "{s}་འདི་ ____ ལས་འཁྲུངས་ཡོདཔ་ཨིན།", "{s}་འདི་ {a}་ལས་འཁྲུངས་ཡོདཔ་ཨིན།"),
         ("elq", ELQ, "{s}་གི་ཁྱད་ཆོས་ནི་____ཨིན།", "{s}་གི་ཁྱད་ཆོས་ནི་{a}་ཨིན།"),
         ("seat", SEAT, "{s}་འདི་ ལུས་ཀྱི་____ ལུ་གནས་ཡོདཔ་ཨིན།", "{s}་འདི་ ལུས་ཀྱི་{a}་ལུ་གནས་ཡོདཔ་ཨིན།"),
         ("con", CON, "{s}་ནི་____ཨིན།", "{s}་ནི་{a}་ཨིན།")]
POOL = {"taste": ALLEL, "poison": [a for _, a in POI], "elq": [a for _, a in ELQ], "seat": ALLSEAT, "con": ALLCON}
ALLF = [(g, s, a, ft, tt) for g, L, ft, tt in FACTS for s, a in L]
def mkset(kind, n):
    r = random.Random(7000 + n * 31 + len(kind))
    if kind == "matching":
        g, L = r.choice([("taste", TASTE), ("seat", SEAT), ("con", CON), ("elq", ELQ)])
        items = r.sample(L, 5)
        rights = [a for _, a in items]
        extra = [x for x in dict.fromkeys(POOL[g]) if x not in rights]
        rights = rights + r.sample(extra, min(2, len(extra)))
        r.shuffle(rights)
        left = "\n".join(f"{num(i)} {s}" for i, (s, a) in enumerate(items))
        right = "\n".join(f"{lett(j)} {a}" for j, a in enumerate(rights))
        stem = f"དྲི་བ་བཞི་པ།\n{MT}\n{left}\n{right}"
        ans = " ".join(f"{num(i)}-{lett(rights.index(a))}" for i, (s, a) in enumerate(items))
        return stem, ans
    facts = r.sample(ALLF, 5)
    if kind == "fill":
        lines = "\n".join(f"{num(i)} {ft.format(s=s)}" for i, (g, s, a, ft, tt) in enumerate(facts))
        stem = f"དྲི་བ་གཉིས་པ།\n{FILL}\n{lines}"
        ans = " ".join(f"{num(i)} {a}" for i, (g, s, a, ft, tt) in enumerate(facts))
        return stem, ans
    lines, marks = [], []
    for i, (g, s, a, ft, tt) in enumerate(facts):
        if r.random() < 0.5:
            lines.append(f"{num(i)} {tt.format(s=s, a=a)} ( )"); marks.append("ཨ")
        else:
            wrong = r.choice([x for x in dict.fromkeys(POOL[g]) if x != a])
            lines.append(f"{num(i)} {tt.format(s=s, a=wrong)} ( )"); marks.append("མ")
    stem = f"དྲི་བ་གསུམ་པ།\n{TF}\n" + "\n".join(lines)
    return stem, " ".join(f"{num(i)} [{m}]" for i, m in enumerate(marks))
n = 0
for kind in ["fill"] * 8 + ["tf"] * 8 + ["matching"] * 8:
    n += 1
    stem, ans = mkset(kind, n)
    Q.append(dict(key=f"TS{n}", new=True, type="short_answer", marks=5, topic=TOPIC, stem=stem,
                  key_points=KP("Five correct answers (1 each)"), model="Outline (Claude, to be confirmed by a Drungtsho): " + ans, issues=ISS))
for _q in Q:
    _q["stem"] = _q["stem"].replace("་་", "་")
    if "model" in _q: _q["model"] = _q["model"].replace("་་", "་")
    if "opts" in _q: _q["opts"] = [o.replace("་་", "་") for o in _q["opts"]]

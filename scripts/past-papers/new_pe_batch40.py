# PE batch 40 (written by Claude, 10 Dec 2026) — a SMALL special batch: reading passages only, 20 MCQs, 1 mark each.
# Why: a full PE mock uses exactly ONE English passage (5 questions) and ONE Dzongkha passage (5 questions); the bank
# had 38 passages in each language, so 2 more English and 2 more Dzongkha passages are needed for 40 fresh mocks.
# Format follows the real RCSC PE paper (founder rule 30 Nov 2026; see "PE format (RCSC)" in docs/HANDOVER.md).
# English 1 facts (Royal Manas National Park), checked 10 Dec 2026 from web-search extracts (the official site could
# not be opened from the session):
#   - Bhutan's oldest protected area; wildlife sanctuary 1966, national park 1993; about 1,057 km2; in Sarpang, Zhemgang
#     and Pemagatshel; southern boundary joins India's Manas National Park (Assam); Bengal tiger, elephant, gaur, golden langur
#     (Department of Forests and Park Services, "Introduction – Royal Manas National Park",
#     https://www.dofps.gov.bt/introduction-royal-manas-national-park/; Britannica, "Royal Manas National Park",
#     https://www.britannica.com/place/Royal-Manas-National-Park).
#   - India's Manas inscribed on the UNESCO World Heritage List in 1985 (UNESCO, "Manas Wildlife Sanctuary",
#     https://whc.unesco.org/en/list/338; Royal Manas on Bhutan's tentative list, https://whc.unesco.org/en/tentativelists/5698).
#   - Golden langur lives only in Bhutan and western Assam (Oryx, "Golden langur and the Manas sanctuaries",
#     https://www.cambridge.org/core/journals/oryx/article/golden-langur-and-the-manas-sanctuaries/AD7FA8B4D8133F861F3FA6DF305FA0A8).
# English 2 facts (prayer flags), checked 10 Dec 2026:
#   - Two kinds: horizontal lungta ('wind horse', strings between trees/poles) and vertical darchog (fixed along a pole);
#     five colours blue, white, red, green, yellow linked to the elements; the wind is believed to carry the prayers;
#     the fading of old flags is taken as the prayers spreading (Wikipedia, "Prayer flag",
#     https://en.wikipedia.org/wiki/Prayer_flag; Daily Bhutan, "The different types of prayer flags in Bhutan",
#     https://www.dailybhutan.com/article/the-different-types-of-prayer-flags-in-bhutan).
#   - རླུང་རྟ 'luck, symbol of good fortune ... a jewel-bearing horse ... drawn on a flag' (DDC Dzongkha-English Dictionary, p. 933).
#   The colour-to-element pairing differs between sources, so the passage does not pair them.
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); pages cited in each explanation.
#   Dzongkha 1 = a DIARY ENTRY (ཉིན་ཐོ) about a day at the Paro tshechu (cf. Grammar p. 199 (80) ང་བཅས་སྤ་གྲོ་ཚེས་བཅུ་འགྱོཝ་ཨིན།).
#   Dzongkha 2 = a family making ཨེ་མ་དར་ཚི and red rice for dinner (ema datshi = chilli curry prepared in cheese, Dictionary
#   p. 1091; served with red rice: Wikipedia, "Ema datshi", https://en.wikipedia.org/wiki/Ema_datshi).
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batch 31).
BATCH = "pe-batch-40"
ENG, DZ = "english", "dzongkha"
Q = []


def add(sec, topic, diff, stem, opts, ans, exp, parent=None, kind=None, **extra):
    d = dict(sec=sec, topic=topic, diff=diff, stem=stem, opts=opts, ans=ans, exp=exp, **extra)
    if parent:
        d["parent"], d["kind"] = parent, kind or "same_objective"
    Q.append(d)


# ======================= ENGLISH passage 1: Royal Manas National Park =======================
PASSAGE1 = ("Read the passage and answer the question.\n\n"
            "Royal Manas National Park, in south-central Bhutan, is the country’s oldest protected area. It was first set "
            "aside as a wildlife sanctuary in 1966 and was declared a national park in 1993. Covering about 1,057 square "
            "kilometres, it stretches across parts of Sarpang, Zhemgang and Pemagatshel.\n\n"
            "Along its southern edge, the park meets Manas National Park in the Indian state of Assam, which has been a "
            "UNESCO World Heritage Site since 1985. Because the two parks are joined, animals such as elephants can wander "
            "across the border, and together the parks form one large home for wildlife.\n\n"
            "The park’s warm lowland forests and grasslands shelter Bengal tigers, Asian elephants and the gaur, a huge "
            "wild ox. It is also home to the golden langur, a rare monkey with creamy-gold fur that is found only in parts "
            "of Bhutan and the neighbouring Indian state of Assam. Keeping such a rich area safe depends on rangers, nearby "
            "villagers and visitors all caring for it.\n\n")
PQ1 = [
    ("In which year was Royal Manas declared a national park?", ["1993", "1966", "1985", "1957"], 0,
     "“It was first set aside as a wildlife sanctuary in 1966 and was declared a national park in 1993.”", "foundation"),
    ("Which protected area does Royal Manas meet along its southern edge?", ["Manas National Park in Assam, India", "Jigme Dorji National Park", "Kaziranga National Park", "The Royal Botanical Park at Lamperi"], 0,
     "“Along its southern edge, the park meets Manas National Park in the Indian state of Assam.”", "foundation"),
    ("According to the passage, why can elephants wander across the border?", ["Because the two parks are joined", "Because rangers lead them across", "Because there is no food in Bhutan", "Because the border is a river they can swim"], 0,
     "“Because the two parks are joined, animals such as elephants can wander across the border.”", "standard"),
    ("The word “shelter” in the third paragraph most nearly means", ["give protection and a home to", "hunt and catch", "frighten away", "count and record"], 0,
     "The forests and grasslands protect the animals and give them a place to live.", "standard"),
    ("How does the passage describe the golden langur?", ["A rare monkey found only in parts of Bhutan and Assam", "A huge wild ox", "A large cat of the lowland forests", "A bird with golden feathers"], 0,
     "“The golden langur, a rare monkey with creamy-gold fur that is found only in parts of Bhutan and … Assam.” The gaur is the wild ox.", "standard"),
]
for i, (s, o, a, e, diff) in enumerate(PQ1, 1):
    add(ENG, "Comprehension", diff, PASSAGE1 + s, o, a, e, passage="soma-b40-english-1", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

# ======================= ENGLISH passage 2: prayer flags (lungta and darchog) =======================
PASSAGE2 = ("Read the passage and answer the question.\n\n"
            "Travellers in Bhutan soon notice cloth flags fluttering on mountain passes, ridges, bridges and rooftops. "
            "These are prayer flags, and they come in two main forms. Lungta, a name meaning “wind horse”, are small flags "
            "tied in a long string and stretched between trees or poles, sometimes right across a river. Darchog are tall, "
            "narrow flags fixed upright along a wooden pole and planted on hillsides.\n\n"
            "Most strings of lungta use five colours, blue, white, red, green and yellow, which are linked to the elements "
            "of nature. The cloth is printed with prayers and mantras. People believe that each time the wind moves the "
            "flags, it carries the blessings to every living being, while the horse drawn on many flags stands for good "
            "fortune.\n\n"
            "Families often put up new flags to seek success, good health or long life. Old flags are not thrown away "
            "carelessly; they are left to fade slowly in the sun and wind, which is seen as a sign that the prayers have "
            "spread far and wide.\n\n")
PQ2 = [
    ("What does the name “lungta” mean, according to the passage?", ["Wind horse", "Prayer pole", "Five colours", "Mountain pass"], 0,
     "“Lungta, a name meaning ‘wind horse’.”", "foundation"),
    ("How are darchog put up?", ["Fixed upright along a tall wooden pole", "Tied in a long string between trees", "Hung inside the family shrine", "Floated down a river"], 0,
     "“Darchog are tall, narrow flags fixed upright along a wooden pole and planted on hillsides.”", "foundation"),
    ("How many colours do most strings of lungta use?", ["Five", "Three", "Four", "Seven"], 0,
     "“Most strings of lungta use five colours, blue, white, red, green and yellow.”", "foundation"),
    ("According to the passage, what is believed to carry the blessings to every living being?", ["The wind moving the flags", "The river under the bridge", "The sun fading the cloth", "The families who buy the flags"], 0,
     "“Each time the wind moves the flags, it carries the blessings to every living being.”", "standard"),
    ("The word “fluttering” in the first paragraph most nearly means", ["waving quickly and lightly", "burning slowly", "lying flat and still", "tearing into pieces"], 0,
     "Flags that flutter move quickly and lightly in the wind.", "standard"),
]
for i, (s, o, a, e, diff) in enumerate(PQ2, 1):
    add(ENG, "Comprehension", diff, PASSAGE2 + s, o, a, e, passage="soma-b40-english-2", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

# ======================= DZONGKHA passage 1: a diary entry about a day at the Paro tshechu =======================
# All in Dzongkha (English in brackets for reviewers only). A Dzongkha speaker must check every item before publishing.
DD = "DDC Dzongkha-English Dictionary"
DZP1 = ("ཉིན་ཐོ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the diary entry and answer the question.)\n\n"
        "ཉིན་ཐོ།\n"
        "ད་རིས་ ང་ ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར་ སྤ་གྲོ་ཚེས་བཅུ་ བལྟ་བར་ འགྱོ་ཡི། ང་ གོ་ གྱོན་ཏེ་ འགྱོ་ཡི། "
        "སྔ་དྲོ་ ང་བཅས་ཀྱིས་ ཞྭ་ནག་འཆམ་ བལྟ་ཡི། ཤུལ་ལས་ ཨ་ཙ་ར་ཚུ་གིས་ དགོད་བྲ་ འབད་ཡི། "
        "ཕྱི་རུ་ ང་བཅས་ཀྱིས་ ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི། ད་རིས་ ང་ ལེགས་ཤོམ་སྦེ་ དགའ་ཡི།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཉིན་ཐོ་བཀོད་མི་ ཚེས་བཅུ་ ག་ཏེ་ བལྟ་བར་ འགྱོ་ཡི་ག?", "Where did the diarist go to watch the tshechu?",
     ["སྤ་གྲོ", "ཐིམ་ཕུ", "སྤུ་ན་ཁ", "དབང་འདུས"], 0,
     "To Paro (སྤ་གྲོ་ཚེས་བཅུ). ཉིན་ཐོ་བཀོད་མི = diarist (" + DD + ", p. 289); ཚེས་བཅུ (p. 767); the same phrase "
     "ང་བཅས་སྤ་གྲོ་ཚེས་བཅུ་འགྱོཝ་ཨིན། is in The Grammar of Dzongkha, ch. 5, p. 199.", "foundation"),
    ("ཉིན་ཐོ་བཀོད་མི་ ཚེས་བཅུ་ལུ་ ག་ཚུ་དང་གཅིག་ཁར་ འགྱོ་ཡི་ག?", "With whom did the diarist go to the tshechu?",
     ["ཨ་པ་དང་ ནུམོ", "ཨ་མ་དང་ ཨ་ཞང", "ཨ་རྒས་དང་ ཨང་རྒས", "སློབ་དཔོན་དང་ ཆ་རོགས"], 0,
     "With father and younger sister (ཨ་པ་དང་ ནུམོ་དང་གཅིག་ཁར). ཨ་པ = father (" + DD + ", p. 1082); ནུམོ = younger sister (p. 490).", "foundation"),
    ("སྔ་དྲོ་ ཁོང་གིས་ འཆམ་ ག་ཅི་ བལྟ་ཡི་ག?", "Which dance did they watch in the morning?",
     ["ཞྭ་ནག་འཆམ", "མདའ་འཆམ", "སྤྱོ་འཆམ", "གཅིག་འཆམ"], 0,
     "The black-hat dance (ཞྭ་ནག་འཆམ, " + DD + ", p. 817). Wrong options: མདའ་འཆམ archery dance (p. 443), སྤྱོ་འཆམ recreation (p. 550), "
     "གཅིག་འཆམ monodrama (p. 229).", "standard"),
    ("ཨ་ཙ་ར་ཚུ་གིས་ ག་ཅི་ འབད་ཡི་ག?", "What did the atsaras (clowns) do?",
     ["དགོད་བྲ་ འབད་ཡི", "ཞྭ་ནག་འཆམ་ བལྟ་ཡི", "ལྟོ་ བཙོ་ཡི", "ཉིན་ཐོ་ བཀོད་ཡི"], 0,
     "They made jokes (དགོད་བྲ = joke, fun, " + DD + ", p. 144). ཨ་ཙ་ར = clown, jester (p. 1083).", "standard"),
    ("ཕྱི་རུ་ ཉིན་ཐོ་བཀོད་མི་གིས་ ག་ཅི་ འབད་ཡི་ག?", "What did the diarist do in the evening?",
     ["ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ ལྟོ་ ཟ་ཡི", "ཨ་ཙ་ར་ཚུ་དང་གཅིག་ཁར་ འཆམ་ འཆམ་ཡི", "ཁྱིམ་ལུ་ ལོག་སྟེ་ ཉལ་ཡི", "ཚེས་བཅུ་ལུ་ ལོག་ འགྱོ་ཡི"], 0,
     "In the evening they ate a meal with friends. ཕྱི་རུ = evening (" + DD + ", p. 578); ཆ་རོགས = friend (p. 243); "
     "ལྟོ = cooked rice, meal (p. 336); ཟ་བ = eat (p. 834).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP1 + s + f"\n\n({en})", o, a, exp, passage="soma-b40-dzongkha-1", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")

# ======================= DZONGKHA passage 2: a family making ema datshi and red rice for dinner =======================
DZP2 = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
        "ཕྱི་རུའི་ལྟོ།\n"
        "ཁ་ཙ་ ཕྱི་རུ་ ང་བཅས་ཀྱི་ ནང་ཚང་ ག་ར་གིས་ ཕྱི་རུའི་ལྟོ་ བཟོ་ཡི། ཨ་མ་གིས་ ཨེ་མ་དར་ཚི་ བཙོ་ཡི། ཨ་པ་གིས་ ཆུམ་དམརཔོ་ བཙོ་ཡི། "
        "ང་གི་ ནུམོ་གིས་ ཞིང་ཁ་ལས་ སྒོགཔ་ འབག་འོང་ཡི། ཨ་མ་གིས་ ཨེ་མ་ཚུ་ ཆུ་ནང་ བཙོ་སྟེ་ སྒོགཔ་དང་ དར་ཚི་ བཙུགས་ཡི། "
        "དེ་ལས་ ང་བཅས་ ག་ར་ ཐབ་ཚང་ནང་ སྡོད་དེ་ ལྟོ་ ཟ་ཡི། ཨ་པ་གིས་ “ཨེ་མ་དར་ཚི་ ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ་ ཡོད།” ཟེར་ སླབ་ཡི།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཨ་མ་གིས་ ཕྱི་རུའི་ལྟོ་ལུ་ ག་ཅི་ བཙོ་ཡི་ག?", "What did Mother cook for dinner?",
     ["ཨེ་མ་དར་ཚི", "ཨེ་མ་བཤུར་སྐམ", "ཆུམ་དམརཔོ", "ཕྱུར་སྐམ"], 0,
     "Mother cooked ཨེ་མ་དར་ཚི, chilli curry prepared in cheese (" + DD + ", p. 1091); བཙོ་བ = cook (p. 728). "
     "ཨེ་མ་བཤུར་སྐམ is steamed dried chilli (p. 1091); ཕྱུར་སྐམ is dry cheese (p. 581); Father cooked the ཆུམ་དམརཔོ.", "foundation"),
    ("ཨ་པ་གིས་ ག་ཅི་ བཙོ་ཡི་ག?", "What did Father cook?",
     ["ཆུམ་དམརཔོ", "ཨེ་མ་དར་ཚི", "ཨེ་མ་ཧོ་སྐམ", "ཕྱེ་མར"], 0,
     "Father cooked red rice (ཆུམ་དམརཔོ, " + DD + ", p. 255). ཨེ་མ་ཧོ་སྐམ is sliced dried chilli (p. 1091); "
     "ཕྱེ་མར is roasted flour with butter for offering (p. 582).", "foundation"),
    ("ནུམོ་གིས་ ཞིང་ཁ་ལས་ ག་ཅི་ འབག་འོང་ཡི་ག?", "What did the younger sister bring from the field?",
     ["སྒོགཔ", "དར་ཚི", "བ་ཚྭ", "ཨེ་མ"], 0,
     "She brought onions (སྒོགཔ = onion, " + DD + ", p. 188). འབག་འོང་ = bring (cf. འབག་འོང་མི bearer, p. 636); "
     "བ་ཚྭ = salt (p. 597); དར་ཚི = cheese (p. 387).", "standard"),
    ("ནང་ཚང་ ག་ར་གིས་ ལྟོ་ ག་ཏེ་ ཟ་ཡི་ག?", "Where did the whole family eat?",
     ["ཐབ་ཚང་ནང", "ལྷ་ཁང་ནང", "ཞིང་ཁ་ལུ", "ཆ་རོགས་ཀྱི་ ཁྱིམ་ནང"], 0,
     "They ate in the kitchen (ཐབ་ཚང = kitchen, " + DD + ", p. 354). ནང་ཚང = family members (p. 484); ལྷ་ཁང = temple (p. 1073).", "standard"),
    ("ཨ་པ་གིས་ ཨེ་མ་དར་ཚི་ ག་དེ་སྦེ་ ཡོད་ ཟེར་ སླབ་ཡི་ག?", "What did Father say the ema datshi was like?",
     ["ཁ་ཚ་ དེ་ཅིག་ ཞིམ་ཏོང་ཏོ", "ཚྭ་ཁུ་ ཡོདཔ", "ཁོདམ", "ཁ་ཚ་ མེདཔ"], 0,
     "Father said it was spicy and very tasty. ཁ་ཚ = hot, spicy (" + DD + ", p. 62); ཞིམ་ཏོང་ཏོ = tasty, delicious (p. 813); "
     "ཚྭ་ཁུ་ཡོད་པ = salty (p. 777); ཁོདམ = cold, opposite of ཚ་ཏོམ (p. 750).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP2 + s + f"\n\n({en})", o, a, exp, passage="soma-b40-dzongkha-2", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch40():
    from collections import Counter
    assert len(Q) == 20 and all(len(set(x["opts"])) == 4 and len(x["opts"]) == 4 for x in Q) and len({x["stem"] for x in Q}) == 20
    assert all(x["topic"] == "Comprehension" for x in Q)
    assert Counter(x["sec"] for x in Q) == {ENG: 10, DZ: 10}, Counter(x["sec"] for x in Q)
    groups = {}
    for x in Q:
        groups.setdefault(x["passage"], []).append(x["pos"])
    assert groups == {g: [1, 2, 3, 4, 5] for g in ("soma-b40-english-1", "soma-b40-english-2",
                                                    "soma-b40-dzongkha-1", "soma-b40-dzongkha-2")}, groups
    assert all(x["sec"] == ENG for x in Q if "english" in x["passage"]) and all(x["sec"] == DZ for x in Q if "dzongkha" in x["passage"])
    assert all(x["parent"] == (2011, "Read the passage and answer the question.") for x in Q if x["sec"] == ENG)
    assert all(x["parent"] == (2011, "Read the passage and the question in the picture") for x in Q if x["sec"] == DZ)
    assert all(x["exp"] and x["diff"] in ("foundation", "standard", "hard") for x in Q)
    for g in ("soma-b40-dzongkha-1", "soma-b40-dzongkha-2"):  # every Dzongkha explanation cites a page
        assert all("p. " in x["exp"] for x in Q if x["passage"] == g)
    # each passage's last lines (the questions) must be unique within the batch
    assert len({x["stem"].strip().split("\n")[-1] for x in Q}) == 20


check_batch40()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

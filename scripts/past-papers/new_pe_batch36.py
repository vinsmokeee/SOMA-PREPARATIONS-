# PE batch 36 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a short ESSAY (རྩོམ),
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: AGRICULTURE. REAL published figures (founder rule 30 Nov 2026), each with its source named:
#   - livestock numbers 2024 (bar chart) and the 2023-2024 change table: Integrated Agriculture and Livestock Census of
#     Bhutan 2025 (NSB), MoAL press release https://www.moal.gov.bt/press-release-integrated-agriculture-and-livestock-census-of-bhutan-2025/
#     and IALC 2023 summary https://nsb.gov.bt/?p=13094 (2023: pigs 29,625, goats 60,798, sheep 9,411, equine 10,117,
#     poultry 819,335; 2024: cattle 218,438, yak 29,432, equine 10,499, pigs 34,059, poultry 924,488, sheep 9,176,
#     goats 55,803; the release's own changes, goats -8%, pigs +14-15%, poultry +13%, agree with these numbers);
#   - cardamom 2020 vs 2024 (production 2,175 t -> 1,122 t; harvested area 5,543 ha -> 2,547 ha; ginger 3,386 t in 2024):
#     IALC 2025, as reported by Kuensel and FreshPlaza https://www.freshplaza.com/asia/article/9774447/bhutan-reports-higher-vegetable-production-in-2024
#   All other charts are illustrative.
# English passage (own words) facts checked: kishuthara is woven on a backstrap loom with extra coloured weft added by hand
#   (FAO Mountain Partnership Products, "Kishuthara" https://www.fao.org/mountain-partnership/projects/mountain-partnership-products-initiative/kishuthara/en);
#   Khoma village, Lhuentse, is its home and most household spending there is met by selling it (Lhuentse Dzongkhag,
#   "Kishuthara" https://lhuentse.gov.bt/?p=14090; The Bhutanese, "Khoma" https://thebhutanese.bt/?p=21623).
# Dzongkha: every word pair from the DDC Dzongkha-English Dictionary (2013) and every particle rule from The Grammar of
#   Dzongkha (2019); printed pages cited in the explanations.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-36"
ENG, APT, DI, DZ = "english", "aptitude", "data", "dzongkha"
FILL = "Choose the word or phrase that correctly completes the sentence.\n\n"
CW = "Choose the word or phrase closest in meaning to the word in capitals.\n\n"
Q = []


def add(sec, topic, diff, stem, opts, ans, exp, parent=None, kind=None, **extra):
    d = dict(sec=sec, topic=topic, diff=diff, stem=stem, opts=opts, ans=ans, exp=exp, **extra)
    if parent:
        d["parent"], d["kind"] = parent, kind or "same_objective"
    Q.append(d)


# ======================= ENGLISH (25): passage 5, grammar 5, vocabulary 5, synonyms 5, antonyms 5 =======================
PASSAGE = ("Read the passage and answer the question.\n\n"
           "Weaving is one of the oldest and most respected crafts in Bhutan, and the national dress itself comes from "
           "the loom. Men wear the gho, a robe tied at the waist with a belt so that it reaches the knees, while women "
           "wear the kira, a large rectangle of cloth wrapped around the body and fastened at the shoulders.\n\n"
           "Most weaving is done by women at home, and many still use the simple backstrap loom. One end of the long "
           "threads is tied to a post or a beam, and the other end is held by a strap that passes around the weaver’s "
           "waist. By leaning back or forward, she makes the threads tighter or looser.\n\n"
           "The most admired kira is the kishuthara, a silk dress covered in small, bright patterns. Its home is Khoma, a "
           "village in Lhuentse, where each pattern is added by hand with extra coloured threads. Because the work is so "
           "slow, a single kishuthara can take several months to finish, and in Khoma the sale of these dresses pays for "
           "much of what families spend.\n\n")
PQ = [
    ("According to the passage, who does most of the weaving?", ["Women, at home", "Men, in workshops", "Monks, in monasteries", "Children, at school"], 0,
     "“Most weaving is done by women at home.”"),
    ("How does a weaver on a backstrap loom make the threads tighter or looser?", ["By leaning back or forward", "By turning a wheel", "By pressing a foot pedal", "By wetting the threads"], 0,
     "“By leaning back or forward, she makes the threads tighter or looser.”"),
    ("Where is the home of the kishuthara?", ["Khoma, a village in Lhuentse", "Thimphu town", "Paro valley", "Bumthang"], 0,
     "“Its home is Khoma, a village in Lhuentse.”"),
    ("The word “admired” in the third paragraph most nearly means", ["highly regarded", "rarely seen", "cheaply made", "newly invented"], 0,
     "To admire something is to think highly of it."),
    ("Why can a kishuthara take several months to finish?", ["Each pattern is added by hand, so the work is slow", "Silk can only be bought once a year", "The loom must be rebuilt for each dress", "Weavers work on it only in winter"], 0,
     "“Each pattern is added by hand with extra coloured threads. Because the work is so slow …”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b36-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Twenty kilometres ______ a long way to walk in one morning.", ["is", "are", "were", "have been"], 0,
    "A distance taken as one amount is treated as singular: “Twenty kilometres is a long way.”",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "She has been weaving since she ______ ten years old.", ["was", "is", "has been", "will be"], 0,
    "“Since” points back to a finished past time, so the simple past “was” is used.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "This scarf was woven ______ hand, not by machine.", ["by", "with", "from", "on"], 0,
    "The fixed phrase is “by hand” (made by a person, not a machine).",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "advanced", FILL + "Hardly had we reached the field ______ it started to rain.", ["when", "than", "then", "while"], 0,
    "The pattern is “hardly … when” (as soon as).")
add(ENG, "Grammar", "standard", FILL + "By next June, Ugyen ______ at the weaving centre for ten years.", ["will have worked", "works", "has worked", "is working"], 0,
    "An action continuing up to a point in the future takes the future perfect “will have worked”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “dyeing” and “dying”?",
    ["Dyeing is colouring cloth or thread; dying is coming to the end of life.", "Dyeing is coming to the end of life; dying is colouring cloth.", "Both mean colouring cloth.", "Both mean coming to the end of life."], 0,
    "She was dyeing the wool red. The old tree is dying.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “threadbare” is correct?",
    ["His old gho was threadbare at the elbows.", "She threadbare the needle quickly.", "The threadbare river flowed fast.", "They ate a threadbare meal of rice and curry with joy."], 0,
    "Threadbare means worn thin from long use.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “artisan” mean?", ["A skilled worker who makes things by hand", "A person who paints portraits only", "A seller of farm produce", "A teacher of history"], 0,
    "An artisan is a craftsperson, such as a weaver or a carpenter.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "She bought two metres of ______ to make a new gho.", ["fabric", "fibre", "fabrication", "fable"], 0,
    "Fabric is cloth; fibre is a single thread-like strand.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a rich cloth woven with raised patterns, often in gold or silver thread”.", ["Brocade", "Denim", "Muslin", "Flannel"], 0,
    "Brocade is a heavy cloth with a raised woven design; denim, muslin and flannel are plain cloths.")

for sent, right, wrong, exp in [
    ("The border of the kira had an ELABORATE design.", "detailed and complicated", ["plain", "faded", "torn"], "Elaborate means having many carefully arranged parts or details."),
    ("Yak-hair tents are very DURABLE.", "long-lasting", ["light", "cheap", "colourful"], "Durable means able to last a long time."),
    ("The weaver showed us an EXQUISITE silk scarf.", "extremely beautiful", ["ordinary", "heavy", "unfinished"], "Exquisite means extremely beautiful and delicate."),
    ("He was SCRUPULOUS in counting every thread.", "very careful", ["careless", "slow", "angry"], "Scrupulous means very careful and exact."),
    ("The lake high in the mountains was PRISTINE.", "clean and unspoilt", ["frozen", "dirty", "shallow"], "Pristine means still in its original, perfect condition."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("coarse", "fine", ["rough", "harsh", "grainy"], "Coarse cloth has thick, rough threads; fine cloth has thin, smooth ones."),
    ("diminish", "increase", ["reduce", "lessen", "shrink"], "To diminish is to become smaller; to increase is to become larger."),
    ("concave", "convex", ["hollow", "sunken", "curved inward"], "A concave surface curves inward; a convex one curves outward."),
    ("wealthy", "poor", ["rich", "affluent", "prosperous"], "Wealthy and poor are opposites."),
    ("mobile", "stationary", ["moving", "portable", "active"], "Something mobile can move; something stationary stays in one place."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("wealthy", "mobile") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 37 chairs, Yeshey sits in the 15th chair from the left. Which chair is it from the right?", ["23rd", "22nd", "24th", "21st"], 0,
    "37 − 15 + 1 = 23rd.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Five weavers finished their kiras one after another. Kinley finished first. Lhaden finished after Pem but before Choden. Dechen finished after Choden. Who finished third?",
    ["Lhaden", "Pem", "Choden", "Dechen"], 0,
    "Kinley is first; the rest must go Pem, Lhaden, Choden, Dechen. So the order is Kinley, Pem, Lhaden, Choden, Dechen, and Lhaden is third.",
    parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "A weaver sells a kira for Nu. 18,000 and makes a profit of 20% on what it cost her. What did it cost her?", ["Nu. 15,000", "Nu. 14,400", "Nu. 14,000", "Nu. 16,000"], 0,
    "Selling price = 120% of cost, so cost = 18,000 ÷ 1.2 = Nu. 15,000.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "The price of a bag of rice rises from Nu. 1,250 to Nu. 1,400. What is the percentage increase?", ["12%", "15%", "10.7%", "11%"], 0,
    "Rise = 150; 150 ÷ 1,250 × 100 = 12%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "A weaver completes 15 cm of cloth a day. How many days will she take to weave a 3-metre length?", ["20", "15", "45", "30"], 0,
    "3 m = 300 cm; 300 ÷ 15 = 20 days.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nF  H  K  O  ?", ["T", "S", "U", "R"], 0,
    "The gaps grow by one: +2, +3, +4, +5. O (15) + 5 = T (20).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nZX  VT  RP  ?", ["NL", "OM", "NM", "ML"], 0,
    "Each letter moves back four places each time: Z, V, R, N and X, T, P, L. So the next pair is NL.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n6, 11, 21, 36, 56, ?", ["81", "76", "86", "80"], 0,
    "The gaps are 5, 10, 15, 20, so the next gap is 25: 56 + 25 = 81.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 9, 25, 49, 121, ?", ["169", "144", "196", "125"], 0,
    "These are the squares of the prime numbers 2, 3, 5, 7, 11; the next prime is 13 and 13² = 169.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 5 = 14\n3, 4 = 21\n4, 6 = 40\nthen 5, 7 = ?", ["60", "35", "47", "72"], 0,
    "Rule: add the two numbers and multiply by the first. (2 + 5) × 2 = 14, (3 + 4) × 3 = 21, (4 + 6) × 4 = 40, so (5 + 7) × 5 = 60.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nLoom is to weaver as kiln is to:", ["Potter", "Carpenter", "Tailor", "Farmer"], 0,
    "A weaver works with a loom; a potter fires pots in a kiln.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nSeed is to sapling as egg is to:", ["Chick", "Hen", "Nest", "Shell"], 0,
    "A seed grows into a sapling; an egg hatches into a chick.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters NOINO, you get the name of a:", ["Vegetable", "Insect", "River", "Musical instrument"], 0,
    "NOINO unscrambles to ONION.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which is the odd one out: silk, wool, cotton, nylon?", ["Nylon", "Silk", "Wool", "Cotton"], 0,
    "Silk, wool and cotton come from animals or plants; nylon is man-made.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All looms are made of wood. Some wooden things are old.\n\nConclusions:\nI. Some looms are old.\nII. All looms are wooden things.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "Every loom is wooden, so II follows. The old wooden things need not include any loom, so I does not follow.")
add(A, "Logical puzzles", "standard", "If tomorrow is Sunday, what day was it four days before yesterday?", ["Monday", "Tuesday", "Sunday", "Wednesday"], 0,
    "Today is Saturday, yesterday was Friday, and four days before Friday is Monday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many different two-digit numbers can be made from the digits 1, 4 and 7 if no digit is used twice in the same number?", ["6", "9", "3", "12"], 0,
    "3 choices for the tens digit × 2 for the units digit = 6 (14, 17, 41, 47, 71, 74).", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "Rinzin weaves 2/5 of a kira in May and 1/3 of it in June. What fraction is still left to weave?", ["4/15", "1/15", "3/8", "2/15"], 0,
    "2/5 + 1/3 = 6/15 + 5/15 = 11/15; 1 − 11/15 = 4/15.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Red and yellow threads are used in the ratio 5 : 3. If 40 m of red thread is used, how much yellow thread is used?", ["24 m", "15 m", "64 m", "30 m"], 0,
    "40 ÷ 5 = 8 m per part; 3 × 8 = 24 m.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 3/8 of 64\nColumn B: 5/6 of 30", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "3/8 of 64 = 24 and 5/6 of 30 = 25.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Jigme walks 8 km west and then 15 km north. How far is he from his starting point in a straight line?", ["17 km", "23 km", "7 km", "19 km"], 0,
    "√(8² + 15²) = √289 = 17 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A weaving class starts at 10:50 a.m. and lasts 2 hours 50 minutes. When does it end?", ["1:40 p.m.", "12:40 p.m.", "1:30 p.m.", "1:50 p.m."], 0,
    "10:50 + 2 h = 12:50; + 50 min = 1:40 p.m.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "What is the narrow cloth that Bhutanese women wear over the left shoulder, on top of the kira, on formal occasions?", ["Rachu", "Kabney", "Tego", "Kera"], 0,
    "Women wear the rachu; men wear the kabney with the gho; the tego is a jacket and the kera a belt (Daily Bhutan, “The different types of ceremonial scarves in Bhutan”, https://www.dailybhutan.com/article/the-different-types-of-ceremonial-scarves-in-bhutan).",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "In which town is the Royal Textile Academy of Bhutan?", ["Thimphu", "Paro", "Punakha", "Trongsa"], 0,
    "The Royal Textile Academy, with its textile museum, is in Thimphu (Royal Textile Academy of Bhutan, Chubachu, Thimphu: https://www.rtabhutan.org).",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is the outline of a square made of dots. How many dots will Figure 5 have?",
    ["20", "25", "24", "36"], 0,
    "The outlines have 4, 8, 12 and 16 dots: 4 more each time (one more on each side), so Figure 5 has 20 (a square with 6 dots on each side: 4 × 6 − 4 = 20).", image="/papers/soma/b36-dots.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2025) and answer the question.\n\n"
IMG = "/papers/soma/b36-livestock.png"
SRC = " Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2025 (Ministry of Agriculture and Livestock press release)."
add(DI, "Bar charts", "foundation", G + "Which animal ranks third in number?", ["Pigs", "Yak", "Goats", "Equine"], 0,
    "In order: cattle 218,438, goats 55,803, pigs 34,059, yak 29,432 … Pigs are third." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "How many more cattle than goats were there in 2024?", ["162,635", "172,635", "162,365", "274,241"], 0,
    "218,438 − 55,803 = 162,635." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "The number of cattle was about how many times the number of yak?", ["About 7.4 times", "About 4.7 times", "About 9.6 times", "About 5.2 times"], 0,
    "218,438 ÷ 29,432 ≈ 7.4." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What was the total number of yak, equine and sheep?", ["49,107", "48,107", "39,931", "50,107"], 0,
    "29,432 + 10,499 + 9,176 = 49,107." + SRC, image=IMG)
T = ("Study the table (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023 and 2025) and answer the question.\n\n"
     "Number of animals in Bhutan\n\n| Animal | 2023 | 2024 |\n|---|---|---|\n| Pigs | 29,625 | 34,059 |\n| Goats | 60,798 | 55,803 |\n"
     "| Sheep | 9,411 | 9,176 |\n| Equine | 10,117 | 10,499 |\n| Poultry | 819,335 | 924,488 |\n\n")
SRC = " Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023 and 2025."
add(DI, "Tables", "foundation", T + "Which animals fell in number from 2023 to 2024?", ["Goats and sheep", "Pigs and poultry", "Goats only", "Sheep and equine"], 0,
    "Goats 60,798 → 55,803 and sheep 9,411 → 9,176 fell; pigs, equine and poultry rose." + SRC)
add(DI, "Tables", "standard", T + "By about what percentage did the number of pigs rise from 2023 to 2024?", ["About 15%", "About 13%", "About 4%", "About 30%"], 0,
    "34,059 − 29,625 = 4,434; 4,434 ÷ 29,625 × 100 ≈ 15%." + SRC)
add(DI, "Tables", "foundation", T + "By how many did the number of poultry rise from 2023 to 2024?", ["105,153", "150,153", "105,513", "95,153"], 0,
    "924,488 − 819,335 = 105,153." + SRC)
add(DI, "Tables", "foundation", T + "By how many did the number of goats fall from 2023 to 2024?", ["4,995", "5,995", "4,959", "5,005"], 0,
    "60,798 − 55,803 = 4,995." + SRC)
C = "Study the bar charts (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2025) and answer the question.\n\n"
IMG = "/papers/soma/b36-cardamom.png"
SRC = " Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2025 (reported by Kuensel and FreshPlaza)."
add(DI, "Bar charts", "foundation", C + "By how many tonnes did cardamom production fall from 2020 to 2024?", ["1,053 tonnes", "1,153 tonnes", "1,035 tonnes", "3,297 tonnes"], 0,
    "2,175 − 1,122 = 1,053 tonnes." + SRC, image=IMG)
add(DI, "Bar charts", "standard", C + "By about what percentage did cardamom production fall from 2020 to 2024?", ["About 48%", "About 52%", "About 94%", "About 38%"], 0,
    "1,053 ÷ 2,175 × 100 ≈ 48%." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", C + "What happened to the production per hectare (yield) of cardamom between 2020 and 2024?",
    ["It rose, from about 0.39 to about 0.44 tonnes per hectare", "It fell, from about 0.44 to about 0.39 tonnes per hectare", "It stayed exactly the same", "It doubled"], 0,
    "2020: 2,175 ÷ 5,543 ≈ 0.39 t/ha. 2024: 1,122 ÷ 2,547 ≈ 0.44 t/ha. The area fell faster than production, so the yield rose." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b36-milk.png"
add(DI, "Line graphs", "foundation", L + "In which month was less milk collected than in the month before?", ["March", "February", "May", "June"], 0,
    "February 15 → March 14 is the only fall.", image=IMG)
add(DI, "Line graphs", "standard", L + "Between which two months was the rise in milk collected the largest?", ["March and April", "January and February", "April and May", "May and June"], 0,
    "Rises: Jan–Feb +3, Mar–Apr +4, Apr–May +3, May–Jun +3. The largest is March to April.", image=IMG)
add(DI, "Line graphs", "foundation", L + "How much milk was collected from January to June altogether?", ["104 thousand litres", "100 thousand litres", "94 thousand litres", "124 thousand litres"], 0,
    "12 + 15 + 14 + 18 + 21 + 24 = 104 thousand litres.", image=IMG)
add(DI, "Line graphs", "standard", L + "What was the mean amount of milk collected per month?", ["About 17.3 thousand litres", "About 18 thousand litres", "About 16 thousand litres", "About 20.8 thousand litres"], 0,
    "104 ÷ 6 ≈ 17.3 thousand litres.", image=IMG)
add(DI, "Line graphs", "foundation", L + "By what percentage did the milk collected rise from January to June?", ["100%", "50%", "12%", "200%"], 0,
    "24 − 12 = 12; 12 ÷ 12 × 100 = 100% (it doubled).", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b36-income.png"
add(DI, "Pie charts", "foundation", P + "How much does the household earn from dairy?", ["Nu. 60,000", "Nu. 25,000", "Nu. 48,000", "Nu. 84,000"], 0,
    "25% of 240,000 = Nu. 60,000.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the Weaving slice make?", ["36°", "10°", "24°", "72°"], 0,
    "10% of 360° = 36°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How much more does the household earn from vegetables than from its orchard?", ["Nu. 36,000", "Nu. 15,000", "Nu. 48,000", "Nu. 84,000"], 0,
    "35% − 20% = 15%; 15% of 240,000 = Nu. 36,000.", image=IMG)
D = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b36-tiller.png"
add(DI, "Distance–time graphs", "foundation", D + "For how long did the power tiller stop on the way?", ["45 minutes", "1 hour", "30 minutes", "1 hour 15 minutes"], 0,
    "The line is flat from 1¼ hours to 2 hours: a stop of 45 minutes.", image=IMG)
add(DI, "Distance–time graphs", "standard", D + "What was the average speed for the whole 3-hour trip of 36 km, including the stop?", ["12 km/h", "16 km/h", "18 km/h", "9 km/h"], 0,
    "36 km ÷ 3 h = 12 km/h.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 12, 7, 19, 3, 15 and 10?", ["11", "10", "12", "11.5"], 0,
    "In order: 3, 7, 10, 12, 15, 19. With six values the median is the mean of the middle two: (10 + 12) ÷ 2 = 11.",
    parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The mean weight of 5 sacks of maize is 48 kg. When a sixth sack is added, the mean becomes 50 kg. How heavy is the sixth sack?", ["60 kg", "50 kg", "52 kg", "58 kg"], 0,
    "6 × 50 − 5 × 48 = 300 − 240 = 60 kg.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a farm’s total land is used for each crop?", ["Pie chart", "Line graph", "Distance–time graph", "Scatter graph"], 0,
    "Parts of a whole are best shown by a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nIn each square, the number in the middle comes from the four corner numbers by the same rule. What is the missing number?", ["22", "34", "16", "28"], 0,
    "Multiply the top-left and bottom-right numbers, then take away the product of the top-right and bottom-left numbers: 5 × 4 − 2 × 3 = 14, 6 × 3 − 1 × 2 = 16, so 7 × 4 − 3 × 2 = 22.", image="/papers/soma/b36-squares.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a short ESSAY, རྩོམ), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("རྩོམ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the essay and answer the question.)\n\n"
       "ཐགས་འཐག་ནི།\n"
       "འབྲུག་ལུ་ ཐགས་འཐག་ནི་འདི་ ལོ་ངོ་ ལེ་ཤ་ཅིག་ལས་ ཡོད་པའི་ ལག་བཟོ་ཅིག་ཨིན། ཐགས་ ལེ་ཤ་ཅིག་ ཨམ་སྲུ་ཚུ་གིས་ "
       "ཁྱིམ་ནང་ ཐགས་ཤིང་གུ་ འཐགཔ་ཨིན། ཀི་ར་ཅིག་ འཐག་ནི་ལུ་ ཟླཝ་ ལེ་ཤ་ཅིག་ གོཝ་ཨིན། ཐགས་ཚུ་ནང་ ཁ་དོག་ "
       "སྣ་ཚོགས་དང་ བཀོད་རིས་ ལེགས་ཤོམ་ ཡོདཔ་ཨིན། ཐགས་ ཚོང་སྟེ་ ཁེ་འབབ་ཡང་ ཐོབ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ཀྱིས་ "
       "ལག་བཟོ་འདི་ སྲུང་སྐྱོབ་ འབད་དགོ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("རྩོམ་འདི་ ག་ཅི་གི་ སྐོར་ལས་ ཨིན་ན?", "What is the essay about?", ["ཐགས་འཐག་ནི", "ཞིང་ལཱ", "ལམ་འགྲུལ", "སློབ་སྦྱོང"], 0, "Weaving (ཐགས་འཐག་ནི), the title of the essay.", "foundation"),
    ("ཐགས་ ལེ་ཤ་ཅིག་ ག་གིས་ འཐགཔ་ཨིན་ན?", "Who weaves most of the cloth?", ["ཨམ་སྲུ་ཚུ", "ཕོ་སྐྱེས་ཚུ", "ཨ་ལོ་ཚུ", "སློབ་དཔོན་ཚུ"], 0, "Women (ཨམ་སྲུ་ཚུ), at home on the loom.", "foundation"),
    ("ཀི་ར་ཅིག་ འཐག་ནི་ལུ་ དུས་ཡུན་ ག་དེམ་ཅིག་ གོཝ་སྨོ?", "How long does it take to weave one kira?", ["ཟླཝ་ ལེ་ཤ་ཅིག", "ཉིནམ་ གཅིག", "བདུན་ཕྲག་ གཅིག", "ལོ་ ༡༠"], 0, "Many months (ཟླཝ་ ལེ་ཤ་ཅིག).", "standard"),
    ("ཐགས་ ཚོང་སྟེ་ ག་ཅི་ ཐོབ་ཨིན་ན?", "What do people get by selling cloth?", ["ཁེ་འབབ", "ལོ་ཐོག", "ཤེས་ཡོན", "ཐགས་ཤིང"], 0, "Income, profit (ཁེ་འབབ).", "standard"),
    ("རྩོམ་འདི་ནང་ ང་བཅས་ཀྱིས་ ག་ཅི་ འབད་དགོ་ཟེར་ སླབ་ཨིན་ན?", "What does the essay say we must do?", ["ལག་བཟོ་འདི་ སྲུང་སྐྱོབ་ འབད་དགོ", "ཐགས་ཤིང་ བཀོ་དགོ", "ཀི་ར་ ཉོ་མི་དགོ", "ཐགས་ ཚོང་མི་དགོ"], 0, "Protect (preserve) this craft.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b36-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཆོ་འཕྲུལ", "རྫུ་འཕྲུལ", ["ཟམ་པ", "ཆུ་ཡུར", "ལོ་ཐོག"], "miracle", "p. 258"),
    ("གོ་རྟོགས", "ཤེས་རྟོགས", ["ཉལ་ས", "དྲི་བ", "ཟླཝ"], "understanding", "p. 110"),
    ("ཁང་གཉེར", "ཁྱིམ་སྲུངཔ", ["ཚོང་པ", "སློབ་དཔོན", "ཞིང་པ"], "caretaker, housekeeper", "pp. 66, 80"),
    ("གོ་ཆོདཔ", "ཕན་ཐོགསཔ", ["བཙོག་པ", "གསརཔ", "དམའ་བ"], "useful", "p. 110"),
    ("བག་ཟོན", "དོགས་ཟོན", ["ངལ་གསོ", "ཁོང་ཁྲོ", "དགའ་བ"], "caution, care", "pp. 404, 598"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning (DDC Dzongkha-English Dictionary, {pg}, marked as synonyms).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀི་ར་འདི་གི་ སྟོད་ཆ་ དམརཔོ་ ཨིན། ______ སྔོནམ་ ཨིན།\n\n(Fill the blank with the opposite: “The UPPER PART of this kira is red. The ___ is blue.”)",
    ["སྨད་ཆ", "སྟོད་ཆ", "ཁ་དོག", "ཐགས་ཤིང"], 0, "The opposite of སྟོད་ཆ (upper part) is སྨད་ཆ (lower part) (DDC Dzongkha-English Dictionary, pp. 342, 714).")
add(DZ, "Antonyms", "standard", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀི་ར་འདི་ འཇམ་ཅུག་ཅུ་ ཨིན། ཐགས་ཤིང་འདི་ ______ ཨིན།\n\n(Fill the blank with the opposite: “This kira is SOFT. This loom is ___.”)",
    ["སྲ་ཀྲག་ཀྲ", "འཇམ་ཅུག་ཅུ", "ལེགས་ཤོམ", "གསརཔ"], 0, "The opposite of འཇམ་ཅུག་ཅུ (soft, smooth) is སྲ་ཀྲག་ཀྲ (hard) (DDC Dzongkha-English Dictionary, pp. 270, 1027).")
for w, o, wrong, en, pg in [
    ("སྐ་པག་པ", "ལྷ་སི་སི", ["མངར་ཏོང་ཏོ", "དམརཔོ", "ཚ་ཏོམ"], "thick (of a liquid) / thin, dilute", "pp. 26, 1074"),
    ("དོག་དྲགས", "ཡང་དྲགས", ["ཁག་དྲགས", "དམ་དྲགས", "འཇམ་དྲགས"], "cramped, narrow / airy, spacious", "pp. 403, 871"),
    ("ཁ་བསྡོམ", "ཁ་བྲལ", ["ཟ", "ལྷག", "འཐག"], "join, unite / separate, part", "pp. 60, 61"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}) (DDC Dzongkha-English Dictionary, {pg}).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ ལྷ་ཁང་ནང་ ཡོད།", "The lama's ___ (bell) is in the temple.", ["ཕྱག་དྲིལ", "དྲིལ་བུ", "གཟིམ་ཆས", "དབུ་གུར"],
     "For a lama the honorific of དྲིལ་བུ (bell) is ཕྱག་དྲིལ (DDC Dzongkha-English Dictionary, pp. 422, 573)."),
    ("བླམ་གྱི་ ______ ཐང་ཁར་ ཕུབ་ཡི།", "The lama's ___ (tent) was put up on the open ground.", ["དབུ་གུར", "གུར", "ཕྱག་དྲིལ", "གཟིམ་ཆས"],
     "For a lama the honorific of གུར (tent) is དབུ་གུར (DDC Dzongkha-English Dictionary, p. 108)."),
    ("ང་བཅས་ཀྱིས་ ______ ཆུ་ཁ་ལུ་ ཕུབ་ཡི།", "We put up our ___ (tent) by the river.", ["གུར", "དབུ་གུར", "ཕྱག་དྲིལ", "གཟིམ་ཆས"],
     "Honorific words are never used for oneself, so the plain word གུར is correct (DDC Dzongkha-English Dictionary, p. 108)."),
    ("བླམ་གྱི་ ______ དཀརཔོ་ ཨིན།", "The lama's ___ (bedding) is white.", ["གཟིམ་ཆས", "ཉལ་ཆས", "དབུ་གུར", "ཕྱག་དྲིལ"],
     "For a lama the honorific of ཉལ་ཆས (bedding) is གཟིམ་ཆས (DDC Dzongkha-English Dictionary, pp. 287, 847)."),
    ("ང་གི་ ______ ཉལ་ཁྲི་གུ་ ཡོད།", "My ___ (bedding) is on the bed.", ["ཉལ་ཆས", "གཟིམ་ཆས", "དབུ་གུར", "ཕྱག་དྲིལ"],
     "Honorific words are never used for oneself, so the plain word ཉལ་ཆས is correct (DDC Dzongkha-English Dictionary, p. 287)."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལོ་རྒྱུས་______་དཔེ་དེབ།\n\n(Choose the correct genitive particle: “a history book (a book of history)”.)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “ལོ་རྒྱུས” ends in ས, so: ལོ་རྒྱུས་ཀྱི་དཔེ་དེབ། (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདགེ་སློང་______་ དཔེ་ཆ་ ལྷག་ཡི།\n\n(Choose the correct ergative particle: “The monk read the scripture.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “དགེ་སློང” ends in ང, so: དགེ་སློང་གིས་ (The Grammar of Dzongkha, ch. 5, p. 169).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་ཞང་ ཨ་པ་______ རྒས།\n\n(Choose the correct word: “Uncle is older THAN father.”)",
    ["བ", "གིས", "ལུ", "གི"], 0, "“Than” is shown by the postposition བ after the noun compared, e.g. ཁྱོད་ཀྱི་ཕོ་རྒནམ་བ་རྒས། (The Grammar of Dzongkha, ch. 4, pp. 125-126).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “loom” is correct?)", ["ཐགས་ཤིང", "ཐག་ཤིང", "ཐགས་ཤིན", "ཐབས་ཤིང"], 0,
    "Loom is spelt ཐགས་ཤིང (DDC Dzongkha-English Dictionary, p. 351).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “colour” is correct?)", ["ཁ་དོག", "ཁ་དོགས", "ཁ་ཏོག", "ཁ་དྲོག"], 0,
    "Colour is spelt ཁ་དོག (DDC Dzongkha-English Dictionary, p. 59).")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch36():
    from collections import Counter
    from fractions import Fraction as F
    from math import comb, isqrt
    # REAL livestock 2024 (IALC 2025)
    lv = {"Cattle": 218438, "Goats": 55803, "Pigs": 34059, "Yak": 29432, "Equine": 10499, "Sheep": 9176}
    assert sorted(lv, key=lv.get, reverse=True)[2] == "Pigs" and lv["Cattle"] - lv["Goats"] == 162635
    assert round(lv["Cattle"] / lv["Yak"], 1) == 7.4 and lv["Yak"] + lv["Equine"] + lv["Sheep"] == 49107
    # REAL livestock 2023 vs 2024 (IALC 2023, 2025)
    t = {"Pigs": (29625, 34059), "Goats": (60798, 55803), "Sheep": (9411, 9176), "Equine": (10117, 10499), "Poultry": (819335, 924488)}
    assert {k for k, (a, b) in t.items() if b < a} == {"Goats", "Sheep"} and t["Pigs"][1] == lv["Pigs"] and t["Goats"][1] == lv["Goats"]
    assert round((34059 - 29625) / 29625 * 100) == 15 and 924488 - 819335 == 105153 and 60798 - 55803 == 4995
    assert round((60798 - 55803) / 60798 * 100) == 8 and round((924488 - 819335) / 819335 * 100) == 13  # agree with the release
    # REAL cardamom (IALC 2025)
    p20, p24, a20, a24 = 2175, 1122, 5543, 2547
    assert p20 - p24 == 1053 and round((p20 - p24) / p20 * 100) == 48 and round(p20 / a20, 2) == .39 and round(p24 / a24, 2) == .44
    # illustrative charts
    milk = [12, 15, 14, 18, 21, 24]; rises = [b - a for a, b in zip(milk, milk[1:])]
    assert [i for i, r in enumerate(rises) if r < 0] == [1] and rises.index(max(rises)) == 2 and rises.count(max(rises)) == 1
    assert sum(milk) == 104 and round(sum(milk) / 6, 1) == 17.3 and (milk[-1] - milk[0]) / milk[0] * 100 == 100
    assert 240000 * .25 == 60000 and 360 * .10 == 36 and round(240000 * (.35 - .20)) == 36000
    assert (2 - 1.25) * 60 == 45 and 36 / 3 == 12 and (36 - 20) / (3 - 2) == 16
    s = sorted([12, 7, 19, 3, 15, 10]); assert (s[2] + s[3]) / 2 == 11
    assert 6 * 50 - 5 * 48 == 60 and [a * d - b * c for a, b, c, d in [(5, 2, 3, 4), (6, 1, 2, 3), (7, 3, 2, 4)]] == [14, 16, 22]
    # aptitude
    assert 37 - 15 + 1 == 23 and 18000 / 1.2 == 15000 and (1400 - 1250) / 1250 * 100 == 12 and 300 / 15 == 20
    assert chr(ord("O") + 5) == "T" and [ord(c) - 64 for c in "FHKOT"] == [6, 8, 11, 15, 20]
    assert [6 + 5 * k * (k + 1) // 2 for k in range(6)] == [6, 11, 21, 36, 56, 81] and [p * p for p in (2, 3, 5, 7, 11, 13)] == [4, 9, 25, 49, 121, 169]
    assert [(a + b) * a for a, b in [(2, 5), (3, 4), (4, 6), (5, 7)]] == [14, 21, 40, 60]
    assert sorted("NOINO") == sorted("ONION") and len({10 * a + b for a in (1, 4, 7) for b in (1, 4, 7) if a != b}) == 6 and 1 - F(2, 5) - F(1, 3) == F(4, 15) and 40 // 5 * 3 == 24
    assert F(3, 8) * 64 == 24 and F(5, 6) * 30 == 25 and isqrt(8 ** 2 + 15 ** 2) == 17 and 8 ** 2 + 15 ** 2 == 289
    assert (10 * 60 + 50 + 2 * 60 + 50) == 13 * 60 + 40 and ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"][(4 - 4) % 7] == "Mon" and [4 * (n + 1) - 4 for n in range(1, 6)] == [4, 8, 12, 16, 20]
    # Kinley first; Pem < Lhaden < Choden < Dechen -> only one order
    from itertools import permutations
    ok = [o for o in permutations(["Kinley", "Pem", "Lhaden", "Choden", "Dechen"]) if o[0] == "Kinley"
          and o.index("Pem") < o.index("Lhaden") < o.index("Choden") < o.index("Dechen")]
    assert len(ok) == 1 and ok[0][2] == "Lhaden"
    # structure
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 11
    assert all(x["exp"] and x["topic"] and x["diff"] in ("foundation", "standard", "advanced") for x in Q)


check_batch36()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

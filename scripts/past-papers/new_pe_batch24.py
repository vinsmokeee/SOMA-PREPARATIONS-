# PE batch 24 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a SELF-INTRODUCTION,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the external-reserves line (RMA via Business Bhutan / Trading Economics) and the 2023 electricity-sales pie (Druk Green Power / Kuensel) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-24"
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
           "Rain water is almost free of salt, yet the sea is salty. The reason lies in the long journey that water makes. "
           "As rain falls and runs over the land, it slowly dissolves tiny amounts of minerals from the rocks. Rivers carry "
           "these dissolved minerals down to the sea. The amount in any river is too small to taste, which is why river "
           "water seems fresh.\n\n"
           "In the sea, the Sun heats the surface and water evaporates, rising as vapour to form clouds. The minerals, "
           "however, cannot evaporate, so they are left behind. Over millions of years, this endless cycle has made the "
           "sea saltier and saltier. Today about 3.5 per cent of sea water, by weight, is dissolved salt.\n\n"
           "Some lakes with no outlet to the sea, such as the Dead Sea, are far saltier still, because water leaves them "
           "only by evaporation.\n\n")
PQ = [
    ("Where does the salt in the sea come from, according to the passage?", ["Minerals dissolved from rocks and carried by rivers", "Salt mines under the sea", "Rain that falls on the sea", "Fish and other sea animals"], 0,
     "Rain “dissolves tiny amounts of minerals from the rocks. Rivers carry these dissolved minerals down to the sea.”"),
    ("Why does river water taste fresh?", ["The amount of dissolved minerals is too small to taste", "Rivers contain no minerals at all", "The Sun removes the salt", "Rivers flow too fast"], 0,
     "“The amount in any river is too small to taste.”"),
    ("Why does the salt stay in the sea when water evaporates?", ["Minerals cannot evaporate", "The salt sinks to the sea floor", "Clouds carry the salt back", "Fish absorb the salt"], 0,
     "“The minerals, however, cannot evaporate, so they are left behind.”"),
    ("About what percentage of sea water, by weight, is dissolved salt?", ["3.5%", "35%", "0.35%", "13.5%"], 0,
     "“Today about 3.5 per cent of sea water, by weight, is dissolved salt.”"),
    ("Why is the Dead Sea saltier than the oceans?", ["Water leaves it only by evaporation", "It is fed by salty rain", "It is deeper than the oceans", "It has many rivers flowing out of it"], 0,
     "“Water leaves them only by evaporation.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b24-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "One of my friends ______ in Paro.", ["lives", "live", "are living", "have lived"], 0,
    "The subject is “one”, so the verb is singular.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "Farmers in the north are used to ______ up before dawn.", ["getting", "get", "got", "be getting"], 0,
    "“Be used to” is followed by the -ing form.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The cattle ______ grazing on the hillside.", ["are", "is", "was", "has"], 0,
    "“Cattle” is a plural noun.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "He hasn’t called me ______ last Friday.", ["since", "for", "from", "after"], 0,
    "“Since” is used with a point in time.")
add(ENG, "Grammar", "foundation", FILL + "The novel is ______ interesting that I cannot put it down.", ["so", "such", "too", "very"], 0,
    "“So + adjective + that” shows a result.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “allude” and “elude”?",
    ["To allude is to refer to something indirectly; to elude is to escape or avoid.", "To elude is to refer indirectly; to allude is to escape.", "Both mean to escape.", "Both mean to refer."], 0,
    "She alluded to an old story; the thief eluded the police.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “gullible” is correct?",
    ["The gullible man believed every story the trickster told him.", "The gullible river flooded the fields.", "She gullibled the cake.", "The mountain was gullible and steep."], 0,
    "Gullible means easily fooled.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “claustrophobia” mean?", ["Fear of small, enclosed spaces", "Fear of heights", "Fear of water", "Love of crowds"], 0,
    "A person with claustrophobia feels panic in lifts, tunnels and other closed spaces.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "Her careful ______ to detail made her an excellent editor.", ["attention", "tension", "intention", "attendance"], 0,
    "“Attention to detail” means careful notice of small things.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a group of ships sailing together”.", ["Fleet", "Flock", "Herd", "Swarm"], 0,
    "A fleet of ships; a flock of birds; a herd of cattle; a swarm of bees.")

for sent, right, wrong, exp in [
    ("The merchant lived in an OPULENT house.", "luxurious", ["small", "rented", "ruined"], "Opulent means rich and luxurious."),
    ("Don’t waste time on TRIVIAL matters.", "unimportant", ["urgent", "legal", "difficult"], "Trivial means of little importance."),
    ("The student looked PERPLEXED by the question.", "confused", ["pleased", "bored", "angry"], "Perplexed means puzzled."),
    ("I CONCUR with the committee’s decision.", "agree", ["disagree", "argue", "wait"], "To concur is to agree."),
    ("The INTREPID climbers reached the summit.", "fearless", ["tired", "careless", "young"], "Intrepid means fearless and bold."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("gentle", "rough", ["mild", "soft", "kind"], "Gentle means soft and mild; rough means harsh."),
    ("absent", "present", ["away", "missing", "gone"], "Absent means not there; present means there."),
    ("entrance", "exit", ["door", "gate", "entry"], "An entrance is a way in; an exit is a way out."),
    ("sweet", "bitter", ["sugary", "pleasant", "honeyed"], "Sweet and bitter are opposite tastes."),
    ("tight", "loose", ["firm", "fixed", "narrow"], "Tight means firmly fixed; loose means not firmly fixed."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("absent", "sweet") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of girls, Sangay is 9th from the left and 15th from the right. How many girls are in the row?", ["23", "24", "22", "25"], 0,
    "9 + 15 − 1 = 23.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Box A is heavier than box C. Box B is lighter than box C. Box D is heavier than A. Box E is the heaviest. Which box is the second heaviest?", ["D", "A", "C", "E"], 0,
    "E > D > A > C > B.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "If 20% of a number equals 30% of 60, what is the number?", ["90", "40", "120", "18"], 0,
    "30% of 60 = 18; 18 ÷ 0.2 = 90.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "advanced", "To pass an exam a student needs 40% of the total marks. Tashi scored 180 and failed by 20 marks. What are the total marks?", ["500", "450", "400", "200"], 0,
    "The pass mark is 180 + 20 = 200, which is 40%, so the total is 200 ÷ 0.4 = 500.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "Water flows into a tank at 25 litres a minute. How long will it take to fill a 1,500-litre tank?", ["1 hour", "40 minutes", "1.5 hours", "25 minutes"], 0,
    "1,500 ÷ 25 = 60 minutes.")
add(A, "Rates and cost", "standard", "How much interest does Nu. 5,000 earn in 3 years at 8% a year (simple interest)?", ["Nu. 1,200", "Nu. 400", "Nu. 1,500", "Nu. 6,200"], 0,
    "5,000 × 8 × 3 ÷ 100 = Nu. 1,200.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nC  D  F  I  M  ?", ["R", "Q", "S", "P"], 0,
    "The gaps grow by one: +1, +2, +3, +4, +5. M (13) + 5 = R (18).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which pair of letters comes next in the series?\n\nAZ  CX  EV  ?", ["GT", "FU", "GU", "HT"], 0,
    "The first letter moves forward by 2 (A, C, E, G) and the second moves back by 2 (Z, X, V, T).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n5, 8, 13, 20, 29, ?", ["40", "38", "39", "41"], 0,
    "The differences are 3, 5, 7, 9, so the next is 11: 29 + 11 = 40.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n729, 243, 81, 27, ?", ["9", "3", "1", "13"], 0,
    "Each term is divided by 3: 27 ÷ 3 = 9.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n5, 3 = 10\n4, 6 = 20\n7, 2 = 7\nthen 6, 4 = ?", ["18", "24", "20", "14"], 0,
    "Rule: multiply the numbers and subtract the first. 15 − 5 = 10, 24 − 4 = 20, 14 − 7 = 7, so 24 − 6 = 18.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nBee is to honey as cow is to:", ["Milk", "Grass", "Calf", "Farm"], 0,
    "A bee produces honey; a cow produces milk.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nIce is to cold as fire is to:", ["Hot", "Wood", "Smoke", "Red"], 0,
    "Ice is cold; fire is hot.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters MLEAC, you get the name of an:", ["Animal", "Instrument", "Island", "Insect"], 0,
    "MLEAC unscrambles to CAMEL.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which is the odd one out: Thimphu, Paro, Punakha, Dhaka?", ["Dhaka", "Thimphu", "Paro", "Punakha"], 0,
    "Thimphu, Paro and Punakha are in Bhutan; Dhaka is the capital of Bangladesh.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some apples are red. Some red things are cars.\n\nConclusions:\nI. Some apples are cars.\nII. Some cars are red.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "Nothing links apples to cars, so I does not follow; some red things are cars, so some cars are red (II).")
add(A, "Logical puzzles", "advanced", "How many times does the digit 3 appear when you write all the whole numbers from 1 to 40?", ["14", "13", "4", "11"], 0,
    "Units digit: 3, 13, 23, 33 (4 times); tens digit: 30–39 (10 times). Total 14.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many diagonals does a hexagon have?", ["9", "6", "12", "3"], 0,
    "n(n − 3) ÷ 2 = 6 × 3 ÷ 2 = 9.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "Which fraction is equal to 0.625?", ["5/8", "3/5", "6/25", "5/6"], 0,
    "5 ÷ 8 = 0.625.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "advanced", "If A : B = 2 : 3 and B : C = 4 : 5, what is A : C?", ["8 : 15", "2 : 5", "6 : 5", "4 : 3"], 0,
    "Make B the same: A : B = 8 : 12 and B : C = 12 : 15, so A : C = 8 : 15.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 3/4 of 100\nColumn B: 4/5 of 90", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "3/4 of 100 = 75 and 4/5 of 90 = 72.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Kezang walks 10 m north, then 6 m east, then 10 m south. How far is he from his starting point?", ["6 m", "26 m", "16 m", "10 m"], 0,
    "The north and south walks cancel, leaving him 6 m east of the start.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "advanced", "A leap year begins on a Monday. On which day of the week does it end?", ["Tuesday", "Monday", "Wednesday", "Sunday"], 0,
    "366 days = 52 weeks + 2 days. 1 January is Monday, so 31 December (365 days later) is Tuesday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which vitamin does the human body make when the skin is exposed to sunlight?", ["Vitamin D", "Vitamin A", "Vitamin C", "Vitamin B12"], 0,
    "Sunlight on the skin helps the body make vitamin D.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nWhere will the shaded square be in Figure 5?",
    ["Bottom-right corner", "Bottom-middle", "Centre", "Top-left corner"], 0,
    "The shaded square moves one step clockwise around the edge: top-left, top-middle, top-right, middle-right, so next is bottom-right.", image="/papers/soma/b24-walk.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
R = "Study the line graph (real figures; source: Royal Monetary Authority) and answer the question.\n\n"
IMG = "/papers/soma/b24-reserves.png"
SRC = " Source: Royal Monetary Authority (reported by Business Bhutan and Trading Economics)."
add(DI, "Line charts", "foundation", R + "By how much did the reserves rise from January 2024 to January 2025?", ["USD 251 million", "USD 262 million", "USD 513 million", "USD 154 million"], 0, "854 − 603 = USD 251 million." + SRC, image=IMG)
add(DI, "Line charts", "standard", R + "By about what percentage did the reserves grow from January 2024 to January 2025?", ["42%", "29%", "25%", "58%"], 0, "251 ÷ 603 × 100 ≈ 41.6%." + SRC, image=IMG)
add(DI, "Line charts", "foundation", R + "By how much did the reserves rise in total from January 2024 to December 2025?", ["USD 513 million", "USD 262 million", "USD 251 million", "USD 1,116 million"], 0, "1,116 − 603 = USD 513 million." + SRC, image=IMG)
add(DI, "Line charts", "standard", R + "The December 2025 reserves were about how many times the January 2024 reserves?", ["About 1.85 times", "About 2.5 times", "About 1.3 times", "About 3 times"], 0, "1,116 ÷ 603 ≈ 1.85." + SRC, image=IMG)
E = "Study the pie chart (real figures; source: Druk Green Power Corporation) and answer the question.\n\n"
IMG = "/papers/soma/b24-power.png"
SRC = " Source: Druk Green Power Corporation (reported by Kuensel)."
add(DI, "Pie charts", "standard", E + "About what percentage of the 2023 electricity sales came from exports?", ["67%", "33%", "50%", "75%"], 0, "16.9 ÷ 25.17 × 100 ≈ 67%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", E + "By how much did export sales exceed domestic sales?", ["Nu. 8.63 billion", "Nu. 8.27 billion", "Nu. 25.17 billion", "Nu. 7.63 billion"], 0, "16.9 − 8.27 = Nu. 8.63 billion." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", E + "Export sales were roughly how many times domestic sales?", ["About 2 times", "About 3 times", "About 1.5 times", "About 4 times"], 0, "16.9 ÷ 8.27 ≈ 2.04." + SRC, image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b24-classes.png"
add(DI, "Bar charts", "foundation", B + "Which class has the most students?", ["Class VIII", "Class VII", "Class X", "Class VI"], 0, "Totals: VI 55, VII 60, VIII 65, IX 60, X 60.", image=IMG)
add(DI, "Bar charts", "foundation", B + "In how many classes are there more girls than boys?", ["2", "1", "3", "4"], 0, "Class VII (32 > 28) and Class X (35 > 25).", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many boys are there in the five classes altogether?", ["150", "145", "155", "160"], 0, "30 + 28 + 35 + 32 + 25 = 150.", image=IMG)
add(DI, "Bar charts", "standard", B + "About what percentage of Class X are girls?", ["58%", "35%", "42%", "70%"], 0, "35 ÷ 60 × 100 ≈ 58%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How does the total number of boys compare with the total number of girls?", ["They are equal", "There are 5 more boys", "There are 5 more girls", "There are 10 more boys"], 0, "Boys 150; girls 25 + 32 + 30 + 28 + 35 = 150.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many students are in Class IX?", ["60", "32", "28", "64"], 0, "32 + 28 = 60.", image=IMG)
C = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Courier charges\n\n| Parcel weight | Charge (Nu.) |\n|---|---|\n| 1 kg | 80 |\n| 2 kg | 110 |\n| 3 kg | 140 |\n| 4 kg | ? |\n\n")
add(DI, "Tables", "foundation", C + "By how much does the charge rise for each extra kilogram?", ["Nu. 30", "Nu. 80", "Nu. 40", "Nu. 20"], 0, "110 − 80 = 140 − 110 = Nu. 30.")
add(DI, "Tables", "foundation", C + "What is the charge for a 4 kg parcel?", ["Nu. 170", "Nu. 160", "Nu. 180", "Nu. 200"], 0, "140 + 30 = Nu. 170.")
add(DI, "Tables", "standard", C + "If the charge is a fixed amount plus Nu. 30 per kilogram, what is the fixed amount?", ["Nu. 50", "Nu. 80", "Nu. 30", "Nu. 20"], 0, "80 − 30 = Nu. 50.")
add(DI, "Tables", "standard", C + "What parcel weight would cost Nu. 260?", ["7 kg", "6 kg", "8 kg", "9 kg"], 0, "(260 − 50) ÷ 30 = 7 kg.")
add(DI, "Tables", "foundation", C + "What would a 10 kg parcel cost?", ["Nu. 350", "Nu. 300", "Nu. 800", "Nu. 330"], 0, "50 + 30 × 10 = Nu. 350.")
add(DI, "Statistics basics", "foundation", "What is the mean of 6, 9, 12, 15, 18 and 24?", ["14", "13.5", "12", "15"], 0,
    "(6 + 9 + 12 + 15 + 18 + 24) ÷ 6 = 84 ÷ 6 = 14.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "What is the median of 11, 3, 7, 9, 5 and 13?", ["8", "7", "9", "8.5"], 0,
    "In order: 3, 5, 7, 9, 11, 13. The median is (7 + 9) ÷ 2 = 8.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average weight of 8 boys is 50 kg. A boy weighing 45 kg leaves and a boy weighing 61 kg joins. What is the new average?", ["52 kg", "51 kg", "50 kg", "53 kg"], 0,
    "(400 − 45 + 61) ÷ 8 = 416 ÷ 8 = 52 kg.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "Pema walks 6 km at 3 km/h and then cycles 18 km at 18 km/h. What is her average speed for the whole 24 km?", ["8 km/h", "10.5 km/h", "12 km/h", "6 km/h"], 0,
    "Time = 2 h + 1 h = 3 h; 24 ÷ 3 = 8 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows the number of tourists each year from 2015 to 2025?", ["Line graph", "Pie chart", "Venn diagram", "Scatter graph"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a family’s monthly spending is divided among food, rent, school fees and savings?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nIn each cross-shaped figure, the centre number is found from the four outer numbers in the same way. What is the missing number?", ["5", "6", "4", "9"], 0,
    "The centre is the sum of the four outer numbers: 3 + 5 + 2 + 4 = 14, 6 + 1 + 3 + 2 = 12, so 4 + 4 + 5 + ? = 18 and ? = 5.", image="/papers/soma/b24-crosses.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a SELF-INTRODUCTION), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "རང་ངོ་སྤྲོད།\n"
       "ང་གི་མིང་ ཀུན་ལེགས་ཨིན། ང་ བུམ་ཐང་ལུ་ སྐྱེས་ཡི། ང་ ད་ལྟོ་ ལོ་ ༢༢ ལང་ཡི། ང་ ཤེར་གྲུབ་རྩེ་ མཐོ་རིམ་སློབ་གྲྭ་ལས་ "
       "ཤེས་ཚད་ ཐོན་ཡི། ང་ལུ་ དཔེ་དེབ་ ལྷག་ནི་དང་ རྐང་རྩེད་ རྩེ་ནི་ལུ་ དགའ། ང་ མ་འོངས་པ་ལུ་ སློབ་དཔོན་ཅིག་ "
       "ལཱ་འབད་ནི་ ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཚིག་ཚན་འདི་ནང་ ག་གི་ སྐོར་ལས་ སླབ་ཨིན་ན?", "Who is the passage about?", ["ཀུན་ལེགས", "སློབ་དཔོན", "བུམ་ཐང", "ཤེར་གྲུབ་རྩེ"], 0, "About Kunley, who introduces himself.", "foundation"),
    ("ཀུན་ལེགས་ ག་ཏེ་ སྐྱེས་ཡི་ག?", "Where was Kunley born?", ["བུམ་ཐང", "ཐིམ་ཕུ", "སྤ་རོ", "ཤར་གསུམ"], 0, "In Bumthang.", "foundation"),
    ("ཀུན་ལེགས་ ད་ལྟོ་ ལོ་ ག་དེམ་ཅིག་ ལང་ཡི་ག?", "How old is Kunley now?", ["༢༢", "༡༢", "༣༢", "༢༠"], 0, "22 years old.", "foundation"),
    ("ཀུན་ལེགས་ལུ་ ག་ཅི་ འབད་ནི་ལུ་ དགའ་ག?", "What does Kunley like doing?", ["དཔེ་དེབ་ ལྷག་ནི་དང་ རྐང་རྩེད་ རྩེ་ནི", "གླུ་ལེན་ནི་དང་ ཞབས་ཁྲ་ འཁྲབ་ནི", "ཞིང་ལཱ་ འབད་ནི", "ཁ་ལག་ བཙོ་ནི"], 0, "Reading books and playing football.", "standard"),
    ("ཀུན་ལེགས་ མ་འོངས་པ་ལུ་ ག་ཅི་ ལཱ་ འབད་ནི་སྨོ?", "What does Kunley want to work as in future?", ["སློབ་དཔོན", "སྨན་པ", "ཚོང་པ", "སྣུམ་འཁོར་ བཏང་མི"], 0, "A teacher (སློབ་དཔོན).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b24-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ལམ་ལུགས", "སྲོལ་ལུགས", ["ལམ་ཁ", "ལམ་ཡིག", "ལམ་སྟོན"], "custom, tradition"),
    ("རྒྱུ་མཚན", "རྒྱུ་རྐྱེན", ["འབྲས་བུ", "མཇུག", "དཔེ"], "reason, cause"),
    ("དཔེ་མཚོན", "དཔེར་བརྗོད", ["དཔེ་ཆ", "དྲི་བ", "ལན"], "example"),
    ("ཁྱད་ཆོས", "ཁྱད་པར", ["ཉེས་པ", "ནོར་འཁྲུལ", "ཆ་མཉམ"], "special feature"),
    ("གྲོས་བསྡུར", "བགྲོ་གླེང", ["འཐབ་རྩོད", "ངལ་གསོ", "རྩེད་མོ"], "discussion"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསློབ་དཔོན་གྱིས་ སློབ་ཚན་ སློབ་སྟོན་ འབད་ཡི། སློབ་ཕྲུག་ཚུ་གིས་ ______ འབད་ཡི།\n\n(Fill the blank with the opposite: “The teacher TAUGHT the lesson. The students ___ it.”)",
    ["སློབ་སྦྱོང", "སློབ་སྟོན", "བཀོད་ཁྱབ", "ཞུ་ཡིག"], 0, "The opposite of སློབ་སྟོན (teach) is སློབ་སྦྱོང (learn).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསློབ་ཁང་ནང་ ཁ་ཤུགས་ ཆེ་ཏོག་ཏོ་ ཡོད། དཔེ་མཛོད་ནང་ ______ ཡོད།\n\n(Fill the blank with the opposite: “The classroom was NOISY. The library was ___.”)",
    ["ཁུ་སིམ་སི", "ཁ་ཤུགས་ཅན", "གཡེང་སི", "སྐད་ཆེན"], 0, "The opposite of ཁ་ཤུགས་ཆེ (noisy) is ཁུ་སིམ་སི (quiet).")
for w, o, wrong, en in [
    ("འཛོམས", "ཁ་འཐོར", ["བསྡུ", "ཚོགས", "འདུ"], "gather / scatter"),
    ("ཡུན་རིང", "ཡུན་ཐུང", ["ཡུན་བརྟན", "དུས་ཡུན", "རྟག་པ"], "long time / short time"),
    ("ལྷག", "ཆད", ["མང", "གང", "རྒྱས"], "surplus, more / short, less"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་ ______ ནང་ ཕེབས་ཡི།", "The lama went into his ___ (room).", ["གཟིམ་ཆུང", "ཁང་མིག", "ཁྱིམ", "ཐབ་ཚང"],
     "A lama's room is called གཟིམ་ཆུང (honorific)."),
    ("ཨ་ཞང་གི་ ______ ནག་པོ་ ཨིན།", "Uncle's ___ (shoes) are black.", ["ཞབས་ལྷམ", "ལྷམ", "གོ་ལ", "དབུ་ཞྭ"],
     "For an elder, the honorific of ལྷམ (shoes) is ཞབས་ལྷམ."),
    ("ཨ་ཞང་གི་ ______ ཆག་སོ་ཡི།", "Uncle's ___ (glasses) broke.", ["སྤྱན་ཤེལ", "མིག་ཤེལ", "ཞབས་ཤེལ", "ཤེལ་དམ"],
     "For an elder, the honorific word for spectacles is སྤྱན་ཤེལ."),
    ("བླམ་ ______ ཡི།", "The lama ___ (smiled/laughed).", ["བཞད", "གད", "ངུ", "སླབ"],
     "For a lama, the honorific of གད (laugh) is བཞད."),
    ("ང་གི་ ______ ཆག་སོ་ཡི།", "My ___ (glasses) broke.", ["མིག་ཤེལ", "སྤྱན་ཤེལ", "ཞབས་ཤེལ", "སྐུ་ཤེལ"],
     "Honorific words are never used for oneself, so the plain word མིག་ཤེལ is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལྷ་ཁང་______་སྒོ།\n\n(Choose the correct genitive particle: “the door of the temple”.)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ལྷ་ཁང” ends in ང, so: ལྷ་ཁང་གི་སྒོ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབཀྲིས་དཔལ་______་མེ་ཏོག་ བཙུགས་ཡི།\n\n(Choose the correct ergative particle: “Tashi Pel planted flowers.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, མ, ར and ལ. “བཀྲིས་དཔལ” ends in ལ, so: བཀྲིས་དཔལ་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆརཔ་ མ་ཆད་ ______ ང་བཅས་ ཁྱིམ་ནང་ སྡོད་ཡི།\n\n(Choose the correct word: “We stayed at home UNTIL the rain stopped.”)",
    ["ཚུན་ཚོད", "བཅིན", "པ་ཅིན", "རུང"], 0, "“Until” is shown by ཚུན་ཚོད: མ་ཆད་ཚུན་ཚོད།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Trashi Yangtse is correct?)", ["བཀྲ་ཤིས་གཡང་རྩེ", "བཀྲ་ཤིས་ཡང་རྩེ", "བཀྲ་ཤིས་གཡང་ཙེ", "བཀྲ་ཤི་གཡང་རྩེ"], 0,
    "Trashi Yangtse is spelt བཀྲ་ཤིས་གཡང་རྩེ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Samdrup Jongkhar is correct?)", ["བསམ་གྲུབ་ལྗོངས་མཁར", "བསམ་གྲུབ་ལྗོང་མཁར", "བསམ་གྲུབ་ལྗོངས་ཁར", "སམ་གྲུབ་ལྗོངས་མཁར"], 0,
    "Samdrup Jongkhar is spelt བསམ་གྲུབ་ལྗོངས་མཁར.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch24():
    from collections import Counter
    from fractions import Fraction as F
    r = [603, 854, 1116]  # REAL (RMA)
    assert r[1] - r[0] == 251 and round(251 / 603 * 100) == 42 and r[2] - r[0] == 513 and round(r[2] / r[0], 2) == 1.85
    ex, dom = 16.9, 8.27  # REAL (DGPC/Kuensel 2023)
    assert round(ex + dom, 2) == 25.17 and round(ex / (ex + dom) * 100) == 67 and round(ex - dom, 2) == 8.63 and round(ex / dom) == 2
    b, g = [30, 28, 35, 32, 25], [25, 32, 30, 28, 35]; t = [x + y for x, y in zip(b, g)]
    assert t.index(max(t)) == 2 and t.count(max(t)) == 1 and sum(y > x for x, y in zip(b, g)) == 2 and sum(b) == sum(g) == 150 and round(35 / 60 * 100) == 58 and t[3] == 60
    assert [50 + 30 * k for k in (1, 2, 3, 4)] == [80, 110, 140, 170] and (260 - 50) / 30 == 7 and 50 + 300 == 350
    assert sum([6, 9, 12, 15, 18, 24]) / 6 == 14 and (7 + 9) / 2 == 8 and (400 - 45 + 61) / 8 == 52 and 24 / 3 == 8 and 18 - 13 == 5 and 3 + 5 + 2 + 4 == 14 and 6 + 1 + 3 + 2 == 12
    assert 9 + 15 - 1 == 23 and round(.3 * 60 / .2) == 90 and round(200 / .4) == 500 and 1500 / 25 == 60 and 5000 * 8 * 3 / 100 == 1200
    assert chr(ord("M") + 5) == "R" and 29 + 11 == 40 and 27 // 3 == 9 and [a * b - a for a, b in [(5, 3), (4, 6), (7, 2), (6, 4)]] == [10, 20, 7, 18]
    assert sorted("MLEAC") == sorted("CAMEL") and sum(str(n).count("3") for n in range(1, 41)) == 14 and 6 * 3 // 2 == 9 and F(5, 8) == F(625, 1000)
    assert F(2, 3) * F(4, 5) == F(8, 15) and 75 > 72 and 365 % 7 == 1
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7


check_batch24()

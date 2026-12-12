# PE batch 21 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on INSTRUCTIONS (a recipe),
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the 13th Five Year Plan outlay pie (BBS; Business Bhutan; UN DESA) and the GDP-per-person bar chart (NSB National Accounts Statistics 2025) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-21"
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
           "In 1928 the Scottish scientist Alexander Fleming returned from a holiday to find that one of his dishes of "
           "bacteria had grown a patch of mould. Around the mould there was a clear ring where the bacteria had died. "
           "Instead of throwing the dish away, Fleming studied it and found that the mould released a substance that "
           "killed many kinds of bacteria. He called it penicillin.\n\n"
           "Fleming could not produce penicillin in large amounts, and for about ten years little was done with it. In the "
           "early 1940s, Howard Florey and Ernst Chain worked out how to purify it, and factories began making it in "
           "quantity. During the Second World War it saved the lives of many wounded soldiers whose wounds would otherwise "
           "have become fatally infected. In 1945 the three men shared the Nobel Prize.\n\n"
           "Penicillin was the first of the antibiotics. Doctors now warn that when antibiotics are used carelessly, "
           "bacteria can become resistant to them.\n\n")
PQ = [
    ("What did Fleming notice on his dish?", ["A clear ring around a patch of mould where bacteria had died", "That all the bacteria had grown larger", "A new kind of bacteria", "That the dish had broken"], 0,
     "“Around the mould there was a clear ring where the bacteria had died.”"),
    ("Why was little done with penicillin for about ten years?", ["Fleming could not produce it in large amounts", "It did not kill any bacteria", "It was kept secret by the army", "It was too dangerous to use"], 0,
     "“Fleming could not produce penicillin in large amounts, and for about ten years little was done with it.”"),
    ("What did Florey and Chain do?", ["Worked out how to purify penicillin so it could be made in quantity", "Discovered the mould", "Built the first hospital", "Proved bacteria cause disease"], 0,
     "“Howard Florey and Ernst Chain worked out how to purify it, and factories began making it in quantity.”"),
    ("The word “fatally” in the second paragraph most nearly means", ["causing death", "slightly", "slowly", "painfully but safely"], 0,
     "A fatal infection is one that causes death."),
    ("What warning is given in the last paragraph?", ["Careless use of antibiotics can make bacteria resistant", "Penicillin is no longer made", "Mould is always dangerous", "Antibiotics cure all illnesses"], 0,
     "“When antibiotics are used carelessly, bacteria can become resistant to them.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b21-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Three hours ______ enough to finish the paper.", ["is", "are", "were", "have"], 0,
    "A period of time thought of as one amount takes a singular verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "If I had known about the meeting, I ______ come.", ["would have", "will have", "would", "had"], 0,
    "A past unreal condition: “If I had known …, I would have come.”", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "A new bridge has been built ______ the river.", ["across", "among", "between", "into"], 0,
    "A bridge goes across a river, from one side to the other.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "Not only Pema but also her brothers ______ invited to the wedding.", ["were", "was", "is", "has"], 0,
    "With “not only … but also”, the verb agrees with the nearer subject (“her brothers”).")
add(ENG, "Grammar", "standard", FILL + "The officer asked me where I ______.", ["lived", "do live", "am living", "live?"], 0,
    "In reported speech the question becomes a statement in the past: “where I lived”.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “judicial” and “judicious”?",
    ["Judicial relates to courts and judges; judicious means showing good judgement.", "Judicious relates to courts; judicial means wise.", "Both mean wise.", "Both relate to courts."], 0,
    "The judicial system; a judicious decision.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “benevolent” is correct?",
    ["The benevolent old man gave free meals to travellers.", "The benevolent storm destroyed the bridge.", "She benevolented the rice.", "The road was benevolent and steep."], 0,
    "Benevolent means kind and generous.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “anonymous” mean?", ["Of unknown name", "Very famous", "Written in a foreign language", "Signed by many people"], 0,
    "An anonymous letter does not give the writer’s name.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The speaker’s voice was so ______ that half the audience fell asleep.", ["monotonous", "lively", "musical", "loud"], 0,
    "Monotonous means dull because it never changes.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a person who travels to a holy place for religious reasons”.", ["Pilgrim", "Tourist", "Monk", "Nomad"], 0,
    "Pilgrims visit sacred places such as Taktsang.")

for sent, right, wrong, exp in [
    ("The OBSTINATE child refused to eat.", "stubborn", ["hungry", "polite", "sick"], "Obstinate means refusing to change one’s mind."),
    ("She gave a VIVID description of the festival.", "lively and clear", ["short", "boring", "false"], "Vivid means producing clear, strong images."),
    ("The pain began to DIMINISH after an hour.", "lessen", ["increase", "spread", "return"], "To diminish is to become less."),
    ("Is this a GENUINE thangka or a copy?", "real", ["old", "costly", "damaged"], "Genuine means truly what it is said to be."),
    ("An IMMENSE glacier filled the valley.", "huge", ["melting", "tiny", "dirty"], "Immense means extremely large."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("failure", "success", ["defeat", "loss", "collapse"], "Failure and success are opposites."),
    ("strengthen", "weaken", ["reinforce", "support", "build"], "To strengthen is to make stronger; to weaken is to make weaker."),
    ("minimum", "maximum", ["least", "lowest", "smallest"], "The minimum is the least; the maximum is the most."),
    ("private", "public", ["personal", "secret", "own"], "Private means belonging to one person; public means open to all."),
    ("brave", "cowardly", ["bold", "daring", "fearless"], "Brave means ready to face danger; cowardly means lacking courage."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("failure", "minimum") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Karma is 11th from the front and 16th from the back of a queue. How many people are in the queue?", ["26", "27", "25", "28"], 0,
    "11 + 16 − 1 = 26.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Tashi is heavier than Ugyen. Chimi is heavier than Tashi. Wangmo is lighter than Ugyen. Who is the lightest?", ["Wangmo", "Ugyen", "Tashi", "Chimi"], 0,
    "Chimi > Tashi > Ugyen > Wangmo.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What percentage of 80 is 20?", ["25%", "20%", "40%", "16%"], 0,
    "20 ÷ 80 × 100 = 25%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "A village of 6,000 people grows by 5% each year. What will its population be after 2 years?", ["6,615", "6,600", "6,300", "6,650"], 0,
    "6,000 × 1.05 = 6,300; 6,300 × 1.05 = 6,615.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "advanced", "Pipe A can fill a tank in 6 hours and pipe B can fill it in 3 hours. How long will both pipes take together?", ["2 hours", "4.5 hours", "3 hours", "1.5 hours"], 0,
    "Together they fill 1/6 + 1/3 = 1/2 of the tank each hour, so 2 hours.")
add(A, "Rates and cost", "foundation", "12 eggs cost Nu. 96. How much will 30 eggs cost?", ["Nu. 240", "Nu. 200", "Nu. 288", "Nu. 230"], 0,
    "One egg costs Nu. 8; 30 × 8 = Nu. 240.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nC  H  M  R  ?", ["W", "V", "X", "U"], 0,
    "Each letter is five places after the one before: R (18) + 5 = W (23).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which pair of letters comes next in the series?\n\nBD  FH  JL  ?", ["NP", "MO", "NO", "OQ"], 0,
    "Each letter skips one: B _ D, F _ H, J _ L, N _ P.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n4, 5, 7, 10, 14, ?", ["19", "18", "20", "21"], 0,
    "The differences are 1, 2, 3, 4, so the next is 5: 14 + 5 = 19.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n3, 3, 6, 18, 72, ?", ["360", "288", "144", "216"], 0,
    "Multiply by 1, 2, 3, 4, then 5: 72 × 5 = 360.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "standard", "If:\n8, 2 = 17\n3, 5 = 16\n6, 6 = 37\nthen 4, 7 = ?", ["29", "28", "11", "22"], 0,
    "Rule: multiply the numbers and add 1. 8 × 2 + 1 = 17, 3 × 5 + 1 = 16, 6 × 6 + 1 = 37, so 4 × 7 + 1 = 29.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nKilogram is to weight as metre is to:", ["Length", "Time", "Heat", "Speed"], 0,
    "A kilogram measures weight; a metre measures length.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nPuppy is to dog as kitten is to:", ["Cat", "Mouse", "Calf", "Lamb"], 0,
    "A puppy is a young dog; a kitten is a young cat.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters NOMEL, you get the name of a:", ["Fruit", "Bird", "Tool", "Country"], 0,
    "NOMEL unscrambles to LEMON.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which of these words is the odd one out: rupee, ngultrum, dollar, kilogram?", ["Kilogram", "Rupee", "Ngultrum", "Dollar"], 0,
    "Rupee, ngultrum and dollar are currencies; a kilogram is a unit of weight.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All the students in the class are girls. Some girls play football.\n\nConclusions:\nI. Some students in the class play football.\nII. Some football players are girls.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "The girls who play football may not be in the class, so I does not follow; some girls play football, so some football players are girls (II).")
add(A, "Logical puzzles", "foundation", "If yesterday was Thursday, what day will it be the day after tomorrow?", ["Sunday", "Saturday", "Monday", "Friday"], 0,
    "Today is Friday; the day after tomorrow is Sunday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many vertices (corners) does a square-based pyramid have?", ["5", "4", "8", "6"], 0,
    "4 corners of the base and 1 at the top: 5.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 5/6 of 3/5 of 300?", ["150", "180", "250", "120"], 0,
    "3/5 of 300 = 180; 5/6 of 180 = 150.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "The ratio of boys to girls in a class is 5 : 6. There are 30 girls. How many students are in the class?", ["55", "50", "60", "66"], 0,
    "30 ÷ 6 = 5 per part; boys = 5 × 5 = 25; 25 + 30 = 55.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "foundation", "Compare Column A and Column B.\n\nColumn A: 7 × 8\nColumn B: 6 × 9", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "7 × 8 = 56 and 6 × 9 = 54.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Facing south, Deki turns 90° clockwise and then turns 180°. Which direction is she facing now?", ["East", "West", "North", "South"], 0,
    "90° clockwise from south is west; turning 180° from west gives east.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "How many days are there in the first quarter (January to March) of a leap year?", ["91", "90", "92", "89"], 0,
    "31 + 29 + 31 = 91.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which planet is closest to the Sun?", ["Mercury", "Venus", "Mars", "Earth"], 0,
    "Mercury is the planet nearest the Sun.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nThe dots form squares that grow each time. How many dots will Figure 5 have?",
    ["25", "20", "16", "36"], 0,
    "The figures are 1 × 1, 2 × 2, 3 × 3 and 4 × 4 squares, so Figure 5 has 5 × 5 = 25 dots.", image="/papers/soma/b21-dotsq.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
P = "Study the pie chart (real figures; sources: BBS, Business Bhutan, UN DESA) and answer the question.\n\n"
IMG = "/papers/soma/b21-plan.png"
SRC = " Sources: BBS; Business Bhutan; UN DESA (13th Five Year Plan outlay)."
add(DI, "Pie charts", "standard", P + "About what percentage of the total outlay is capital spending?", ["48%", "52%", "45%", "55%"], 0, "245,000 ÷ 512,283 × 100 ≈ 47.8%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", P + "By how much does current spending exceed capital spending?", ["Nu. 22,283 million", "Nu. 2,283 million", "Nu. 32,283 million", "Nu. 12,283 million"], 0, "267,283 − 245,000 = Nu. 22,283 million." + SRC, image=IMG)
add(DI, "Pie charts", "standard", P + "The plan runs for five years. On average, about how much is the total outlay per year?", ["Nu. 102 billion", "Nu. 51 billion", "Nu. 128 billion", "Nu. 256 billion"], 0, "512,283 ÷ 5 ≈ 102,457 million ≈ Nu. 102 billion." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", P + "On average, how much capital spending is planned per year?", ["Nu. 49,000 million", "Nu. 24,500 million", "Nu. 53,457 million", "Nu. 61,250 million"], 0, "245,000 ÷ 5 = Nu. 49,000 million." + SRC, image=IMG)
G = "Study the bar chart (real figures; source: National Statistics Bureau) and answer the question.\n\n"
IMG = "/papers/soma/b21-gdppc.png"
SRC = " Source: National Statistics Bureau, National Accounts Statistics 2025."
add(DI, "Bar charts", "foundation", G + "By how much did GDP per person rise from 2023 to 2024?", ["Nu. 37,184", "Nu. 47,184", "Nu. 36,184", "Nu. 27,184"], 0, "360,267 − 323,083 = Nu. 37,184." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "By about what percentage did GDP per person rise from 2023 to 2024?", ["11.5%", "7.5%", "10.3%", "37.2%"], 0, "37,184 ÷ 323,083 × 100 ≈ 11.5%." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", G + "Bhutan’s GDP in 2024 was about Nu. 280 billion. Using the 2024 GDP per person, about how many people does this imply?", ["About 777,000", "About 280,000", "About 360,000", "About 1.3 million"], 0, "280,000,000,000 ÷ 360,267 ≈ 777,000." + SRC, image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b21-rice.png"
add(DI, "Bar charts", "foundation", B + "How many bags of rice were sold in the five months?", ["700", "690", "720", "650"], 0, "120 + 150 + 90 + 180 + 160 = 700.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the average number of bags sold per month?", ["140", "150", "130", "175"], 0, "700 ÷ 5 = 140.", image=IMG)
add(DI, "Bar charts", "foundation", B + "In how many months were sales above the average?", ["3", "2", "4", "1"], 0, "Average 140: February (150), April (180) and May (160).", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of April’s sales to March’s sales?", ["2 : 1", "1 : 2", "3 : 2", "9 : 18"], 0, "180 : 90 = 2 : 1.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the difference between the best and the worst month?", ["90", "60", "80", "100"], 0, "180 − 90 = 90 bags.", image=IMG)
add(DI, "Bar charts", "standard", B + "About what percentage of the five months’ sales came in April?", ["26%", "18%", "30%", "36%"], 0, "180 ÷ 700 × 100 ≈ 25.7%.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Bus schedule\n\n| Stop | Time |\n|---|---|\n| Town A (departs) | 07:30 |\n| Town B | 09:00 |\n| Town C | 10:45 |\n| Town D (arrives) | 12:15 |\n\n")
add(DI, "Tables", "foundation", T + "How long does the whole journey from Town A to Town D take?", ["4 hours 45 minutes", "4 hours 15 minutes", "5 hours 15 minutes", "4 hours 30 minutes"], 0, "07:30 to 12:15 is 4 h 45 min.")
add(DI, "Tables", "foundation", T + "Between which two stops is the bus on the road for the longest time?", ["Town B to Town C", "Town A to Town B", "Town C to Town D", "All take the same time"], 0, "A–B 1 h 30 min, B–C 1 h 45 min, C–D 1 h 30 min.")
add(DI, "Tables", "foundation", T + "If the bus leaves Town A 20 minutes late and every part takes the usual time, when will it reach Town D?", ["12:35", "12:15", "12:55", "11:55"], 0, "12:15 + 20 minutes = 12:35.")
add(DI, "Tables", "standard", T + "The road from Town A to Town D is 190 km. What is the bus’s average speed?", ["40 km/h", "38 km/h", "45 km/h", "47.5 km/h"], 0, "4 h 45 min = 4.75 h; 190 ÷ 4.75 = 40 km/h.")
add(DI, "Tables", "standard", T + "Another bus leaves Town A at 08:15 and takes the same time for each part. When does it reach Town C?", ["11:30", "11:15", "10:45", "12:00"], 0, "A to C takes 3 h 15 min; 08:15 + 3 h 15 min = 11:30.")
add(DI, "Statistics basics", "foundation", "What is the range of 34, 12, 56, 23 and 45?", ["44", "34", "22", "56"], 0,
    "56 − 12 = 44.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the median of 3, 9, 2, 7, 5, 8 and 1?", ["5", "7", "3", "4"], 0,
    "In order: 1, 2, 3, 5, 7, 8, 9. The middle value is 5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of 6 numbers is 20. When one number is taken away, the average of the other 5 is 18. Which number was taken away?", ["30", "20", "18", "2"], 0,
    "6 × 20 − 5 × 18 = 120 − 90 = 30.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "foundation", "A car travels 150 km in 2.5 hours. What is its average speed?", ["60 km/h", "50 km/h", "75 km/h", "37.5 km/h"], 0,
    "150 ÷ 2.5 = 60 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a gewog’s land is forest, farms, villages and other land?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows whether older trees in a forest tend to be taller (using each tree’s age and height)?", ["Scatter graph", "Pie chart", "Pictogram", "Single bar chart"], 0,
    "A scatter graph shows the relationship between two measurements of each item.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nThe number inside each triangle is found from the three corner numbers in the same way. What is the missing number?", ["20", "9", "18", "10"], 0,
    "The middle number is the product of the corners: 2 × 3 × 4 = 24, 1 × 5 × 3 = 15, so 2 × 2 × 5 = 20.", image="/papers/soma/b21-triangles.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (INSTRUCTIONS: how to make butter tea), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "སུ་ཇ་ བཟོ་ཐངས།\n"
       "དང་པ་ ཆུ་ ཁོལ་དགོ། དེ་ལས་ ཇ་ལོ་ བཙུགས་ཞིནམ་ལས་ སྐར་མ་ ལྔ་ཅིག་ ཁོལ་བཅུག་དགོ། དེ་ཤུལ་ ཇ་ཁུ་འདི་ མདོང་མོ་ནང་ "
       "བླུགས་ཞིནམ་ལས་ ཚྭ་དང་ མར་ བཙུགས་ཏེ་ ལེགས་ཤོམ་ སྦྱར་དགོ། མཇུག་ལུ་ སུ་ཇ་འདི་ དྲོད་ཀ་ར་ དཀར་ཡོལ་ནང་ བླུགས་ཏེ་ "
       "མགྲོན་པོ་ཚུ་ལུ་ དྲང་དགོ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("སུ་ཇ་ བཟོ་བའི་སྐབས་ དང་པ་ ག་ཅི་ འབད་དགོཔ་སྨོ?", "What must be done first?", ["ཆུ་ ཁོལ་དགོ", "མར་ བཙུགས་དགོ", "ཚྭ་ བཙུགས་དགོ", "དཀར་ཡོལ་ནང་ བླུགས་དགོ"], 0, "First the water is boiled.", "foundation"),
    ("ཇ་ལོ་ བཙུགས་ཞིནམ་ལས་ སྐར་མ་ ག་དེམ་ཅིག་ ཁོལ་བཅུག་དགོཔ་སྨོ?", "For how many minutes are the tea leaves boiled?", ["ལྔ", "གཉིས", "བཅུ", "སུམ་ཅུ"], 0, "About five minutes (སྐར་མ་ ལྔ).", "foundation"),
    ("མདོང་མོ་ནང་ ག་ཅི་ཚུ་ བཙུགས་དགོཔ་སྨོ?", "What is added in the churn?", ["ཚྭ་དང་ མར", "ཆུ་དང་ ཇ་ལོ", "ཀ་ར་དང་ འོ་མ", "ཆང་དང་ ཨ་རག"], 0, "Salt and butter (ཚྭ་དང་ མར).", "foundation"),
    ("ཇ་ཁུ་འདི་ ག་ཅི་ནང་ སྦྱར་དགོཔ་སྨོ?", "In what is the tea churned?", ["མདོང་མོ", "དཀར་ཡོལ", "ཐབ", "ཟངས"], 0, "In the churn (མདོང་མོ).", "standard"),
    ("སུ་ཇ་འདི་ ག་ལུ་ དྲང་དགོཔ་སྨོ?", "To whom is the butter tea served?", ["མགྲོན་པོ་ཚུ", "སློབ་ཕྲུག་ཚུ", "ཕྱུགས་ཚུ", "ཚོང་པ་ཚུ"], 0, "To the guests (མགྲོན་པོ་ཚུ).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b21-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("བཀྲ་ཤིས", "དགེ་ལེགས", ["སྡུག་བསྔལ", "བར་ཆད", "ངན་པ"], "auspiciousness, good fortune"),
    ("འགན་ཁུར", "འགན་འཁྲི", ["ཐོབ་ཐང", "ཁེ་ཕན", "བརྩེ་བ"], "responsibility"),
    ("སྐད་ཆ", "གཏམ", ["ལཱ", "ལམ", "ཁ་ལག"], "talk, speech"),
    ("གཞི་རྟེན", "རྨང་གཞི", ["མཐའ་མ", "རྩེ་མོ", "ཕྱི་ཁ"], "foundation, basis"),
    ("ཉེན་ཁ", "ཉེན་ཚབས", ["བདེ་འཇགས", "ཞི་བདེ", "སྐྱིད་པ"], "danger, risk"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཐིམ་ཕུ་ལུ་ མི་ མང་ཤོས་ ཡོད། མགར་ས་ལུ་ མི་ ______ ཡོད།\n\n(Fill the blank with the opposite: “Thimphu has the MOST people. Gasa has the ___ people.”)",
    ["ཉུང་ཤོས", "མང་ཤོས", "ཆེ་ཤོས", "མཐོ་ཤོས"], 0, "The opposite of མང་ཤོས (most) is ཉུང་ཤོས (fewest).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསློབ་དཔོན་གྱིས་ དྲི་བ་ དྲིས་ཡི། སློབ་ཕྲུག་གིས་ ______ སླབ་ཡི།\n\n(Fill the blank with the opposite: “The teacher asked a QUESTION. The student gave the ___.”)",
    ["ལན", "དྲི་བ", "གཏམ", "ཡི་གུ"], 0, "The opposite of དྲི་བ (question) is ལན (answer).")
for w, o, wrong, en in [
    ("འཕེལ", "འགྲིབ", ["རྒྱས", "མང", "སྐྱེད"], "increase / decrease"),
    ("ལེགས་པ", "ཉེས་པ", ["བཟང་པོ", "དགེ་བ", "ཕན་པ"], "good deed / wrongdoing"),
    ("དལ་ཁོམ", "བྲེལ་བ", ["ངལ་གསོ", "ཞི་བདེ", "སྐྱིད་པོ"], "free, at leisure / busy"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ང་བཅས་ཀྱིས་ བླམ་ལུ་ དཀར་ཡོལ་གང་ ______ ཕུལ་ཡི།", "We offered the lama a cup of ___ (tea).", ["སོལ་ཇ", "ཇ", "ཆང", "ཆུ"],
     "For a lama or elder, the honorific word for tea is སོལ་ཇ."),
    ("ཨ་ཞང་གི་ ______ ན་ཡི།", "Uncle's ___ (teeth) hurt.", ["ཚེམས", "སོ", "ཁ", "ཤངས"],
     "For an elder, the honorific of སོ (tooth) is ཚེམས."),
    ("བླམ་གྱིས་ ང་ལུ་ ______ ཅིག་ གནང་ཡི།", "The lama sent me a ___ (letter).", ["ཕྱག་ཡིག", "ཡི་གུ", "ཤོག་བུ", "དཔེ་ཆ"],
     "A letter from a superior is called ཕྱག་ཡིག (honorific)."),
    ("སློབ་དཔོན་གྱིས་ ང་བཅས་ལུ་ ཆ་རོགས་ལུ་ ཕན་ཐོགས་དགོ་ ཟེར་ ______ ཡི།", "The teacher ___ (said) to us that we should help friends.", ["གསུངས", "སླབ", "ཞུ", "ལབ"],
     "When an elder or teacher speaks, the honorific verb is གསུངས."),
    ("ང་གིས་ སློབ་དཔོན་ལུ་ བདེན་པ་ ______ ཡི།", "I ___ (told) the truth to the teacher.", ["ཞུ", "གསུངས", "གནང", "བཀའ"],
     "Speaking to a superior uses the humble verb ཞུ."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁྱོད་______་དཔེ་དེབ།\n\n(Choose the correct genitive particle: “your book”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “ཁྱོད” ends in ད, so: ཁྱོད་ཀྱི་དཔེ་དེབ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབསྟན་འཛིན་______་ཤིང་ བཏོག་ཡི།\n\n(Choose the correct ergative particle: “Tenzin chopped the wood.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, མ, ར and ལ. “བསྟན་འཛིན” ends in ན, so: བསྟན་འཛིན་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nནངས་པ་ ཆརཔ་ ཕབ་ ______ ང་བཅས་ ཕྱི་ཁར་ མི་འགྱོ།\n\n(Choose the correct word: “IF it rains tomorrow, we will not go out.”)",
    ["པ་ཅིན", "རུང", "བཅིན", "ཞིནམ་ལས"], 0, "A condition (“if”) is shown by པ་ཅིན: ཕབ་པ་ཅིན།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Samtse is correct?)", ["བསམ་རྩེ", "སམ་རྩེ", "བསམ་ཙེ", "བསམ་རྩེས"], 0,
    "Samtse is spelt བསམ་རྩེ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Lhuentse is correct?)", ["ལྷུན་རྩེ", "ལུན་རྩེ", "ལྷུན་ཙེ", "ལྷུན་རྩེད"], 0,
    "Lhuentse is spelt ལྷུན་རྩེ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch21():
    from collections import Counter
    from fractions import Fraction as F
    cur, cap = 267283, 245000  # REAL (13th FYP)
    assert cur + cap == 512283 and round(cap / (cur + cap) * 100) == 48 and cur - cap == 22283 and round((cur + cap) / 5 / 1000) == 102 and cap / 5 == 49000
    g23, g24 = 323083, 360267  # REAL (NSB NAS 2025)
    assert g24 - g23 == 37184 and round((g24 - g23) / g23 * 100, 1) == 11.5 and round(280e9 / g24, -3) == 777000
    r = [120, 150, 90, 180, 160]; assert sum(r) == 700 and sum(r) / 5 == 140 and sum(x > 140 for x in r) == 3 and 180 / 90 == 2 and max(r) - min(r) == 90 and round(180 / 700 * 100) == 26
    legs = [90, 105, 90]; assert sum(legs) == 285 and legs.index(max(legs)) == 1 and legs.count(max(legs)) == 1 and 190 / 4.75 == 40 and 8 * 60 + 15 + 195 == 11 * 60 + 30
    assert 56 - 12 == 44 and sorted([3, 9, 2, 7, 5, 8, 1])[3] == 5 and 120 - 90 == 30 and 150 / 2.5 == 60 and 2 * 2 * 5 == 20
    assert 11 + 16 - 1 == 26 and 20 / 80 == .25 and round(6000 * 1.05 ** 2) == 6615 and F(1, 6) + F(1, 3) == F(1, 2) and 96 / 12 * 30 == 240
    assert chr(ord("R") + 5) == "W" and 14 + 5 == 19 and 72 * 5 == 360 and [a * b + 1 for a, b in [(8, 2), (3, 5), (6, 6), (4, 7)]] == [17, 16, 37, 29]
    assert sorted("NOMEL") == sorted("LEMON") and F(5, 6) * F(3, 5) * 300 == 150 and 30 // 6 * 5 + 30 == 55 and 7 * 8 > 6 * 9 and 31 + 29 + 31 == 91
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7


check_batch21()

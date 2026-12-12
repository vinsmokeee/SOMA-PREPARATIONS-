# PE batch 26 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a FABLE,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the 2022 poverty pie (NSB Poverty Analysis Report 2022; World Bank; The Bhutanese) and the 2024/2025 projected-population chart (NSB Socio-Economic Indicators) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-26"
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
           "For thousands of years people traded by barter, swapping grain for cloth or a goat for tools. Barter works only "
           "when each person wants exactly what the other offers, so many societies began to use objects that everyone "
           "valued, such as shells, salt or pieces of metal. Coins of gold, silver and copper followed, but they were "
           "heavy to carry in large amounts.\n\n"
           "About a thousand years ago, merchants in China began to leave their coins with trusted traders and carry "
           "paper receipts instead. Before long the government itself was printing paper money. The idea spread slowly; "
           "most of Europe did not use banknotes widely until several centuries later.\n\n"
           "Bhutan introduced its own currency, the ngultrum, in 1974. It is pegged to the Indian rupee at one to one, "
           "which is why both currencies can be used in Bhutan.\n\n")
PQ = [
    ("Why does barter often fail, according to the passage?", ["Each person must want exactly what the other offers", "Goats are hard to count", "Grain cannot be stored", "Tools are too valuable"], 0,
     "“Barter works only when each person wants exactly what the other offers.”"),
    ("What was the main problem with coins?", ["They were heavy to carry in large amounts", "Nobody trusted gold", "They rusted quickly", "They could only be used in China"], 0,
     "Coins “were heavy to carry in large amounts.”"),
    ("How did paper money begin in China?", ["Merchants left coins with trusted traders and carried paper receipts", "Kings ordered all coins to be melted", "Paper was cheaper than salt", "Europe sent banknotes to China"], 0,
     "“Merchants … began to leave their coins with trusted traders and carry paper receipts instead.”"),
    ("When did Bhutan introduce the ngultrum?", ["1974", "1947", "1907", "1984"], 0,
     "“Bhutan introduced its own currency, the ngultrum, in 1974.”"),
    ("The word “pegged” in the last paragraph most nearly means", ["fixed in value", "hung on a hook", "printed", "lent"], 0,
     "A currency pegged to another keeps a fixed exchange rate with it."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b26-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Everyone in the two villages ______ invited to the consecration.", ["was", "were", "are", "have been"], 0,
    "“Everyone” is singular, so the verb is “was”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "If it ______ fine tomorrow, we will hike to Taktsang.", ["is", "will be", "was", "would be"], 0,
    "In a first conditional, the “if” clause uses the present simple.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "She succeeded ______ passing the exam on her first attempt.", ["in", "at", "on", "for"], 0,
    "The fixed phrase is “succeed in”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "I did not know ______ to laugh or cry.", ["whether", "if or", "either", "that"], 0,
    "“Whether … or” presents two choices.")
add(ENG, "Grammar", "foundation", FILL + "The bus had already left ______ we reached the stop.", ["before", "after", "since", "until"], 0,
    "The past perfect (“had left”) shows the earlier of two past actions.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “ensure” and “insure”?",
    ["To ensure is to make certain; to insure is to protect against loss with insurance.", "To insure is to make certain; to ensure is to buy insurance.", "Both mean to buy insurance.", "Both mean to make certain."], 0,
    "Please ensure the door is locked; we insure the car every year.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “pristine” is correct?",
    ["The lake above the village was still pristine and untouched.", "The pristine dog barked all night.", "He pristined the floor.", "The bus was pristine late."], 0,
    "Pristine means in its original, unspoilt condition.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “pseudonym” mean?", ["A false name used by a writer", "A word with two meanings", "A short poem", "A signature"], 0,
    "Many authors publish under a pseudonym.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "Villagers complained that ______ from the factory was polluting the river.", ["waste", "waist", "west", "wait"], 0,
    "“Waste” means unwanted material; “waist” is part of the body.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a scientist who studies and forecasts the weather”.", ["Meteorologist", "Geologist", "Astronomer", "Ecologist"], 0,
    "Meteorology is the science of the weather.")

for sent, right, wrong, exp in [
    ("The selection process was TRANSPARENT.", "open and clear", ["secret", "slow", "unfair"], "Transparent means open, with nothing hidden."),
    ("Carrying fuel on mountain roads can be HAZARDOUS.", "dangerous", ["costly", "illegal", "easy"], "Hazardous means risky or dangerous."),
    ("They lived in an AFFLUENT part of the town.", "wealthy", ["poor", "crowded", "old"], "Affluent means rich."),
    ("Our JOVIAL host kept everyone laughing.", "cheerful", ["strict", "tired", "silent"], "Jovial means cheerful and friendly."),
    ("Small businesses PROSPER when roads improve.", "do well", ["close", "struggle", "move"], "To prosper is to succeed and grow."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("deep", "shallow", ["low", "wide", "dark"], "A deep river has a long way to the bottom; a shallow one does not."),
    ("noisy", "quiet", ["loud", "busy", "rowdy"], "Noisy means full of noise; quiet means making little noise."),
    ("remember", "forget", ["recall", "recognise", "remind"], "To remember is to keep in mind; to forget is to fail to remember."),
    ("friend", "enemy", ["ally", "partner", "companion"], "A friend supports you; an enemy opposes you."),
    ("tiny", "huge", ["small", "little", "minute"], "Tiny means very small; huge means very large."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("noisy", "tiny") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a queue of 35 people, Pema is 10th from the front. What is her position from the back?", ["26th", "25th", "27th", "24th"], 0,
    "35 − 10 + 1 = 26th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Of four rivers, A is longer than B, C is shorter than B, and D is longer than A. Which river is the shortest?", ["C", "B", "A", "D"], 0,
    "D > A > B > C.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 18% of 350?", ["63", "35", "70", "53"], 0,
    "350 × 0.18 = 63.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "Deki earns Nu. 40,000 a month. She spends 70% and saves the rest. How much does she save?", ["Nu. 12,000", "Nu. 28,000", "Nu. 7,000", "Nu. 30,000"], 0,
    "She saves 30% of 40,000 = Nu. 12,000.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A cyclist covers 45 km in 3 hours. At the same speed, how long will 75 km take?", ["5 hours", "4 hours", "6 hours", "4.5 hours"], 0,
    "Speed = 15 km/h; 75 ÷ 15 = 5 hours.")
add(A, "Rates and cost", "standard", "A shopkeeper sells a jacket for Nu. 2,640 and makes a 10% profit. What did the jacket cost him?", ["Nu. 2,400", "Nu. 2,376", "Nu. 2,500", "Nu. 2,904"], 0,
    "Selling price = 110% of cost, so cost = 2,640 ÷ 1.1 = Nu. 2,400.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nY  U  Q  M  ?", ["I", "J", "H", "K"], 0,
    "Each letter is four places before the one before: M (13) − 4 = I (9).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nPR  QS  RT  ?", ["SU", "ST", "TU", "SV"], 0,
    "Both letters move one place forward each time: P→Q→R→S and R→S→T→U.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n3, 10, 31, 94, ?", ["283", "282", "188", "284"], 0,
    "Each term is multiplied by 3 and 1 is added: 94 × 3 + 1 = 283.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n720, 360, 120, 30, ?", ["6", "10", "15", "5"], 0,
    "Divide by 2, 3, 4, then 5: 30 ÷ 5 = 6.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 1 = 11\n2, 4 = 12\n5, 2 = 29\nthen 6, 1 = ?", ["38", "37", "13", "8"], 0,
    "Rule: square the first number and add twice the second. 9 + 2 = 11, 4 + 8 = 12, 25 + 4 = 29, so 36 + 2 = 38.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nBird is to feather as fish is to:", ["Scale", "Fin", "Water", "Gill"], 0,
    "A bird’s body is covered with feathers; a fish’s body is covered with scales.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nDelhi is to India as Dhaka is to:", ["Bangladesh", "Nepal", "Sri Lanka", "Myanmar"], 0,
    "Delhi is India’s capital; Dhaka is Bangladesh’s capital.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters GERIT, you get the name of an:", ["Animal", "Fruit", "Planet", "Instrument"], 0,
    "GERIT unscrambles to TIGER.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which is the odd one out: guitar, violin, flute, sitar?", ["Flute", "Guitar", "Violin", "Sitar"], 0,
    "Guitar, violin and sitar are string instruments; the flute is a wind instrument.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All flowers are plants. No plant is an animal.\n\nConclusions:\nI. No flower is an animal.\nII. Some plants are flowers.",
    ["Both follow", "Only conclusion I follows", "Only conclusion II follows", "Neither follows"], 0,
    "Every flower is a plant and no plant is an animal, so I follows; flowers are plants, so some plants are flowers (II).")
add(A, "Logical puzzles", "advanced", "A clock gains 5 minutes every hour. It is set right at 12 noon. What time will it show at 6 p.m. (true time)?", ["6:30 p.m.", "6:05 p.m.", "6:25 p.m.", "5:30 p.m."], 0,
    "In 6 hours it gains 6 × 5 = 30 minutes, so it shows 6:30 p.m.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many faces does an octagonal prism have?", ["10", "8", "16", "24"], 0,
    "2 octagonal ends and 8 rectangular sides: 10 faces.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 0.4 as a fraction in its lowest terms?", ["2/5", "4/10", "1/4", "4/5"], 0,
    "0.4 = 4/10 = 2/5.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "On a map, 1 cm = 4 km. Two dzongs are 7.5 cm apart on the map. How far apart are they on the ground?", ["30 km", "28 km", "11.5 km", "3 km"], 0,
    "7.5 × 4 = 30 km.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 1/3 of 1/2\nColumn B: 1/6", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "1/3 × 1/2 = 1/6.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Dorji walks 5 km east, turns left and walks 5 km, then turns left and walks 5 km. In which direction from his starting point is he now?", ["North", "East", "West", "South"], 0,
    "East 5, then north 5, then west 5: he ends 5 km due north of the start.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "Which of these years was a leap year: 1900, 1996, 2002, 2100?", ["1996", "1900", "2002", "2100"], 0,
    "1996 is divisible by 4. Century years such as 1900 and 2100 must be divisible by 400 to be leap years.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "How many minutes are there in one day?", ["1,440", "1,200", "3,600", "2,400"], 0,
    "24 × 60 = 1,440 minutes.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nInto how many equal sectors will the circle in Figure 5 be divided?",
    ["10", "9", "12", "8"], 0,
    "Each figure adds one more diameter: 2, 4, 6, 8 sectors, so Figure 5 has 10.", image="/papers/soma/b26-sectors.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
P = "Study the pie chart (real figures; source: National Statistics Bureau, Poverty Analysis Report 2022) and answer the question.\n\n"
IMG = "/papers/soma/b26-poverty.png"
SRC = " Source: National Statistics Bureau, Poverty Analysis Report 2022; World Bank."
add(DI, "Pie charts", "foundation", P + "What percentage of people were NOT poor in 2022?", ["87.6%", "12.4%", "88.4%", "77.6%"], 0, "100 − 12.4 = 87.6%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", P + "At this rate, about how many people in a group of 500 would be poor?", ["62", "124", "50", "438"], 0, "12.4% of 500 = 62." + SRC, image=IMG)
add(DI, "Pie charts", "advanced", P + "The World Bank counts about 97,000 poor people in 2022. About what total population does a 12.4% poverty rate imply?", ["About 782,000", "About 970,000", "About 120,000", "About 1.2 million"], 0, "97,000 ÷ 0.124 ≈ 782,000." + SRC, image=IMG)
add(DI, "Pie charts", "standard", P + "Using the poverty line shown, what is the poverty line for a household of 5 people for one month?", ["Nu. 31,020", "Nu. 6,204", "Nu. 30,000", "Nu. 24,816"], 0, "5 × 6,204 = Nu. 31,020." + SRC, image=IMG)
add(DI, "Pie charts", "standard", P + "The same report found that the richest 20% of people consume about 4 times as much as the poorest 20%. If a person in the poorest group consumes Nu. 5,000 a month, about how much would a person in the richest group consume?", ["Nu. 20,000", "Nu. 9,000", "Nu. 25,000", "Nu. 1,250"], 0, "4 × 5,000 = Nu. 20,000 (illustrative example using the reported ratio)." + SRC + " The Bhutanese (consumption gap).", image=IMG)
Q2 = "Study the bar chart (real figures; source: National Statistics Bureau) and answer the question.\n\n"
IMG = "/papers/soma/b26-pop2425.png"
SRC = " Source: National Statistics Bureau, Socio-Economic Indicators (National Population Projection 2017-2047)."
add(DI, "Bar charts", "foundation", Q2 + "By how much is the population projected to grow from 2024 to 2025?", ["6,819", "7,819", "5,819", "68,190"], 0, "784,043 − 777,224 = 6,819." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", Q2 + "By about what percentage is the population projected to grow from 2024 to 2025?", ["0.9%", "8.8%", "0.09%", "6.8%"], 0, "6,819 ÷ 777,224 × 100 ≈ 0.88%." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b26-reservoir.png"
add(DI, "Line charts", "foundation", L + "In which month was the water at its lowest?", ["April", "March", "February", "May"], 0, "28 m in April.", image=IMG)
add(DI, "Line charts", "foundation", L + "Between which two months did the water fall the most?", ["January and February, and February and March (equally)", "March and April", "April and May", "May and June"], 0, "Falls: Jan–Feb 6, Feb–Mar 6, Mar–Apr 2. The two largest falls are equal.", image=IMG)
add(DI, "Line charts", "foundation", L + "By how many metres did the water rise from April to June?", ["18", "12", "16", "6"], 0, "46 − 28 = 18 m.", image=IMG)
add(DI, "Line charts", "foundation", L + "By how many metres did the water fall from January to April?", ["14", "12", "6", "18"], 0, "42 − 28 = 14 m.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average water depth over the six months?", ["36 m", "35 m", "37 m", "34 m"], 0, "(42 + 36 + 30 + 28 + 34 + 46) ÷ 6 = 216 ÷ 6 = 36 m.", image=IMG)
add(DI, "Line charts", "standard", L + "In how many months was the depth greater than the six-month average?", ["2", "3", "1", "4"], 0, "Average 36 m: January (42) and June (46). February equals it.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Books read by four friends\n\n| Friend | Month 1 | Month 2 | Month 3 |\n|---|---|---|---|\n| Karma | 4 | 6 | 5 |\n| Dechen | 7 | 3 | 5 |\n| Sonam | 2 | 8 | 6 |\n| Yeshi | 5 | 5 | 5 |\n\n")
add(DI, "Tables", "foundation", T + "Who read the most books in the three months?", ["Sonam", "Karma", "Dechen", "Yeshi"], 0, "Totals: Karma 15, Dechen 15, Sonam 16, Yeshi 15.")
add(DI, "Tables", "foundation", T + "Who read the same number of books every month?", ["Yeshi", "Karma", "Dechen", "Sonam"], 0, "Yeshi read 5 each month.")
add(DI, "Tables", "foundation", T + "In which month did the friends read the most books altogether?", ["Month 2", "Month 1", "Month 3", "All months were equal"], 0, "Month 1: 18, Month 2: 22, Month 3: 21.")
add(DI, "Tables", "foundation", T + "How many books did the four friends read altogether?", ["61", "60", "58", "64"], 0, "15 + 15 + 16 + 15 = 61.")
add(DI, "Tables", "foundation", T + "How many more books did Sonam read in Month 2 than in Month 1?", ["6", "4", "8", "2"], 0, "8 − 2 = 6.")
add(DI, "Statistics basics", "foundation", "What is the range of 19, 6, 27, 11 and 32?", ["26", "21", "13", "32"], 0,
    "32 − 6 = 26.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "What is the median of 2, 8, 5, 9, 4 and 7?", ["6", "5", "7", "5.8"], 0,
    "In order: 2, 4, 5, 7, 8, 9. The median is (5 + 7) ÷ 2 = 6.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of five consecutive whole numbers is 12. What is the largest of them?", ["14", "12", "16", "13"], 0,
    "The numbers are 10, 11, 12, 13 and 14.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "foundation", "A bus travels 200 km in 4 hours and then 100 km in 2 hours. What is its average speed for the whole trip?", ["50 km/h", "55 km/h", "45 km/h", "60 km/h"], 0,
    "300 km ÷ 6 h = 50 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "standard", "Which type of graph best compares the monthly rainfall of Paro and Punakha over a whole year?", ["Double line graph", "Pie chart", "Venn diagram", "Single bar for one month"], 0,
    "Two lines on one graph show how both change over the months and allow comparison.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how many students chose each of five school clubs?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Counts for separate categories are best shown in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figure and answer the question.\n\nIn each row, the third number is found from the first two in the same way. What is the missing number?", ["13", "23", "12", "3"], 0,
    "In each row, the first number minus the second gives the third: 15 − 7 = 8, 20 − 9 = 11, so 18 − 13 = 5.", image="/papers/soma/b26-diffgrid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a FABLE), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "བྱ་རོག་ ཁ་སྐོམ་པ།\n"
       "ཉིན་ཅིག་ བྱ་རོག་ཅིག་ ཁ་ ཧ་ཅང་ སྐོམ་སྟེ་ ཆུ་ འཚོལ་བར་ འཕུར་ཡི། ཁོ་གིས་ ཆུ་བུམ་ཅིག་ མཐོང་ཡི། དེ་འབདཝ་ད་ "
       "བུམ་པ་ནང་ ཆུ་ ཉུང་ཤོས་ཅིག་ རྐྱངམ་ཅིག་ ཡོདཔ་ལས་ ཁོ་གི་ མཆུ་ཏོ་ ཆུ་ལུ་ མ་ལྷོད། བྱ་རོག་གིས་ རྡོ་ཆུང་ རེ་རེ་ "
       "བུམ་པ་ནང་ བཀོ་ཡི། ཆུ་ ཡར་ཡར་ ལྷོདཔ་ད་ ཁོ་གིས་ ཆུ་ འཐུང་ཚུགས་ཡི། ཐབས་ཤེས་ ཡོད་པ་ཅིན་ དཀའ་ངལ་ སེལ་ཚུགས།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("བྱ་རོག་ ག་ཅི་སྦེ་ འཕུར་ཡི་ག?", "Why did the crow fly about?", ["ཁ་ སྐོམ་སྟེ་ ཆུ་ འཚོལ་ནི་ལུ", "ཁ་ལག་ འཚོལ་ནི་ལུ", "ཚང་ བཟོ་ནི་ལུ", "ཆ་རོགས་ འཚོལ་ནི་ལུ"], 0, "It was very thirsty and looked for water.", "foundation"),
    ("བྱ་རོག་གིས་ ག་ཅི་ མཐོང་ཡི་ག?", "What did the crow find?", ["ཆུ་བུམ", "ཆུ་ཁ", "མཚོ", "ཆུ་མིག"], 0, "A water pot (ཆུ་བུམ).", "foundation"),
    ("བྱ་རོག་གིས་ ཆུ་ ག་ཅི་སྦེ་ མ་འཐུང་ཚུགས་ག?", "Why could the crow not drink at first?", ["ཆུ་ ཉུང་དྲགས་ཏེ་ མཆུ་ཏོ་ ཆུ་ལུ་ མ་ལྷོད", "ཆུ་ ཚ་དྲགས་ཡི", "བུམ་པ་ ཆག་སོ་ཡི", "ཆུ་ བཙོག་པ་ ཨིན"], 0, "There was so little water that its beak could not reach it.", "standard"),
    ("བྱ་རོག་གིས་ བུམ་པ་ནང་ ག་ཅི་ བཀོ་ཡི་ག?", "What did the crow drop into the pot?", ["རྡོ་ཆུང", "ཤིང་ཆ", "ས", "ལོ་མ"], 0, "Small stones (རྡོ་ཆུང).", "foundation"),
    ("གཏམ་རྒྱུད་འདི་ནང་ལས་ ང་བཅས་ཀྱིས་ ག་ཅི་ ཤེས་ཚུགས་ག?", "What is the lesson of the story?", ["ཐབས་ཤེས་ ཡོད་པ་ཅིན་ དཀའ་ངལ་ སེལ་ཚུགས", "ཆུ་ ཉུང་ཤོས་ རྐྱངམ་ཅིག་ འཐུང་དགོ", "བྱ་རོག་ཚུ་ ལེ་ལོ་ཅན་ ཨིན", "རྡོ་ ཆུ་ནང་ བཀོ་མི་ཆོག"], 0, "With cleverness, difficulties can be overcome.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b26-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("སྒྲིག་གཞི", "བཅའ་ཡིག", ["རྩེད་མོ", "གླུ་གཞས", "ཟས"], "rules, regulations"),
    ("ཡུལ་གྲུ", "ས་ཁུལ", ["དུས་ཚོད", "ཁ་ལག", "དངུལ"], "region, area"),
    ("བརྡ་དོན", "གོ་དོན", ["ཡི་གེ", "སྐད", "ཤོག་བུ"], "meaning"),
    ("ཤེས་རིག", "སློབ་གསོ", ["ཞིང་ལཱ", "ཚོང་ལཱ", "སྨན་བཅོས"], "education"),
    ("མཛད་སྒོ", "དུས་སྟོན", ["ལཱ་གཡོག", "དཀའ་ངལ", "ལམ་འགྲུལ"], "ceremony, celebration"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཆུ་བུམ་ ཆུ་གིས་ གང་ཡི། ཤུལ་ལས་ ______ སོ་ཡི།\n\n(Fill the blank with the opposite: “The water pot was FULL. Later it became ___.”)",
    ["སྟོང", "གང", "ལྗིད", "ཆེ"], 0, "The opposite of གང (full) is སྟོང (empty).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nརྡོ་ ལྗིདཔ་ ཨིན། བྱ་སྒྲོ་ ______ ཨིན།\n\n(Fill the blank with the opposite: “A stone is HEAVY. A feather is ___.”)",
    ["ཡངམ", "ལྗིདཔ", "སྦོམ", "རིངམ"], 0, "The opposite of ལྗིདཔ (heavy) is ཡངམ (light).")
for w, o, wrong, en in [
    ("བཀྲ་ཤིས", "བཀྲ་མི་ཤིས", ["དགེ་ལེགས", "བདེ་ལེགས", "ཕུན་ཚོགས"], "auspicious / inauspicious"),
    ("བརྟན་པོ", "གཡོ་བ", ["བརྟན་ཏོག་ཏོ", "ཆེ་བ", "མཐོ་བ"], "steady / shaky, moving"),
    ("ཡ་རབས", "མ་རབས", ["ལེགས་ཤོམ", "གུས་ཞབས", "བཟང་པོ"], "well-mannered / ill-mannered"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("རྒྱལ་པོ་ ______ ནང་ བཞུགས་ཡི།", "His Majesty stayed in the ___ (palace).", ["ཕོ་བྲང", "ཁྱིམ", "ཁང་མིག", "སྒོ་ར"],
     "The residence of a king is called ཕོ་བྲང."),
    ("བླམ་གྱི་ ______ སྙན་ཏོག་ཏོ་ ཨིན།", "The lama's ___ (voice) is pleasant.", ["གསུང་སྐད", "སྐད", "ཁ", "གཏམ"],
     "For a lama, the honorific of སྐད (voice) is གསུང་སྐད."),
    ("རྒྱལ་པོ་གི་ ______ དཀརཔོ་ ཨིན།", "His Majesty's ___ (horse) is white.", ["ཆིབས", "རྟ", "བོང་བུ", "ཕྱུགས"],
     "The honorific of རྟ (horse) is ཆིབས."),
    ("བླམ་ ______ ཁར་ གཟིམ་ཡི།", "The lama slept on the ___ (bed).", ["གཟིམ་ཁྲི", "ཉལ་ཁྲི", "ཁྲི་གུ", "ཁང་མིག"],
     "A lama's bed is called གཟིམ་ཁྲི (honorific)."),
    ("ང་གི་ ______ དཀརཔོ་ ཨིན།", "My ___ (horse) is white.", ["རྟ", "ཆིབས", "ཆིབས་རྟ", "གཟིམ"],
     "Honorific words are never used for oneself, so the plain word རྟ is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསྨན་ཁབ་______་རྩེ།\n\n(Choose the correct genitive particle: “the tip of the needle”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “སྨན་ཁབ” ends in བ, so: སྨན་ཁབ་ཀྱི་རྩེ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཕམ་______་ང་ལུ་ དཔེ་དེབ་ ཉོ་སྟེ་ བྱིན་ཡི།\n\n(Choose the correct ergative particle: “My parents bought me a book.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, མ, ར and ལ. “ཕམ” ends in མ, so: ཕམ་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁྱོད་ལུ་ ཇ་ ______ འོ་མ་ ག་ཅི་ དགོ?\n\n(Choose the correct word: “Would you like tea OR milk?”)",
    ["ཡང་ན", "དང་", "ལས་", "ལུ་"], 0, "A choice between two things (“or”) is shown by ཡང་ན.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Pemagatshel is correct?)", ["པདྨ་དགའ་ཚལ", "པདྨ་དགའ་ཚེལ", "པདྨ་དག་ཚལ", "པད་དགའ་ཚལ"], 0,
    "Pemagatshel is spelt པདྨ་དགའ་ཚལ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the name of Bhutan’s currency, ngultrum, is correct?)", ["དངུལ་ཀྲམ", "དངུལ་ཀྲམས", "ངུལ་ཀྲམ", "དངུལ་གྲམ"], 0,
    "Ngultrum is spelt དངུལ་ཀྲམ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch26():
    from collections import Counter
    from fractions import Fraction as F
    pv = 12.4  # REAL (NSB PAR 2022)
    assert round(100 - pv, 1) == 87.6 and round(500 * pv / 100) == 62 and round(97000 / .124, -3) == 782000 and 5 * 6204 == 31020 and 4 * 5000 == 20000
    a, b = 777224, 784043  # REAL (NSB projection)
    assert b - a == 6819 and round((b - a) / a * 100, 2) == .88
    w = [42, 36, 30, 28, 34, 46]; fall = [x - y for x, y in zip(w, w[1:])]
    assert w.index(min(w)) == 3 and fall[0] == fall[1] == max(fall) and 46 - 28 == 18 and 42 - 28 == 14 and sum(w) / 6 == 36 and sum(x > 36 for x in w) == 2
    bk = {"Karma": [4, 6, 5], "Dechen": [7, 3, 5], "Sonam": [2, 8, 6], "Yeshi": [5, 5, 5]}
    tot = {k: sum(v) for k, v in bk.items()}; assert max(tot, key=tot.get) == "Sonam" and list(tot.values()).count(16) == 1
    mo = [sum(v[i] for v in bk.values()) for i in range(3)]; assert mo == [18, 22, 21] and sum(tot.values()) == 61 and 8 - 2 == 6
    assert 32 - 6 == 26 and (5 + 7) / 2 == 6 and 12 + 2 == 14 and 300 / 6 == 50 and 18 - 13 == 5 and 2 * 5 == 10
    assert 35 - 10 + 1 == 26 and round(350 * .18) == 63 and round(40000 * .3) == 12000 and 75 / 15 == 5 and round(2640 / 1.1) == 2400
    assert chr(ord("M") - 4) == "I" and 94 * 3 + 1 == 283 and 30 // 5 == 6 and [x * x + 2 * y for x, y in [(3, 1), (2, 4), (5, 2), (6, 1)]] == [11, 12, 29, 38]
    assert sorted("GERIT") == sorted("TIGER") and 6 * 5 == 30 and F(2, 5) == F(4, 10) and 7.5 * 4 == 30 and F(1, 3) * F(1, 2) == F(1, 6)
    assert 1996 % 4 == 0 and 1900 % 400 != 0 and 2100 % 400 != 0 and 24 * 60 == 1440
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7


check_batch26()

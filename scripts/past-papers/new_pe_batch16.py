# PE batch 16 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a DIARY ENTRY,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the tourism 2019-2025 line graph, the national budget bar chart and their questions use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-16"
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
           "The Earth takes about 365¼ days to travel once around the Sun, but a calendar must use whole days. If every year "
           "had exactly 365 days, the calendar would slip by about a quarter of a day each year, and after a century the "
           "seasons would arrive nearly a month “late”.\n\n"
           "The Roman leader Julius Caesar tried to fix this in 46 BCE by adding an extra day every fourth year. This leap year "
           "brought the calendar much closer to the Sun, but not exactly: the true year is about 11 minutes shorter than 365¼ "
           "days. Over the centuries those minutes added up, and by the 1500s the calendar was about ten days out of step.\n\n"
           "In 1582 Pope Gregory XIII introduced a new rule. A year divisible by 4 is still a leap year, except for century "
           "years, which are leap years only if they can be divided by 400. So 1900 was not a leap year, but 2000 was. With this "
           "rule, the calendar drifts by only about one day in more than 3,000 years.\n\n")
PQ = [
    ("According to the passage, why does a calendar need leap years?", ["The Earth takes about 365¼ days to go round the Sun, but a calendar must use whole days", "The Moon changes shape every month", "Julius Caesar wanted longer years", "Seasons are getting shorter"], 0,
     "“The Earth takes about 365¼ days … but a calendar must use whole days.”"),
    ("What was the problem with Julius Caesar’s calendar?", ["Its year was about 11 minutes too long, so it slowly drifted", "It had no leap years", "It had 366 days every year", "It was ten days too short each year"], 0,
     "“The true year is about 11 minutes shorter than 365¼ days. Over the centuries those minutes added up.”"),
    ("Under the rule of 1582, which of these years was NOT a leap year?", ["1900", "2000", "2024", "1996"], 0,
     "1900 is a century year not divisible by 400; 2000 is divisible by 400; 2024 and 1996 are divisible by 4."),
    ("The phrase “out of step” in the second paragraph most nearly means", ["not in agreement with the seasons", "walking too fast", "broken into pieces", "very old"], 0,
     "The calendar no longer matched the Sun and the seasons."),
    ("According to the passage, how accurate is the rule introduced in 1582?", ["It drifts by only about one day in more than 3,000 years", "It is exactly right for ever", "It drifts by ten days every century", "It is 11 minutes wrong every day"], 0,
     "“The calendar drifts by only about one day in more than 3,000 years.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b16-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "A number of students ______ absent from class today.", ["were", "was", "is", "has"], 0,
    "“A number of” means “several”, so it takes a plural verb (unlike “the number of”, which is singular).", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "If I were rich, I ______ a hospital in my village.", ["would build", "will build", "built", "build"], 0,
    "An imaginary present situation takes “would” + verb in the main clause.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "The teacher made the students ______ the poem again.", ["read", "to read", "reading", "reads"], 0,
    "“Make someone do something” takes the bare verb without “to”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The new road is ______ than the old one.", ["wider", "more wide", "widest", "most wide"], 0,
    "Short adjectives form the comparative with -er: wide → wider.")
add(ENG, "Grammar", "foundation", FILL + "Don’t worry; he has ______ finished his homework.", ["already", "yet", "still", "ever"], 0,
    "“Already” is used in positive sentences for something that has happened sooner than expected.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “lightning” and “lightening”?",
    ["“Lightning” is the flash of light in a storm; “lightening” means making lighter.", "“Lightening” is the flash in a storm; “lightning” means making lighter.", "Both mean the flash in a storm.", "Both mean making lighter."], 0,
    "Lightning struck the tree; she was lightening her heavy bag.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "advanced", "Which of the following usages of the word “complacent” is correct?",
    ["After winning easily, the team became complacent and lost the next match.", "The complacent river flooded the town.", "She complacented the visitors at the gate.", "The road was too complacent to drive on."], 0,
    "Complacent means too pleased with oneself to see danger or the need to try harder.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “amphibian” mean?", ["An animal that can live both on land and in water", "An animal that eats only insects", "A bird that cannot fly", "A plant that grows in sand"], 0,
    "Frogs and toads are amphibians.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The witness’s account was so ______ that the police could not tell what had happened.", ["vague", "clear", "precise", "detailed"], 0,
    "Vague means not clear or exact.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a place where aeroplanes land and take off”.", ["Airport", "Harbour", "Station", "Garage"], 0,
    "Aeroplanes use an airport; ships use a harbour; trains use a station.")

for sent, right, wrong, exp in [
    ("The flood caused EXTENSIVE damage to the farms.", "widespread", ["slight", "hidden", "sudden"], "Extensive means covering a large area."),
    ("The villagers RENOVATED the old temple.", "restored", ["destroyed", "visited", "painted a picture of"], "To renovate is to repair and improve an old building."),
    ("The child gave a TIMID reply.", "shy", ["loud", "rude", "clever"], "Timid means showing a lack of courage or confidence."),
    ("Her explanation was COHERENT.", "clear and logical", ["confusing", "long", "angry"], "Coherent means logical and easy to follow."),
    ("The marathon runner showed great STAMINA.", "endurance", ["speed", "pride", "fear"], "Stamina is the strength to keep going for a long time."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("loyal", "treacherous", ["faithful", "devoted", "true"], "Loyal means faithful; treacherous means betraying trust."),
    ("hire", "dismiss", ["employ", "engage", "appoint"], "To hire is to give someone a job; to dismiss is to remove them from it."),
    ("succeed", "fail", ["win", "achieve", "prosper"], "To succeed is to achieve what was aimed for."),
    ("dense", "sparse", ["thick", "crowded", "heavy"], "A dense forest has trees close together; a sparse one has few."),
    ("humid", "dry", ["damp", "moist", "wet"], "Humid air is full of moisture."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("succeed", "humid") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a race, Dawa finished 5th from the front and 11th from the back. How many runners were in the race?", ["15", "16", "14", "17"], 0,
    "5 + 11 − 1 = 15 (Dawa is counted twice).", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Paro is colder than Thimphu. Punakha is warmer than Thimphu. Haa is colder than Paro. Which town is the warmest?", ["Punakha", "Thimphu", "Paro", "Haa"], 0,
    "Punakha > Thimphu > Paro > Haa.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "Tashi earns Nu. 40,000 a month and saves 15% of it. How much does he save in a year?", ["Nu. 72,000", "Nu. 6,000", "Nu. 60,000", "Nu. 48,000"], 0,
    "15% of 40,000 = 6,000 a month; × 12 = Nu. 72,000.", parent=(2010, "In a class of 125 students"))
add(A, "Percentages", "foundation", "A number increased by 30% becomes 390. What was the number?", ["300", "273", "360", "420"], 0,
    "390 is 130% of the number: 390 ÷ 1.3 = 300.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A car travels 240 km on 16 litres of petrol. How far can it travel on 25 litres?", ["375 km", "360 km", "400 km", "300 km"], 0,
    "240 ÷ 16 = 15 km per litre; 15 × 25 = 375 km.")
add(A, "Rates and cost", "standard", "Find the simple interest on Nu. 50,000 at 8% per year for 9 months.", ["Nu. 3,000", "Nu. 4,000", "Nu. 36,000", "Nu. 2,400"], 0,
    "50,000 × 8 × 9/12 ÷ 100 = Nu. 3,000.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nA  D  H  M  ?", ["S", "R", "T", "Q"], 0,
    "The gaps grow: +3, +4, +5, +6. M (13) + 6 = S (19).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nAZY  BYX  CXW  ?", ["DWV", "DVW", "DXW", "EWV"], 0,
    "The first letters go forward (A, B, C, D); the other two go back one each time (ZY, YX, XW, WV).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n9, 16, 25, 36, 49, ?", ["64", "60", "56", "81"], 0,
    "These are the squares 3², 4², 5², 6², 7², so next is 8² = 64.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n3, 4, 7, 11, 18, 29, ?", ["47", "40", "45", "58"], 0,
    "Each number is the sum of the two before it: 18 + 29 = 47.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 4 = 10\n3, 5 = 18\n4, 2 = 12\nthen 5, 3 = ?", ["20", "18", "15", "23"], 0,
    "Rule: multiply the numbers and add the first. 8 + 2 = 10, 15 + 3 = 18, 8 + 4 = 12, so 15 + 5 = 20.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nSculptor is to statue as poet is to:", ["Poem", "Pen", "Stone", "Book shop"], 0,
    "A sculptor makes a statue; a poet makes a poem.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\n12 is to 4 as 27 is to:", ["9", "3", "81", "24"], 0,
    "12 ÷ 3 = 4, so 27 ÷ 3 = 9.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters RLIBARY, you get the name of a:", ["Building", "Fruit", "Animal", "River"], 0,
    "RLIBARY unscrambles to LIBRARY.", parent=(2011, "If you unscramble the letters ITNKA"))
add(A, "Odd one out", "foundation", "Which of these is NOT one of Bhutan’s national symbols?", ["Tiger", "Takin", "Raven", "Cypress"], 0,
    "Bhutan’s national animal is the takin, national bird the raven and national tree the cypress; the tiger is not a national symbol.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some books are novels. All novels are interesting.\n\nConclusions:\nI. Some books are interesting.\nII. All interesting things are novels.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The books that are novels are interesting, so I follows. Nothing says every interesting thing is a novel.")
add(A, "Logical puzzles", "standard", "A clock strikes once at 1 o’clock, twice at 2 o’clock, and so on. How many times does it strike from 1 o’clock to 12 o’clock?", ["78", "66", "72", "12"], 0,
    "1 + 2 + … + 12 = 78.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "Both diagonals are drawn in a square. How many triangles can be seen?", ["8", "4", "6", "2"], 0,
    "4 small triangles, plus 4 larger ones made of two small triangles each (each half of the square cut by one diagonal): 8.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 3/4 of 2/3 of Nu. 1,200?", ["Nu. 600", "Nu. 800", "Nu. 900", "Nu. 400"], 0,
    "2/3 of 1,200 = 800; 3/4 of 800 = Nu. 600.", parent=(2010, "What is 1/4 of half of 1/5 of 200?"))
add(A, "Ratio and proportion", "foundation", "On a map, 1 cm stands for 5 km. Two towns are 7.5 cm apart on the map. How far apart are they really?", ["37.5 km", "35 km", "12.5 km", "75 km"], 0,
    "7.5 × 5 = 37.5 km.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "advanced", "Compare Column A and Column B.\n\nColumn A: 25% of 25%\nColumn B: 5%", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "25% of 25% = 0.25 × 0.25 = 0.0625 = 6.25%, which is more than 5%.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "A man faces north-east. He turns round completely (180°). Which direction does he face now?", ["South-west", "North-west", "South-east", "South"], 0,
    "The opposite of north-east is south-west.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "How many minutes are there from 9:45 AM to 1:10 PM?", ["205", "185", "215", "265"], 0,
    "9:45 to 12:45 is 180 minutes; 12:45 to 1:10 is 25 minutes; 180 + 25 = 205.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which of the following best describes the difference between wholesale and retail trade?",
    ["Wholesalers sell goods in large amounts to shops and traders; retailers sell small amounts to ordinary customers.", "Retailers sell only to other countries; wholesalers sell only to tourists.", "Both sell only services.", "Wholesale means selling second-hand goods."], 0,
    "A wholesaler supplies the shops; a retailer (the shop) sells to you.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nThe dot moves the same way each time. In which square will it be in Figure 5?",
    ["The bottom-right square", "The bottom-middle square", "The middle-right square", "The centre square"], 0,
    "The dot moves one square clockwise around the edge: top-left, top-middle, top-right, middle-right, so next is bottom-right.", image="/papers/soma/b16-path.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
TR = "Study the line graph (real figures; sources: NSB, Department of Tourism) and answer the question.\n\n"
IMG = "/papers/soma/b16-tourism.png"
SRC = " Sources: NSB (2019); The Bhutanese (2023, 2024); Department of Tourism, Tashel Melong 2025 (2025)."
add(DI, "Line charts", "foundation", TR + "In which of the years shown were tourist arrivals the lowest?", ["2023", "2019", "2024", "2025"], 0, "103,066 in 2023 is the lowest point on the graph." + SRC, image=IMG)
add(DI, "Line charts", "foundation", TR + "By how many did arrivals fall from 2019 to 2023?", ["212,533", "106,223", "170,534", "202,533"], 0, "315,599 − 103,066 = 212,533." + SRC, image=IMG)
add(DI, "Line charts", "standard", TR + "By about what percentage did arrivals rise from 2023 to 2024?", ["41%", "29%", "44%", "51%"], 0, "(145,065 − 103,066) ÷ 103,066 × 100 ≈ 40.7%." + SRC, image=IMG)
add(DI, "Line charts", "standard", TR + "What is the average of the four yearly totals shown, to the nearest thousand?", ["193,000", "209,000", "182,000", "258,000"], 0, "(315,599 + 103,066 + 145,065 + 209,376) ÷ 4 = 773,106 ÷ 4 ≈ 193,277." + SRC, image=IMG)
add(DI, "Line charts", "advanced", TR + "If arrivals grew by the same number from 2025 to 2026 as they did from 2024 to 2025, how many tourists would come in 2026?", ["273,687", "254,376", "301,762", "264,311"], 0, "2024 → 2025 rise = 64,311; 209,376 + 64,311 = 273,687." + SRC, image=IMG)
BR = ("Study the bar chart (real figures; sources: The Bhutanese, BBS, Ministry of Finance) and answer the question.\n\n"
      "The appropriation is the total amount Parliament approves for the year; the estimated spending is the government’s planned expenditure.\n\n")
IMG = "/papers/soma/b16-budget.png"
SRC = " Sources: The Bhutanese and BBS (appropriations); Ministry of Finance Budget Report FY 2025-26 (estimated spending)."
add(DI, "Bar charts", "foundation", BR + "By how much did the appropriation rise from FY 2025–26 to FY 2026–27?", ["Nu. 14.8 billion", "Nu. 34.1 billion", "Nu. 15.8 billion", "Nu. 19.3 billion"], 0, "153.3 − 138.5 = Nu. 14.8 billion." + SRC, image=IMG)
add(DI, "Bar charts", "standard", BR + "By about what percentage did the appropriation rise from FY 2025–26 to FY 2026–27?", ["11%", "15%", "8%", "29%"], 0, "14.8 ÷ 138.5 × 100 ≈ 10.7%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", BR + "In FY 2025–26, how much smaller was the estimated spending than the appropriation?", ["Nu. 19.3 billion", "Nu. 14.8 billion", "Nu. 34.1 billion", "Nu. 9.3 billion"], 0, "138.5 − 119.2 = Nu. 19.3 billion." + SRC, image=IMG)
add(DI, "Bar charts", "standard", BR + "In FY 2025–26, the estimated spending was about what percentage of the appropriation?", ["86%", "78%", "92%", "116%"], 0, "119.2 ÷ 138.5 × 100 ≈ 86%." + SRC, image=IMG)
TB = ("The table shows prices at a school canteen (illustrative figures).\n\n"
      "| Item | Price (Nu.) |\n|---|---|\n| Plate of momos | 60 |\n| Cup of tea | 20 |\n| Ema datshi with rice | 90 |\n| Glass of juice | 40 |\n\n")
add(DI, "Tables", "foundation", TB + "How much do 2 plates of momos and 3 cups of tea cost?", ["Nu. 180", "Nu. 160", "Nu. 200", "Nu. 140"], 0, "2 × 60 + 3 × 20 = 120 + 60 = Nu. 180.")
add(DI, "Tables", "foundation", TB + "With Nu. 500, what is the largest number of plates of ema datshi with rice that can be bought?", ["5", "6", "4", "8"], 0, "500 ÷ 90 = 5 remainder 50, so 5 plates.")
add(DI, "Tables", "standard", TB + "By what percentage is ema datshi with rice dearer than a plate of momos?", ["50%", "30%", "33%", "150%"], 0, "(90 − 60) ÷ 60 × 100 = 50%.")
add(DI, "Tables", "foundation", TB + "If every price rises by 10%, what will a cup of tea cost?", ["Nu. 22", "Nu. 30", "Nu. 21", "Nu. 20"], 0, "20 × 1.1 = Nu. 22.")
add(DI, "Tables", "foundation", TB + "Dorji buys one of each item. How much does he spend?", ["Nu. 210", "Nu. 200", "Nu. 190", "Nu. 230"], 0, "60 + 20 + 90 + 40 = Nu. 210.")
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b16-landuse.png"
add(DI, "Pie charts", "foundation", P + "How many acres are farmland?", ["200", "250", "160", "100"], 0, "25% of 800 = 200 acres.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the Pasture slice make?", ["43.2°", "12°", "45°", "36°"], 0, "12% of 360° = 43.2°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many more acres are forest than farmland?", ["240", "200", "300", "440"], 0, "55% − 25% = 30% of 800 = 240 acres.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many acres are used for settlement?", ["64", "80", "8", "96"], 0, "8% of 800 = 64 acres.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the median of 23, 19, 31, 27 and 25?", ["25", "27", "23", "125"], 0,
    "In order: 19, 23, 25, 27, 31. The middle value is 25.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mode of 6, 9, 9, 4, 6, 9 and 2?", ["9", "6", "4", "2"], 0,
    "9 appears three times, more than any other number.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "foundation", "The average height of 4 boys is 150 cm. A fifth boy who is 160 cm tall joins them. What is the new average height?", ["152 cm", "155 cm", "151 cm", "154 cm"], 0,
    "Total = 600 + 160 = 760 cm; 760 ÷ 5 = 152 cm.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "standard", "A student averaged 72 marks in 5 tests. After her sixth test, her average rose to 74. What did she score in the sixth test?", ["84", "76", "74", "80"], 0,
    "6 × 74 − 5 × 72 = 444 − 360 = 84.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows the percentage of votes each party received in an election?", ["Pie chart", "Line graph", "Distance–time graph", "Scatter graph"], 0,
    "Shares of one whole are shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows how far a runner is from the start at each minute of a race?", ["Distance–time graph", "Pie chart", "Pictogram", "Bar chart of one minute"], 0,
    "A distance–time graph shows distance travelled against time.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nThe dots form rectangles that grow in the same way each time. How many dots will Figure 5 have?", ["30", "25", "24", "36"], 0,
    "The figures are 1 × 2, 2 × 3, 3 × 4 and 4 × 5 rectangles of dots (2, 6, 12, 20), so Figure 5 is 5 × 6 = 30.", image="/papers/soma/b16-dotgrid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a DIARY ENTRY), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("ཉིན་ཐོ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the diary entry and answer the question.)\n\n"
       "ཉིན་ཐོ།\n"
       "ཟླ་བ་བཅུ་གཉིས་པའི་ཚེས་ ༣ གཟའ་ཉི་མ།\n"
       "ད་རིས་ ང་ ཨ་ཞང་དང་ཅིག་ཁར་ ཕོབ་རྗེ་ལུ་ འགྲུལ་བསྐྱོད་ འབད་ཡི། ང་བཅས་ཀྱིས་ བྱ་ཁྲུང་ཁྲུང་ ལྔ་བཅུ་ ལྷག་ མཐོང་ཡི། "
       "བྱ་ཁྲུང་ཁྲུང་ཚུ་ བྱང་ཕྱོགས་ལས་ དགུན་ཁ་ ནཱ་ལུ་ འོངམ་ཨིན། ཨ་ཞང་གིས་ བྱ་ཁྲུང་ཁྲུང་ཚུ་ལུ་ གནོད་པ་ མ་བྱེད་ ཟེར་ སླབ་ཅི། "
       "ང་ ནངས་པ་ བྱ་ཁྲུང་ཁྲུང་ཚུ་གི་ སྐོར་ལས་ རྩོམ་ ཅིག་ བྲི་ནི་ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཉིན་ཐོ་འདི་ ཚེས་ ག་དེམ་ཅིག་ལུ་ བྲིས་ཡི་ག?", "On which date was the diary entry written?", ["ཟླ་བ་བཅུ་གཉིས་པའི་ཚེས་ ༣", "ཟླ་བ་བཅུ་གཅིག་པའི་ཚེས་ ༣", "ཟླ་བ་བཅུ་གཉིས་པའི་ཚེས་ ༥", "ཟླ་བ་དང་པའི་ཚེས་ ༣"], 0, "It was written on the 3rd of the twelfth month.", "foundation"),
    ("ཉིན་ཐོ་ བྲི་མི་ ག་དང་ཅིག་ཁར་ འགྱོ་ཡི་ག?", "With whom did the writer go?", ["ཨ་ཞང", "ཨ་པ", "ཆ་རོགས", "སློབ་དཔོན"], 0, "The writer went with uncle (ཨ་ཞང་དང་ཅིག་ཁར).", "foundation"),
    ("ཁོང་གིས་ བྱ་ཁྲུང་ཁྲུང་ ག་དེམ་ཅིག་ མཐོང་ཡི་ག?", "How many cranes did they see?", ["ལྔ་བཅུ་ ལྷག", "ལྔ", "བཅོ་ལྔ", "བརྒྱ་ ལྷག"], 0, "They saw more than fifty cranes (ལྔ་བཅུ་ ལྷག).", "foundation"),
    ("བྱ་ཁྲུང་ཁྲུང་ཚུ་ ག་ཏེ་ལས་ འོངམ་སྨོ?", "Where do the cranes come from?", ["བྱང་ཕྱོགས་ལས", "ལྷོ་ཕྱོགས་ལས", "ཤར་ཕྱོགས་ལས", "ནུབ་ཕྱོགས་ལས"], 0, "They come from the north (བྱང་ཕྱོགས་ལས) in winter.", "standard"),
    ("ཉིན་ཐོ་ བྲི་མི་གིས་ ནངས་པ་ ག་ཅི་ འབད་ནི་ཨིན་ན?", "What will the writer do tomorrow?", ["བྱ་ཁྲུང་ཁྲུང་གི་ སྐོར་ལས་ རྩོམ་ བྲི་ནི", "ཕོབ་རྗེ་ལུ་ ལོག་འགྱོ་ནི", "བྱ་ཁྲུང་ཁྲུང་ ཟུང་ནི", "ཨ་ཞང་ལུ་ ཡི་གུ་ བྲི་ནི"], 0, "The writer will write an essay about the cranes.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b16-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཞིང་ཁ", "ཞིང་ས", ["ནགས་ཚལ", "ཆུ་ཁ", "རི་ཁ"], "field"),
    ("ཉེ་ཚན", "སྤུན་ཉེ", ["དགྲ་བོ", "མགྲོན་པོ", "ཕྱི་མི"], "relative"),
    ("ཚོང་པ", "ཚོང་མི", ["ཞིང་པ", "དམག་མི", "བཟོ་བ"], "trader"),
    ("སེམས་ཁྲལ", "བློ་ཁྲལ", ["དགའ་ཚོར", "ངལ་གསོ", "རེ་བ"], "worry"),
    ("གཞུང", "སྲིད་གཞུང", ["མི་སེར", "ཚོང་ལས", "ཡུལ་མི"], "government"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀརྨ་ སྐྱོ་ཏེ་ ངུ་ཡི། པདྨ་ དགའ་ཏེ་ ______ ཡི།\n\n(Fill the blank with the opposite: “Karma was sad and CRIED. Pema was happy and ___.”)",
    ["གད་མོ་ གད", "ངུ", "ཉལ", "ལོང"], 0, "The opposite of ངུ (cry) is གད་མོ་ གད (laugh).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཕྲུ་གུ་ཚུ་ སྔ་དྲོ་ སློབ་གྲྭ་ལུ་ འགྱོཝ་ཨིན། ཕྱི་རུ་ ཁྱིམ་ལུ་ ______ ཨིན།\n\n(Fill the blank with the opposite: “The children GO to school in the morning. In the evening they ___ home.”)",
    ["ལོག་འོངམ", "འགྱོཝ", "སྡོདཔ", "ཉལཝ"], 0, "The opposite of འགྱོ (go) is འོང (come); they come back home.")
for w, o, wrong, en in [
    ("བཙོང", "ཉོ", ["སྤྲོད", "བཏང", "ལེན"], "sell / buy"),
    ("ཕྱི་རྒྱལ", "རང་རྒྱལ", ["རྒྱ་གར", "རྒྱལ་ཁབ", "ཕྱི་ཁ"], "foreign country / own country"),
    ("ཡངས་པ", "དོག་པ", ["ཆེ་བ", "རིང་བ", "སྟོང་པ"], "wide / narrow"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ སྒོ་ཁར་ བཞག་ཡོད།", "The lama's ___ (shoes) are kept at the door.", ["ཞབས་ལྷམ", "ལྷམ", "ཞབས་གདན", "ལག་ཤུབས"],
     "A lama's or respected person's shoes are called ཞབས་ལྷམ (honorific)."),
    ("ཨ་ཞང་ ______ ཁར་ ངལ་གསོ་ གནང་དོ།", "Uncle is resting on his ___ (bed).", ["གཟིམ་ཁྲི", "ཉལ་ཁྲི", "ཅོག་ཙེ", "སྡོད་ཁྲི"],
     "An elder's bed is called གཟིམ་ཁྲི (honorific); ཉལ་ཁྲི is the plain word."),
    ("བླམ་གྱི་ ______ ནང་ གསོལ་ཇ་ བླུགས་ཡི།", "(We) poured tea into the lama's ___ (cup).", ["གསོལ་ཕོར", "ཕོར་པ", "དཀར་ཡོལ", "ཀོང་ཙེ"],
     "A lama's cup is called གསོལ་ཕོར (honorific)."),
    ("ཨ་ཡི་གི་ ______ ན་ཏེ་ སྨན་ཁང་ལུ་ བྱོན་ཡི།", "Grandmother's ___ (tooth) hurt, so she went to hospital.", ["ཚེམས", "སོ", "ཁ", "ལྕེ"],
     "For an elder, the honorific of སོ (tooth) is ཚེམས."),
    ("ང་གི་ ______ བརླག་སོ་ཡི།", "I have lost my ___ (shoes).", ["ལྷམ", "ཞབས་ལྷམ", "ཕྱག་ལྷམ", "སྐུ་ལྷམ"],
     "Honorific words are never used for oneself, so the plain word ལྷམ is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཐིམ་ཕུ་ཁྲོམ་______་ལམ་ཚུ།\n\n(Choose the correct genitive particle: “the roads of Thimphu town”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, ར, ལ and མ. “ཁྲོམ” ends in མ, so: ཐིམ་ཕུ་ཁྲོམ་གྱི་ལམ་ཚུ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབྱང་ཆུབ་______་ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Jangchub wrote a letter.”)",
    ["ཀྱིས", "གིས", "གྱིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after བ, ད and ས. “བྱང་ཆུབ” ends in བ, so: བྱང་ཆུབ་ཀྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཔདྨ་ འོང་ཡི། ཀརྨ་ ______ འོང་ཡི།\n\n(Choose the correct word: “Pema came. Karma ALSO came.”)",
    ["ཡང", "ལས", "ལུ", "གིས"], 0, "“Also” is shown by ཡང: ཀརྨ་ཡང་ འོང་ཡི།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Trashigang is correct?)", ["བཀྲ་ཤིས་སྒང", "བཀྲ་ཤིས་སྒངས", "བཀྲ་ཤེས་སྒང", "བཀྲ་ཤིས་གང"], 0,
    "Trashigang is spelt བཀྲ་ཤིས་སྒང.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the town name Phuentsholing is correct?)", ["ཕུན་ཚོགས་གླིང", "ཕུན་ཚོག་གླིང", "ཕུན་ཚོགས་གླིངས", "ཕུན་ཚོགས་ལིང"], 0,
    "Phuentsholing is spelt ཕུན་ཚོགས་གླིང.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch16():
    from collections import Counter
    from fractions import Fraction as F
    t = {2019: 315599, 2023: 103066, 2024: 145065, 2025: 209376}  # REAL (NSB; The Bhutanese; Tashel Melong 2025)
    assert min(t, key=t.get) == 2023 and t[2019] - t[2023] == 212533 and round((t[2024] - t[2023]) / t[2023] * 100) == 41
    assert round(sum(t.values()) / 4, -3) == 193000 and t[2025] + (t[2025] - t[2024]) == 273687
    a25, a26, e25 = 138.5, 153.3, 119.2  # REAL (The Bhutanese; BBS; MoF)
    assert round(a26 - a25, 1) == 14.8 and round((a26 - a25) / a25 * 100) == 11 and round(a25 - e25, 1) == 19.3 and round(e25 / a25 * 100) == 86
    assert 2 * 60 + 3 * 20 == 180 and 500 // 90 == 5 and (90 - 60) / 60 == .5 and round(20 * 1.1) == 22 and 60 + 20 + 90 + 40 == 210
    assert 800 * .25 == 200 and round(360 * .12, 1) == 43.2 and round(800 * .30) == 240 and 800 * .08 == 64
    assert sorted([23, 19, 31, 27, 25])[2] == 25 and Counter([6, 9, 9, 4, 6, 9, 2]).most_common(1)[0][0] == 9 and (600 + 160) / 5 == 152 and 6 * 74 - 5 * 72 == 84
    assert [n * (n + 1) for n in range(1, 6)] == [2, 6, 12, 20, 30]
    assert 5 + 11 - 1 == 15 and .15 * 40000 * 12 == 72000 and round(390 / 1.3) == 300 and 240 / 16 * 25 == 375 and 50000 * 8 * 9 / 12 / 100 == 3000
    assert chr(ord("M") + 6) == "S" and 8 ** 2 == 64 and 18 + 29 == 47 and [a * b + a for a, b in [(2, 4), (3, 5), (4, 2), (5, 3)]] == [10, 18, 12, 20]
    assert sorted("RLIBARY") == sorted("LIBRARY") and sum(range(1, 13)) == 78 and 1200 * F(2, 3) * F(3, 4) == 600 and 7.5 * 5 == 37.5 and .25 * .25 > .05
    assert (12 * 60 + 45 - (9 * 60 + 45)) + 25 == 205
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 9


check_batch16()

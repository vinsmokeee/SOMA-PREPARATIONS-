# PE batch 35 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a CONVERSATION
# (ཁ་སླབ), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the hydropower-capacity bar chart (Druk Green Power Corporation corporate profiles 2023/2024; Tata Power for
# Dorjilung) and the electricity-access line graph (World Bank, World Development Indicators EG.ELC.ACCS.ZS) use REAL
# published figures (founder rule 30 Nov 2026), each with its source named; all other charts are illustrative.
# English passage facts (own words): rivers fed by glaciers and monsoon rain and flowing north to south into India;
# Chhukha the first large plant (late 1980s, built with India); run-of-river design; electricity the largest export,
# mostly to India; low winter flows and winter imports. Sources: Wikipedia "Energy in Bhutan"
# (https://en.wikipedia.org/wiki/Energy_in_Bhutan); Druk Green Power Corporation, Corporate Profile 2024
# (https://drukgreen.bt/wp-content/uploads/2024/11/DGPC-Corporate-Profile-2024.pdf); Asia News Network, "Bhutan's winter
# electricity imports double as demand surges" (https://asianews.network/?p=289591).
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-35"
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
           "Bhutan is a land of fast-flowing rivers. Fed by melting glaciers in the north and by heavy monsoon rain, "
           "rivers such as the Wangchhu, the Punatsangchhu, the Mangdechhu and the Drangmechhu rush down steep valleys "
           "from north to south before they cross into India.\n\n"
           "For centuries these rivers turned small water-driven prayer wheels and mills. Today they also turn the "
           "turbines of hydropower plants. The first large plant, Chhukha, was completed in the late 1980s with help from "
           "India, and it was followed by Tala, Mangdechhu and others. Most of these plants are “run-of-river” projects: "
           "instead of storing water behind a huge dam, they divert part of a river’s flow through a tunnel to the "
           "turbines and then return it to the river further downstream.\n\n"
           "Electricity is now Bhutan’s largest export, and most of it is sold to India. Yet the rivers are not equally "
           "generous all year. In the dry winter months, when the flow shrinks, the plants produce far less power, and the "
           "country has had to buy electricity from its neighbour.\n\n")
PQ = [
    ("According to the passage, what feeds Bhutan’s rivers?", ["Melting glaciers and heavy monsoon rain", "Underground lakes only", "Water pumped from India", "Winter snowfall in the south"], 0,
     "“Fed by melting glaciers in the north and by heavy monsoon rain …”"),
    ("In which direction do the rivers named in the passage flow?", ["From north to south", "From south to north", "From east to west", "From west to east"], 0,
     "They “rush down steep valleys from north to south before they cross into India.”"),
    ("How does a “run-of-river” plant work, according to the passage?", ["It sends part of the river’s flow through a tunnel to the turbines and returns it downstream", "It stores the whole river behind a huge dam", "It burns river plants to make steam", "It pumps sea water up into the mountains"], 0,
     "Run-of-river plants “divert part of a river’s flow through a tunnel to the turbines and then return it to the river further downstream.”"),
    ("The word “generous” in the last paragraph most nearly means", ["giving plenty", "dangerous", "polluted", "cold"], 0,
     "The rivers do not give plenty of water all year; in winter the flow shrinks."),
    ("Why has Bhutan sometimes had to buy electricity from India?", ["The rivers carry less water in the dry winter, so the plants make less power", "Its plants are closed every summer", "India sells electricity more cheaply in the monsoon", "Bhutan has no power lines of its own"], 0,
     "“In the dry winter months, when the flow shrinks, the plants produce far less power, and the country has had to buy electricity from its neighbour.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b35-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "She has been working at the power plant ______ seven years.", ["for", "since", "from", "during"], 0,
    "“For” is used with a length of time (seven years); “since” is used with a point in time (since 2019).", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "The long tunnel was ______ through solid rock.", ["dug", "digged", "dig", "digging"], 0,
    "Dig is an irregular verb: dig – dug – dug. The passive needs the past participle: “was dug”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The engineers are very interested ______ building a new plant.", ["in", "on", "at", "for"], 0,
    "The fixed phrase is “interested in”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The engineer ______ designed the tunnel received an award.", ["who", "which", "whom", "whose"], 0,
    "“Who” is the relative pronoun for a person who is the subject of the verb “designed”.")
add(ENG, "Grammar", "standard", FILL + "If the river floods, the villagers ______ to higher ground.", ["will move", "would move", "moved", "had moved"], 0,
    "A real, possible condition (present tense after “if”) is followed by “will” + verb (first conditional).")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “source” and “mouth” of a river?",
    ["The source is where a river begins; the mouth is where it ends by flowing into a larger body of water.", "The source is where a river ends; the mouth is where it begins.", "Both words mean the middle part of a river.", "Both words mean a bridge over a river."], 0,
    "A river begins at its source (for example a glacier or spring) and ends at its mouth.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “meander” is correct?",
    ["The river meanders slowly across the flat valley floor.", "She meandered the letter to her friend.", "The meander price of rice rose last year.", "He meandered his homework in five minutes flat and quickly."], 0,
    "To meander is to follow a winding, turning course, as a slow river does.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “perennial” mean?", ["Lasting through the whole year or for a very long time", "Happening once every hundred years", "Belonging to a single person", "Very small and weak"], 0,
    "A perennial river flows all year round; a perennial plant lives for many years.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "A reservoir is built to ______ water for the dry season.", ["store", "stare", "stir", "steer"], 0,
    "To store is to keep something for later use.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a machine with blades that are turned by moving water, steam or wind to produce power”.", ["Turbine", "Turban", "Tunnel", "Trumpet"], 0,
    "A turbine is turned by moving water (or steam or wind) and drives a generator.")

for sent, right, wrong, exp in [
    ("The floodwaters SUBSIDED after two days.", "went down", ["rose higher", "froze", "spread out"], "When water subsides, its level goes down."),
    ("The flow of the river DWINDLED during the winter.", "became gradually smaller", ["rose quickly", "froze solid", "changed colour"], "To dwindle is to become gradually less."),
    ("Engineers HARNESS the river to produce electricity.", "control and use", ["pollute", "measure", "cross"], "To harness a natural force is to control it and use it."),
    ("There was a SURGE in demand for electricity in January.", "sudden large increase", ["slow fall", "complete stop", "small change"], "A surge is a sudden, large increase."),
    ("Water GUSHED out of the broken pipe.", "flowed out fast and in large amounts", ["dripped slowly", "dried up", "froze"], "To gush is to flow out quickly in large amounts."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("descend", "ascend", ["fall", "drop", "sink"], "To descend is to go down; to ascend is to go up."),
    ("swift", "slow", ["quick", "rapid", "fast"], "Swift means fast; its opposite is slow."),
    ("flood", "drought", ["deluge", "torrent", "overflow"], "A flood is too much water; a drought is a long period with too little water."),
    ("upstream", "downstream", ["uphill", "upriver", "overhead"], "Upstream is towards a river’s source; downstream is towards its mouth."),
    ("dim", "bright", ["dark", "faint", "dull"], "A dim light is weak; a bright light is strong."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("swift", "dim") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a class of 38 students ranked by marks, Tshewang is 15th from the top. What is his rank from the bottom?", ["24th", "23rd", "25th", "22nd"], 0,
    "38 − 15 + 1 = 24th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Plant P produces more power than plant Q. Plant R produces less than Q but more than S. Plant T produces more than P. Which plant produces the least power?", ["S", "R", "Q", "T"], 0,
    "T > P > Q > R > S, so S produces the least.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 45% of 360?", ["162", "152", "180", "144"], 0,
    "0.45 × 360 = 162.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "The price of a heater falls from Nu. 900 to Nu. 765. What is the percentage decrease?", ["15%", "13.5%", "18%", "12%"], 0,
    "Fall = 900 − 765 = 135; 135 ÷ 900 × 100 = 15%.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A pump lifts 1,200 litres of water in 30 minutes. At the same rate, how much does it lift in 2 hours?", ["4,800 litres", "2,400 litres", "3,600 litres", "6,000 litres"], 0,
    "2 hours = 4 × 30 minutes; 4 × 1,200 = 4,800 litres.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nE  H  L  Q  ?", ["W", "V", "X", "U"], 0,
    "The gaps grow by one: +3, +4, +5, +6. Q (17) + 6 = W (23).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nZA  YB  XC  ?", ["WD", "VD", "WE", "XD"], 0,
    "The first letter goes back one (Z, Y, X, W) and the second goes forward one (A, B, C, D): WD.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n5, 11, 23, 47, 95, ?", ["191", "190", "189", "143"], 0,
    "Each term is doubled and 1 is added: 95 × 2 + 1 = 191.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n1,000, 500, 250, 125, ?", ["62.5", "60", "75", "25"], 0,
    "Each term is half of the one before: 125 ÷ 2 = 62.5.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n4, 2 = 18\n5, 3 = 28\n6, 1 = 37\nthen 7, 5 = ?", ["54", "35", "49", "74"], 0,
    "Rule: square the first number and add the second. 16 + 2 = 18, 25 + 3 = 28, 36 + 1 = 37, so 49 + 5 = 54.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nHorse is to stable as pig is to:", ["Sty", "Nest", "Kennel", "Den"], 0,
    "A horse is kept in a stable; a pig is kept in a sty.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nLitre is to volume as kilogram is to:", ["Mass", "Length", "Time", "Speed"], 0,
    "A litre is a unit of volume; a kilogram is a unit of mass.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters RTAEW, you get the name of a:", ["Liquid", "Bird", "Fruit", "Tree"], 0,
    "RTAEW unscrambles to WATER, a liquid.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which number is the odd one out: 21, 35, 49, 56, 62?", ["62", "21", "49", "56"], 0,
    "21, 35, 49 and 56 are all multiples of 7; 62 is not (7 × 9 = 63).", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some rivers are glacier-fed. All glacier-fed rivers are cold.\n\nConclusions:\nI. Some rivers are cold.\nII. All rivers are cold.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The glacier-fed rivers are cold, so at least some rivers are cold. Nothing is said about rivers that are not glacier-fed, so II does not follow.")
add(A, "Logical puzzles", "standard", "If 10 June is a Monday, what day of the week is 10 July of the same year?", ["Wednesday", "Tuesday", "Thursday", "Monday"], 0,
    "June has 30 days, so 10 July is 30 days later. 30 = 4 weeks + 2 days, so Monday + 2 = Wednesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "A bookcase has 4 shelves. Each shelf holds 3 rows of 12 books. How many books does the bookcase hold?", ["144", "48", "36", "120"], 0,
    "4 × 3 × 12 = 144.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "What is 3/5 of 5/8 of 240?", ["90", "150", "144", "96"], 0,
    "5/8 of 240 = 150; 3/5 of 150 = 90. (Or 3/5 × 5/8 = 3/8, and 3/8 of 240 = 90.)", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 2,000 is shared between Karma and Lhamo in the ratio 3 : 5. How much does Lhamo get?", ["Nu. 1,250", "Nu. 750", "Nu. 1,200", "Nu. 1,000"], 0,
    "3 + 5 = 8 parts; one part = 2,000 ÷ 8 = 250; Lhamo gets 5 × 250 = Nu. 1,250.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 40% of 70\nColumn B: 70% of 40", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "40% of 70 = 28 and 70% of 40 = 28.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A surveyor walks 9 km east and then 12 km south. How far is she from her starting point in a straight line?", ["15 km", "21 km", "3 km", "18 km"], 0,
    "√(9² + 12²) = √(81 + 144) = √225 = 15 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A bus leaves Thimphu at 7:55 a.m. The journey takes 3 hours 50 minutes. When does the bus arrive?", ["11:45 a.m.", "11:05 a.m.", "10:45 a.m.", "12:05 p.m."], 0,
    "7:55 + 3 h = 10:55; 10:55 + 50 min = 11:45 a.m.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "On which river is the Tala Hydroelectric Project built?", ["Wangchhu", "Punatsangchhu", "Mangdechhu", "Amochhu"], 0,
    "Tala (1,020 MW) uses the water of the Wangchhu, downstream of Chhukha. Source: Druk Green Power Corporation, Corporate Profile 2024.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "To which country does Bhutan sell most of the electricity it exports?", ["India", "Bangladesh", "Nepal", "China"], 0,
    "Almost all of Bhutan’s electricity exports go to India. Source: Wikipedia, “Energy in Bhutan”; Druk Green Power Corporation.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nEach figure is a row of hexagons joined side by side. How many straight lines will Figure 5 need?",
    ["26", "30", "25", "21"], 0,
    "One hexagon needs 6 lines; each extra hexagon shares one side and adds 5: 6, 11, 16, 21, so Figure 5 needs 26.", image="/papers/soma/b35-hex.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: Druk Green Power Corporation) and answer the question.\n\n"
IMG = "/papers/soma/b35-capacity.png"
SRC = " Source: Druk Green Power Corporation, Corporate Profiles 2023 and 2024; Tata Power (Dorjilung project)."
add(DI, "Bar charts", "foundation", G + "What is the total installed capacity of the five projects?", ["3,107 MW", "3,007 MW", "2,107 MW", "3,170 MW"], 0, "64 + 118 + 600 + 1,125 + 1,200 = 3,107 MW." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What is the combined capacity of the two projects that are already operating?", ["182 MW", "172 MW", "118 MW", "246 MW"], 0, "Basochhu 64 + Nikachhu 118 = 182 MW." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Punatsangchhu-I’s capacity is how many times Basochhu’s?", ["18.75 times", "16.5 times", "20 times", "12 times"], 0, "1,200 ÷ 64 = 18.75." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "By how many megawatts does Dorjilung’s capacity exceed Kholongchhu’s?", ["525 MW", "625 MW", "475 MW", "575 MW"], 0, "1,125 − 600 = 525 MW." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Basochhu was built in two stages: stage I of 24 MW and stage II of the remaining capacity. What is the ratio of stage I to stage II?", ["3 : 5", "2 : 5", "5 : 3", "3 : 4"], 0,
    "Stage II = 64 − 24 = 40 MW; 24 : 40 = 3 : 5." + SRC + " Stages: Wikipedia, “Energy in Bhutan”.", image=IMG)
L = "Study the line graph (real figures; source: World Bank, World Development Indicators) and answer the question.\n\n"
IMG = "/papers/soma/b35-access.png"
SRC = " Source: World Bank, World Development Indicators, “Access to electricity (% of population)”, EG.ELC.ACCS.ZS."
add(DI, "Line charts", "foundation", L + "By how many percentage points did access to electricity rise from 2010 to 2012?", ["18.2", "17.2", "22.1", "8.2"], 0, "91.5 − 73.3 = 18.2 percentage points." + SRC, image=IMG)
add(DI, "Line charts", "standard", L + "In which period shown did access rise fastest per year?", ["2010 to 2012", "2012 to 2015", "2015 to 2020", "It rose at the same rate in every period"], 0,
    "2010–12: 18.2 ÷ 2 = 9.1 points a year; 2012–15: 3.9 ÷ 3 = 1.3; 2015–20: 4.6 ÷ 5 = 0.92." + SRC, image=IMG)
add(DI, "Line charts", "foundation", L + "In 2010, about how many people out of every 1,000 had no access to electricity?", ["267", "733", "73", "327"], 0, "100 − 73.3 = 26.7%; 26.7% of 1,000 ≈ 267." + SRC, image=IMG)
add(DI, "Line charts", "standard", L + "What was the average rise per year from 2015 to 2020?", ["0.92 percentage points", "4.6 percentage points", "0.46 percentage points", "1.3 percentage points"], 0, "(100 − 95.4) ÷ 5 = 4.6 ÷ 5 = 0.92." + SRC, image=IMG)
add(DI, "Line charts", "foundation", L + "By how many percentage points did access rise altogether from 2010 to 2020?", ["26.7", "27.3", "26.3", "73.3"], 0, "100 − 73.3 = 26.7 percentage points." + SRC, image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b35-home.png"
add(DI, "Pie charts", "foundation", P + "How many units of electricity does the household use for cooking each month?", ["140 units", "35 units", "100 units", "120 units"], 0, "35% of 400 = 140 units.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the Room heating slice make?", ["72°", "20°", "90°", "60°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How many units go on water heating and “Other” together?", ["120 units", "100 units", "30 units", "140 units"], 0, "25% + 5% = 30%; 30% of 400 = 120 units.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Distance driven and fuel used by four taxis in one week\n\n| Taxi | Distance (km) | Fuel used (litres) |\n|---|---|---|\n"
     "| A | 480 | 40 |\n| B | 540 | 45 |\n| C | 420 | 30 |\n| D | 600 | 60 |\n\n")
add(DI, "Tables", "standard", T + "Which taxi travelled the most kilometres per litre of fuel?", ["C", "A", "B", "D"], 0, "A 480 ÷ 40 = 12; B 540 ÷ 45 = 12; C 420 ÷ 30 = 14; D 600 ÷ 60 = 10 km per litre.")
add(DI, "Tables", "foundation", T + "What was the total distance driven by the four taxis?", ["2,040 km", "2,000 km", "1,940 km", "2,140 km"], 0, "480 + 540 + 420 + 600 = 2,040 km.")
add(DI, "Tables", "foundation", T + "What was the average amount of fuel used per taxi?", ["43.75 litres", "45 litres", "42.5 litres", "175 litres"], 0, "(40 + 45 + 30 + 60) ÷ 4 = 175 ÷ 4 = 43.75 litres.")
add(DI, "Tables", "foundation", T + "If fuel costs Nu. 70 a litre, how much did taxi D spend on fuel?", ["Nu. 4,200", "Nu. 4,000", "Nu. 3,500", "Nu. 4,900"], 0, "60 × 70 = Nu. 4,200.")
W = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b35-walk.png"
add(DI, "Distance–time graphs", "foundation", W + "For how long did Pema stop and rest on the way?", ["30 minutes", "1 hour", "15 minutes", "1 hour 30 minutes"], 0, "The line is flat from 1 hour to 1.5 hours: 30 minutes.", image=IMG)
add(DI, "Distance–time graphs", "standard", W + "What was Pema’s speed after her rest?", ["6 km/h", "4 km/h", "10 km/h", "5 km/h"], 0, "From 1.5 h to 2.5 h she went from 4 km to 10 km: 6 km in 1 hour = 6 km/h.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 14, 3, 22, 9, 17 and 6?", ["11.5", "9", "14", "11.8"], 0,
    "In order: 3, 6, 9, 14, 17, 22. With six values the median is the mean of the middle two: (9 + 14) ÷ 2 = 11.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 38, 17, 52, 26 and 41?", ["35", "52", "24", "14"], 0,
    "Range = largest − smallest = 52 − 17 = 35.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average weight of 6 bags of rice is 20 kg. A seventh bag is added and the average becomes 21 kg. What does the seventh bag weigh?", ["27 kg", "21 kg", "22 kg", "26 kg"], 0,
    "7 × 21 − 6 × 20 = 147 − 120 = 27 kg.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the water level of a reservoir changed day by day over one month?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "A change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of students who chose each of five sports?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Separate categories (sports) are compared with a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nIn each square grid only the outside ring of squares is coloured. How many coloured squares will Figure 5 have?", ["24", "25", "20", "49"], 0,
    "The grids are 3 × 3, 4 × 4, 5 × 5, 6 × 6, so Figure 5 is 7 × 7. Its outside ring has 7 × 7 − 5 × 5 = 49 − 25 = 24 squares (8, 12, 16, 20, 24: four more each time).", image="/papers/soma/b35-ring.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a CONVERSATION, ཁ་སླབ), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. Every word pair is from the DDC Dzongkha-English Dictionary (2013) or The Grammar of
# Dzongkha (2019); printed pages are cited. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ཁ་སླབ།\n"
       "པདྨ། ཀརྨ་ ཁྱོད་ ཁ་ཙ་ ག་ཏེ་ སོང་ཡི?\n"
       "ཀརྨ། ང་ ཨ་ཞང་དང་གཅིག་ཁར་ ཆུ་ཁ་ལུ་ སོང་ཡི།\n"
       "པདྨ། ཁྱོད་ཀྱིས་ ཕར་ ག་ཅི་ བལྟ་ཡི?\n"
       "ཀརྨ། ང་གིས་ ཆུ་གློག་ལས་འཆར་ བལྟ་ཡི། ཆུ་གིས་ འཁོར་ལོ་ བསྐོར་ཏེ་ གློག་མེ་ བཟོཝ་ཨིན།\n"
       "པདྨ། གློག་མེ་འདི་ ག་ཏེ་ལུ་ བཙོངམ་ཨིན?\n"
       "ཀརྨ། ལེ་ཤ་ཅིག་ རྒྱ་གར་ལུ་ བཙོངམ་ཨིན། དགུན་ཁ་ ཆུ་ ཉུང་སུ་ཡོདཔ་ལས་ གློག་མེ་ཡང་ ཉུང་སུ་ཅིག་ཨིན།\n"
       "པདྨ། ང་ཡང་ སང་ཕོད་ བལྟ་བར་ འགྱོ་ནི་ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཀརྨ་ ཁ་ཙ་ ག་ཏེ་ སོང་ཡི་ག?", "Where did Karma go yesterday?", ["ཆུ་ཁ་ལུ", "ཐིམ་ཕུག་ལུ", "རྒྱ་གར་ལུ", "སློབ་གྲྭ་ལུ"], 0, "To Chhukha (ཆུ་ཁ་ལུ). ཁ་ཙ = yesterday (DDC Dictionary, p. 62).", "foundation"),
    ("ཀརྨ་ ག་དང་གཅིག་ཁར་ སོང་ཡི་ག?", "With whom did Karma go?", ["ཨ་ཞང", "པདྨ", "ཨ་པ", "ཆ་རོགས"], 0, "With his uncle (ཨ་ཞང, DDC Dictionary, p. 1083).", "foundation"),
    ("གློག་མེ་ ག་དེ་སྦེ་ བཟོཝ་ཨིན་ན?", "How is the electricity made?", ["ཆུ་གིས་ འཁོར་ལོ་ བསྐོར་ཏེ", "ཉི་འོད་ལས", "རླུང་གིས", "ཤིང་ བསྲེགས་ཏེ"], 0, "Water turns the wheel (འཁོར་ལོ, p. 96) and makes electricity (གློག་མེ, p. 135).", "standard"),
    ("གློག་མེ་ ལེ་ཤ་ཅིག་ ག་ཏེ་ལུ་ བཙོངམ་ཨིན་ན?", "Where is most of the electricity sold?", ["རྒྱ་གར་ལུ", "བལ་ཡུལ་ལུ", "རྒྱ་ནག་ལུ", "ཐིམ་ཕུག་ལུ"], 0, "Most is sold to India (རྒྱ་གར, DDC Dictionary, p. 168).", "foundation"),
    ("དགུན་ཁ་ གློག་མེ་ ག་ཅི་སྦེ་ ཉུང་སུ་ཨིན་ན?", "Why is there less electricity in winter?", ["ཆུ་ ཉུང་སུ་ཡོདཔ་ལས", "འཁོར་ལོ་ ཆག་ཡོདཔ་ལས", "ལཱ་འབད་མི་ མེདཔ་ལས", "རྒྱ་གར་གྱིས་ ཉོ་མ་བཏུབ་ལས"], 0, "Because there is less water in winter (དགུན, p. 142; ཉུང་སུ = less, few, p. 291).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b35-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཁྱབ་སྤེལ", "བཀྲམ་སྤེལ", ["ཁྲལ", "སློབ་གྲྭ", "ལས་ཁང"], "spreading, distribution", "pp. 78, 20"),
    ("ཆུ་རྐ", "ཆུ་འགོ", ["ཆུ་མཛོད", "ཆུ་ཚད", "ཆུ་ཁབ"], "water source, spring", "p. 250"),
    ("དཀོན་དྲགས", "ཉུང་དྲགས", ["འབོལ་དྲགས", "ལེ་ཤ", "གང་བ"], "rare, scarce", "pp. 11, 291"),
    ("ངོས་འཛིན", "ངོས་བཟུང", ["ཉོ་ཆས", "ཆུ་ཚད", "འཁོར་ལོ"], "recognition, identification", "p. 211"),
    ("གྲུ་གསུམ", "ཟུར་གསུམ", ["གྲུ་བཞི", "སྒོར་སྒོརམ", "ཟུར་བཞིམ"], "triangle", "p. 123"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning (DDC Dzongkha-English Dictionary, {pg}, marked SYN).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཆུ་མཛོད་ སྔ་དྲོ་ གང་བ་ཨིན། ཕྱི་རུ་ ______ ཨིན།\n\n(Fill the blank with the opposite: “The tank was FULL in the morning. In the evening it was ___.”)",
    ["སྟོང་པ", "གང་བ", "ལེ་ཤ", "ཆུ་ཚད"], 0, "The opposite of གང་བ (full) is སྟོང་པ (empty) (DDC Dzongkha-English Dictionary, pp. 104, 341).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཨ་ཞང་གིས་ ཨེ་མ་ བཙོང་ཡི། ང་གིས་ ______ ཡི།\n\n(Fill the blank with the opposite: “Uncle SOLD chillies. I ___ (them).”)",
    ["ཉོ", "བཙོང", "བཏབ", "ཟ"], 0, "The opposite of བཙོང (sell) is ཉོ (buy) (DDC Dzongkha-English Dictionary, p. 299, marked OPP).")
for w, o, wrong, en, pg in [
    ("འཇམ་དྲགས", "རྩུབ་དྲགས", ["ཉམས་དགའ", "ཆུང་ཀུ", "ཕྲ་བ"], "smooth, soft / rough, coarse", "pp. 270, 739"),
    ("རློན་ཆག་ཆ", "སྐམ་ཀྲོག་ཀྲོ", ["ཚ་དྲགས", "བསིལ་དྲགས", "ལྕི་དྲགས"], "wet, soaked / dry", "pp. 936, 30"),
    ("ཐུང་ཀུ", "རིངམོ", ["ཆུང་ཀུ", "དམའ་བ", "ལྕི་བ"], "short / long", "pp. 361, 920"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}) (DDC Dzongkha-English Dictionary, {pg}, marked OPP).")
for s, en, o, exp in [
    ("ང་བཅས་ཀྱིས་ བླམ་ལུ་ ______ ཕུལ་ཡི།", "We offered ___ (water) to the lama.", ["ཆབ", "ཆུ", "ཆུ་རྐ", "ཆུ་ཚད"],
     "Water offered to a lama takes the honorific form: ཆུ → ཆབ (DDC Dzongkha-English Dictionary, p. 249)."),
    ("བླམ་གྱིས་ གནས་ཚུལ་འདི་ ______ ཡི།", "The lama ___ (knew) this news.", ["མཁྱེན", "ཤེས", "རྟོགས", "གོ"],
     "For a lama, the honorific of ཤེས / རྟོགས (know, understand) is མཁྱེན (DDC Dzongkha-English Dictionary, pp. 332, 989)."),
    ("བླམ་ ______ ལུ་ བྱོན་ཡི།", "The lama went on a ___ (tour, visit).", ["ཞབས་སྐོར", "ལྟ་བཤལ", "སྐོར་ར", "ལམ་སྟོན"],
     "The honorific of ལྟ་བཤལ (tour) is ཞབས་སྐོར (DDC Dzongkha-English Dictionary, p. 334); བྱོན is the honorific of སོང (went, p. 1025)."),
    ("བླམ་གྱི་ ______ འདི་ དཀརཔོ་ཨིན།", "The lama's ___ (horse) is white.", ["ཆིབས", "རྟ", "རྟ་ར", "ཁྱི"],
     "For a lama, the honorific of རྟ (horse) is ཆིབས (DDC Dzongkha-English Dictionary, p. 327)."),
    ("ང་གིས་ ______ འཐུང་ཡི།", "I drank ___ (water).", ["ཆུ", "ཆབ", "གསོལ་ཆུ", "ཆུ་རྐ"],
     "Honorific words are not used for oneself, so the plain word ཆུ is correct; ཆབ and གསོལ་ཆུ are honorific (DDC Dzongkha-English Dictionary, pp. 249, 1052)."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nརྒྱལ་ཁབ་______་ཆུ་གློག\n\n(Choose the correct genitive particle: “the country's hydroelectricity”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after བ, ད and ས. “རྒྱལ་ཁབ” ends in བ, so: རྒྱལ་ཁབ་ཀྱི་ཆུ་གློག (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབསྟན་འཛིན་______་ཨ་ཞང\n\n(Choose the correct genitive particle: “Tenzin's uncle”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after མ, ན, ར and ལ. “བསྟན་འཛིན” ends in ན, so: བསྟན་འཛིན་གྱི་ཨ་ཞང (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་ཞང་______་ ང་ལུ་ ལམ་ སྟོན་ཡི།\n\n(Choose the correct ergative particle: “Uncle showed me the way.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “ཨ་ཞང” ends in ང, so: ཨ་ཞང་གིས་ (The Grammar of Dzongkha, ch. 5, p. 169; same rule as the genitive, p. 103).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “hydroelectricity” is correct?)", ["ཆུ་གློག", "ཆུ་ཀློག", "ཆུ་གློགས", "ཆུ་གྲོག"], 0,
    "Hydroelectricity is spelt ཆུ་གློག (DDC Dzongkha-English Dictionary, p. 250).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “river” is correct?)", ["གཙང་ཆུ", "གཙང་ཅུ", "ཙང་ཆུ", "གཙང་ཆུས"], 0,
    "River is spelt གཙང་ཆུ (DDC Dzongkha-English Dictionary, p. 721).")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch35():
    from collections import Counter
    from fractions import Fraction as F
    from math import hypot
    cap = {"Basochhu": 64, "Nikachhu": 118, "Kholongchhu": 600, "Dorjilung": 1125, "Punatsangchhu-I": 1200}  # REAL (DGPC; Tata Power)
    assert sum(cap.values()) == 3107 and cap["Basochhu"] + cap["Nikachhu"] == 182 and cap["Punatsangchhu-I"] / cap["Basochhu"] == 18.75
    assert cap["Dorjilung"] - cap["Kholongchhu"] == 525 and F(24, cap["Basochhu"] - 24) == F(3, 5)
    acc = {2010: 73.3, 2012: 91.5, 2015: 95.4, 2020: 100.0}  # REAL (World Bank WDI)
    assert round(acc[2012] - acc[2010], 1) == 18.2 and round(1000 * (100 - acc[2010]) / 100) == 267 and round((acc[2020] - acc[2015]) / 5, 2) == .92
    rates = {(a, b): (acc[b] - acc[a]) / (b - a) for a, b in [(2010, 2012), (2012, 2015), (2015, 2020)]}
    assert max(rates, key=rates.get) == (2010, 2012) and round(acc[2020] - acc[2010], 1) == 26.7
    assert 400 * .35 == 140 and 360 * .20 == 72 and 400 * (.25 + .05) == 120
    taxi = {"A": (480, 40), "B": (540, 45), "C": (420, 30), "D": (600, 60)}
    assert max(taxi, key=lambda k: taxi[k][0] / taxi[k][1]) == "C" and sum(v[0] for v in taxi.values()) == 2040
    assert sum(v[1] for v in taxi.values()) / 4 == 43.75 and taxi["D"][1] * 70 == 4200
    walk = [(0, 0), (1, 4), (1.5, 4), (2.5, 10)]
    assert (walk[2][0] - walk[1][0]) * 60 == 30 and (walk[3][1] - walk[2][1]) / (walk[3][0] - walk[2][0]) == 6
    s = sorted([14, 3, 22, 9, 17, 6]); assert (s[2] + s[3]) / 2 == 11.5 and max([38, 17, 52, 26, 41]) - min([38, 17, 52, 26, 41]) == 35
    assert 7 * 21 - 6 * 20 == 27 and [n * n - (n - 2) ** 2 for n in range(3, 8)] == [8, 12, 16, 20, 24] and [6 + 5 * k for k in range(5)] == [6, 11, 16, 21, 26]
    assert 38 - 15 + 1 == 24 and round(.45 * 360) == 162 and (900 - 765) / 900 * 100 == 15 and 1200 * 120 / 30 == 4800
    assert chr(ord("Q") + 6) == "W" and [ord(c) - 64 for c in "EHLQ"] == [5, 8, 12, 17] and 95 * 2 + 1 == 191 and [5 * 2 ** k + 2 ** k - 1 for k in range(5)] == [5, 11, 23, 47, 95]
    assert 125 / 2 == 62.5 and [a * a + b for a, b in [(4, 2), (5, 3), (6, 1), (7, 5)]] == [18, 28, 37, 54]
    assert sorted("RTAEW") == sorted("WATER") and [n for n in [21, 35, 49, 56, 62] if n % 7] == [62] and (30 + 0) % 7 == 2
    assert 4 * 3 * 12 == 144 and F(3, 5) * F(5, 8) * 240 == 90 and 2000 * 5 // 8 == 1250 and .4 * 70 == .7 * 40 == 28 and hypot(9, 12) == 15
    assert (7 * 60 + 55 + 3 * 60 + 50) == 11 * 60 + 45
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 10
    assert all(x["exp"] and x["diff"] in ("foundation", "standard", "advanced", "hard") for x in Q)


check_batch35()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

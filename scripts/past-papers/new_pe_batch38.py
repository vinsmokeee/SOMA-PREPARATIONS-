# PE batch 38 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a NEWS REPORT
# (གསར་འགྱུར), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the registered-vehicles line chart (NSB, Bhutan at a Glance 2021 and 2022) and the mobile-subscribers-by-operator
# bar chart (BICMA figures of 30 Sep 2022, reported by Business Bhutan) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# Real-figure sources:
#   NSB, Bhutan at a Glance 2022: https://nsb.gov.bt/wp-content/uploads/2026/08/BAG-2022.pdf  (2019 103,814; 2020 109,663; 2021 114,646)
#   NSB, Bhutan at a Glance 2021: https://www.mfa.gov.bt/rbebrussels/wp-content/uploads/2021/12/BAG-2021-Final.pdf  (2018 96,307)
#   Business Bhutan, "Thousands of imported mobile phones unaccounted for":
#   https://businessbhutan.bt/thousands-of-imported-mobile-phones-unaccounted-for/  (BICMA: 468,848 BT and 311,991 TashiCell, 30 Sep 2022)
# English passage facts (dzong architecture) checked in: Wikipedia "Dzong architecture" https://en.wikipedia.org/wiki/Dzong_architecture
#   (dual monastic/administrative use, utse, inward-sloping walls of stone or rammed earth, roofs without nails);
#   Department of Tourism https://bhutan.travel/experiences-culture (built without written plans);
#   Wikipedia "Punakha Dzong" https://en.wikipedia.org/wiki/Punakha_Dzong (Zhabdrung, 1637-38, Pho Chhu/Mo Chhu, second oldest and largest).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); printed pages cited in each explanation.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-38"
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
           "A dzong is a fortress-monastery, and most districts of Bhutan are run from one. A dzong serves two purposes "
           "at once: one part is home to the monk body, while the other holds the offices of the district administration. "
           "In many dzongs a tall central tower, called the utse, rises between the courtyards and contains the most "
           "important temples.\n\n"
           "Dzongs were traditionally built without written drawings. A master builder carried the whole plan in his "
           "head and directed teams of workers. The thick outer walls, made of stone or rammed earth, lean slightly "
           "inwards as they rise, which makes the building look even more massive. The great wooden roofs were fitted "
           "together without iron nails.\n\n"
           "Punakha Dzong, begun by Zhabdrung Ngawang Namgyal in 1637, stands where the Pho Chhu and the Mo Chhu rivers "
           "meet. It is one of the oldest and largest dzongs in the country.\n\n")
PQ = [
    ("According to the passage, what two purposes does a dzong serve?",
     ["It houses the monk body and the offices of the district administration", "It is a market and a school", "It is a royal palace and a prison", "It stores grain and weapons"], 0,
     "“One part is home to the monk body, while the other holds the offices of the district administration.”"),
    ("What is the utse?", ["A tall central tower that contains the most important temples", "The outer wall of the dzong", "The master builder of a dzong", "A courtyard used for festivals"], 0,
     "“A tall central tower, called the utse, rises between the courtyards and contains the most important temples.”"),
    ("How were dzongs traditionally planned?", ["A master builder kept the plan in his head and directed the workers", "Architects drew detailed plans on paper", "Each worker followed his own design", "Plans were copied from older books"], 0,
     "“Dzongs were traditionally built without written drawings. A master builder carried the whole plan in his head.”"),
    ("The word “massive” in the second paragraph most nearly means", ["very large and heavy", "brightly painted", "very old", "easily broken"], 0,
     "The inward-leaning walls make the dzong look even larger and heavier."),
    ("Where does Punakha Dzong stand?", ["Where the Pho Chhu and the Mo Chhu rivers meet", "On the highest peak in Punakha", "Beside a lake in Paro", "In the middle of Thimphu town"], 0,
     "“Punakha Dzong … stands where the Pho Chhu and the Mo Chhu rivers meet.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b38-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Neither the driver nor the passengers ______ hurt in the accident.", ["were", "was", "is", "has"], 0,
    "With “neither … nor”, the verb agrees with the nearer subject. “Passengers” is plural and the sentence is in the past, so “were”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Sangay has worked at the dzongkhag office ______ 2019.", ["since", "for", "from", "during"], 0,
    "“Since” is used with a starting point in time (2019); “for” is used with a length of time.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "By the time the guests arrived, the cooks ______ the meal.", ["had prepared", "have prepared", "prepare", "were prepare"], 0,
    "An action finished before another past action takes the past perfect: “had prepared”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "Jigme is senior ______ me in the office.", ["to", "than", "from", "over"], 0,
    "“Senior”, “junior”, “superior” and “inferior” are followed by “to”, not “than”.")
add(ENG, "Grammar", "foundation", FILL + "The new bridge, ______ was opened last month, has cut the journey time.", ["which", "who", "whom", "whose"], 0,
    "“Which” is the relative pronoun for things; “who” and “whom” are for people.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “storey” and “story”?",
    ["A storey is one floor or level of a building; a story is an account of events.", "A story is one floor of a building; a storey is a tale.", "Both mean a tale.", "Both mean a floor of a building."], 0,
    "The utse of a dzong may be six storeys high; a grandmother tells a story.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “intricate” is correct?",
    ["The dzong’s windows are decorated with intricate wooden carvings.", "She intricated the letter to her friend.", "The weather was so intricate that we wore jackets.", "Please be intricate and close the gate."], 0,
    "Intricate means having many small parts or details arranged in a complicated way.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “rampart” mean?", ["A thick defensive wall around a fort or town", "A sloping road for vehicles", "A large wild animal", "A type of wooden roof"], 0,
    "A rampart is a defensive wall; a ramp is a sloping road.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The old bridge was ______ after the flood washed it away.", ["rebuilt", "rebuked", "rebounded", "rebutted"], 0,
    "To rebuild is to build again; to rebuke is to scold, to rebound is to bounce back and to rebut is to argue against.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person whose job is to design buildings”.", ["Architect", "Mason", "Surveyor", "Carpenter"], 0,
    "An architect designs buildings; a mason builds with stone, a surveyor measures land and a carpenter works with wood.")

for sent, right, wrong, exp in [
    ("The dzong’s IMPOSING walls can be seen from far away.", "grand and impressive", ["small and plain", "newly painted", "hidden"], "Imposing means large and impressive in appearance."),
    ("The temple has ORNATE wooden carvings.", "richly decorated", ["plain", "unfinished", "tiny"], "Ornate means elaborately decorated."),
    ("The FRAIL old man walked slowly with a stick.", "weak and delicate", ["strong", "cheerful", "tall"], "Frail means physically weak."),
    ("The minister gave a FORTHRIGHT reply to the question.", "direct and honest", ["vague", "angry", "delayed"], "Forthright means saying plainly what one thinks."),
    ("The DOGGED climber reached the summit on her third attempt.", "determined", ["lazy", "careless", "fearful"], "Dogged means refusing to give up, however hard the task."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp, diff in [
    ("demolish", "build", ["destroy", "flatten", "wreck"], "To demolish is to pull a building down; to build is to put one up.", "standard"),
    ("sparse", "dense", ["thin", "scattered", "scanty"], "Sparse means thinly spread; dense means closely packed.", "standard"),
    ("nomadic", "settled", ["wandering", "roaming", "travelling"], "Nomadic people move from place to place; settled people live in one place.", "standard"),
    ("optional", "compulsory", ["voluntary", "elective", "free"], "Optional means left to one’s choice; compulsory means required.", "foundation"),
    ("immense", "tiny", ["huge", "vast", "enormous"], "Immense means extremely large; tiny means very small.", "foundation"),
]:
    add(ENG, "Antonyms", diff, f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 63 chairs, Phurba sits on the 28th chair from the left. Which chair is it from the right?", ["36th", "35th", "37th", "34th"], 0,
    "63 − 28 + 1 = 36th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Building K is taller than L but shorter than M. N is shorter than L. O is taller than M. Which building is the shortest?", ["N", "L", "K", "O"], 0,
    "O > M > K > L > N, so N is the shortest.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 35% of 240?", ["84", "72", "96", "80"], 0,
    "0.35 × 240 = 84.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "standard", "The price of a jacket falls from Nu. 800 to Nu. 680. What is the percentage decrease?", ["15%", "12%", "18%", "20%"], 0,
    "Fall = 800 − 680 = 120; 120 ÷ 800 × 100 = 15%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "A printer prints 45 pages a minute. How long will it take to print 1,350 pages?", ["30 minutes", "25 minutes", "35 minutes", "45 minutes"], 0,
    "1,350 ÷ 45 = 30 minutes.")
add(A, "Rates and cost", "standard", "Namgay deposits Nu. 5,000 at 6% simple interest a year. How much interest does he earn in 3 years?", ["Nu. 900", "Nu. 300", "Nu. 1,800", "Nu. 950"], 0,
    "5,000 × 6/100 × 3 = Nu. 900.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nY  V  R  M  ?", ["G", "H", "F", "I"], 0,
    "The letters move backwards by 3, 4, 5 and then 6: M (13) − 6 = G (7).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nYA  XC  WE  ?", ["VG", "VF", "UG", "WG"], 0,
    "The first letter moves back one (Y, X, W, V) and the second moves forward two (A, C, E, G): VG.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n6, 7, 10, 15, 22, ?", ["31", "29", "30", "33"], 0,
    "The gaps are the odd numbers 1, 3, 5, 7, so the next gap is 9: 22 + 9 = 31.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 1 = 10\n5, 2 = 27\n4, 3 = 19\nthen 8, 6 = ?", ["70", "64", "76", "56"], 0,
    "Rule: square the first number and add the second. 9 + 1 = 10, 25 + 2 = 27, 16 + 3 = 19, so 64 + 6 = 70.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nArchitect is to building as author is to:", ["Book", "Pen", "Library", "Reader"], 0,
    "An architect creates a building; an author creates a book.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nMinute is to hour as hour is to:", ["Day", "Second", "Clock", "Watch"], 0,
    "Sixty minutes make an hour; twenty-four hours make a day.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters PLMEET, you get the name of a:", ["Building", "Bird", "Fruit", "River"], 0,
    "PLMEET unscrambles to TEMPLE, a building.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out: Brick, Stone, Timber, Hammer?", ["Hammer", "Brick", "Stone", "Timber"], 0,
    "Brick, stone and timber are building materials; a hammer is a tool.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All dzongs have courtyards. Some courtyards have prayer wheels.\n\nConclusions:\nI. Some dzongs have prayer wheels.\nII. Every dzong has a courtyard.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "II repeats the first statement. I does not follow: the courtyards with prayer wheels need not be in dzongs.")
add(A, "Time and calendars", "standard", "If today is Sunday, what day of the week will it be 45 days from today?", ["Wednesday", "Tuesday", "Thursday", "Monday"], 0,
    "45 = 6 weeks + 3 days. Three days after Sunday is Wednesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "A square floor is covered by 3 rows of 3 tiles. How many squares of any size can be traced along the tile edges?", ["14", "9", "10", "13"], 0,
    "Nine 1 × 1 squares, four 2 × 2 squares and one 3 × 3 square: 9 + 4 + 1 = 14.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 2/5 + 1/4?", ["13/20", "3/9", "3/20", "7/20"], 0,
    "2/5 = 8/20 and 1/4 = 5/20; 8/20 + 5/20 = 13/20.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 1,800 is shared between Tandin and Wangmo in the ratio 4 : 5. How much does Wangmo get?", ["Nu. 1,000", "Nu. 800", "Nu. 900", "Nu. 1,125"], 0,
    "4 + 5 = 9 parts; one part = 1,800 ÷ 9 = 200; Wangmo gets 5 × 200 = Nu. 1,000.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 30% of 50\nColumn B: 50% of 30", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "30% of 50 = 15 and 50% of 30 = 15.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Rinzin walks 6 km north and then 8 km east. How far is he from his starting point in a straight line?", ["10 km", "14 km", "12 km", "2 km"], 0,
    "The two walks form a right angle: √(6² + 8²) = √100 = 10 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A bus leaves at 10:45 a.m. and arrives at 2:20 p.m. the same day. How long is the journey?", ["3 hours 35 minutes", "3 hours 25 minutes", "4 hours 35 minutes", "3 hours 45 minutes"], 0,
    "10:45 to 1:45 is 3 hours; 1:45 to 2:20 is 35 minutes: 3 hours 35 minutes.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "What is the name of Bhutan’s traditional code of etiquette and dress?", ["Driglam Namzha", "Zorig Chusum", "Tsa Wa Sum", "Thadamtsi"], 0,
    "Driglam Namzha is the code of etiquette and dress; Zorig Chusum is the thirteen traditional arts.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "In which year were Bhutan’s first National Assembly elections held?", ["2008", "2005", "2013", "1998"], 0,
    "The first National Assembly elections were held on 24 March 2008, when Bhutan became a democratic constitutional monarchy.")
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a square frame made of small squares. How many small squares will Figure 5 have?",
    ["24", "25", "22", "49"], 0,
    "8, 12, 16, 20: four more squares each time, so Figure 5 (a 7 × 7 frame) has 20 + 4 = 24 (7 × 7 − 5 × 5 = 24).", image="/papers/soma/b38-frames.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
V = "Study the line graph (real figures; source: National Statistics Bureau, Bhutan at a Glance) and answer the question.\n\n"
IMG = "/papers/soma/b38-vehicles.png"
SRC = " Source: National Statistics Bureau, Bhutan at a Glance 2021 and 2022."
add(DI, "Line charts", "foundation", V + "By how many did the number of registered vehicles grow from 2018 to 2021?", ["18,339", "17,339", "18,939", "14,646"], 0,
    "114,646 − 96,307 = 18,339." + SRC, image=IMG)
add(DI, "Line charts", "standard", V + "In which year was the rise over the previous year the largest?", ["2019", "2020", "2021", "All rises were equal"], 0,
    "2019: 103,814 − 96,307 = 7,507; 2020: 5,849; 2021: 4,983. The largest rise was in 2019." + SRC, image=IMG)
add(DI, "Line charts", "advanced", V + "By about what percentage did the number of vehicles grow from 2020 to 2021?", ["About 4.5%", "About 5.5%", "About 3.5%", "About 45%"], 0,
    "114,646 − 109,663 = 4,983; 4,983 ÷ 109,663 × 100 ≈ 4.5%." + SRC, image=IMG)
add(DI, "Line charts", "standard", V + "What was the average yearly increase in vehicles from 2018 to 2021?", ["6,113", "4,983", "7,507", "18,339"], 0,
    "Total increase 18,339 over 3 years: 18,339 ÷ 3 = 6,113." + SRC, image=IMG)
M = "Study the bar chart (real figures; source: Bhutan InfoComm and Media Authority, reported by Business Bhutan) and answer the question.\n\n"
IMG = "/papers/soma/b38-operators.png"
SRC = " Source: BICMA figures as of 30 September 2022, reported by Business Bhutan."
add(DI, "Bar charts", "foundation", M + "How many mobile subscribers did the two operators have altogether?", ["780,839", "770,839", "156,857", "779,839"], 0,
    "468,848 + 311,991 = 780,839." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", M + "How many more subscribers did Bhutan Telecom have than TashiCell?", ["156,857", "157,857", "146,857", "166,857"], 0,
    "468,848 − 311,991 = 156,857." + SRC, image=IMG)
add(DI, "Bar charts", "standard", M + "About what share of all mobile subscribers were with Bhutan Telecom?", ["About 60%", "About 40%", "About 67%", "About 50%"], 0,
    "468,848 ÷ 780,839 × 100 ≈ 60%." + SRC, image=IMG)
D = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b38-data.png"
add(DI, "Line charts", "foundation", D + "In which month did the family’s data use rise the most over the month before?", ["June", "April", "May", "February"], 0,
    "Rises: Feb +3, Mar −1, Apr +4, May +4, Jun +5. The largest is June.", image=IMG)
add(DI, "Line charts", "foundation", D + "How much data did the family use from January to June altogether?", ["108 GB", "98 GB", "118 GB", "27 GB"], 0,
    "12 + 15 + 14 + 18 + 22 + 27 = 108 GB.", image=IMG)
C = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b38-checkpoint.png"
add(DI, "Bar charts", "foundation", C + "How many vehicles passed the checkpoint on Monday?", ["460", "560", "440", "480"], 0,
    "240 + 90 + 60 + 20 + 50 = 460.", image=IMG)
add(DI, "Bar charts", "foundation", C + "Which type of vehicle was fewer on Friday than on Monday?", ["Trucks", "Buses", "Taxis", "Two-wheelers"], 0,
    "Trucks fell from 60 to 45; every other type rose.", image=IMG)
add(DI, "Bar charts", "standard", C + "By what percentage did the number of cars rise from Monday to Friday?", ["25%", "20%", "60%", "30%"], 0,
    "300 − 240 = 60; 60 ÷ 240 × 100 = 25%.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Bus timetable from Town X to Town Y\n\n| Bus | Departs | Arrives | Fare (Nu.) |\n|---|---|---|---|\n"
     "| A | 06:30 | 12:15 | 320 |\n| B | 08:00 | 14:10 | 280 |\n| C | 09:45 | 15:00 | 350 |\n| D | 13:20 | 19:50 | 260 |\n\n")
add(DI, "Tables", "standard", T + "Which bus has the shortest journey?", ["C", "A", "B", "D"], 0,
    "A 5 h 45 min, B 6 h 10 min, C 5 h 15 min, D 6 h 30 min. Bus C is the quickest.")
add(DI, "Tables", "foundation", T + "How long does Bus D take?", ["6 hours 30 minutes", "6 hours 10 minutes", "5 hours 30 minutes", "7 hours 30 minutes"], 0,
    "13:20 to 19:50 is 6 hours 30 minutes.")
add(DI, "Tables", "foundation", T + "A family of 4 travels on Bus B and pays with Nu. 1,500. How much change do they get?", ["Nu. 380", "Nu. 280", "Nu. 220", "Nu. 1,120"], 0,
    "4 × 280 = Nu. 1,120; 1,500 − 1,120 = Nu. 380.")
add(DI, "Tables", "standard", T + "What is the average fare of the four buses?", ["Nu. 302.50", "Nu. 305", "Nu. 300", "Nu. 310.50"], 0,
    "(320 + 280 + 350 + 260) ÷ 4 = 1,210 ÷ 4 = Nu. 302.50.")
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b38-commute.png"
add(DI, "Pie charts", "foundation", P + "How many of the 400 workers travel by bus?", ["100", "80", "140", "25"], 0, "25% of 400 = 100.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the Car slice make?", ["72°", "20°", "54°", "90°"], 0, "20% of 360° = 72°.", image=IMG)
R = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b38-trip.png"
add(DI, "Distance–time graphs", "foundation", R + "For how long did Thinley’s car stop during the journey?", ["30 minutes", "1 hour", "15 minutes", "1 hour 30 minutes"], 0,
    "The graph is flat from 1 hour to 1.5 hours: 30 minutes.", image=IMG)
add(DI, "Distance–time graphs", "standard", R + "What was the car’s speed after the stop?", ["60 km/h", "50 km/h", "90 km/h", "47 km/h"], 0,
    "From 1.5 h to 3 h it went from 50 km to 140 km: 90 km ÷ 1.5 h = 60 km/h.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 12, 7, 19, 3, 15 and 9?", ["10.5", "12", "9", "11"], 0,
    "In order: 3, 7, 9, 12, 15, 19. The two middle values are 9 and 12: (9 + 12) ÷ 2 = 10.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 48, 31, 66, 52 and 27?", ["39", "35", "66", "19"], 0,
    "Range = largest − smallest = 66 − 27 = 39.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows the share of each mobile operator in all subscribers?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of vehicles registered in five dzongkhags in one year?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Separate categories compared at one time are shown with a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nEach triangle uses the same rule to get the number in its centre. What is the missing number?", ["30", "10", "25", "15"], 0,
    "Multiply the three corner numbers: 2 × 3 × 4 = 24, 1 × 5 × 3 = 15, so 3 × 2 × 5 = 30.", image="/papers/soma/b38-triangles.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a NEWS REPORT, གསར་འགྱུར), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "གསར་འགྱུར།\n"
       "ཟམ་པ་གསརཔ་ཅིག་ ཁ་ཕྱེ་ཡི།\n"
       "པུ་ན་ཁ། ཁ་ཙ་ པུ་ན་ཁ་ རྫོང་ཁག་ནང་ ཟམ་པ་གསརཔ་ཅིག་ ཁ་ཕྱེ་ཡི། ཟམ་པ་འདི་ བཟོ་ནི་ལུ་ ལོ་ ༢ འགོར་ནུག། "
       "ཧེ་མ་ གཡུས་ཁའི་ མི་ཚུ་ ཁྲོམ་ལུ་ འགྱོ་ནི་ལུ་ ཆུ་ཚོད་ ༣ འགོརཝ་ཨིན། ད་ལས་ཕར་ ཆུ་ཚོད་ ༡ ནང་ ལྷོད་ཚུགས། "
       "གཡུས་ཁའི་ མི་ཚུ་ དགའ་ཏོག་ཏོ་ ཡོདཔ་ཨིན། ཟམ་པ་འདི་ ཞིང་པ་ཚུ་གིས་ ལོ་ཐོག་ ཁྲོམ་ལུ་ བཙོང་ནི་ལུ་ཡང་ ཕན་ཐོགས་ཡོདཔ་ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཟམ་པ་གསརཔ་འདི་ ག་ཏེ་ ཁ་ཕྱེ་ཡི་ག?", "Where was the new bridge opened?", ["པུ་ན་ཁ་ རྫོང་ཁག་ནང་", "ཐིམ་ཕུ་ རྫོང་ཁག་ནང་", "སྤ་རོ་ རྫོང་ཁག་ནང་", "བུམ་ཐང་ རྫོང་ཁག་ནང་"], 0,
     "In Punakha dzongkhag: “པུ་ན་ཁ་ རྫོང་ཁག་ནང་ ཟམ་པ་གསརཔ་ཅིག་ ཁ་ཕྱེ་ཡི།”", "foundation"),
    ("ཟམ་པ་འདི་ བཟོ་ནི་ལུ་ ལོ་ ག་དེམ་ཅིག་ འགོར་ནུག་ག?", "How many years did it take to build the bridge?", ["༢", "༡", "༣", "༥"], 0,
     "Two years: “ལོ་ ༢ འགོར་ནུག།”", "foundation"),
    ("ཧེ་མ་ ཁྲོམ་ལུ་ འགྱོ་ནི་ལུ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ འགོརཝ་སྨོ?", "Before, how many hours did it take to go to town?", ["༣", "༡", "༢", "༤"], 0,
     "Three hours: “ཆུ་ཚོད་ ༣ འགོརཝ་ཨིན།” Now it takes one hour.", "standard"),
    ("གཡུས་ཁའི་ མི་ཚུ་ ག་དེ་སྦེ་ ཡོདཔ་སྨོ?", "How do the villagers feel?", ["དགའ་ཏོག་ཏོ་ ཡོདཔ", "སྐྱོ་སི་སི་ ཡོདཔ", "ངོ་ཚ་ ཡོདཔ", "ཁོང་ཁྲོ་ ཡོདཔ"], 0,
     "They are happy: “དགའ་ཏོག་ཏོ་ ཡོདཔ་ཨིན།” (DDC Dzongkha-English Dictionary, p. 139: དགའ་ཏོག་ཏོ = happy).", "foundation"),
    ("ཟམ་པ་འདི་ ཞིང་པ་ཚུ་ལུ་ ག་ཅི་ལུ་ཡང་ ཕན་ཐོགས་ཡོདཔ་སྨོ?", "What else does the bridge help the farmers with?", ["ལོ་ཐོག་ ཁྲོམ་ལུ་ བཙོང་ནི", "ཞིང་ལུ་ ཆུ་ བཏང་ནི", "སློབ་གྲྭ་ བཟོ་ནི", "རྫོང་ བཟོ་ནི"], 0,
     "Selling crops in the town: “ལོ་ཐོག་ ཁྲོམ་ལུ་ བཙོང་ནི་ལུ་ཡང་ ཕན་ཐོགས་ཡོདཔ་ཨིན།”", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b38-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("གླེགས་བམ", "པོ་ཏི", ["སྨྱུ་གུ", "སྣག་ཚ", "ཅོག་ཙེ"], "volume, book in pecha format", "pp. 130 and 527"),
    ("བཟོ་བཀོད", "སྒྲིག་བཀོད", ["ཟམ་པ", "ཚེས་གྲངས", "ཁྲོམ"], "design, layout", "pp. 853 and 194"),
    ("གོ་མཚོན", "མཚོན་ཆ", ["ཕན་ཐོགས", "ལོ་ཐོག", "ཅོག་ཙེ"], "weapon", "pp. 112 and 782"),
    ("བརྡ་མཚན", "རྟགས་མཚན", ["དྲི་བ", "བུ་ལོན", "ཟླ་འོད"], "symbol, sign", "p. 473"),
    ("བསྐྱུར", "འདོར", ["ཁ་ཕྱེ", "འགོར", "ཉལ"], "throw away, give up", "pp. 53 and 454"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {pg} (marked as synonyms).")
for w, o, wrong, en, pg, diff in [
    ("གྲོལ", "བཅིང", ["འགོར", "ཉལ", "ཚུགས"], "free, untie / bind, tie", "p. 126", "standard"),
    ("བརྐྱང", "བསྐུམ", ["ཁ་ཕྱེ", "ཚུགས", "ཉལ"], "stretch out / draw in, contract", "p. 50", "standard"),
    ("སྲ་ཀྲག་ཀྲ", "མཉེན་ཏོང་ཏོ", ["གསརཔ", "རྙིངམ", "རིངམོ"], "hard / soft, flexible", "pp. 1027 and 308", "standard"),
    ("དགའ་གླུ", "སྐྱོ་གླུ", ["ལས་རིམ", "ཚེས་གྲངས", "ཕན་ཐོགས"], "happy (love) song / sad song", "pp. 139 and 46", "foundation"),
    ("དཀྱུས་རིང", "དཀྱུས་ཐུང", ["རིངམོ", "གསརཔ", "རྙིངམ"], "long in length / short in length", "p. 11", "standard"),
]:
    add(DZ, "Antonyms", diff, f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {pg} (marked as opposites).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ ཆེ།", "The lama's ___ (kindness) is great.", ["སྐུ་དྲིན", "དྲིན", "ལན", "ཁྲོམ"],
     "For a lama the honorific སྐུ་དྲིན (kindness) is used instead of དྲིན. Source: DDC Dzongkha-English Dictionary, pp. 421 and 34."),
    ("བླམ་གྱི་ ______ སྒོ་ཁར་ ཡོདཔ་ཨིན།", "The lama's ___ (name plate) is on the door.", ["མཚན་བྱང", "མིང་བྱང", "ཅོག་ཙེ", "ཟམ་པ"],
     "For a lama the honorific མཚན་བྱང (name plate) is used instead of མིང་བྱང. Source: DDC Dzongkha-English Dictionary, pp. 689 and 777."),
    ("འདི་ བླམ་གྱི་ ______ ཨིན།", "This is the lama's ___ (handiwork).", ["ཕྱག་རྩལ", "ལག་རྩལ", "ཁེ་འབབ", "ལམ་སྟོན"],
     "For a lama the honorific ཕྱག་རྩལ (handiwork, craft) is used instead of ལག་རྩལ. Source: DDC Dzongkha-English Dictionary, p. 945."),
    ("ངའི་ ______ སྒོ་ཁར་ ཡོདཔ་ཨིན།", "My ___ (name plate) is on the door.", ["མིང་བྱང", "མཚན་བྱང", "སྐུ་དྲིན", "ཕྱག་རྩལ"],
     "Honorific words are never used for oneself, so the plain word མིང་བྱང is correct. Source: DDC Dzongkha-English Dictionary, p. 689; The Grammar of Dzongkha, p. 399."),
    ("འདི་ ངའི་ ______ ཨིན།", "This is my ___ (handiwork).", ["ལག་རྩལ", "ཕྱག་རྩལ", "མཚན་བྱང", "སྐུ་དྲིན"],
     "Honorific words are never used for one's own work, so the plain word ལག་རྩལ is correct. Source: DDC Dzongkha-English Dictionary, p. 945."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཕུན་ཚོགས་______་ ལོ་ཐོག་ བཙོང་ཡི།\n\n(Choose the correct ergative particle: “Phuntsho sold the crops.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after བ, ད and ས. “ཕུན་ཚོགས” ends in ས, so: ཕུན་ཚོགས་ཀྱིས་ (The Grammar of Dzongkha, pp. 103 and 169).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལྷན་ཁག་______་ ཟམ་པ་ བཟོ་ཡི།\n\n(Choose the correct ergative particle: “The ministry built the bridge.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “ལྷན་ཁག” ends in ག, so: ལྷན་ཁག་གིས་ (The Grammar of Dzongkha, pp. 103 and 169; ལྷན་ཁག = ministry, DDC Dictionary p. 1076).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཡུལ་______་མི་ཚུ།\n\n(Choose the correct genitive particle: “the people of the village (ཡུལ)”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “ཡུལ” ends in ལ, so: ཡུལ་གྱི་མི་ཚུ། (The Grammar of Dzongkha, p. 103; ཡུལ = village, DDC Dictionary p. 886).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “date” is correct?)", ["ཚེས་གྲངས", "ཚེ་གྲངས", "ཚེས་གྲང", "ཚེས་གྲམས"], 0,
    "Date is spelt ཚེས་གྲངས. Source: DDC Dzongkha-English Dictionary, p. 767.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “bridge” is correct?)", ["ཟམ་པ", "བཟམ་པ", "ཟམ་བ", "ཟམ་ཕ"], 0,
    "Bridge is spelt ཟམ་པ. Source: DDC Dzongkha-English Dictionary, p. 836.")

# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch38():
    from collections import Counter
    from fractions import Fraction as F
    veh = [96307, 103814, 109663, 114646]  # REAL (NSB Bhutan at a Glance 2021, 2022): 2018-2021
    rises = [b - a for a, b in zip(veh, veh[1:])]
    assert veh[3] - veh[0] == 18339 and rises == [7507, 5849, 4983] and rises.index(max(rises)) == 0
    assert round(rises[2] / veh[2] * 100, 1) == 4.5 and round((veh[3] - veh[0]) / 3) == 6113
    bt, tc = 468848, 311991  # REAL (BICMA via Business Bhutan, 30 Sep 2022)
    assert bt + tc == 780839 and bt - tc == 156857 and round(bt / (bt + tc) * 100) == 60
    dat = [12, 15, 14, 18, 22, 27]; dr = [b - a for a, b in zip(dat, dat[1:])]
    assert dr == [3, -1, 4, 4, 5] and dr.index(max(dr)) == 4 and sum(dat) == 108
    mon, fri = [240, 90, 60, 20, 50], [300, 120, 45, 25, 70]
    assert sum(mon) == 460 and [i for i in range(5) if fri[i] < mon[i]] == [2] and (fri[0] - mon[0]) / mon[0] * 100 == 25
    def mins(a, b):
        h1, m1 = map(int, a.split(":")); h2, m2 = map(int, b.split(":")); return h2 * 60 + m2 - h1 * 60 - m1
    bus = {"A": ("06:30", "12:15", 320), "B": ("08:00", "14:10", 280), "C": ("09:45", "15:00", 350), "D": ("13:20", "19:50", 260)}
    dur = {k: mins(a, b) for k, (a, b, _) in bus.items()}
    assert dur == {"A": 345, "B": 370, "C": 315, "D": 390} and min(dur, key=dur.get) == "C" and dur["D"] == 6 * 60 + 30
    assert 1500 - 4 * 280 == 380 and sum(f for *_, f in bus.values()) / 4 == 302.5
    assert 400 * .25 == 100 and 360 * .20 == 72 and 1.5 - 1 == .5 and (140 - 50) / 1.5 == 60
    s = sorted([12, 7, 19, 3, 15, 9]); assert (s[2] + s[3]) / 2 == 10.5 and max([48, 31, 66, 52, 27]) - min([48, 31, 66, 52, 27]) == 39
    assert 3 * 2 * 5 == 30 and 2 * 3 * 4 == 24 and 1 * 5 * 3 == 15 and [n * n - (n - 2) ** 2 for n in range(3, 8)] == [8, 12, 16, 20, 24]
    assert 63 - 28 + 1 == 36 and .35 * 240 == 84 and (800 - 680) / 800 * 100 == 15 and 1350 / 45 == 30 and 5000 * 6 * 3 / 100 == 900
    assert [ord(c) - 64 for c in "YVRMG"] == [25, 22, 18, 13, 7] and [chr(89 - i) + chr(65 + 2 * i) for i in range(4)] == ["YA", "XC", "WE", "VG"]
    assert [6 + (n - 1) ** 2 for n in range(1, 7)] == [6, 7, 10, 15, 22, 31]
    assert [a * a + b for a, b in [(3, 1), (5, 2), (4, 3), (8, 6)]] == [10, 27, 19, 70]
    assert sorted("PLMEET") == sorted("TEMPLE") and ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"][45 % 7] == "Wed"
    assert sum((3 - k + 1) ** 2 for k in range(1, 4)) == 14 and F(2, 5) + F(1, 4) == F(13, 20) and 1800 // 9 * 5 == 1000 and .30 * 50 == .50 * 30 == 15
    assert (6 ** 2 + 8 ** 2) ** .5 == 10 and mins("10:45", "14:20") == 3 * 60 + 35
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7
    assert all(not any(c.isascii() and c.isalpha() for c in o) for x in Q if x["sec"] == DZ for o in x["opts"])


check_batch38()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

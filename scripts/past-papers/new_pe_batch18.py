# PE batch 18 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a PROVERB-BASED PASSAGE,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the GNH Index line graph and the "share of happy people" bar chart and their questions (Centre for Bhutan & GNH Studies, 2022 GNH results) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-18"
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
           "High in Bhutan’s northern mountains, glaciers are slowly melting as the climate warms. The meltwater collects "
           "behind loose walls of rock and ice that the glaciers left behind, forming glacial lakes. These walls were never "
           "built to hold back so much water. If one gives way, the lake can empty within hours and send a wall of water, "
           "mud and boulders racing down the valley. Such an event is called a glacial lake outburst flood, or GLOF.\n\n"
           "In 1994 a glacial lake in Lunana burst, and the flood travelled down the Pho Chhu as far as Punakha. Since then "
           "Bhutan has watched its glacial lakes closely. Sensors near the most dangerous lakes send warnings to villages "
           "downstream, and sirens give people time to move to higher ground. At one lake, workers even lowered the water "
           "level by digging a channel by hand.\n\n"
           "Such measures cannot stop the glaciers from melting, but they can turn a disaster into a danger that people "
           "are prepared for.\n\n")
PQ = [
    ("How are glacial lakes formed, according to the passage?", ["Meltwater collects behind loose walls of rock and ice left by glaciers", "Rain fills old river beds", "People build dams in the mountains", "Hot springs rise from under the ground"], 0,
     "“The meltwater collects behind loose walls of rock and ice that the glaciers left behind, forming glacial lakes.”"),
    ("What happened in 1994?", ["A glacial lake in Lunana burst and the flood reached Punakha", "Sirens were first put up in Punakha", "A new glacier formed in Lunana", "Workers dug a channel to empty a lake"], 0,
     "“In 1994 a glacial lake in Lunana burst, and the flood travelled down the Pho Chhu as far as Punakha.”"),
    ("The phrase “gives way” in the first paragraph most nearly means", ["breaks", "moves aside politely", "becomes stronger", "freezes"], 0,
     "If a rock wall gives way, it breaks or collapses."),
    ("What is the purpose of the sensors and sirens?", ["To give people downstream time to move to higher ground", "To stop the glaciers from melting", "To measure rainfall in the valleys", "To attract tourists to the lakes"], 0,
     "They “send warnings to villages downstream, and sirens give people time to move to higher ground.”"),
    ("What is the main point of the last paragraph?", ["Preparation can reduce the harm of floods even though melting cannot be stopped", "Glaciers will soon stop melting", "GLOFs no longer happen in Bhutan", "Sirens are more useful than sensors"], 0,
     "“Such measures cannot stop the glaciers from melting, but they can turn a disaster into a danger that people are prepared for.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b18-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Physics ______ taught by a new teacher this year.", ["is", "are", "were", "have"], 0,
    "Subjects ending in -ics, such as physics, take a singular verb: “is”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "Scarcely had the bus left ______ it started to snow.", ["when", "than", "then", "that"], 0,
    "“Scarcely … when” is the correct pair.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "My grandmother has been ill ______ three days.", ["for", "since", "from", "during"], 0,
    "“For” is used with a length of time; “since” with a starting point.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The children ______ playing football when the bell rang.", ["were", "was", "are", "have"], 0,
    "A past action in progress with a plural subject: “were playing”.")
add(ENG, "Grammar", "foundation", FILL + "The parcel ______ arrived yesterday was for my brother.", ["which", "who", "whom", "whose"], 0,
    "“Which” is the relative pronoun for a thing.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “ingenious” and “ingenuous”?",
    ["Ingenious means clever and inventive; ingenuous means innocent and trusting.", "Ingenuous means clever; ingenious means innocent.", "Both mean clever.", "Both mean innocent."], 0,
    "An ingenious plan is clever; an ingenuous child is innocent and open.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “ambiguous” is correct?",
    ["The notice was ambiguous, so people read it in different ways.", "He ambiguoused the letter.", "The river was ambiguous and cold.", "She ate an ambiguous breakfast of rice."], 0,
    "Ambiguous means open to more than one meaning.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “bilingual” mean?", ["Able to speak two languages", "Able to write with both hands", "Having two jobs", "Living in two countries"], 0,
    "Bi- means two; lingual refers to language.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "Wearing a helmet is ______ for every motorcyclist; nobody may ride without one.", ["mandatory", "optional", "voluntary", "rare"], 0,
    "Mandatory means required by a rule.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “the story of a person’s life written by that person”.", ["Autobiography", "Biography", "Diary", "Memorandum"], 0,
    "An autobiography is written by the subject; a biography is written by someone else.")

for sent, right, wrong, exp in [
    ("My grandfather is FRUGAL and never wastes money.", "thrifty", ["generous", "careless", "wealthy"], "Frugal means careful not to waste money."),
    ("Typewriters are now largely OBSOLETE.", "out of date", ["expensive", "popular", "heavy"], "Obsolete means no longer used."),
    ("After the long journey, the travellers felt LETHARGIC.", "sluggish", ["excited", "hungry", "angry"], "Lethargic means lacking energy."),
    ("The monastery stands in a TRANQUIL valley.", "calm and peaceful", ["noisy", "crowded", "cold"], "Tranquil means calm and quiet."),
    ("The new classrooms are bright and SPACIOUS.", "roomy", ["crowded", "dark", "noisy"], "Spacious means having plenty of room."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("compulsory", "voluntary", ["required", "necessary", "mandatory"], "Compulsory means required; voluntary means done by choice."),
    ("reveal", "hide", ["show", "expose", "display"], "To reveal is to make known; to hide is to keep out of sight."),
    ("vertical", "horizontal", ["upright", "straight", "steep"], "Vertical lines go up and down; horizontal lines go side to side."),
    ("famine", "plenty", ["hunger", "drought", "shortage"], "A famine is a severe lack of food; plenty is more than enough."),
    ("narrow", "wide", ["thin", "slim", "tight"], "A narrow road has little width; a wide road has a lot."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("vertical", "narrow") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a class of 40 students, Sonam is 12th from the top. What is his position from the bottom?", ["29th", "28th", "30th", "27th"], 0,
    "40 − 12 + 1 = 29th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Dorji is taller than Pema. Kinley is shorter than Pema. Yangchen is taller than Dorji. Who is the shortest?", ["Kinley", "Pema", "Dorji", "Yangchen"], 0,
    "Yangchen > Dorji > Pema > Kinley.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "The price of a jacket is raised by 20% and then the new price is cut by 20%. Compared with the first price, the final price is:", ["4% lower", "the same", "4% higher", "2% lower"], 0,
    "1.2 × 0.8 = 0.96, so the final price is 4% lower.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "What is 15% of 240?", ["36", "24", "30", "40"], 0,
    "240 × 0.15 = 36.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "standard", "6 workers can build a wall in 10 days. How many days would 15 workers take, working at the same rate?", ["4 days", "5 days", "6 days", "25 days"], 0,
    "6 × 10 = 60 worker-days; 60 ÷ 15 = 4 days.")
add(A, "Rates and cost", "foundation", "A trader buys a basket of oranges for Nu. 800 and sells it for Nu. 1,000. What is his profit percentage?", ["25%", "20%", "200%", "15%"], 0,
    "Profit Nu. 200 on a cost of Nu. 800 = 25%.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nC  E  H  L  ?", ["Q", "P", "R", "O"], 0,
    "The gaps grow by one: +2, +3, +4, +5. L (12) + 5 = Q (17).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nAC  BD  CE  ?", ["DF", "DE", "EF", "DG"], 0,
    "Both letters move one place forward each time: A→B→C→D and C→D→E→F.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n2, 6, 18, 54, ?", ["162", "108", "72", "148"], 0,
    "Each term is multiplied by 3: 54 × 3 = 162.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n6, 13, 27, 55, 111, ?", ["223", "222", "167", "221"], 0,
    "Each term is doubled and 1 is added: 111 × 2 + 1 = 223.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 4 = 25\n5, 12 = 169\n8, 15 = 289\nthen 6, 8 = ?", ["100", "14", "48", "64"], 0,
    "Rule: square both numbers and add. 3² + 4² = 25, 5² + 12² = 169, 8² + 15² = 289, so 6² + 8² = 100.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nFarmer is to field as sailor is to:", ["Ship", "Fish", "Rope", "Captain"], 0,
    "A farmer works in a field; a sailor works on a ship.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nThimphu is to Bhutan as Kathmandu is to:", ["Nepal", "India", "Tibet", "Bangladesh"], 0,
    "Thimphu is the capital of Bhutan; Kathmandu is the capital of Nepal.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters REGNIF, you get the name of a:", ["Body part", "Fruit", "Country", "Bird"], 0,
    "REGNIF unscrambles to FINGER.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which number is the odd one out?\n\n7, 11, 13, 15, 17", ["15", "7", "13", "17"], 0,
    "7, 11, 13 and 17 are prime numbers; 15 = 3 × 5 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some cats are black. All black things are beautiful.\n\nConclusions:\nI. Some cats are beautiful.\nII. All cats are beautiful.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The black cats are beautiful, so some cats are beautiful (I). Nothing is said about cats that are not black, so II does not follow.")
add(A, "Logical puzzles", "foundation", "If DOG is written as EPH in a code, how is CAT written in the same code?", ["DBU", "BZS", "DCU", "DBT"], 0,
    "Each letter moves one place forward: C→D, A→B, T→U.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many edges does a square-based pyramid have?", ["8", "5", "6", "12"], 0,
    "4 edges around the square base and 4 edges rising to the top: 8.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 3/4 of 2/3 of 120?", ["60", "80", "90", "40"], 0,
    "2/3 of 120 = 80; 3/4 of 80 = 60.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "The ages of two sisters are in the ratio 3 : 5, and their ages add up to 48. How old is the older sister?", ["30", "18", "24", "32"], 0,
    "48 ÷ 8 = 6 per part; 5 × 6 = 30.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 40% of 60\nColumn B: 60% of 50", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "40% of 60 = 24 and 60% of 50 = 30.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Tashi walks 3 km north and then 4 km east. How far is he now from his starting point in a straight line?", ["5 km", "7 km", "1 km", "6 km"], 0,
    "By Pythagoras: √(3² + 4²) = √25 = 5 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "Today is Friday. What day of the week will it be 100 days from today?", ["Sunday", "Saturday", "Monday", "Friday"], 0,
    "100 = 14 weeks + 2 days; two days after Friday is Sunday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Bhutan’s Gross National Happiness Index is built on how many domains?", ["9", "4", "33", "72"], 0,
    "The GNH Index has 9 domains (and 33 indicators); the four pillars are a separate grouping.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nHow many blue squares will Figure 5 have?",
    ["15", "14", "16", "12"], 0,
    "Each new figure adds a column one square taller: 1, 3, 6, 10, so Figure 5 has 10 + 5 = 15.", image="/papers/soma/b18-stairs.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the line graph (real figures; source: Centre for Bhutan & GNH Studies) and answer the question.\n\n"
IMG = "/papers/soma/b18-gnh.png"
SRC = " Source: Centre for Bhutan & GNH Studies, 2022 GNH Index results."
add(DI, "Line charts", "foundation", G + "In which survey year was the GNH Index the highest?", ["2022", "2015", "2010", "All were equal"], 0, "0.781 in 2022 is the highest." + SRC, image=IMG)
add(DI, "Line charts", "foundation", G + "By how much did the GNH Index rise from 2010 to 2015?", ["0.013", "0.025", "0.038", "0.031"], 0, "0.756 − 0.743 = 0.013." + SRC, image=IMG)
add(DI, "Line charts", "foundation", G + "By how much did the GNH Index rise from 2015 to 2022?", ["0.025", "0.013", "0.038", "0.035"], 0, "0.781 − 0.756 = 0.025." + SRC, image=IMG)
add(DI, "Line charts", "standard", G + "By how much did the GNH Index rise in total from 2010 to 2022?", ["0.038", "0.025", "0.048", "0.028"], 0, "0.781 − 0.743 = 0.038." + SRC, image=IMG)
add(DI, "Line charts", "advanced", G + "By about what percentage did the GNH Index grow from 2015 to 2022?", ["3.3%", "2.5%", "1.8%", "5.1%"], 0, "0.025 ÷ 0.756 × 100 ≈ 3.3%." + SRC, image=IMG)
H = "Study the bar chart (real figures; source: Centre for Bhutan & GNH Studies) and answer the question.\n\n"
IMG = "/papers/soma/b18-happy.png"
add(DI, "Bar charts", "foundation", H + "By how many percentage points did the share of happy people rise from 2010 to 2022?", ["7.2", "8.2", "6.8", "17.6"], 0, "48.1 − 40.9 = 7.2 percentage points." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", H + "In 2022, what percentage of people were NOT counted as happy?", ["51.9%", "48.1%", "59.1%", "41.9%"], 0, "100 − 48.1 = 51.9%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", H + "At the 2022 rate, about how many people in a group of 1,000 would be counted as happy?", ["481", "409", "519", "48"], 0, "48.1% of 1,000 ≈ 481." + SRC, image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "| Month | Rainfall (mm) |\n|---|---|\n| January | 12 |\n| February | 18 |\n| March | 30 |\n| April | 60 |\n| May | 150 |\n| June | 330 |\n\n")
add(DI, "Tables", "foundation", T + "What was the total rainfall over the six months?", ["600 mm", "570 mm", "630 mm", "500 mm"], 0, "12 + 18 + 30 + 60 + 150 + 330 = 600 mm.")
add(DI, "Tables", "foundation", T + "What was the average monthly rainfall for these six months?", ["100 mm", "120 mm", "90 mm", "60 mm"], 0, "600 ÷ 6 = 100 mm.")
add(DI, "Tables", "standard", T + "What percentage of the six months’ rainfall fell in June?", ["55%", "33%", "50%", "60%"], 0, "330 ÷ 600 × 100 = 55%.")
add(DI, "Tables", "standard", T + "By what percentage did the rainfall increase from May to June?", ["120%", "180%", "220%", "55%"], 0, "(330 − 150) ÷ 150 × 100 = 120%.")
add(DI, "Tables", "foundation", T + "In which month was the rainfall exactly double that of the month before?", ["April", "March", "May", "February"], 0, "April: 60 = 2 × 30. (March 30 ÷ 18 and May 150 ÷ 60 are not 2.)")
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b18-visitors.png"
add(DI, "Bar charts", "foundation", B + "How many visitors came to the library during the five days?", ["300", "290", "310", "250"], 0, "40 + 60 + 50 + 90 + 60 = 300.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the average number of visitors per day?", ["60", "50", "75", "65"], 0, "300 ÷ 5 = 60.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What percentage of the week’s visitors came on Thursday?", ["30%", "25%", "90%", "35%"], 0, "90 ÷ 300 × 100 = 30%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "On how many days was the number of visitors below the daily average?", ["2", "1", "3", "4"], 0, "Average 60: Monday (40) and Wednesday (50). Tuesday and Friday equal it.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of Thursday’s visitors to Monday’s?", ["9 : 4", "4 : 9", "3 : 2", "2 : 1"], 0, "90 : 40 = 9 : 4.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the mode of 3, 5, 5, 7, 8, 5, 9?", ["5", "7", "6", "3"], 0,
    "5 appears three times, more often than any other number.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of 14, 17, 20, 23 and 26?", ["20", "17", "23", "100"], 0,
    "(14 + 17 + 20 + 23 + 26) ÷ 5 = 100 ÷ 5 = 20.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average weight of 5 students is 60 kg. When their teacher joins them, the average weight of the 6 people becomes 62 kg. What is the teacher’s weight?", ["72 kg", "62 kg", "70 kg", "68 kg"], 0,
    "6 × 62 − 5 × 60 = 372 − 300 = 72 kg.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "A car travels for 2 hours at 60 km/h and then for 1 hour at 40 km/h. What is its average speed for the whole journey, to the nearest km/h?", ["53 km/h", "50 km/h", "55 km/h", "47 km/h"], 0,
    "Distance = 120 + 40 = 160 km in 3 hours; 160 ÷ 3 ≈ 53 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows whether taller students also tend to be heavier?", ["Scatter graph", "Pie chart", "Pictogram", "Line graph of one student"], 0,
    "A scatter graph shows the relationship between two measurements.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the rice harvested by five dzongkhags in one year?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Separate categories compared at one time are best shown in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nIn this number pyramid, each block is the sum of the two blocks just below it. What number goes in the top block?", ["30", "15", "28", "32"], 0,
    "15 + 15 = 30 (and 2 + 5 = 7, 5 + 3 = 8, 3 + 4 = 7; 7 + 8 = 15, 8 + 7 = 15).", image="/papers/soma/b18-pyramid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a PROVERB-BASED passage), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "དཔེ་གཏམ།\n"
       "ང་བཅས་ར་གི་ ཕམ་ཚུ་གིས་ “ཆུ་ཐིགས་ རེ་རེ་ བསགས་པས་ རྒྱ་མཚོ་ ཆགས” ཟེར་ སླབ་ཨིན། དེ་གི་ དོན་དག་འདི་ ལཱ་ ཆུང་ཀུ་ཚུ་ཡང་ "
       "ཉིན་ལྟར་ འབད་བ་ཅིན་ མཇུག་ལུ་ གྲུབ་འབྲས་ ཆེན་པོ་ ཐོབ་ཨིན་ཟེར་བའི་ དོན་ཨིན། དཔེར་ན་ སློབ་ཕྲུག་ ཀུན་བཟང་གིས་ ཉིན་ལྟར་ "
       "ཚིག་གསར་ ལྔ་ རེ་ སྦྱངས་ཡི། ལོ་ གཅིག་ནང་ ཁོ་གིས་ ཚིག་གསར་ སྟོང་ལས་ལྷག་སྟེ་ ཤེས་ཚར་ཡི། དེ་འབདཝ་ལས་ ང་བཅས་ཀྱིས་ "
       "ལཱ་ ཆུང་ཀུ་ཟེར་ ཁྱད་གསོད་ འབད་མི་ཆོག།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("དཔེ་གཏམ་འདི་གི་ དོན་དག་ ག་ཅི་སྨོ?", "What does the proverb mean?", ["ལཱ་ ཆུང་ཀུ་ཚུ་ ཉིན་ལྟར་ འབད་བ་ཅིན་ གྲུབ་འབྲས་ ཆེན་པོ་ ཐོབ་ཨིན", "རྒྱ་མཚོ་ནང་ ཆུ་ མང་ཤོས་ ཡོདཔ་ཨིན", "ཆུ་ཐིགས་ཚུ་ མགྱོགས་པར་ སྐམ་འགྱོཝ་ཨིན", "ལཱ་ ཆེན་པོ་ རྐྱངམ་ཅིག་ འབད་དགོཔ་ཨིན"], 0, "Small efforts made every day lead to a big result.", "standard"),
    ("ཀུན་བཟང་གིས་ ཉིན་ལྟར་ ཚིག་གསར་ ག་དེམ་ཅིག་ སྦྱངས་ཡི་ག?", "How many new words did Kunzang learn each day?", ["ལྔ", "གཅིག", "བཅུ", "སྟོང"], 0, "He learnt five (ལྔ) new words a day.", "foundation"),
    ("ལོ་ གཅིག་ནང་ ཀུན་བཟང་གིས་ ཚིག་གསར་ ག་དེམ་ཅིག་ ཤེས་ཚར་ཡི་ག?", "How many new words did he know after one year?", ["སྟོང་ལས་ལྷག", "ལྔ", "བརྒྱ་ ཅིག", "སུམ་ཅུ"], 0, "More than a thousand (སྟོང་ལས་ལྷག).", "foundation"),
    ("དཔེ་གཏམ་འདི་ ག་གིས་ སླབ་ཨིན་ན?", "Who says this proverb, according to the passage?", ["ཕམ་ཚུ", "སློབ་དཔོན", "ཀུན་བཟང", "རྒྱལ་པོ"], 0, "“ང་བཅས་ར་གི་ ཕམ་ཚུ་གིས་ … སླབ་ཨིན།” (Our parents say it.)", "foundation"),
    ("ཚིག་ཚན་འདི་ནང་ལས་ ང་བཅས་ཀྱིས་ ག་ཅི་ ཤེས་དགོཔ་སྨོ?", "What lesson does the passage give?", ["ལཱ་ ཆུང་ཀུ་ཟེར་ ཁྱད་གསོད་ འབད་མི་ཆོག", "ཚིག་གསར་ སྦྱང་མི་དགོ", "རྒྱ་མཚོ་ལུ་ འགྱོ་དགོ", "ལཱ་ ཉིན་ལྟར་ འབད་མི་དགོ"], 0, "We must not look down on small tasks.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b18-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཤིང་ནགས", "ནགས་ཚལ", ["ཞིང་ཁ", "ཆུ་མིག", "ལམ་ཁ"], "forest"),
    ("ཁོང་ཁྲོ", "ཁྲོ་བ", ["དགའ་བ", "སྐྱོ་བ", "ཞི་བ"], "anger"),
    ("ཡོན་ཏན", "ཤེས་ཡོན", ["ནོར་རྫས", "དངུལ", "ལུས་སྟོབས"], "knowledge, learning"),
    ("ཞབས་ཏོག", "ཞབས་ཞུ", ["གནོད་པ", "ལོག་སྤྱོད", "ཁ་རྗེ"], "service"),
    ("ཉིན་མོ", "ཉིན་མ", ["མཚན་མོ", "ཕྱི་རུ", "ནངས་པ"], "daytime"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཚོང་པ་འདི་ ཕྱུག་པོ་ཨིན། ཁོ་གི་ ཁྱིམ་མཚེས་འདི་ ______ ཨིན།\n\n(Fill the blank with the opposite: “This trader is RICH. His neighbour is ___.”)",
    ["དབུལ་པོ", "ཕྱུག་པོ", "ལེགས་ཤོམ", "རྒས་པ"], 0, "The opposite of ཕྱུག་པོ (rich) is དབུལ་པོ (poor).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁྱི་འདི་ ཆེ་ཏོག་ཏོ་ཨིན། བྱི་ལི་འདི་ ______ ཨིན།\n\n(Fill the blank with the opposite: “The dog is BIG. The cat is ___.”)",
    ["ཆུང་ཀུ", "ཆེ་ཏོག་ཏོ", "རིང་ཏོག་ཏོ", "སྦོམ་ཏོག་ཏོ"], 0, "The opposite of ཆེ (big) is ཆུང (small).")
for w, o, wrong, en in [
    ("དཀར་པོ", "ནག་པོ", ["སེར་པོ", "དམརཔོ", "སྔོནམ"], "white / black"),
    ("གཙང་མ", "བཙོག་པ", ["ལེགས་ཤོམ", "ཆུང་ཀུ", "སྦོམ"], "clean / dirty"),
    ("ལྗིདཔ", "ཡངམ", ["སྦོམ", "ཆེཝ", "མཐོཝ"], "heavy / light"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ཨ་ཞང་གི་ ______ བཟང་ཏོག་ཏོ་ ཡོདཔ་ཨིན།", "Uncle's ___ (health) is good.", ["སྐུ་ཁམས", "གཟུགས་ཁམས", "ལུས", "ཁ"],
     "For an elder, the honorific word for health is སྐུ་ཁམས."),
    ("སློབ་དཔོན་གྱི་ ______ ན་ཡི།", "The teacher's ___ (ear) hurt.", ["སྙན", "རྣམ་ཅོ", "ཤངས", "ཞལ"],
     "For a teacher, the honorific of རྣམ་ཅོ (ear) is སྙན."),
    ("ད་རེས་ ཨ་ཞང་གི་ ______ ཨིན།", "Today is uncle's ___ (birthday).", ["འཁྲུངས་སྐར", "སྐྱེས་སྐར", "ལོ་གྲངས", "ཚེས་གྲངས"],
     "The honorific of སྐྱེས་སྐར (birthday) is འཁྲུངས་སྐར."),
    ("རྒྱལ་པོ་གི་ ______ ལུ་ ང་བཅས་ཀྱིས་ ཁ་ཏག་ ཕུལ་ཡི།", "We offered a khadar to His Majesty's ___ (son).", ["སྲས", "བུ", "ཨ་ལོ", "བུ་ཚ"],
     "His Majesty's son is called སྲས (honorific)."),
    ("ང་གི་ ______ བཟང་ཏོག་ཏོ་ ཡོདཔ་ཨིན།", "My ___ (health) is good.", ["གཟུགས་ཁམས", "སྐུ་ཁམས", "ཐུགས་ཁམས", "ཕྱག་ཁམས"],
     "Honorific words are never used for oneself, so the plain word གཟུགས་ཁམས is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nརྒྱལ་ཁབ་______་དར།\n\n(Choose the correct genitive particle: “the national flag”, literally “the flag of the country”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “རྒྱལ་ཁབ” ends in བ, so: རྒྱལ་ཁབ་ཀྱི་དར། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་______་ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “The student wrote a letter.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “སློབ་ཕྲུག” ends in ག, so: སློབ་ཕྲུག་གིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཉལ་ ______ སོ་ བཀྲུ་ཡི།\n\n(Choose the correct word: “BEFORE sleeping, (he) brushed his teeth.”)",
    ["ནི་ཧེ་མ", "ཞིནམ་ལས", "བཅིན", "རུང"], 0, "“Before doing something” is shown by ནི་ཧེ་མ: ཉལ་ནི་ཧེ་མ།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Trongsa is correct?)", ["ཀྲོང་གསར", "ཀྲོང་སར", "ཏྲོང་གསར", "ཀྲོང་གསལ"], 0,
    "Trongsa is spelt ཀྲོང་གསར.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Gasa is correct?)", ["མགར་ས", "དགར་ས", "མགར་སཱ", "ག་ས"], 0,
    "Gasa is spelt མགར་ས.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch18():
    from collections import Counter
    from fractions import Fraction as F
    g = {2010: .743, 2015: .756, 2022: .781}  # REAL (Centre for Bhutan & GNH Studies)
    assert max(g, key=g.get) == 2022 and round(g[2015] - g[2010], 3) == .013 and round(g[2022] - g[2015], 3) == .025
    assert round(g[2022] - g[2010], 3) == .038 and round((g[2022] - g[2015]) / g[2015] * 100, 1) == 3.3
    h = {2010: 40.9, 2022: 48.1}  # REAL
    assert round(h[2022] - h[2010], 1) == 7.2 and round(100 - h[2022], 1) == 51.9 and round(h[2022] * 10) == 481
    r = [12, 18, 30, 60, 150, 330]; assert sum(r) == 600 and sum(r) / 6 == 100 and 330 / 600 == .55 and (330 - 150) / 150 == 1.2
    assert [m for m in range(1, 6) if r[m] == 2 * r[m - 1]] == [3]
    v = [40, 60, 50, 90, 60]; assert sum(v) == 300 and sum(v) / 5 == 60 and 90 / 300 == .3 and sum(x < 60 for x in v) == 2 and F(90, 40) == F(9, 4)
    d = [3, 5, 5, 7, 8, 5, 9]; assert Counter(d).most_common(1)[0][0] == 5 and sum([14, 17, 20, 23, 26]) / 5 == 20
    assert 6 * 62 - 5 * 60 == 72 and round(160 / 3) == 53 and [2 + 5, 5 + 3, 3 + 4] == [7, 8, 7] and (7 + 8) + (8 + 7) == 30
    assert 40 - 12 + 1 == 29 and round(1.2 * .8, 2) == .96 and 240 * .15 == 36 and 60 / 15 == 4 and 200 / 800 == .25
    assert chr(ord("L") + 5) == "Q" and 54 * 3 == 162 and 111 * 2 + 1 == 223 and [a * a + b * b for a, b in [(3, 4), (5, 12), (8, 15), (6, 8)]] == [25, 169, 289, 100]
    assert sorted("REGNIF") == sorted("FINGER")
    assert F(3, 4) * F(2, 3) * 120 == 60 and 48 // 8 * 5 == 30 and .4 * 60 < .6 * 50 and (3 ** 2 + 4 ** 2) ** .5 == 5 and 100 % 7 == 2
    assert "".join(chr(ord(c) + 1) for c in "CAT") == "DBU" and 1 + 2 + 3 + 4 + 5 == 15
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 8


check_batch18()

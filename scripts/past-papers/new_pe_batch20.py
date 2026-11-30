# PE batch 20 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a JOB ADVERTISEMENT,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the inflation line graph (NSB CPI 2021-2024), the 2023 goods-trade bar chart (MoF Bhutan Trade Statistics) and the students-per-teacher item (NSB 2024) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-20"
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
           "For most of history, every town set its clocks by the Sun. Noon was simply the moment when the Sun stood highest "
           "in the sky, so a town a little to the east was a few minutes ahead of a town to its west. Nobody minded while "
           "travel was slow. The railways changed that: a train timetable could not show a different local time at every "
           "station along the line.\n\n"
           "The answer was time zones. Because the Earth turns through 360 degrees in 24 hours, it turns 15 degrees every "
           "hour, and the world could be divided into bands about 15 degrees wide, each keeping one standard time. In 1884 "
           "a conference in Washington chose the line through Greenwich, in London, as the starting point for measuring "
           "longitude.\n\n"
           "Countries do not always follow the bands exactly. Some large countries keep a single time across their whole "
           "territory, and some choose a time that differs from Greenwich by half an hour rather than a whole hour.\n\n")
PQ = [
    ("Before time zones, how did each town set its clocks?", ["By the Sun, with noon when the Sun was highest", "By the railway timetable", "By the time in Greenwich", "By the time in the capital city"], 0,
     "“Every town set its clocks by the Sun. Noon was simply the moment when the Sun stood highest in the sky.”"),
    ("Why did the railways create a problem?", ["A timetable could not show a different local time at every station", "Trains could not run at night", "Railways only ran east to west", "Clocks on trains stopped working"], 0,
     "“A train timetable could not show a different local time at every station along the line.”"),
    ("Through how many degrees does the Earth turn in one hour?", ["15", "24", "30", "360"], 0,
     "360 degrees ÷ 24 hours = 15 degrees every hour."),
    ("What was decided in 1884?", ["The line through Greenwich became the starting point for longitude", "Every country had to keep one time", "Railways were built in Washington", "Clocks were set by the Sun"], 0,
     "“A conference in Washington chose the line through Greenwich … as the starting point for measuring longitude.”"),
    ("The word “territory” in the last paragraph most nearly means", ["land", "army", "language", "history"], 0,
     "A country’s territory is the land it covers."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b20-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Bread and butter ______ my usual breakfast.", ["is", "are", "were", "have"], 0,
    "“Bread and butter” is thought of as one dish, so it takes a singular verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "He talks as if he ______ the owner of the shop.", ["were", "is", "be", "has been"], 0,
    "After “as if” for something untrue, the subjunctive “were” is used.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "Dorji apologised ______ being late for the meeting.", ["for", "of", "about", "to"], 0,
    "We apologise for something.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "This is the man ______ car was stolen last night.", ["whose", "who", "whom", "which"], 0,
    "“Whose” shows possession: the man’s car.")
add(ENG, "Grammar", "standard", FILL + "By the time we reached the hall, the film ______.", ["had started", "starts", "has started", "will start"], 0,
    "An action completed before another past action takes the past perfect.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “elicit” and “illicit”?",
    ["Elicit means to draw out a response; illicit means illegal.", "Illicit means to draw out; elicit means illegal.", "Both mean illegal.", "Both mean to draw out."], 0,
    "The teacher elicited answers; illicit timber was seized.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “eloquent” is correct?",
    ["The eloquent speaker moved the whole audience.", "The eloquent rain fell all night.", "He eloquented the door.", "The soup was too eloquent."], 0,
    "Eloquent means fluent and persuasive in speaking.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “omnipotent” mean?", ["All-powerful", "All-knowing", "Present everywhere", "Very old"], 0,
    "Omni- means all; potent means powerful.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The medicine had an immediate ______ on her fever.", ["effect", "affect", "affection", "effort"], 0,
    "“Effect” is the noun (a result); “affect” is usually the verb.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a large building where aeroplanes are kept and repaired”.", ["Hangar", "Garage", "Hanger", "Terminal"], 0,
    "A hangar houses aircraft; a hanger is for hanging clothes.")

for sent, right, wrong, exp in [
    ("It was an AUDACIOUS plan to cross the pass in winter.", "bold", ["foolish", "careful", "secret"], "Audacious means showing daring boldness."),
    ("They lived in a DILAPIDATED old house.", "run-down", ["spacious", "modern", "rented"], "Dilapidated means in a state of disrepair."),
    ("Blue poppies are INDIGENOUS to the Himalayas.", "native", ["rare", "imported", "harmful"], "Indigenous means originating naturally in a place."),
    ("Cordyceps collection can be LUCRATIVE.", "profitable", ["dangerous", "illegal", "difficult"], "Lucrative means producing a lot of money."),
    ("Copying the long list by hand was TEDIOUS.", "boring", ["quick", "useful", "easy"], "Tedious means long, slow and dull."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("prohibit", "permit", ["forbid", "ban", "prevent"], "To prohibit is to forbid; to permit is to allow."),
    ("modest", "boastful", ["humble", "shy", "simple"], "A modest person does not boast; a boastful one does."),
    ("ancestor", "descendant", ["forefather", "elder", "relative"], "An ancestor comes before in a family; a descendant comes after."),
    ("costly", "cheap", ["expensive", "dear", "valuable"], "Costly means expensive; cheap means low in price."),
    ("lazy", "industrious", ["idle", "slow", "careless"], "Lazy means unwilling to work; industrious means hard-working."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("costly", "lazy") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "standard", "Tshering is 18th from the top and 23rd from the bottom of his class. How many students are in the class?", ["40", "41", "39", "42"], 0,
    "18 + 23 − 1 = 40 (Tshering is counted twice).", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Sonam scored more than Kinga but less than Deki. Deki scored less than Tenzin. Who scored the highest?", ["Tenzin", "Deki", "Sonam", "Kinga"], 0,
    "Tenzin > Deki > Sonam > Kinga.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A salary of Nu. 32,000 is increased by 5%. What is the new salary?", ["Nu. 33,600", "Nu. 33,200", "Nu. 37,000", "Nu. 34,600"], 0,
    "5% of 32,000 = 1,600; 32,000 + 1,600 = Nu. 33,600.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "In an examination, 60% of the students passed and 120 students failed. How many students sat the examination?", ["300", "200", "180", "320"], 0,
    "40% failed = 120, so 100% = 120 ÷ 0.4 = 300.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A bus uses 12 litres of diesel to travel 150 km. How much diesel will it use for 400 km?", ["32 litres", "30 litres", "36 litres", "28 litres"], 0,
    "12 ÷ 150 = 0.08 litre per km; 0.08 × 400 = 32 litres.")
add(A, "Rates and cost", "foundation", "A jacket marked Nu. 3,600 is sold at a 15% discount. What is the selling price?", ["Nu. 3,060", "Nu. 3,150", "Nu. 540", "Nu. 3,240"], 0,
    "15% of 3,600 = 540; 3,600 − 540 = Nu. 3,060.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nD  F  I  M  R  ?", ["X", "W", "Y", "V"], 0,
    "The gaps grow by one: +2, +3, +4, +5, +6. R (18) + 6 = X (24).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nMN  OP  QR  ?", ["ST", "RS", "TU", "SU"], 0,
    "Each pair continues the alphabet: MN, OP, QR, ST.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n1, 3, 7, 13, 21, ?", ["31", "29", "30", "33"], 0,
    "The differences are 2, 4, 6, 8, so the next is 10: 21 + 10 = 31.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n81, 27, 9, 3, ?", ["1", "0", "2", "1/9"], 0,
    "Each term is divided by 3: 3 ÷ 3 = 1.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 4 = 5\n6, 10 = 26\n4, 7 = 9\nthen 7, 9 = ?", ["40", "16", "63", "58"], 0,
    "Rule: square the first number and subtract the second. 3² − 4 = 5, 6² − 10 = 26, 4² − 7 = 9, so 7² − 9 = 40.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nEye is to see as ear is to:", ["Hear", "Sound", "Music", "Head"], 0,
    "The eye is used to see; the ear is used to hear.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nDay is to night as summer is to:", ["Winter", "Spring", "Sun", "Rain"], 0,
    "Day and night are opposites; summer and winter are opposite seasons.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters ORTRAP, you get the name of a:", ["Bird", "Fruit", "Fish", "River"], 0,
    "ORTRAP unscrambles to PARROT.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which of these animals is the odd one out?", ["Whale", "Shark", "Salmon", "Trout"], 0,
    "The whale is a mammal; the shark, salmon and trout are fish.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: No fruit is a vegetable. All apples are fruits.\n\nConclusions:\nI. No apple is a vegetable.\nII. Some vegetables are apples.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "Every apple is a fruit and no fruit is a vegetable, so no apple is a vegetable; II contradicts I.")
add(A, "Logical puzzles", "advanced", "Pema’s mother is the only daughter of Tashi’s father. How is Tashi related to Pema?", ["Uncle", "Father", "Grandfather", "Brother"], 0,
    "The only daughter of Tashi’s father is Tashi’s sister, who is Pema’s mother. So Tashi is Pema’s maternal uncle.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many edges does a triangular prism have?", ["9", "6", "5", "12"], 0,
    "3 edges on each triangular end (6) and 3 edges joining them: 9.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 1/4 + 1/3 + 5/12?", ["1", "7/12", "11/12", "7/19"], 0,
    "3/12 + 4/12 + 5/12 = 12/12 = 1.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "A map has a scale of 1 : 50,000. Two villages are 6 cm apart on the map. How far apart are they on the ground?", ["3 km", "30 km", "300 m", "0.3 km"], 0,
    "6 × 50,000 = 300,000 cm = 3,000 m = 3 km.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 0.2 × 0.3\nColumn B: 0.2 + 0.3", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "0.2 × 0.3 = 0.06 and 0.2 + 0.3 = 0.5.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "From his house, Dorji walks 5 km south and then 12 km west. How far is he from his house in a straight line?", ["13 km", "17 km", "7 km", "15 km"], 0,
    "√(5² + 12²) = √169 = 13 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "If 10 March is a Monday, what day of the week is 10 April of the same year?", ["Thursday", "Wednesday", "Monday", "Friday"], 0,
    "March has 31 days: 31 = 4 weeks + 3 days, so three days after Monday is Thursday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Bhutan Standard Time is how far ahead of Indian Standard Time?", ["30 minutes", "1 hour", "15 minutes", "They are the same"], 0,
    "Bhutan keeps UTC + 6:00 and India keeps UTC + 5:30, so Bhutan is 30 minutes ahead.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nWhich way will the arrow in Figure 5 point?",
    ["Up", "Right", "Down", "Left"], 0,
    "The arrow turns 90° clockwise each time: up, right, down, left, so Figure 5 points up again.", image="/papers/soma/b20-arrows.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the line graph (real figures; source: National Statistics Bureau) and answer the question.\n\n"
IMG = "/papers/soma/b20-inflation.png"
SRC = " Source: National Statistics Bureau, Consumer Price Index."
add(DI, "Line charts", "foundation", G + "In which year was inflation the highest?", ["2021", "2022", "2023", "2024"], 0, "7.35% in 2021 is the highest." + SRC, image=IMG)
add(DI, "Line charts", "foundation", G + "By how many percentage points did inflation fall from 2022 to 2023?", ["1.41", "1.71", "1.31", "2.82"], 0, "5.64 − 4.23 = 1.41 percentage points." + SRC, image=IMG)
add(DI, "Line charts", "foundation", G + "By how many percentage points did inflation fall from 2021 to 2024?", ["4.53", "4.43", "3.12", "5.53"], 0, "7.35 − 2.82 = 4.53 percentage points." + SRC, image=IMG)
add(DI, "Line charts", "standard", G + "What was the average inflation rate for 2022, 2023 and 2024?", ["4.23%", "4.50%", "5.01%", "3.53%"], 0, "(5.64 + 4.23 + 2.82) ÷ 3 = 12.69 ÷ 3 = 4.23%." + SRC, image=IMG)
T = "Study the bar chart (real figures; source: Ministry of Finance, Bhutan Trade Statistics 2023) and answer the question.\n\n"
IMG = "/papers/soma/b20-trade.png"
SRC = " Source: Ministry of Finance, Bhutan Trade Statistics 2023 (reported by BBS)."
add(DI, "Bar charts", "foundation", T + "What was Bhutan’s trade deficit in goods in 2023 (imports minus exports)?", ["Nu. 55.5 billion", "Nu. 161.3 billion", "Nu. 45.5 billion", "Nu. 52.9 billion"], 0, "108.4 − 52.9 = Nu. 55.5 billion." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", T + "Imports were roughly how many times exports?", ["About 2 times", "About 3 times", "About 1.5 times", "About 4 times"], 0, "108.4 ÷ 52.9 ≈ 2.05." + SRC, image=IMG)
add(DI, "Bar charts", "standard", T + "Exports were about what percentage of imports?", ["49%", "51%", "205%", "33%"], 0, "52.9 ÷ 108.4 × 100 ≈ 48.8%." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", T + "Exports in 2023 were 6.9% lower than in 2022. About how much were exports in 2022?", ["Nu. 56.8 billion", "Nu. 49.2 billion", "Nu. 59.8 billion", "Nu. 52.9 billion"], 0, "2023 = 93.1% of 2022, so 2022 = 52.9 ÷ 0.931 ≈ Nu. 56.8 billion." + SRC, image=IMG)
add(DI, "Tables", "standard", "Use the real figures (source: National Statistics Bureau, 2024): Bhutan had 155,159 students and 10,158 teachers. About how many students were there per teacher?",
    ["15", "10", "20", "65"], 0, "155,159 ÷ 10,158 ≈ 15.3, about 15 students per teacher. Source: National Statistics Bureau, Socio-Economic Indicators, second quarter 2024.")
S = ("Study the table (illustrative figures) and answer the question.\n\n"
     "| Student | Science | English |\n|---|---|---|\n| Pema | 80 | 70 |\n| Karma | 65 | 85 |\n| Dechen | 90 | 75 |\n| Sonam | 70 | 60 |\n| Yeshi | 55 | 90 |\n\n")
add(DI, "Tables", "foundation", S + "Who has the highest total in the two subjects?", ["Dechen", "Pema", "Karma", "Yeshi"], 0, "Totals: Pema 150, Karma 150, Dechen 165, Sonam 130, Yeshi 145.")
add(DI, "Tables", "foundation", S + "What is the average Science mark of the five students?", ["72", "75", "70", "76"], 0, "(80 + 65 + 90 + 70 + 55) ÷ 5 = 360 ÷ 5 = 72.")
add(DI, "Tables", "foundation", S + "How many students scored higher in English than in Science?", ["2", "1", "3", "4"], 0, "Karma (85 > 65) and Yeshi (90 > 55).")
add(DI, "Tables", "foundation", S + "What is the difference between the highest and the lowest English marks?", ["30", "25", "20", "35"], 0, "90 − 60 = 30.")
add(DI, "Tables", "standard", S + "Which student has the largest gap between the two marks?", ["Yeshi", "Karma", "Dechen", "Sonam"], 0, "Gaps: Pema 10, Karma 20, Dechen 15, Sonam 10, Yeshi 35.")
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b20-students.png"
add(DI, "Line charts", "foundation", L + "Between which two years did the number of students rise the most?", ["2021 and 2022", "2019 and 2020", "2022 and 2023", "2020 and 2021"], 0, "Changes: +50, −30, +80, +50. The largest rise is 80, from 2021 to 2022.", image=IMG)
add(DI, "Line charts", "foundation", L + "In which year did the number of students fall?", ["2021", "2020", "2022", "2023"], 0, "It fell from 450 in 2020 to 420 in 2021.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did the number of students grow from 2019 to 2023?", ["37.5%", "27.5%", "150%", "15%"], 0, "(550 − 400) ÷ 400 × 100 = 37.5%.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average number of students over the five years?", ["464", "450", "475", "460"], 0, "(400 + 450 + 420 + 500 + 550) ÷ 5 = 2,320 ÷ 5 = 464.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 12, 18, 7, 25, 30 and 15?", ["16.5", "18", "15", "21.5"], 0,
    "In order: 7, 12, 15, 18, 25, 30. The median is (15 + 18) ÷ 2 = 16.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "The mean of 10 numbers is 8. If every number is multiplied by 3, what is the new mean?", ["24", "11", "8", "30"], 0,
    "Multiplying every value by 3 multiplies the mean by 3: 8 × 3 = 24.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average age of 30 students is 15 years. When the teacher’s age is included, the average becomes 16 years. How old is the teacher?", ["46", "31", "45", "16"], 0,
    "31 × 16 − 30 × 15 = 496 − 450 = 46 years.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "A runner covers 12 km at 6 km/h and returns the same 12 km at 4 km/h. What is the average speed for the whole run?", ["4.8 km/h", "5 km/h", "5.2 km/h", "4.5 km/h"], 0,
    "Time = 2 h + 3 h = 5 h for 24 km; 24 ÷ 5 = 4.8 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a baby’s weight changed month by month during its first year?", ["Line graph", "Pie chart", "Venn diagram", "Scatter graph"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of cars, buses, trucks and motorbikes passing a junction in one hour?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Counts of separate categories are best compared in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figure and answer the question.\n\nGoing clockwise from the top, the numbers follow a pattern. What is the missing number?", ["64", "48", "36", "62"], 0,
    "Each number is double the one before: 2, 4, 8, 16, 32, 64.", image="/papers/soma/b20-wheel.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a JOB ADVERTISEMENT), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ལས་གཡོག་ ཁྱབ་བསྒྲགས།\n"
       "ཚོང་ཁང་ཅིག་ནང་ སྣུམ་འཁོར་ བཏང་མི་ ཁ་གྲངས་ ༢ དགོས་ཡོདཔ་ལས་ ཤེས་ཚད་ཡོད་མི་ མི་སེར་ཚུ་གིས་ ཞུ་ཡིག་ ཕུལ་ཚུགས། "
       "ཞུ་ཡིག་ཕུལ་མི་འདི་ སློབ་རིམ་ ༡༢ པ་ ཐོན་ཡོད་དགོཔ་དང་ སྣུམ་འཁོར་ བཏང་ནིའི་ ཆོག་ཐམ་ ཡོད་དགོ། ལོ་ ༢༠ ལས་ ༣༥ "
       "གི་བར་ན་ ཨིན་དགོ། ཞུ་ཡིག་འདི་ ཟླ་ ༡༢ པའི་ ཚེས་ ༡༠ གི་ ཧེ་མ་ ཚོང་ཁང་གི་ ལས་ཁུངས་ལུ་ ཕུལ་དགོ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཚོང་ཁང་ལུ་ སྣུམ་འཁོར་ བཏང་མི་ ག་དེམ་ཅིག་ དགོཔ་སྨོ?", "How many drivers does the shop need?", ["༢", "༡༢", "༢༠", "༣༥"], 0, "Two drivers (ཁ་གྲངས་ ༢).", "foundation"),
    ("ཞུ་ཡིག་ཕུལ་མི་ ག་དེམ་ཅིག་ཚུན་ སློབ་སྦྱོང་ འབད་དེ་ ཡོད་དགོཔ་སྨོ?", "What level of schooling must applicants have passed?", ["སློབ་རིམ་ ༡༢ པ", "སློབ་རིམ་ ༡༠ པ", "སློབ་རིམ་ ༢ པ", "ཤེས་ཡོན་ཚད་ཐོ"], 0, "Class 12 (སློབ་རིམ་ ༡༢ པ).", "foundation"),
    ("ཞུ་ཡིག་ཕུལ་མི་ལུ་ ཆོག་ཐམ་ ག་ཅི་ ཡོད་དགོཔ་སྨོ?", "What permit must applicants hold?", ["སྣུམ་འཁོར་ བཏང་ནིའི་ ཆོག་ཐམ", "ཚོང་འབྲེལ་ ཆོག་ཐམ", "ལམ་ཡིག", "སྨན་པའི་ ཆོག་ཐམ"], 0, "A driving licence.", "standard"),
    ("ཞུ་ཡིག་ཕུལ་མི་ ལོ་ ག་དེམ་ཅིག་ ཨིན་དགོཔ་སྨོ?", "What age must applicants be?", ["ལོ་ ༢༠ ལས་ ༣༥ གི་བར་ན", "ལོ་ ༡༢ ལས་ ༢༠ གི་བར་ན", "ལོ་ ༣༥ ལས་ལྷག", "ལོ་ ༢༠ ལས་ཉུང"], 0, "Between 20 and 35 years old.", "foundation"),
    ("ཞུ་ཡིག་འདི་ ནམ་ཚུན་ ཕུལ་དགོཔ་སྨོ?", "By when must the application be submitted?", ["ཟླ་ ༡༢ པའི་ ཚེས་ ༡༠ གི་ ཧེ་མ", "ཟླ་ ༡༠ པའི་ ཚེས་ ༡༢ གི་ ཧེ་མ", "ཟླ་ ༡༢ པའི་ ཚེས་ ༢༠ གི་ ཤུལ་ལས", "ཟླ་ ༢ པའི་ ཚེས་ ༡༠"], 0, "Before the 10th day of the 12th month.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b20-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("སྣུམ་འཁོར", "རླངས་འཁོར", ["གནམ་གྲུ", "ཟམ་པ", "ལམ་ཁ"], "motor vehicle, car"),
    ("ཉེན་སྐྱོབ", "སྲུང་སྐྱོབ", ["གནོད་འཚེ", "ཉེན་ཁ", "བརྙས་བཅོས"], "protection"),
    ("ཡར་འཕེལ", "ཡར་རྒྱས", ["མར་ཉམས", "གྱོང་རྒུད", "རྒུད་པ"], "progress, development"),
    ("རྒྱུ་ནོར", "ནོར་རྫས", ["ནད་གཞི", "སྡུག་བསྔལ", "ལཱ་གཡོག"], "wealth, possessions"),
    ("མཐུན་ལམ", "མཐུན་འབྲེལ", ["འཐབ་རྩོད", "ཁ་འཐབ", "དབྱེ་བ"], "friendly relations"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nདྲི་བ་ དང་པ་ འཇམ་ཏོག་ཏོ་ཨིན། དྲི་བ་ གཉིས་པ་ ______ ཨིན།\n\n(Fill the blank with the opposite: “The first question is EASY. The second question is ___.”)",
    ["དཀའ་ཏོག་ཏོ", "འཇམ་ཏོག་ཏོ", "རིང་ཏོག་ཏོ", "ལེགས་ཤོམ"], 0, "The opposite of འཇམ (easy) is དཀའ (difficult).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀརྨ་ གྱལ་གྱི་ མདུན་ལུ་ ལང་ཡི། པདྨ་ གྱལ་གྱི་ ______ ལུ་ ལང་ཡི།\n\n(Fill the blank with the opposite: “Karma stood at the FRONT of the line. Pema stood at the ___ of the line.”)",
    ["རྒྱབ", "མདུན", "བར", "སྟེང"], 0, "The opposite of མདུན (front) is རྒྱབ (back).")
for w, o, wrong, en in [
    ("ཡིད་ཆེས", "དོགས་པ", ["བློ་གཏད", "དད་པ", "ངེས་པ"], "trust / doubt"),
    ("བསོད་ནམས", "སྡིག་པ", ["དགེ་བ", "ལེགས་སྤྱོད", "ཕན་ཐོགས"], "merit / sin"),
    ("བཟོད་པ", "ཁོང་ཁྲོ", ["ཞི་བ", "བྱམས་པ", "སྙིང་རྗེ"], "patience / anger"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("སློབ་དཔོན་གྱིས་ ང་ལུ་ དཔེ་དེབ་ཅིག་ ______ ཡི།", "The teacher ___ (gave) me a book.", ["གནང", "ཕུལ", "བྱིན", "སྤྲོད"],
     "When an elder or superior gives, the honorific verb is གནང."),
    ("ང་གིས་ སློབ་དཔོན་ལུ་ མེ་ཏོག་ ______ ཡི།", "I ___ (gave) flowers to the teacher.", ["ཕུལ", "གནང", "བྱིན", "ལེན"],
     "Giving to an elder or superior uses the humble verb ཕུལ."),
    ("བླམ་གྱི་ ______ སེར་པོ་ ཨིན།", "The lama's ___ (hat) is yellow.", ["དབུ་ཞྭ", "ཞྭ་མོ", "གོ་ལ", "ལྷམ"],
     "For a lama, the honorific word for a hat is དབུ་ཞྭ."),
    ("ཨ་ཞང་གི་ ______ ག་དེམ་ཅིག་ ཨིན་ན?", "How old is uncle? (Uncle's ___ (age) is how much?)", ["དགུང་ལོ", "ལོ", "ལོ་གྲངས", "ཚེ"],
     "For an elder, the honorific of ལོ (age) is དགུང་ལོ."),
    ("ང་གི་ ______ ལོ་ ཉི་ཤུ་ ཨིན།", "My ___ (age) is twenty years.", ["ལོ", "དགུང་ལོ", "སྐུ་ཚེ", "དགུང་གྲངས"],
     "Honorific words are never used for oneself, so the plain word ལོ is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཕམ་______་བཀའ་དྲིན།\n\n(Choose the correct genitive particle: “the kindness of parents”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “ཕམ” ends in མ, so: ཕམ་གྱི་བཀའ་དྲིན། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁྱོད་______་ལཱ་ ལེགས་ཤོམ་ འབད་ཡི།\n\n(Choose the correct ergative particle: “You did the work well.”)",
    ["ཀྱིས", "གིས", "གྱིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after ད, བ and ས. “ཁྱོད” ends in ད, so: ཁྱོད་ཀྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆརཔ་ ཕབ་ ______ ཁོ་ སློབ་གྲྭ་ལུ་ འགྱོ་ཡི།\n\n(Choose the correct word: “EVEN THOUGH it rained, he went to school.”)",
    ["རུང", "བཅིན", "ཞིནམ་ལས", "ནི་ཧེ་མ"], 0, "“Even though” is shown by རུང: ཆརཔ་ཕབ་རུང་།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Mongar is correct?)", ["མོང་སྒར", "མོང་གར", "མོན་སྒར", "མོང་འགར"], 0,
    "Mongar is spelt མོང་སྒར.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Zhemgang is correct?)", ["གཞལམ་སྒང", "ཞལམ་སྒང", "གཞལ་སྒང", "གཞམ་སྒང"], 0,
    "Zhemgang is spelt གཞལམ་སྒང.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch20():
    from collections import Counter
    from fractions import Fraction as F
    inf = {2021: 7.35, 2022: 5.64, 2023: 4.23, 2024: 2.82}  # REAL (NSB CPI)
    assert max(inf, key=inf.get) == 2021 and round(inf[2022] - inf[2023], 2) == 1.41 and round(inf[2021] - inf[2024], 2) == 4.53
    assert round((inf[2022] + inf[2023] + inf[2024]) / 3, 2) == 4.23
    ex, im = 52.9, 108.4  # REAL (MoF Bhutan Trade Statistics 2023)
    assert round(im - ex, 1) == 55.5 and round(im / ex) == 2 and round(ex / im * 100) == 49 and round(ex / .931, 1) == 56.8
    assert round(155159 / 10158) == 15
    sc, en = [80, 65, 90, 70, 55], [70, 85, 75, 60, 90]
    tot = [a + b for a, b in zip(sc, en)]; gap = [abs(a - b) for a, b in zip(sc, en)]
    assert tot.index(max(tot)) == 2 and tot.count(max(tot)) == 1 and sum(sc) / 5 == 72 and sum(b > a for a, b in zip(sc, en)) == 2
    assert max(en) - min(en) == 30 and gap.index(max(gap)) == 4 and gap.count(max(gap)) == 1
    st = [400, 450, 420, 500, 550]; ch = [b - a for a, b in zip(st, st[1:])]
    assert ch.index(max(ch)) == 2 and ch.count(max(ch)) == 1 and sum(c < 0 for c in ch) == 1 and (550 - 400) / 400 == .375 and sum(st) / 5 == 464
    s = sorted([12, 18, 7, 25, 30, 15]); assert (s[2] + s[3]) / 2 == 16.5 and 31 * 16 - 30 * 15 == 46 and 24 / 5 == 4.8 and 32 * 2 == 64
    assert 18 + 23 - 1 == 40 and 32000 * 1.05 == 33600 and round(120 / .4) == 300 and round(12 / 150 * 400) == 32 and 3600 * .85 == 3060
    assert chr(ord("R") + 6) == "X" and 21 + 10 == 31 and [a * a - b for a, b in [(3, 4), (6, 10), (4, 7), (7, 9)]] == [5, 26, 9, 40]
    assert sorted("ORTRAP") == sorted("PARROT") and F(1, 4) + F(1, 3) + F(5, 12) == 1 and 6 * 50000 == 300000 and .2 * .3 < .2 + .3
    assert (5 ** 2 + 12 ** 2) ** .5 == 13 and 31 % 7 == 3
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 9


check_batch20()

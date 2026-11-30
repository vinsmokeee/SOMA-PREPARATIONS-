# PE batch 23 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a TELEPHONE CONVERSATION,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the doctors 2020/2024 chart and the health-workers-per-10,000 chart (MoH Annual Health Bulletin 2025, reported by Bhutan Today) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-23"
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
           "The ground beneath our feet seems still, but the Earth’s outer shell is broken into huge pieces called tectonic "
           "plates. They float on hotter, softer rock below and move a few centimetres each year, about as fast as "
           "fingernails grow.\n\n"
           "The Himalayas, including the mountains of Bhutan, were formed where the Indian plate pushes north into the "
           "Eurasian plate. Neither plate can sink easily, so the rock between them has been crumpled and lifted for "
           "millions of years, and the mountains are still rising today.\n\n"
           "Where plates press against each other, the rocks can lock together while pressure slowly builds up. When the "
           "rocks finally slip, the stored energy is released in seconds as an earthquake. Scientists cannot yet predict "
           "the exact day of an earthquake, so the best protection is preparation: buildings designed to bend without "
           "breaking, and people who know what to do when the shaking starts.\n\n")
PQ = [
    ("How fast do tectonic plates move, according to the passage?", ["A few centimetres each year", "A few metres each day", "Several kilometres each year", "They do not move at all"], 0,
     "“They … move a few centimetres each year, about as fast as fingernails grow.”"),
    ("How were the Himalayas formed?", ["The Indian plate pushes north into the Eurasian plate, crumpling and lifting the rock", "Volcanoes erupted over millions of years", "Glaciers piled up rocks", "The Eurasian plate sank under the Indian plate"], 0,
     "“The Himalayas … were formed where the Indian plate pushes north into the Eurasian plate.”"),
    ("What causes an earthquake, according to the passage?", ["Locked rocks suddenly slip and release stored energy", "Heavy rain softens the ground", "The plates stop moving", "The mountains stop rising"], 0,
     "“When the rocks finally slip, the stored energy is released in seconds as an earthquake.”"),
    ("The word “crumpled” in the second paragraph most nearly means", ["pressed into folds", "melted", "washed away", "polished"], 0,
     "Crumpled rock has been squeezed into folds."),
    ("According to the passage, what is the best protection against earthquakes?", ["Preparation, such as buildings that bend without breaking", "Predicting the exact day", "Living only in the mountains", "Stopping the plates from moving"], 0,
     "“The best protection is preparation: buildings designed to bend without breaking, and people who know what to do.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b23-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The jury ______ given its verdict.", ["has", "have", "are", "were"], 0,
    "Acting as one body (“its verdict”), the jury takes a singular verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "My father prefers walking ______ driving.", ["to", "than", "over than", "from"], 0,
    "We prefer one thing to another.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "Unless it ______ tomorrow, we will go to Dochula.", ["rains", "will rain", "rained", "is raining tomorrow"], 0,
    "After “unless” (like “if”), the present simple is used for a future condition.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The parcel was delivered ______ Monday morning.", ["on", "in", "at", "by the"], 0,
    "“On” is used with days, including “Monday morning”.")
add(ENG, "Grammar", "foundation", FILL + "If you heat ice, it ______.", ["melts", "melted", "will melted", "melting"], 0,
    "A general truth uses the present simple in both parts.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “flaunt” and “flout”?",
    ["To flaunt is to show off; to flout is to openly disobey a rule.", "To flout is to show off; to flaunt is to disobey.", "Both mean to show off.", "Both mean to disobey."], 0,
    "He flaunted his new car; drivers who flout the speed limit are fined.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “tenacious” is correct?",
    ["The tenacious climber kept going despite the storm.", "The tenacious soup was too salty.", "He tenaciously the rope.", "The road was tenacious and blue."], 0,
    "Tenacious means holding on firmly; not giving up.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "advanced", "What does “numismatist” mean?", ["A person who collects or studies coins", "A person who studies numbers", "A person who collects stamps", "A person who repairs clocks"], 0,
    "Numismatics is the study of coins and banknotes.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The new rule aims to ______ the use of plastic bags.", ["curb", "curve", "carve", "cure"], 0,
    "To curb something is to control or limit it.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a person who leaves their own country to live in another”.", ["Emigrant", "Immigrant", "Tourist", "Refugee"], 0,
    "An emigrant leaves a country; the same person is an immigrant in the new country.")

for sent, right, wrong, exp in [
    ("The nurse showed great COMPASSION to the patients.", "kindness", ["anger", "skill", "speed"], "Compassion means sympathy and concern for others."),
    ("The food was ADEQUATE for the whole camp.", "enough", ["tasty", "costly", "late"], "Adequate means sufficient."),
    ("FATIGUE forced the runners to stop.", "tiredness", ["hunger", "rain", "fear"], "Fatigue means extreme tiredness."),
    ("Travellers on the pass were in great PERIL.", "danger", ["comfort", "hurry", "doubt"], "Peril means serious danger."),
    ("The volunteers worked with ZEAL.", "enthusiasm", ["anger", "sadness", "care"], "Zeal means great energy and enthusiasm."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("benefit", "harm", ["profit", "gain", "help"], "A benefit helps; harm hurts."),
    ("often", "rarely", ["usually", "frequently", "always"], "Often means many times; rarely means seldom."),
    ("stale", "fresh", ["old", "dry", "hard"], "Stale bread is old; fresh bread is newly made."),
    ("lend", "borrow", ["give", "loan", "advance"], "To lend is to give for a time; to borrow is to take for a time."),
    ("rapid", "slow", ["quick", "fast", "swift"], "Rapid means fast."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("stale", "rapid") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "standard", "In a class of 30, Dechen is 12th from the top. Choden is 5 places below Dechen. What is Choden’s position from the bottom?", ["14th", "13th", "15th", "17th"], 0,
    "Choden is 17th from the top; 30 − 17 + 1 = 14th from the bottom.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "P is taller than Q. Q is taller than R. S is taller than P. T is shorter than R. Who is the shortest?", ["T", "R", "Q", "S"], 0,
    "S > P > Q > R > T.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 12.5% of 640?", ["80", "64", "72", "125"], 0,
    "12.5% = 1/8; 640 ÷ 8 = 80.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "After its price is cut by 20%, a bag is sold for Nu. 800. What was the original price?", ["Nu. 1,000", "Nu. 960", "Nu. 1,200", "Nu. 640"], 0,
    "80% of the price = 800, so the price = 800 ÷ 0.8 = Nu. 1,000.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "standard", "A car travels at 54 km/h. What is its speed in metres per second?", ["15 m/s", "54 m/s", "18 m/s", "9 m/s"], 0,
    "54 × 1,000 ÷ 3,600 = 15 m/s.")
add(A, "Rates and cost", "foundation", "A shopkeeper buys a radio for Nu. 1,500 and sells it at a 10% profit. What is the selling price?", ["Nu. 1,650", "Nu. 1,600", "Nu. 1,510", "Nu. 1,350"], 0,
    "10% of 1,500 = 150; 1,500 + 150 = Nu. 1,650.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nB  E  I  N  ?", ["T", "S", "U", "R"], 0,
    "The gaps grow by one: +3, +4, +5, +6. N (14) + 6 = T (20).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nBCA  EFD  HIG  ?", ["KLJ", "JKL", "KJL", "LKJ"], 0,
    "Each group is three letters in the order 2nd, 3rd, 1st: (A B C) → BCA, (D E F) → EFD, (G H I) → HIG, (J K L) → KLJ.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n29, 31, 37, 41, 43, ?", ["47", "45", "49", "51"], 0,
    "These are consecutive prime numbers; the next prime after 43 is 47.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n2, 7, 22, 67, ?", ["202", "201", "134", "200"], 0,
    "Each term is multiplied by 3 and 1 is added: 67 × 3 + 1 = 202.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "standard", "If:\n5, 2 = 12\n3, 6 = 12\n7, 1 = 15\nthen 6, 5 = ?", ["17", "16", "11", "30"], 0,
    "Rule: double the first number and add the second. 2 × 5 + 2 = 12, 2 × 3 + 6 = 12, 2 × 7 + 1 = 15, so 2 × 6 + 5 = 17.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nWater is to thirst as food is to:", ["Hunger", "Plate", "Cook", "Taste"], 0,
    "Water satisfies thirst; food satisfies hunger.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nCompass is to direction as clock is to:", ["Time", "Wall", "Hour hand", "Alarm"], 0,
    "A compass shows direction; a clock shows time.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters TRNIA, you get the name of a:", ["Means of transport", "Fruit", "Bird", "Musical instrument"], 0,
    "TRNIA unscrambles to TRAIN.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which number is the odd one out: 16, 36, 49, 63, 81?", ["63", "16", "49", "81"], 0,
    "16, 36, 49 and 81 are perfect squares; 63 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All doctors are graduates. All graduates can read.\n\nConclusions:\nI. All doctors can read.\nII. All people who can read are doctors.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "Doctors are graduates and graduates can read, so I follows; many readers are not doctors, so II does not.")
add(A, "Logical puzzles", "advanced", "A mother is three times as old as her daughter. In 12 years she will be twice as old as her daughter. How old is the daughter now?", ["12", "24", "36", "6"], 0,
    "3d + 12 = 2(d + 12), so 3d + 12 = 2d + 24 and d = 12 (mother 36).", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many edges does a hexagonal prism have?", ["18", "12", "8", "24"], 0,
    "6 edges on each hexagonal end (12) and 6 edges joining them: 18.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 3/4 ÷ 3/8?", ["2", "1/2", "9/32", "3/2"], 0,
    "3/4 × 8/3 = 24/12 = 2.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "A recipe uses flour and sugar in the ratio 3 : 2. How much sugar is needed with 18 cups of flour?", ["12 cups", "6 cups", "27 cups", "10 cups"], 0,
    "18 ÷ 3 = 6 per part; 2 × 6 = 12 cups.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 2³ × 2²\nColumn B: 2⁶", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "2³ × 2² = 2⁵ = 32 and 2⁶ = 64.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Yeshi faces south-east and turns 90° clockwise. Which direction is she facing now?", ["South-west", "North-east", "North-west", "West"], 0,
    "90° clockwise from south-east is south-west.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "What day of the week will it be 50 days after a Wednesday?", ["Thursday", "Wednesday", "Friday", "Tuesday"], 0,
    "50 = 7 weeks + 1 day, so one day after Wednesday: Thursday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which is the largest organ of the human body?", ["Skin", "Liver", "Brain", "Lungs"], 0,
    "The skin is the largest organ by area and weight.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nEach figure is a row of squares made from sticks. How many sticks will Figure 5 need?",
    ["16", "20", "15", "17"], 0,
    "Each new square adds 3 sticks: 4, 7, 10, 13, so Figure 5 needs 16.", image="/papers/soma/b23-sticks.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
H = "Study the bar chart (real figures; source: Ministry of Health, Annual Health Bulletin 2025) and answer the question.\n\n"
IMG = "/papers/soma/b23-doctors.png"
SRC = " Source: Ministry of Health, Annual Health Bulletin 2025 (reported by Bhutan Today)."
add(DI, "Bar charts", "foundation", H + "By how many did the number of doctors increase from 2020 to 2024?", ["75", "85", "65", "411"], 0, "411 − 336 = 75." + SRC, image=IMG)
add(DI, "Bar charts", "standard", H + "By about what percentage did the number of doctors grow from 2020 to 2024?", ["22%", "18%", "75%", "12%"], 0, "75 ÷ 336 × 100 ≈ 22.3%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", H + "On average, by about how many did the number of doctors increase each year from 2020 to 2024?", ["19", "15", "25", "75"], 0, "75 ÷ 4 years ≈ 19 a year." + SRC, image=IMG)
add(DI, "Bar charts", "standard", H + "If the number of doctors rose by the same amount again over the next four years, how many would there be in 2028?", ["486", "475", "822", "447"], 0, "411 + 75 = 486." + SRC, image=IMG)
W = "Study the bar chart (real figures; source: Ministry of Health, Annual Health Bulletin 2025) and answer the question.\n\n"
IMG = "/papers/soma/b23-per10k.png"
add(DI, "Bar charts", "foundation", W + "For every 10,000 people, about how many times as many nurses as doctors are there?", ["About 3.8 times", "About 2 times", "About 5.3 times", "About 14.7 times"], 0, "20 ÷ 5.3 ≈ 3.8." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", W + "At this rate, about how many nurses would serve a dzongkhag of 50,000 people?", ["100", "20", "27", "200"], 0, "20 per 10,000 × 5 = 100." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", W + "There were 411 doctors in 2024. About what population does the rate of 5.3 doctors per 10,000 people imply?", ["About 775,000", "About 411,000", "About 53,000", "About 2.2 million"], 0, "411 ÷ 5.3 × 10,000 ≈ 775,000." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b23-bill.png"
add(DI, "Line charts", "foundation", L + "In which month was the bill the highest?", ["February", "January", "March", "May"], 0, "Nu. 1,200 in February.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did the bill fall from February to May?", ["50%", "60%", "40%", "100%"], 0, "(1,200 − 600) ÷ 1,200 × 100 = 50%.", image=IMG)
add(DI, "Line charts", "foundation", L + "What was the average monthly bill over the five months?", ["Nu. 900", "Nu. 1,000", "Nu. 850", "Nu. 4,500"], 0, "(1,000 + 1,200 + 900 + 800 + 600) ÷ 5 = 4,500 ÷ 5 = Nu. 900.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many months was the bill above the five-month average?", ["2", "1", "3", "4"], 0, "Average Nu. 900: January (1,000) and February (1,200). March equals it.", image=IMG)
add(DI, "Line charts", "foundation", L + "In which month was the bill exactly Nu. 300 less than in February?", ["March", "April", "January", "May"], 0, "1,200 − 300 = 900, the March bill.", image=IMG)
add(DI, "Line charts", "foundation", L + "What is the difference between the highest and the lowest bill?", ["Nu. 600", "Nu. 400", "Nu. 300", "Nu. 1,200"], 0, "1,200 − 600 = Nu. 600.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Guests staying at three guest houses\n\n| Guest house | January | February | March |\n|---|---|---|---|\n| A | 120 | 150 | 180 |\n| B | 200 | 180 | 160 |\n| C | 90 | 120 | 150 |\n\n")
add(DI, "Tables", "foundation", T + "How many guests stayed at the three guest houses in March?", ["490", "410", "450", "540"], 0, "180 + 160 + 150 = 490.")
add(DI, "Tables", "foundation", T + "Which guest house had fewer guests every month?", ["B", "A", "C", "None of them"], 0, "B went 200, 180, 160 - down each month.")
add(DI, "Tables", "foundation", T + "Which guest house had the most guests over the three months?", ["B", "A", "C", "A and B equally"], 0, "Totals: A 450, B 540, C 360.")
add(DI, "Tables", "standard", T + "By what percentage did guests at C increase from January to March?", ["About 67%", "60%", "50%", "150%"], 0, "(150 − 90) ÷ 90 × 100 ≈ 66.7%.")
add(DI, "Tables", "foundation", T + "Over the three months, how many more guests stayed at A than at C?", ["90", "60", "30", "120"], 0, "450 − 360 = 90.")
add(DI, "Statistics basics", "standard", "What is the median of 15, 8, 22 and 10?", ["12.5", "13.75", "15", "10"], 0,
    "In order: 8, 10, 15, 22. The median is (10 + 15) ÷ 2 = 12.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "The range of a set of marks is 25 and the lowest mark is 13. What is the highest mark?", ["38", "12", "25", "35"], 0,
    "Highest = lowest + range = 13 + 25 = 38.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of four numbers is 25. Three of them have an average of 20. What is the fourth number?", ["40", "25", "35", "30"], 0,
    "4 × 25 − 3 × 20 = 100 − 60 = 40.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "A bus travels 120 km at 40 km/h and then another 120 km at 60 km/h. What is its average speed for the whole trip?", ["48 km/h", "50 km/h", "52 km/h", "45 km/h"], 0,
    "Time = 3 h + 2 h = 5 h for 240 km; 240 ÷ 5 = 48 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows the percentage of a gewog’s households using each kind of cooking fuel?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Shares of one whole are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows the height of a plant measured every week for three months?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figure and answer the question.\n\nEvery row adds up to the same total. What is the missing number?", ["7", "8", "5", "6"], 0,
    "The first row adds to 5 + 7 + 8 = 20, so 9 + ? + 4 = 20 and ? = 7.", image="/papers/soma/b23-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a TELEPHONE CONVERSATION), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ཁ་པར་ནང་ གཏམ་གླེང་།\n"
       "པདྨ། ཀུ་ཟུ་ཟང་པོ་ལ། ང་ པདྨ་ཨིན། ཟླ་ ༣ པའི་ ཚེས་ ༡༥ ལས་ ནུབ་ གཉིས་ཀྱི་དོན་ལུ་ ཁང་མིག་ཅིག་ དགོཔ་ཨིན།\n"
       "མགྲོན་ཁང་། ལགས་སོ། མི་ ག་དེམ་ཅིག་ ཨིན་ན?\n"
       "པདྨ། མི་ གསུམ་ ཨིན།\n"
       "མགྲོན་ཁང་། ཁང་མིག་ཅིག་ལུ་ ནུབ་རེ་ལུ་ དངུལ་ཀྲམ་ ༢,༥༠༠ ཨིན།\n"
       "པདྨ། ལེགས་ཤོམ་ ཨིན། བཀའ་དྲིན་ཆེ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཁ་པར་ ག་གིས་ བཏང་ཡི་ག?", "Who made the phone call?", ["པདྨ", "མགྲོན་ཁང", "ཁང་མིག", "མི་ གསུམ"], 0, "Pema called.", "foundation"),
    ("པདྨ་ལུ་ ཁང་མིག་ ནུབ་ ག་དེམ་ཅིག་གི་དོན་ལུ་ དགོཔ་སྨོ?", "For how many nights does Pema need a room?", ["གཉིས", "གསུམ", "ཅིག", "བཅོ་ལྔ"], 0, "Two nights (ནུབ་ གཉིས).", "foundation"),
    ("མི་ ག་དེམ་ཅིག་ སྡོད་ནི་ ཨིན་ན?", "How many people will stay?", ["གསུམ", "གཉིས", "ཅིག", "ལྔ"], 0, "Three people (མི་ གསུམ).", "foundation"),
    ("ཁང་མིག་ཅིག་ལུ་ ནུབ་རེ་ལུ་ གླ་ ག་དེམ་ཅིག་ ཨིན་ན?", "What does one room cost per night?", ["དངུལ་ཀྲམ་ ༢,༥༠༠", "དངུལ་ཀྲམ་ ༥,༠༠༠", "དངུལ་ཀྲམ་ ༧,༥༠༠", "དངུལ་ཀྲམ་ ༡,༥༠༠"], 0, "Nu. 2,500 a night.", "standard"),
    ("ནུབ་ གཉིས་ལུ་ ཁང་མིག་ཅིག་གི་ གླ་ ག་དེམ་ཅིག་ འོང་ནི་སྨོ?", "What will one room cost for the two nights?", ["དངུལ་ཀྲམ་ ༥,༠༠༠", "དངུལ་ཀྲམ་ ༢,༥༠༠", "དངུལ་ཀྲམ་ ༧,༥༠༠", "དངུལ་ཀྲམ་ ༡༠,༠༠༠"], 0, "2 × 2,500 = Nu. 5,000.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b23-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("གསར་འགྱུར", "གནས་ཚུལ", ["གླེང་མོ", "སྒྲུང", "གླུ"], "news, information"),
    ("ཐག་གཅོད", "གྲོས་ཐག", ["དོགས་པ", "འཛོལ་བ", "དཀའ་ངལ"], "decision"),
    ("གུས་ཞབས", "བཀུར་སྟི", ["བརྙས་བཅོས", "ཁྱད་གསོད", "ང་རྒྱལ"], "respect"),
    ("དཔྱ་ཁྲལ", "ཁྲལ", ["གླ", "རིན", "ཁེ"], "tax"),
    ("དམིགས་ཡུལ", "དམིགས་དོན", ["འཕྲོ", "ཐབས", "སྐྱོན"], "aim, objective"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཨ་ཞང་ ཁ་ཙ་ ཐིམ་ཕུ་ལུ་ འོང་ཡི། ད་རེས་ ལོག་ ______ ཡི།\n\n(Fill the blank with the opposite: “Uncle CAME to Thimphu yesterday. Today he ___ back.”)",
    ["འགྱོ", "འོང", "སྡོད", "ལྷོད"], 0, "The opposite of འོང (come) is འགྱོ (go).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་གིས་ ཡི་གུ་ ཐོབ་ཡི། ང་གིས་ ཡི་གུ་ ______ ཡི།\n\n(Fill the blank with the opposite: “He RECEIVED a letter. I ___ the letter.”)",
    ["བཏང", "ཐོབ", "ལྷག", "བྲིས"], 0, "The opposite of ཐོབ (receive) is བཏང (send).")
for w, o, wrong, en in [
    ("དགེ་བ", "མི་དགེ་བ", ["བསོད་ནམས", "ལེགས་པ", "བཟང་པོ"], "virtue / non-virtue"),
    ("ཉེས་མེད", "ཉེས་ཅན", ["བདེན་པ", "དྲང་པོ", "གཙང་མ"], "innocent / guilty"),
    ("སྐྱོན", "ཡོན་ཏན", ["ནོར་འཁྲུལ", "ཉེས་པ", "འཛོལ་བ"], "fault / good quality"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ དགུང་ལོ་ བརྒྱད་ཅུ་ ལང་ཡི།", "The lama's ___ (mother) has turned eighty.", ["ཡུམ", "ཨ་མ", "མ", "ཨ་ཕི"],
     "For a lama, the honorific word for mother is ཡུམ."),
    ("སློབ་དཔོན་གྱི་ ______ ཞིང་པ་ ཨིན།", "The teacher's ___ (father) is a farmer.", ["ཡབ", "ཨ་པ", "ཕ", "ཨ་ཞང"],
     "For a respected person, the honorific word for father is ཡབ."),
    ("བླམ་གྱིས་ ང་བཅས་ཀྱི་ ཞུ་བ་ ______ ཡི།", "The lama ___ (listened to) our request.", ["གསན", "ཉན", "བལྟ", "སླབ"],
     "For a lama, the honorific of ཉན (listen) is གསན."),
    ("ཨ་ཞང་གིས་ ཇ་ ______ ཡི།", "Uncle ___ (drank) the tea.", ["བཞེས", "འཐུང", "ཟ", "བླུགས"],
     "For an elder, the honorific of འཐུང (drink) is བཞེས."),
    ("ང་གིས་ ཇ་ ______ ཡི།", "I ___ (drank) the tea.", ["འཐུང", "བཞེས", "མཆོད", "གསོལ"],
     "Honorific words are never used for oneself, so the plain word འཐུང is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལས་ཁུངས་______་འགོ་དཔོན།\n\n(Choose the correct genitive particle: “the head of the office”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “ལས་ཁུངས” ends in ས, so: ལས་ཁུངས་ཀྱི་འགོ་དཔོན། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nའོད་ཟེར་______་དཔེ་དེབ་ ལྷག་ཡི།\n\n(Choose the correct ergative particle: “Oezer read the book.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, མ, ར and ལ. “འོད་ཟེར” ends in ར, so: འོད་ཟེར་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁོ་ ཁ་ལག་ མ་ཟ་ ______ སློབ་གྲྭ་ལུ་ འགྱོ་ཡི།\n\n(Choose the correct word: “He went to school WITHOUT eating.”)",
    ["བར", "བཅིན", "པ་ཅིན", "ཞིནམ་ལས"], 0, "“Without doing” is shown by མ་ … བར: མ་ཟ་བར།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Chhukha is correct?)", ["ཆུ་ཁ", "ཆུ་ཁག", "ཆུ་ག", "ཕྱུ་ཁ"], 0,
    "Chhukha is spelt ཆུ་ཁ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Sarpang is correct?)", ["གསར་སྤང", "སར་སྤང", "གསར་པང", "གསར་སྤངས"], 0,
    "Sarpang is spelt གསར་སྤང.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch23():
    from collections import Counter
    from fractions import Fraction as F
    d20, d24 = 336, 411  # REAL (MoH AHB 2025)
    assert d24 - d20 == 75 and round(75 / 336 * 100) == 22 and round(75 / 4) == 19 and d24 + 75 == 486
    dr, nr = 5.3, 20  # REAL per 10,000
    assert round(nr / dr, 1) == 3.8 and nr * 5 == 100 and round(411 / 5.3 * 10000, -3) == 775000
    b = [1000, 1200, 900, 800, 600]; assert b.index(max(b)) == 1 and (1200 - 600) / 1200 == .5 and sum(b) / 5 == 900 and sum(x > 900 for x in b) == 2 and max(b) - min(b) == 600 and b.index(1200 - 300) == 2
    g = {"A": [120, 150, 180], "B": [200, 180, 160], "C": [90, 120, 150]}
    assert sum(v[2] for v in g.values()) == 490 and [k for k, v in g.items() if v[0] > v[1] > v[2]] == ["B"]
    tot = {k: sum(v) for k, v in g.items()}; assert max(tot, key=tot.get) == "B" and round(60 / 90 * 100) == 67 and tot["A"] - tot["C"] == 90
    assert (10 + 15) / 2 == 12.5 and 13 + 25 == 38 and 100 - 60 == 40 and 240 / 5 == 48 and 20 - 9 - 4 == 7 and 5 + 7 + 8 == 6 + 6 + 8 == 20
    assert 30 - 17 + 1 == 14 and 640 / 8 == 80 and round(800 / .8) == 1000 and 54 * 1000 / 3600 == 15 and round(1500 * 1.1) == 1650
    assert chr(ord("N") + 6) == "T" and 67 * 3 + 1 == 202 and [2 * a + b for a, b in [(5, 2), (3, 6), (7, 1), (6, 5)]] == [12, 12, 15, 17]
    assert sorted("TRNIA") == sorted("TRAIN") and 3 * 12 + 12 == 2 * (12 + 12) and F(3, 4) / F(3, 8) == 2 and 18 // 3 * 2 == 12 and 2 ** 5 < 2 ** 6 and 50 % 7 == 1
    assert [4 + 3 * k for k in range(5)] == [4, 7, 10, 13, 16] and 2 * 2500 == 5000
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7


check_batch23()

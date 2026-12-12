# PE batch 11 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on an APPLICATION LETTER,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the tourism-by-market bar chart, the FY 2025-26 budget pie chart and their questions use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-11"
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
           "Every autumn, the forests of Bumthang and Phobjikha turn from green to gold and red. Many people assume that the "
           "leaves are being painted with new colours, but much of the yellow was there all along.\n\n"
           "Through spring and summer, leaves are packed with chlorophyll, the green pigment that captures sunlight to make "
           "food for the tree. Chlorophyll is so plentiful that it hides the other pigments in the leaf, such as the yellow and "
           "orange carotenoids. As the days shorten and the nights grow cold, the tree stops making chlorophyll and breaks "
           "down what is left, drawing back its valuable nutrients. With the green gone, the hidden yellows and oranges "
           "appear.\n\n"
           "The reds are different. In some trees, sugars trapped in the leaf in autumn are turned into new pigments called "
           "anthocyanins. Scientists think these may protect the leaf from strong sunlight while the tree pulls back its "
           "nutrients. Bright, cool, dry autumn days produce the most brilliant reds.\n\n")
PQ = [
    ("According to the passage, why are the yellow colours not seen in summer?", ["They are hidden by the plentiful green chlorophyll", "They are made only in autumn", "Summer sunlight destroys them", "The tree has no nutrients in summer"], 0,
     "“Chlorophyll is so plentiful that it hides the other pigments in the leaf, such as the yellow and orange carotenoids.”"),
    ("What does chlorophyll do for the tree?", ["It captures sunlight to make food", "It protects the leaf from cold", "It turns the leaves red", "It stores water"], 0,
     "Chlorophyll is “the green pigment that captures sunlight to make food for the tree”."),
    ("The phrase “drawing back” in the second paragraph most nearly means", ["taking back and saving", "painting again", "throwing away", "pulling down"], 0,
     "The tree recovers (takes back) its valuable nutrients from the leaf before it falls."),
    ("How are the red colours different from the yellow ones?", ["The reds are newly made in autumn, while the yellows were there all along", "The reds come from chlorophyll", "The reds appear only in summer", "The reds are made from the soil"], 0,
     "Yellows were hidden all along; reds are new pigments (anthocyanins) made from trapped sugars in autumn."),
    ("According to the passage, which weather produces the brightest reds?", ["Bright, cool, dry autumn days", "Warm, wet summer days", "Cloudy, rainy autumn days", "Snowy winter days"], 0,
     "“Bright, cool, dry autumn days produce the most brilliant reds.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b11-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Ten kilometres ______ a long way to walk in the rain.", ["is", "are", "were", "have been"], 0,
    "A distance treated as one amount takes a singular verb: “Ten kilometres is a long way”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "The guard prevented the child ______ falling into the river.", ["from", "of", "to", "against"], 0,
    "“Prevent someone from doing something.”", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "Unless you ______ hard, you will not pass the examination.", ["work", "worked", "will work", "would work"], 0,
    "“Unless” means “if not” and, in a first conditional, takes the present tense: “Unless you work hard…”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The book ______ I borrowed from the library is very interesting.", ["that", "who", "whose", "whom"], 0,
    "“That” (or “which”) refers to things; “who” and “whom” refer to people.")
add(ENG, "Grammar", "standard", "Which of these sentences is correct?", ["There are fewer cars on the road today.", "There are less cars on the road today.", "There is fewer traffic on the road today.", "There are lesser cars on the road today."], 0,
    "“Fewer” is used with things that can be counted (cars); “less” with things that cannot (traffic).")

add(ENG, "Vocabulary", "foundation", "Which of the following makes a correct distinction between “accept” and “except”?",
    ["“Accept” means to receive or agree to; “except” means not including.", "“Except” means to receive; “accept” means not including.", "Both mean to receive.", "Both mean not including."], 0,
    "She accepted the offer; everyone came except Dorji.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “ominous” is correct?",
    ["The dark clouds over Dochula looked ominous, so we turned back.", "She wore an ominous dress to the party.", "He ominoused the letter to his friend.", "The ominous baby smiled at everyone."], 0,
    "Ominous means giving the feeling that something bad is going to happen.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “bibliophile” mean?", ["A person who loves books", "A person who studies the Bible only", "A person who fears books", "A person who sells paper"], 0,
    "A bibliophile is a lover and collector of books.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The speech about the flood victims was so ______ that many people were moved to tears.", ["poignant", "dull", "careless", "brief"], 0,
    "Poignant means causing a strong feeling of sadness.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a word that means the same as another word”.", ["Synonym", "Antonym", "Homonym", "Acronym"], 0,
    "A synonym has the same meaning; an antonym has the opposite meaning.")

for sent, right, wrong, exp in [
    ("The officer was respected for his INTEGRITY.", "honesty", ["wealth", "strength", "cleverness"], "Integrity is the quality of being honest and having strong moral principles."),
    ("The river was TURBULENT after the heavy rain.", "rough and violent", ["calm", "clean", "shallow"], "Turbulent water moves unsteadily and violently."),
    ("She gave a CONCISE summary of the report.", "short and clear", ["long", "confusing", "careless"], "Concise means giving much information in few words."),
    ("The old monk lived a SERENE life in the mountains.", "calm and peaceful", ["busy", "lonely", "difficult"], "Serene means calm and untroubled."),
    ("The new road will FACILITATE trade between the two towns.", "make easier", ["stop", "slow down", "tax"], "To facilitate is to make something easier."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("victory", "defeat", ["win", "success", "triumph"], "Victory is winning; defeat is losing."),
    ("increase", "decrease", ["rise", "grow", "expand"], "To increase is to become greater; to decrease is to become smaller."),
    ("borrow", "lend", ["take", "receive", "keep"], "You borrow from someone and lend to someone."),
    ("sharp", "blunt", ["keen", "pointed", "fine"], "A sharp knife cuts well; a blunt one does not."),
    ("guilty", "innocent", ["responsible", "blameworthy", "wrong"], "Guilty means responsible for a crime; innocent means not guilty."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("increase", "borrow") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a race of 25 runners, Dorji finished 8th. How many runners finished behind him?", ["17", "18", "16", "8"], 0,
    "25 − 8 = 17 runners finished after him.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Five friends sit in a row. Tashi is at the left end and Sonam at the right end. Karma sits next to Sonam. Pema sits between Dawa and Karma. Who sits in the middle?", ["Pema", "Dawa", "Karma", "Tashi"], 0,
    "From the left: Tashi, Dawa, Pema, Karma, Sonam. Pema is in the middle.", parent=(2010, "Four defenders, A, B, C and D"))
add(A, "Percentages", "foundation", "The price of a book is reduced from Nu. 500 to Nu. 425. What is the percentage reduction?", ["15%", "75%", "17.6%", "12%"], 0,
    "Reduction = 75; 75 ÷ 500 × 100 = 15%.", parent=(2011, "The value of a company share drops"))
add(A, "Percentages", "foundation", "After spending 75% of her money, Dechen has Nu. 600 left. How much did she have at first?", ["Nu. 2,400", "Nu. 800", "Nu. 1,800", "Nu. 4,500"], 0,
    "Nu. 600 is the 25% left, so the total was 600 ÷ 0.25 = Nu. 2,400.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "Pema buys 3 kg of apples at Nu. 120 per kg and 2 kg of oranges at Nu. 80 per kg. She pays with a Nu. 1,000 note. How much change does she get?", ["Nu. 480", "Nu. 520", "Nu. 800", "Nu. 400"], 0,
    "3 × 120 + 2 × 80 = 360 + 160 = 520; 1,000 − 520 = Nu. 480.")
add(A, "Rates and cost", "standard", "In how many years will Nu. 4,000 double at 8% simple interest per year?", ["12½ years", "8 years", "10 years", "25 years"], 0,
    "It must earn Nu. 4,000 interest; each year earns 320; 4,000 ÷ 320 = 12.5 years.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nZ  W  T  Q  ?", ["N", "O", "M", "P"], 0,
    "Each letter is three places before the one before: Q (17) − 3 = N (14).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which letter is missing from the series?\n\nA  C  F  J  ?  U", ["O", "N", "P", "M"], 0,
    "The gaps grow: +2, +3, +4, +5, +6. J (10) + 5 = O (15), and O + 6 = U.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n3, 6, 12, 24, 48, ?", ["96", "72", "60", "84"], 0,
    "Each number is doubled: 48 × 2 = 96.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n120, 110, 99, 87, 74, ?", ["60", "61", "62", "59"], 0,
    "The differences are −10, −11, −12, −13, so the next is −14: 74 − 14 = 60.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 3 = 25\n1, 4 = 25\n3, 3 = 36\nthen 4, 5 = ?", ["81", "41", "20", "45"], 0,
    "Rule: add the two numbers and square the result. (2 + 3)² = 25, (1 + 4)² = 25, (3 + 3)² = 36, so (4 + 5)² = 81.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nFish is to water as bird is to:", ["Air", "Nest", "Tree", "Feather"], 0,
    "A fish moves through water; a bird moves through the air.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nACE is to BDF as MOQ is to:", ["NPR", "NOP", "OQS", "LNP"], 0,
    "Each letter moves one place forward: M→N, O→P, Q→R.", parent=(2011, "Which choice makes the best comparison?\n\nPEACH"))
add(A, "Word puzzles", "standard", "If you unscramble the letters LPEIPEPAN, you get the name of a:", ["Fruit", "Country", "Bird", "River"], 0,
    "LPEIPEPAN unscrambles to PINEAPPLE.", parent=(2011, "If you unscramble the letters ITNKA"))
add(A, "Odd one out", "foundation", "Which of these cities is the odd one out?", ["Kathmandu", "Thimphu", "Paro", "Punakha"], 0,
    "Thimphu, Paro and Punakha are in Bhutan; Kathmandu is the capital of Nepal.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some students are athletes. All athletes are healthy.\n\nConclusions:\nI. Some students are healthy.\nII. Some healthy people are athletes.",
    ["Both follow", "Only conclusion I follows", "Only conclusion II follows", "Neither follows"], 0,
    "The students who are athletes are healthy, so I follows; every athlete is healthy, so some healthy people are athletes, and II follows.")
add(A, "Logical puzzles", "foundation", "Pema is Karma’s sister. Karma is Dorji’s father. How is Pema related to Dorji?", ["Aunt", "Mother", "Sister", "Grandmother"], 0,
    "Pema is the sister of Dorji’s father, so she is Dorji’s aunt.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many whole numbers from 1 to 100 can be divided exactly by both 3 and 5?", ["6", "5", "7", "33"], 0,
    "They are the multiples of 15: 15, 30, 45, 60, 75 and 90.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 2/3 + 3/4?", ["1 5/12", "5/7", "6/12", "1 1/12"], 0,
    "8/12 + 9/12 = 17/12 = 1 5/12.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "A recipe uses 3 cups of rice for 4 people. How many cups are needed for 10 people?", ["7½", "6", "8", "12"], 0,
    "3 ÷ 4 = ¾ cup per person; ¾ × 10 = 7½ cups.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "advanced", "Compare Column A and Column B.\n\nColumn A: (−3)²\nColumn B: −3²", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "(−3)² = 9, but −3² means −(3²) = −9. Column A is greater.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "advanced", "In a code, south-east is called north, and north-east is called west. What is west called?", ["South-east", "North-west", "South", "East"], 0,
    "Every direction is turned 135° anticlockwise: SE → N and NE → W, so W → SE.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "A watch gains 2 minutes every hour. It is set correctly at 6:00 AM. What time will it show at 6:00 PM the same day?", ["6:24 PM", "6:12 PM", "6:02 PM", "5:36 PM"], 0,
    "12 hours × 2 minutes = 24 minutes fast: 6:24 PM.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which of the following best describes the difference between an import and an export?",
    ["An import is bought from another country; an export is sold to another country.", "An import is sold abroad; an export is bought from abroad.", "Both mean goods made at home.", "Imports are taxes; exports are loans."], 0,
    "Bhutan exports electricity to India and imports goods such as fuel.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nThe shapes follow a repeating pattern. What will Figure 5 be?",
    ["A circle", "A square", "A triangle", "A star"], 0,
    "The shapes repeat in a cycle of three: square, circle, triangle, square, so the next is a circle.", image="/papers/soma/b11-cycle.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
TR = "Study the bar chart (real figures; source: Department of Tourism) and answer the question.\n\n"
IMG = "/papers/soma/b11-markets.png"
SRC = " Source: Department of Tourism, Tashel Melong 2025 (reported by Daily Bhutan); The Bhutanese."
add(DI, "Bar charts", "foundation", TR + "By how many did arrivals from India rise from 2024 to 2025?", ["36,019", "28,292", "64,311", "35,019"], 0, "130,299 − 94,280 = 36,019." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "By about what percentage did arrivals from other countries rise from 2024 to 2025?", ["56%", "38%", "28%", "44%"], 0, "(79,077 − 50,785) ÷ 50,785 × 100 ≈ 55.7%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "About what percentage of all 2025 tourists came from India?", ["62%", "65%", "38%", "70%"], 0, "130,299 ÷ (130,299 + 79,077) = 130,299 ÷ 209,376 ≈ 62%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "Which group of tourists grew faster from 2024 to 2025, in percentage terms?", ["Other countries", "India", "Both grew by the same percentage", "Neither grew"], 0, "Other countries ≈ +56%; India ≈ +38%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", TR + "How many tourists visited Bhutan in 2025 altogether?", ["209,376", "145,065", "199,376", "219,376"], 0, "130,299 + 79,077 = 209,376." + SRC, image=IMG)
PR = "Study the pie chart (real figures; source: Ministry of Finance) and answer the question.\n\n"
IMG = "/papers/soma/b11-budget.png"
SRC = " Source: Ministry of Finance, Budget Report FY 2025-26; The Bhutanese."
add(DI, "Pie charts", "foundation", PR + "About what percentage of the estimated expenditure is capital spending?", ["51%", "49%", "60%", "45%"], 0, "60,730.1 ÷ 119,211.3 × 100 ≈ 50.9%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", PR + "How much more is capital spending than recurrent spending?", ["Nu 2,248.9 million", "Nu 1,248.9 million", "Nu 2,348.9 million", "Nu 22,489 million"], 0, "60,730.1 − 58,481.2 = Nu 2,248.9 million." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", PR + "Written in billions, the total estimated expenditure is about:", ["Nu 119.2 billion", "Nu 11.9 billion", "Nu 1,192 billion", "Nu 1.19 billion"], 0, "Nu 119,211.3 million = Nu 119.2 billion (1 billion = 1,000 million)." + SRC, image=IMG)
add(DI, "Pie charts", "standard", PR + "About what angle at the centre does the Recurrent slice make?", ["177°", "183°", "160°", "190°"], 0, "58,481.2 ÷ 119,211.3 × 360° ≈ 176.6°." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b11-clinic.png"
add(DI, "Line charts", "foundation", L + "How many patients did the health centre see from January to June?", ["960", "940", "1,000", "900"], 0, "120 + 140 + 180 + 160 + 150 + 210 = 960.", image=IMG)
add(DI, "Line charts", "foundation", L + "What was the average number of patients per month?", ["160", "150", "165", "180"], 0, "960 ÷ 6 = 160.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two months did the number of patients rise the most?", ["May and June", "February and March", "January and February", "April and May"], 0, "Changes: +20, +40, −20, −10, +60. The largest rise is May to June.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many months was the number of patients above the six-month average?", ["2", "3", "1", "4"], 0, "Average 160. March (180) and June (210) are above it; April equals it.", image=IMG)
add(DI, "Line charts", "foundation", L + "By what percentage did the number of patients rise from January to June?", ["75%", "90%", "57%", "50%"], 0, "(210 − 120) ÷ 120 × 100 = 75%.", image=IMG)
TB = ("The table shows a school football league in which each of four teams played the others twice (illustrative figures). "
      "A win earns 3 points, a draw 1 point and a loss 0.\n\n"
      "| Team | Won | Drawn | Lost |\n|---|---|---|---|\n| A | 4 | 1 | 1 |\n| B | 3 | 1 | 2 |\n| C | 2 | 2 | 2 |\n| D | 0 | 2 | 4 |\n\n")
add(DI, "Tables", "foundation", TB + "Which team has the most points?", ["A", "B", "C", "D"], 0, "Points: A 4×3+1 = 13, B 10, C 8, D 2.")
add(DI, "Tables", "foundation", TB + "How many points did Team C earn?", ["8", "6", "10", "7"], 0, "2 wins × 3 + 2 draws × 1 = 8.")
add(DI, "Tables", "standard", TB + "How many matches were played in the league altogether?", ["12", "24", "6", "16"], 0, "Each of the 4 teams played 6 matches; each match involves 2 teams: 4 × 6 ÷ 2 = 12.")
add(DI, "Tables", "foundation", TB + "How many more points did Team A earn than Team D?", ["11", "13", "9", "4"], 0, "13 − 2 = 11.")
add(DI, "Tables", "advanced", TB + "How many of the matches ended in a draw?", ["3", "6", "2", "4"], 0, "The teams list 1 + 1 + 2 + 2 = 6 draws, but each drawn match is counted for both teams: 6 ÷ 2 = 3.")
add(DI, "Statistics basics", "foundation", "What is the range of 18, 7, 25, 12 and 30?", ["23", "18", "30", "13"], 0,
    "Range = largest − smallest = 30 − 7 = 23.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The mean of 4, x, 10 and 12 is 9. What is x?", ["10", "9", "8", "12"], 0,
    "The total must be 4 × 9 = 36; 36 − (4 + 10 + 12) = 10.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average weight of 5 boxes is 20 kg. A box of 28 kg is replaced by a box of 18 kg. What is the new average weight?", ["18 kg", "19 kg", "20 kg", "16 kg"], 0,
    "The total falls from 100 kg by 10 kg to 90 kg; 90 ÷ 5 = 18 kg.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of one year’s tourists came from each country?", ["Pie chart", "Line graph", "Distance–time graph", "Scatter graph"], 0,
    "Shares of one whole are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows whether hotter days go with higher ice-cream sales, using the temperature and sales for 30 days?", ["Scatter graph", "Pie chart", "Pictogram", "Single bar"], 0,
    "A scatter graph shows the relationship between two measurements.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nWhich number goes in the middle of Figure 4?", ["18", "16", "24", "14"], 0,
    "The middle number is the sum of the three corner numbers: 2 + 3 + 4 = 9, 1 + 5 + 6 = 12, 3 + 3 + 7 = 13, so 4 + 6 + 8 = 18.", image="/papers/soma/b11-triangles.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (an APPLICATION LETTER for leave), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the application and answer the question.)\n\n"
       "ཞུ་ཡིག\n"
       "གུས་ཞབས་ སློབ་དཔོན་ཆེན་པོ་ལུ།\n"
       "ང་ ཀུན་ལེགས་ཟེར་མི་ འཛིན་གྲྭ་ ༩ པའི་ སློབ་ཕྲུག་ཨིན། ང་གི་ ཨ་ཞང་གི་ གཉེན་སྟོན་ ཟླ་བ་འདི་གི་ ཚེས་ ༥ ལས་ ༧ ཚུན་ "
       "ཕུན་ཚོགས་གླིང་ལུ་ འབད་ནི་ཨིན། དེ་འབདཝ་ལས་ ང་ལུ་ ཉིནམ་ ༣ གི་ གུང་སེང་ གནང་གནང་ ཟེར་ ཞུ་ནི་ཨིན། "
       "ང་གིས་ མ་ལྷབ་པའི་ སློབ་ཚན་ཚུ་ ལོག་ཞིནམ་ལས་ ཆ་རོགས་ཚུ་ལས་ ལྷབ་ནི་ཨིན།\n"
       "སློབ་ཕྲུག་ ཀུན་ལེགས།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཞུ་ཡིག་འདི་ ག་ལུ་ ཕུལ་ཡི་ག?", "To whom was this application written?", ["སློབ་དཔོན་ཆེན་པོ", "ཨ་ཞང", "ཆ་རོགས", "ཕ་མ"], 0, "It is addressed to the principal (གུས་ཞབས་ སློབ་དཔོན་ཆེན་པོ་ལུ).", "foundation"),
    ("ཀུན་ལེགས་ འཛིན་གྲྭ་ ག་དེམ་ཅིག་པ་ནང་ ཡོདཔ་སྨོ?", "In which class is Kunleg?", ["༩", "༥", "༧", "༣"], 0, "Kunleg is a class 9 student (འཛིན་གྲྭ་ ༩ པ).", "foundation"),
    ("གཉེན་སྟོན་ ག་ཏེ་ འབད་ནི་ཨིན་ན?", "Where will the wedding take place?", ["ཕུན་ཚོགས་གླིང", "ཐིམ་ཕུ", "སྤ་རོ", "བུམ་ཐང"], 0, "The wedding is in Phuentsholing (ཕུན་ཚོགས་གླིང).", "foundation"),
    ("ཀུན་ལེགས་ཀྱིས་ ཉིནམ་ ག་དེམ་ཅིག་གི་ གུང་སེང་ ཞུ་ཡི་ག?", "For how many days of leave did Kunleg ask?", ["༣", "༥", "༧", "༢"], 0, "He asked for three days (ཉིནམ་ ༣) of leave.", "standard"),
    ("ཞུ་ཡིག་འདི་གི་ དམིགས་དོན་ ག་ཅི་སྨོ?", "What is the purpose of the application?", ["གཉེན་སྟོན་ལུ་ འགྱོ་ནིའི་དོན་ལུ་ གུང་སེང་ ཞུ་ནི", "ཨ་ཞང་ལུ་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་ནི", "སློབ་གྲྭ་ སོར་ནི", "ཆ་རོགས་ཚུ་ལུ་ སློབ་ཚན་ སྟོན་ནི"], 0, "He asks for leave to attend his uncle's wedding.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b11-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("མགྱོགས་པ", "མྱུར་བ", ["དལ་བ", "ལྕི་བ", "རིང་བ"], "fast, quick"),
    ("ཤུགས", "སྟོབས", ["ནད", "སྐྱོ", "ཉམ་ཆུང"], "strength, force"),
    ("བདེ་སྐྱིད", "བདེ་བ", ["སྡུག་བསྔལ", "ནད་ཟུག", "དཀའ་ངལ"], "happiness"),
    ("ལེགས་ཤོམ", "བཟང་པོ", ["ངན་པ", "བྱང་ཉེས", "སྐྱོན་ཅན"], "good, fine"),
    ("ཞིང་པ", "སོ་ནམ་པ", ["ཚོང་པ", "དམག་མི", "བཟོ་བ"], "farmer"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ རྒྱལ་ཁ་ ཐོབ་ནིའི་ རེ་བ་ཡོད་རུང་ ______ ཕོག་ཡི།\n\n(Fill the blank with the opposite: “He hoped for VICTORY but met with ___.”)",
    ["ཕམ་ཁ", "རྒྱལ་ཁ", "ཁེ་ཕན", "སྐྱིད་པོ"], 0, "The opposite of རྒྱལ་ཁ (victory) is ཕམ་ཁ (defeat).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཆུ་ཁོལ་ ཚ་ཏོག་ཏོ་ཨིན། ཁ་བ་ ______ ཨིན།\n\n(Fill the blank with the opposite: “Boiling water is HOT. Snow is ___.”)",
    ["གྲང་ཏོག་ཏོ", "ཚ་ཏོག་ཏོ", "དྲོ་ཏོག་ཏོ", "སྐམ་ཏོག་ཏོ"], 0, "The opposite of ཚ་ཏོག་ཏོ (hot) is གྲང་ཏོག་ཏོ (cold).")
for w, o, wrong, en in [
    ("ཧེ་མ", "ཤུལ་མ", ["ད་ལྟོ", "ཁ་ཙ", "སྔོན་མ"], "before / after"),
    ("བཀྲེས", "འགྲངས", ["སྐོམ", "ཐང་ཆད", "ན"], "hungry / full"),
    ("ཉིན", "མཚན", ["ཉི", "ཞག", "དུས"], "day / night"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("རྫོང་བདག་གིས་ ཡི་གུ་ ______ ཡི།", "The Dzongdag ___ (wrote) a letter.", ["ཕྱག་བྲིས་གནང", "བྲིས", "ཞུ", "ཕུལ"],
     "For a respected person, the honorific of write (བྲི) is ཕྱག་བྲིས་གནང."),
    ("བླམ་ལུ་ ______ ཕུལ་ཡི།", "(We) offered ___ (tea) to the lama.", ["གསོལ་ཇ", "ཇ", "ཇ་ཚ", "ཇ་ཁུ"],
     "Tea offered to a lama takes the honorific word གསོལ་ཇ."),
    ("རྫོང་བདག་ ______ ཁར་ ཞོན་ཏེ་ བྱོན་ཡི།", "The Dzongdag came riding on a ___ (horse).", ["ཆིབས", "རྟ", "བོང་བུ", "ཕྱུགས"],
     "A respected person's horse is called ཆིབས (honorific); རྟ is the plain word."),
    ("ང་གིས་ ཨ་ཞང་ལུ་ བཀའ་དྲིན་ཆེ་ ______ ཡི།", "I ___ (said) thank you to uncle.", ["ཞུ", "གནང", "གསུངས", "བཀའ་གནང"],
     "Speaking to an elder takes the humble verb ཞུ."),
    ("ང་ ད་ལྟོ་ ______ དོ།", "I am ___ (sleeping) now.", ["ཉལ", "གཟིམ", "མནལ", "བཞུགས"],
     "Honorific verbs are never used for oneself, so the plain verb ཉལ is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཚོགས་______་ཐག་གཅོད།\n\n(Choose the correct genitive particle: “the decision of the assembly”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after བ, ད and ས. “ཚོགས” ends in ས, so: ཚོགས་ཀྱི་ཐག་གཅོད། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལྷན་ཚོགས་______་བཅའ་ཡིག་ གསརཔ་ བཟོ་ཡི།\n\n(Choose the correct ergative particle: “The council made a new rule.”)",
    ["ཀྱིས", "གིས", "གྱིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after བ, ད and ས. “ལྷན་ཚོགས” ends in ས, so: ལྷན་ཚོགས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདེབ་འདི་ ཅོག་ཙེ་ ______ བཞག་ཡི།\n\n(Choose the correct word: “(I) put the book ON the table.”)",
    ["ཁར", "ལས", "གིས", "དང"], 0, "“On (top of)” is shown by ཁར: ཅོག་ཙེ་ཁར་ བཞག་ཡི།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the phrase for “thank you” is correct?)", ["བཀའ་དྲིན་ཆེ", "བཀའ་དྲིན་ཅེ", "བཀའ་དྲེན་ཆེ", "བཀའི་དྲིན་ཆེ"], 0,
    "The correct spelling is བཀའ་དྲིན་ཆེ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “hospital” is correct?)", ["སྨན་ཁང", "སྨེན་ཁང", "སྨན་ཁག", "མན་ཁང"], 0,
    "The correct spelling is སྨན་ཁང.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch11():
    from collections import Counter
    i24, o24, i25, o25 = 94280, 50785, 130299, 79077  # REAL (Department of Tourism; Daily Bhutan; The Bhutanese)
    assert i24 + o24 == 145065 and i25 + o25 == 209376 and i25 - i24 == 36019 and round((o25 - o24) / o24 * 100) == 56
    assert round(i25 / (i25 + o25) * 100) == 62 and (o25 / o24) > (i25 / i24) and round((i25 - i24) / i24 * 100) == 38
    rec, cap, tot = 58481.2, 60730.1, 119211.3  # REAL (Ministry of Finance Budget Report FY 2025-26; The Bhutanese)
    assert round(rec + cap, 1) == tot and round(cap / tot * 100) == 51 and round(cap - rec, 1) == 2248.9 and round(tot / 1000, 1) == 119.2 and round(rec / tot * 360) == 177
    p = [120, 140, 180, 160, 150, 210]; ch = [p[i + 1] - p[i] for i in range(5)]
    assert sum(p) == 960 and sum(p) / 6 == 160 and ch.index(max(ch)) == 4 and sum(v > 160 for v in p) == 2 and (210 - 120) / 120 == .75
    lg = {"A": (4, 1, 1), "B": (3, 1, 2), "C": (2, 2, 2), "D": (0, 2, 4)}
    pts = {k: 3 * w + d for k, (w, d, l) in lg.items()}
    assert all(sum(v) == 6 for v in lg.values()) and sum(v[0] for v in lg.values()) == sum(v[2] for v in lg.values())
    assert max(pts, key=pts.get) == "A" and pts["C"] == 8 and 4 * 6 // 2 == 12 and pts["A"] - pts["D"] == 11 and sum(v[1] for v in lg.values()) // 2 == 3
    assert sum(v[0] for v in lg.values()) + sum(v[1] for v in lg.values()) // 2 == 12
    assert 30 - 7 == 23 and 36 - 26 == 10 and (100 - 10) / 5 == 18 and 4 + 6 + 8 == 18
    assert 25 - 8 == 17 and 75 / 500 == .15 and round(600 / .25) == 2400 and 1000 - (3 * 120 + 2 * 80) == 480 and 4000 / (4000 * .08) == 12.5
    assert chr(ord("Q") - 3) == "N" and chr(ord("J") + 5) == "O" and chr(ord("O") + 6) == "U" and 48 * 2 == 96 and 74 - 14 == 60
    assert [(a + b) ** 2 for a, b in [(2, 3), (1, 4), (3, 3), (4, 5)]] == [25, 25, 36, 81] and sorted("LPEIPEPAN") == sorted("PINEAPPLE")
    assert len([n for n in range(1, 101) if n % 15 == 0]) == 6 and 3 / 4 * 10 == 7.5 and (-3) ** 2 == 9 and -3 ** 2 == -9 and 12 * 2 == 24
    from fractions import Fraction as F
    assert F(2, 3) + F(3, 4) == F(17, 12)
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 9


check_batch11()

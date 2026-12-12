# PE batch 29 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a HEALTH NOTICE,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the National Council 2023 turnout pie (ECB) and the SDF revenue Q3/Q4 2024 chart (NSB Socio-Economic Indicators, Department of Tourism) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-29"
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
           "Bamboo looks like a tree, but it is actually a giant grass. It is also one of the fastest-growing plants on "
           "Earth: some kinds can grow almost a metre in a single day. Its hollow stems are light yet remarkably strong, "
           "which is why bamboo has been used for centuries to build houses, bridges and fences.\n\n"
           "In Bhutan, bamboo is woven into baskets, mats and containers such as the bangchung, and young bamboo shoots "
           "are cooked as a vegetable. Because bamboo grows back quickly after it is cut, it is a renewable material.\n\n"
           "Bamboo also has a curious life cycle. Many kinds flower only once every few decades, and when they do, all "
           "the plants of the same kind across a wide area tend to flower at the same time and then die.\n\n")
PQ = [
    ("What kind of plant is bamboo, according to the passage?", ["A giant grass", "A tree", "A fern", "A cactus"], 0,
     "“Bamboo looks like a tree, but it is actually a giant grass.”"),
    ("Why has bamboo been used for building?", ["Its hollow stems are light yet strong", "It never rots", "It is heavier than wood", "It grows only in cities"], 0,
     "“Its hollow stems are light yet remarkably strong.”"),
    ("Why is bamboo called a renewable material?", ["It grows back quickly after it is cut", "It can be melted and reused", "It never needs water", "It lasts forever"], 0,
     "“Because bamboo grows back quickly after it is cut, it is a renewable material.”"),
    ("The word “curious” in the last paragraph most nearly means", ["unusual", "eager to learn", "dangerous", "ordinary"], 0,
     "Here “curious” means strange or unusual."),
    ("What happens when many kinds of bamboo flower?", ["Plants of the same kind over a wide area flower together and then die", "They flower every year", "They grow twice as fast", "Only one plant flowers"], 0,
     "“All the plants of the same kind across a wide area tend to flower at the same time and then die.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b29-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Each boy and each girl ______ given a book.", ["was", "were", "are", "have been"], 0,
    "“Each … and each …” takes a singular verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "Seldom ______ such a beautiful sunset.", ["have I seen", "I have seen", "I saw", "did I saw"], 0,
    "After a negative adverb such as “seldom” at the start, the subject and auxiliary are inverted.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "Her elder sister is married ______ a teacher.", ["to", "with", "by", "for"], 0,
    "The phrase is “married to”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The students, along with their teacher, ______ going on a trip.", ["are", "is", "was", "has"], 0,
    "A phrase with “along with” does not change the subject; “the students” is plural.")
add(ENG, "Grammar", "foundation", FILL + "We have very ______ milk left; please buy some.", ["little", "few", "many", "a few"], 0,
    "“Little” is used with uncountable nouns such as milk.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “moral” and “morale”?",
    ["A moral is a lesson about right and wrong; morale is the confidence and spirit of a group.", "Morale is a lesson; moral is team spirit.", "Both mean team spirit.", "Both mean a lesson."], 0,
    "The moral of the story; the team’s morale was high.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “nostalgic” is correct?",
    ["Old photographs made grandfather nostalgic for his village.", "The nostalgic bus left early.", "She nostalgicked the room.", "The nostalgic rice was cooked."], 0,
    "Nostalgic means longing for the past.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "advanced", "What does “posthumous” mean?", ["Happening after a person’s death", "Happening before birth", "Lasting a very long time", "Done in secret"], 0,
    "A posthumous award is given after the person has died.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The ______ of the flood was felt in the valley for months.", ["impact", "import", "impart", "impost"], 0,
    "Impact means a strong effect.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a sudden outbreak of a disease affecting many people in an area”.", ["Epidemic", "Endemic", "Antidote", "Symptom"], 0,
    "An epidemic spreads quickly among many people.")

for sent, right, wrong, exp in [
    ("The idea of walking to Bumthang in one day is ABSURD.", "ridiculous", ["sensible", "brave", "common"], "Absurd means wildly unreasonable."),
    ("Thank you for your PROMPT reply.", "quick", ["late", "rude", "long"], "Prompt means done without delay."),
    ("Clean water is VITAL for good health.", "essential", ["harmful", "useless", "costly"], "Vital means absolutely necessary."),
    ("It was a DREARY, rainy afternoon.", "dull and gloomy", ["bright", "busy", "short"], "Dreary means dull and depressing."),
    ("Cats LOATHE getting wet.", "hate", ["enjoy", "need", "avoid sometimes"], "To loathe is to hate strongly."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("native", "foreign", ["local", "home", "indigenous"], "A native belongs to a place; a foreigner comes from elsewhere."),
    ("defeat", "victory", ["loss", "failure", "rout"], "Defeat and victory are opposites."),
    ("modern", "ancient", ["new", "recent", "current"], "Modern means of the present; ancient means very old."),
    ("cheap", "expensive", ["low-priced", "inexpensive", "economical"], "Cheap means low in price; expensive means high in price."),
    ("crooked", "straight", ["bent", "twisted", "curved"], "A crooked line bends; a straight line does not."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("cheap", "crooked") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Tshering is 11th from the top and 11th from the bottom of his class. How many students are in the class?", ["21", "22", "20", "11"], 0,
    "11 + 11 − 1 = 21.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Peak P is higher than peak Q. Peak R is lower than Q. Peak S is higher than P. Which peak is the second highest?", ["P", "S", "Q", "R"], 0,
    "S > P > Q > R.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 2.5% of 400?", ["10", "25", "100", "4"], 0,
    "400 × 0.025 = 10.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "After a 25% rise, the price of a jacket is Nu. 500. What was the price before the rise?", ["Nu. 400", "Nu. 375", "Nu. 475", "Nu. 625"], 0,
    "125% of the old price = 500, so the old price = 500 ÷ 1.25 = Nu. 400.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "advanced", "A tap can fill a tank in 6 hours, but a leak can empty the full tank in 12 hours. With both working, how long will the tank take to fill?", ["12 hours", "18 hours", "4 hours", "9 hours"], 0,
    "Each hour: 1/6 − 1/12 = 1/12 of the tank, so 12 hours.")
add(A, "Rates and cost", "standard", "Shirts cost Nu. 450 each. If you buy 4, you get 10% off the total. How much do 4 shirts cost?", ["Nu. 1,620", "Nu. 1,800", "Nu. 1,710", "Nu. 1,350"], 0,
    "4 × 450 = 1,800; 10% off leaves Nu. 1,620.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nB  E  H  K  ?", ["N", "M", "O", "L"], 0,
    "Each letter is three places after the one before: K (11) + 3 = N (14).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nAD  BE  CF  ?", ["DG", "DF", "EG", "CG"], 0,
    "Both letters move one place forward each time, keeping a gap of three.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n2, 6, 15, 31, 56, ?", ["92", "91", "86", "81"], 0,
    "The differences are 4, 9, 16, 25 (square numbers), so the next is 36: 56 + 36 = 92.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n5, 15, 45, 135, ?", ["405", "270", "315", "180"], 0,
    "Each term is multiplied by 3: 135 × 3 = 405.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "standard", "If:\n2, 5 = 9\n3, 1 = 10\n4, 4 = 20\nthen 7, 4 = ?", ["53", "49", "28", "57"], 0,
    "Rule: square the first number and add the second. 4 + 5 = 9, 9 + 1 = 10, 16 + 4 = 20, so 49 + 4 = 53.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nComposer is to symphony as architect is to:", ["Building", "Brick", "Drawing pen", "Engineer"], 0,
    "A composer creates a symphony; an architect designs a building.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nTree is to forest as star is to:", ["Galaxy", "Sky", "Moon", "Light"], 0,
    "Many trees make a forest; many stars make a galaxy.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters LTOEBT, you get the name of a:", ["Container", "Bird", "Vegetable", "Country"], 0,
    "LTOEBT unscrambles to BOTTLE.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which is the odd one out: kilogram, metre, litre, ngultrum?", ["Ngultrum", "Kilogram", "Metre", "Litre"], 0,
    "Kilogram, metre and litre are units of measurement; the ngultrum is a currency.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All students are young. Some young people are athletes.\n\nConclusions:\nI. Some students are athletes.\nII. Some athletes are young.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "The young athletes may not be students, so I does not follow; some young people are athletes, so some athletes are young (II).")
add(A, "Logical puzzles", "advanced", "Pema is 5 years older than Karma. In 3 years, the sum of their ages will be 41. How old is Karma now?", ["15", "18", "20", "13"], 0,
    "Now: K + (K + 5) = 41 − 6 = 35, so 2K = 30 and K = 15.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many vertices (corners) does a hexagonal prism have?", ["12", "6", "8", "18"], 0,
    "6 corners on each hexagonal end: 12.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 2/3 of 3/4 of 160?", ["80", "120", "60", "100"], 0,
    "3/4 of 160 = 120; 2/3 of 120 = 80.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 84 is divided in the ratio 1 : 2 : 4. What is the largest share?", ["Nu. 48", "Nu. 24", "Nu. 12", "Nu. 42"], 0,
    "84 ÷ 7 = 12 per part; 4 × 12 = Nu. 48.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 10% of 50% of 400\nColumn B: 25", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "50% of 400 = 200; 10% of 200 = 20, which is less than 25.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Lhamo faces east and turns 135° anticlockwise. Which direction is she facing now?", ["North-west", "North-east", "South-west", "West"], 0,
    "90° anticlockwise from east is north; another 45° is north-west.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "If 5 May is a Thursday, what day of the week is 5 June of the same year?", ["Sunday", "Saturday", "Friday", "Monday"], 0,
    "May has 31 days = 4 weeks + 3 days; three days after Thursday is Sunday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "At what temperature does pure water freeze?", ["0 °C", "4 °C", "−10 °C", "32 °C"], 0,
    "Pure water freezes at 0 °C (32 °F).", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nIn each figure, every pair of dots is joined by a line. How many lines will Figure 4 (five dots) have?",
    ["10", "8", "9", "5"], 0,
    "2 dots: 1 line, 3 dots: 3, 4 dots: 6, so 5 dots: 6 + 4 = 10.", image="/papers/soma/b29-lines.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
N = "Study the pie chart (real figures; source: Election Commission of Bhutan) and answer the question.\n\n"
IMG = "/papers/soma/b29-nc.png"
SRC = " Source: Election Commission of Bhutan, National Council Elections 2023 results."
add(DI, "Pie charts", "foundation", N + "What percentage of registered voters did not vote?", ["45.36%", "54.64%", "44.36%", "35.36%"], 0, "100 − 54.64 = 45.36%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", N + "At this turnout, about how many of 2,000 registered voters would have voted?", ["About 1,093", "About 907", "About 1,546", "About 546"], 0, "54.64% of 2,000 ≈ 1,093." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", N + "By how many percentage points was the turnout above one-half?", ["4.64", "5.64", "9.28", "45.36"], 0, "54.64 − 50 = 4.64 percentage points." + SRC, image=IMG)
add(DI, "Pie charts", "standard", N + "The National Council has 20 members elected by the people and 5 eminent members nominated by His Majesty. What percentage of its members are elected?", ["80%", "75%", "20%", "25%"], 0, "20 ÷ 25 × 100 = 80% (Constitution of the Kingdom of Bhutan, Article 11)." + SRC, image=IMG)
S = "Study the bar chart (real figures; source: National Statistics Bureau, from the Department of Tourism) and answer the question.\n\n"
IMG = "/papers/soma/b29-sdf.png"
SRC = " Source: National Statistics Bureau, Socio-Economic Indicators Q4 2024 (Department of Tourism estimates)."
add(DI, "Bar charts", "foundation", S + "By how much did SDF revenue rise from Q3 to Q4 2024?", ["USD 7.40 million", "USD 16.80 million", "USD 7.10 million", "USD 2.57 million"], 0, "12.10 − 4.70 = USD 7.40 million." + SRC, image=IMG)
add(DI, "Bar charts", "standard", S + "By about what percentage did SDF revenue rise from Q3 to Q4 2024?", ["157%", "61%", "257%", "74%"], 0, "7.40 ÷ 4.70 × 100 ≈ 157%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", S + "What was the total SDF revenue for the two quarters?", ["USD 16.80 million", "USD 7.40 million", "USD 17.80 million", "USD 15.80 million"], 0, "4.70 + 12.10 = USD 16.80 million." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b29-shops.png"
add(DI, "Line charts", "foundation", L + "In which month did Shop A first sell more bicycles than Shop B?", ["April", "March", "May", "February"], 0, "April: A 35, B 30. In March A sold 30 and B 35.", image=IMG)
add(DI, "Line charts", "foundation", L + "How many bicycles did Shop A sell in the five months?", ["150", "165", "140", "160"], 0, "20 + 25 + 30 + 35 + 40 = 150.", image=IMG)
add(DI, "Line charts", "foundation", L + "Over the five months, how many more bicycles did Shop B sell than Shop A?", ["15", "5", "10", "25"], 0, "B: 40 + 35 + 35 + 30 + 25 = 165; 165 − 150 = 15.", image=IMG)
add(DI, "Line charts", "foundation", L + "What was Shop B’s average monthly sale?", ["33", "30", "35", "32"], 0, "165 ÷ 5 = 33.", image=IMG)
add(DI, "Line charts", "foundation", L + "What was the difference between the two shops’ sales in March?", ["5", "0", "10", "15"], 0, "35 − 30 = 5.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Hotel room rates per night (a 10% tax is added to every bill)\n\n| Room | Rate (Nu.) |\n|---|---|\n| Single | 1,500 |\n| Double | 2,400 |\n| Family | 3,600 |\n\n")
add(DI, "Tables", "foundation", T + "What is the cost of a double room for 3 nights before tax?", ["Nu. 7,200", "Nu. 7,920", "Nu. 4,800", "Nu. 2,400"], 0, "3 × 2,400 = Nu. 7,200.")
add(DI, "Tables", "standard", T + "What is the cost of a double room for 3 nights including tax?", ["Nu. 7,920", "Nu. 7,200", "Nu. 7,440", "Nu. 8,200"], 0, "7,200 + 10% = Nu. 7,920.")
add(DI, "Tables", "foundation", T + "How much more does one family room cost per night than two single rooms?", ["Nu. 600", "Nu. 2,100", "Nu. 1,200", "Nu. 0"], 0, "3,600 − 2 × 1,500 = Nu. 600.")
add(DI, "Tables", "standard", T + "What is the bill for a single room for 2 nights including tax?", ["Nu. 3,300", "Nu. 3,000", "Nu. 3,150", "Nu. 1,650"], 0, "2 × 1,500 = 3,000; plus 10% = Nu. 3,300.")
add(DI, "Tables", "foundation", T + "What is the cost of a single room for 4 nights before tax?", ["Nu. 6,000", "Nu. 6,600", "Nu. 4,500", "Nu. 5,500"], 0, "4 × 1,500 = Nu. 6,000.")
add(DI, "Statistics basics", "foundation", "What is the mean of 15, 20, 25, 30 and 35?", ["25", "20", "30", "125"], 0,
    "125 ÷ 5 = 25.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "Eight values are arranged in order. The two middle values are 14 and 18. What is the median?", ["16", "14", "18", "32"], 0,
    "With an even number of values, the median is the mean of the two middle values: (14 + 18) ÷ 2 = 16.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mode of 4, 7, 4, 9, 7 and 4?", ["4", "7", "9", "5.8"], 0,
    "4 appears three times.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "foundation", "The average of 10 numbers is 30. If 5 is added to every number, what is the new average?", ["35", "30", "80", "50"], 0,
    "Adding the same amount to every value adds it to the average: 30 + 5 = 35.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "standard", "A runner’s lap times were 2, 2.5, 2, 3 and 2.5 minutes. What was the average lap time?", ["2.4 minutes", "2.5 minutes", "2.2 minutes", "12 minutes"], 0,
    "12 ÷ 5 = 2.4 minutes.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how Bhutan’s population changed from 1990 to 2025?", ["Line graph", "Pie chart", "Venn diagram", "Scatter graph"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what fraction of a home’s electricity goes to lighting, heating, cooking and other uses?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figure and answer the question.\n\nEvery column in the square has the same total. What is the missing number?", ["8", "9", "7", "6"], 0,
    "The first column adds to 8 + 5 + 7 = 20, so 3 + ? + 9 = 20 and ? = 8.", image="/papers/soma/b29-colgrid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a HEALTH NOTICE), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "འཕྲོད་བསྟེན་ བརྡ་ཁྱབ།\n"
       "ནད་ཡམས་ལས་ ཉེན་སྲུང་ འབད་ནིའི་དོན་ལུ་ ཁ་ལག་ མ་ཟ་བའི་ཧེ་མ་དང་ གསང་སྤྱོད་ལས་ ཐོན་ཞིནམ་ལས་ ལག་པ་ ཡི་ཚི་གིས་ "
       "སྐར་ཆ་ ༢༠ ཡར་ བཀྲུ་དགོ། འཐུང་ཆུ་ བསྐོལ་ཏེ་ འཐུང་དགོ། ཁོག་བཤལ་ ཉིན་ གཉིས་ལས་ ལྷག་པ་ཅིན་ སྨན་ཁང་ལུ་ "
       "འགྱོ་དགོ། — ཐིམ་ཕུ་ སྨན་ཁང་།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("བརྡ་ཁྱབ་འདི་ ག་གིས་ བཏོན་ཡི་ག?", "Who issued this notice?", ["ཐིམ་ཕུ་ སྨན་ཁང", "སློབ་གྲྭ", "རྒེད་འོག", "ཚོང་ཁང"], 0, "Thimphu hospital.", "foundation"),
    ("ལག་པ་ སྐར་ཆ་ ག་དེམ་ཅིག་ བཀྲུ་དགོཔ་སྨོ?", "For how many seconds should hands be washed?", ["༢༠", "༢", "༡༠", "༥"], 0, "At least 20 seconds.", "foundation"),
    ("ལག་པ་ ནམ་ བཀྲུ་དགོཔ་སྨོ?", "When should hands be washed?", ["ཁ་ལག་ མ་ཟ་བའི་ཧེ་མ་དང་ གསང་སྤྱོད་ལས་ ཐོན་ཞིནམ་ལས", "ཉལ་ཞིནམ་ལས་ རྐྱངམ་ཅིག", "ཉིན་མ་ རྐྱངམ་ཅིག", "ཆུ་ འཐུང་པའི་སྐབས་ རྐྱངམ་ཅིག"], 0, "Before eating and after using the toilet.", "standard"),
    ("འཐུང་ཆུ་ ག་དེ་སྦེ་ འཐུང་དགོཔ་སྨོ?", "How should drinking water be taken?", ["བསྐོལ་ཏེ", "གྲང་ཏོག་ཏོ་སྦེ", "ཀ་ར་ བཙུགས་ཏེ", "ཚྭ་ བཙུགས་ཏེ"], 0, "It should be boiled.", "foundation"),
    ("ནམ་ སྨན་ཁང་ལུ་ འགྱོ་དགོཔ་སྨོ?", "When should one go to the hospital?", ["ཁོག་བཤལ་ ཉིན་ གཉིས་ལས་ ལྷག་པ་ཅིན", "ལག་པ་ བཀྲུ་ཞིནམ་ལས", "ཁ་ལག་ ཟ་བའི་ཧེ་མ", "ཉིན་ལྟར"], 0, "If diarrhoea lasts more than two days.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b29-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("འཕྲོད་བསྟེན", "བདེ་ཐང", ["ན་ཚ", "སྡུག་བསྔལ", "དཀའ་ངལ"], "health"),
    ("ནད་ཡམས", "རིམས་ནད", ["སྨན", "བདེ་སྐྱིད", "ཁ་ལག"], "epidemic, infectious disease"),
    ("སྨན་བཅོས", "གསོ་བཅོས", ["ན་ཚ", "བཅོ་ཁ", "རྨ"], "medical treatment"),
    ("གཙང་སྦྲ", "གཙང་མ", ["བཙོག་པ", "རྙིངམ", "མི་གཙང"], "cleanliness, clean"),
    ("དོ་དམ", "འཛིན་སྐྱོང", ["ཡལ་བཞག", "བཀོ་བཞག", "བརྗེད་ངས"], "management, care"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁ་ཙ་ ཁོ་ ན་ཡི། ད་རེས་ ཁོ་ ______ སོ་ཡི།\n\n(Fill the blank with the opposite: “Yesterday he was SICK. Today he has got ___.”)",
    ["དྲག", "ན", "ཉལ", "རྒས"], 0, "The opposite of ན (be sick) is དྲག (get well).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཨ་ལོ་ ན་གཞོན་ ཨིན། ཨ་ཕི་ ______ ཨིན།\n\n(Fill the blank with the opposite: “The child is YOUNG. Grandmother is ___.”)",
    ["རྒས་པ", "ན་གཞོན", "ཆུང་ཀུ", "མཐོ་ཏོག་ཏོ"], 0, "The opposite of ན་གཞོན (young) is རྒས་པ (old).")
for w, o, wrong, en in [
    ("ཡོང་འབབ", "འགྲོ་སོང", ["ཁེ་ཕན", "དངུལ", "གླ་ཆ"], "income / expenditure"),
    ("ཉེན་ཁ", "བདེ་འཇགས", ["ཉེན་ཚབས", "གནོད་པ", "དཀའ་ངལ"], "danger / safety"),
    ("ནོར་བ", "ཏག་ཏག", ["འཛོལ་བ", "ནོར་འཁྲུལ", "སྐྱོན"], "wrong / correct"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ཨ་ཞང་གི་ ______ ན་ཡི།", "Uncle's ___ (neck) hurts.", ["མགུལ", "སྐེ", "མགོ", "ཁ"],
     "For an elder, the honorific of སྐེ (neck) is མགུལ."),
    ("བླམ་གྱི་ ______ ན་ཡི།", "The lama's ___ (tongue) hurts.", ["ལྗགས", "ལྕེ", "ཁ", "སོ"],
     "For a lama, the honorific of ལྕེ (tongue) is ལྗགས."),
    ("བླམ་གྱིས་ ང་བཅས་ཀྱི་ ཕྱག་རྟེན་ ______ ཡི།", "The lama ___ (accepted) our offering.", ["བཞེས", "ལེན", "ཐོབ", "འཛིན"],
     "When a lama takes or accepts something, the honorific verb is བཞེས."),
    ("རྒྱལ་པོ་ གཡུས་ནང་ ______ གནང་ཡི།", "His Majesty ___ (walked, toured on foot) in the village.", ["ཞབས་བཅག", "གོམ་པ", "འགྲོ་བ", "རྐང་ཐང"],
     "His Majesty's walk or tour on foot is called ཞབས་བཅག (honorific)."),
    ("ང་གི་ ______ ན་ཡི།", "My ___ (neck) hurts.", ["སྐེ", "མགུལ", "ཕྱག", "ཞབས"],
     "Honorific words are never used for oneself, so the plain word སྐེ is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nནད་ཡམས་______་ཉེན་ཁ།\n\n(Choose the correct genitive particle: “the danger of the epidemic”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “ནད་ཡམས” ends in ས, so: ནད་ཡམས་ཀྱི་ཉེན་ཁ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལས་ཁུངས་______་བརྡ་ཁྱབ་ བཏོན་ཡི།\n\n(Choose the correct ergative particle: “The office issued a notice.”)",
    ["ཀྱིས", "གིས", "གྱིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after ད, བ and ས. “ལས་ཁུངས” ends in ས, so: ལས་ཁུངས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆུ་ བཙོག་པ་ འཐུང་ ______ ནད་ ཕོག་ཡི།\n\n(Choose the correct word: “He fell ill BECAUSE OF drinking dirty water.”)",
    ["མི་ལས་བརྟེན", "རུང", "པ་ཅིན", "ནི་ཧེ་མ"], 0, "A cause (“because of”) is shown by ལས་བརྟེན: འཐུང་མི་ལས་བརྟེན།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “health” is correct?)", ["འཕྲོད་བསྟེན", "ཕྲོད་བསྟེན", "འཕྲོད་སྟེན", "འཕྲོད་བསྟན"], 0,
    "Health is spelt འཕྲོད་བསྟེན.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “doctor” is correct?)", ["ཨེམ་ཆི", "ཨེམ་ཅི", "ཨམ་ཆི", "ཨེམ་ཆིས"], 0,
    "Doctor is spelt ཨེམ་ཆི.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch29():
    from collections import Counter
    from fractions import Fraction as F
    t = 54.64  # REAL (ECB NC 2023)
    assert round(100 - t, 2) == 45.36 and round(2000 * t / 100) == 1093 and round(t - 50, 2) == 4.64 and 20 / 25 == .8
    q3, q4 = 4.70, 12.10  # REAL (NSB SEI Q4 2024)
    assert round(q4 - q3, 2) == 7.40 and round((q4 - q3) / q3 * 100) == 157 and round(q3 + q4, 2) == 16.80
    a, b = [20, 25, 30, 35, 40], [40, 35, 35, 30, 25]
    assert [i for i in range(5) if a[i] > b[i]][0] == 3 and sum(a) == 150 and sum(b) - sum(a) == 15 and sum(b) / 5 == 33 and b[2] - a[2] == 5
    assert 3 * 2400 == 7200 and round(7200 * 1.1) == 7920 and 3600 - 3000 == 600 and round(3000 * 1.1) == 3300 and 4 * 1500 == 6000
    assert sum([15, 20, 25, 30, 35]) / 5 == 25 and (14 + 18) / 2 == 16 and Counter([4, 7, 4, 9, 7, 4]).most_common(1)[0][0] == 4 and 12 / 5 == 2.4 and 20 - 3 - 9 == 8
    assert 11 + 11 - 1 == 21 and 400 * .025 == 10 and 500 / 1.25 == 400 and F(1, 6) - F(1, 12) == F(1, 12) and round(1800 * .9) == 1620
    assert chr(ord("K") + 3) == "N" and 56 + 36 == 92 and 135 * 3 == 405 and [x * x + y for x, y in [(2, 5), (3, 1), (4, 4), (7, 4)]] == [9, 10, 20, 53]
    assert sorted("LTOEBT") == sorted("BOTTLE") and (41 - 6 - 5) / 2 == 15 and F(2, 3) * F(3, 4) * 160 == 80 and 84 // 7 * 4 == 48 and .1 * .5 * 400 < 25
    assert (90 - 135) % 360 == 315 and 31 % 7 == 3 and 5 * 4 // 2 == 10
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7


check_batch29()

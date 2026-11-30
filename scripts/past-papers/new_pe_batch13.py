# PE batch 13 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a DIALOGUE,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the 2005 census age pie chart, the tourism SDF table and their questions use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-13"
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
           "Zero seems so simple that it is hard to imagine arithmetic without it, yet for most of history people managed "
           "without a symbol for nothing. The Babylonians, more than 2,000 years ago, used a mark to show an empty place in "
           "their numbers, much as we use the 0 in 205 to show that there are no tens. But they did not treat that mark as a "
           "number in its own right.\n\n"
           "That step was taken in India. In 628 CE the mathematician Brahmagupta wrote down rules for calculating with zero: "
           "a number added to zero stays the same, and a number multiplied by zero becomes zero. His rules for dividing by zero "
           "were less successful — a puzzle that mathematicians still handle with care.\n\n"
           "The Indian numerals, with zero among them, spread to the Arab world and then to Europe, helped by the Italian "
           "mathematician Fibonacci’s book of 1202. Merchants soon found that they could add up their accounts far faster than "
           "with Roman numerals, which have no zero at all.\n\n")
PQ = [
    ("How did the Babylonians use their mark for an empty place?", ["To show an empty place in a number, but not as a number itself", "As a number that could be added and multiplied", "To show negative numbers", "To mark the end of a sentence"], 0,
     "They used it to show an empty place, “but they did not treat that mark as a number in its own right.”"),
    ("Which of these is one of Brahmagupta’s rules described in the passage?", ["A number multiplied by zero becomes zero", "A number added to zero becomes zero", "Zero divided by any number is one", "Zero is larger than one"], 0,
     "“A number multiplied by zero becomes zero.” A number added to zero stays the same."),
    ("The phrase “less successful” in the second paragraph refers to Brahmagupta’s rules for", ["dividing by zero", "adding to zero", "multiplying by zero", "writing the symbol 0"], 0,
     "“His rules for dividing by zero were less successful.”"),
    ("According to the passage, why did merchants welcome the new numerals?", ["They could add up their accounts much faster", "Roman numerals were forbidden", "The new numerals were easier to carve in stone", "Fibonacci was a merchant"], 0,
     "“Merchants soon found that they could add up their accounts far faster than with Roman numerals.”"),
    ("Which of the following is the best title for the passage?", ["How Zero Became a Number", "The Life of Fibonacci", "Babylonian Writing", "Why Roman Numerals Are Better"], 0,
     "The passage traces zero from a Babylonian placeholder to an Indian number that spread to Europe."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b13-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "The scissors ______ on the table.", ["are", "is", "was", "has"], 0,
    "“Scissors” is a plural noun (like trousers), so it takes a plural verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "If water is heated to 100 °C at sea level, it ______.", ["boils", "boiled", "would boil", "will have boiled"], 0,
    "A general truth uses the zero conditional: present tense in both parts.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "He apologised ______ being late for the meeting.", ["for", "of", "about", "to"], 0,
    "“Apologise for” something.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "This is the ______ film I have ever seen.", ["best", "better", "good", "most good"], 0,
    "“Ever” compares with all others, so the superlative “best” is needed.")
add(ENG, "Grammar", "standard", "Which of these questions is written correctly?", ["Where does your brother work?", "Where your brother works?", "Where does your brother works?", "Where do your brother work?"], 0,
    "In a question the helper “does” comes before the subject, and the main verb stays in its base form: “work”.")

add(ENG, "Vocabulary", "foundation", "Which of the following makes a correct distinction between “desert” and “dessert”?",
    ["A desert is a dry, sandy region; a dessert is a sweet dish eaten after a meal.", "A dessert is a dry region; a desert is a sweet dish.", "Both mean a sweet dish.", "Both mean a dry region."], 0,
    "Remember: dessert has two s’s, like “strawberry sundae”.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “vivid” is correct?",
    ["She gave a vivid description of the tshechu, full of colour and music.", "The vivid road was closed for repairs.", "He vivided the letter quickly.", "The meeting was so vivid that everyone fell asleep."], 0,
    "Vivid means producing clear, lively pictures in the mind.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “philanthropist” mean?", ["A person who gives money and help to others", "A person who collects stamps", "A person who studies plants", "A person who dislikes others"], 0,
    "A philanthropist works to help others, often by giving money.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The old bridge was closed because it was ______; engineers feared it would collapse.", ["unstable", "sturdy", "beautiful", "busy"], 0,
    "Unstable means likely to give way or fall.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person who studies the stars and planets”.", ["Astronomer", "Astrologer", "Geologist", "Astronaut"], 0,
    "An astronomer studies stars and planets scientifically; an astronaut travels in space.")

for sent, right, wrong, exp in [
    ("The villagers gave the visitors a CORDIAL welcome.", "warm and friendly", ["cold", "short", "formal"], "Cordial means warm and friendly."),
    ("He made a FUTILE attempt to stop the flood.", "useless", ["brave", "successful", "careful"], "Futile means having no useful result."),
    ("The judge’s decision seemed ARBITRARY.", "based on random choice", ["fair", "carefully reasoned", "kind"], "Arbitrary means based on personal whim rather than reason."),
    ("The festival attracted a MULTITUDE of people.", "large number", ["small group", "few", "family"], "A multitude is a very large number."),
    ("The monk spoke in a SOLEMN voice.", "serious", ["cheerful", "loud", "rude"], "Solemn means formal and serious."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("arrive", "depart", ["reach", "come", "land"], "To arrive is to reach a place; to depart is to leave."),
    ("cautious", "reckless", ["careful", "wary", "alert"], "Cautious means careful to avoid danger."),
    ("voluntary", "compulsory", ["willing", "optional", "free"], "Voluntary means done by choice; compulsory means required."),
    ("rough", "smooth", ["uneven", "coarse", "bumpy"], "A rough surface is uneven; a smooth one is even."),
    ("ignorant", "knowledgeable", ["unaware", "uninformed", "untaught"], "Ignorant means lacking knowledge."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("arrive", "rough") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Karma is 12th from the front of a queue of 30 people. What is his position from the back?", ["19th", "18th", "20th", "17th"], 0,
    "30 − 12 + 1 = 19th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Of five boxes, A is heavier than B. C is lighter than D but heavier than A. E is the lightest. Which box is the heaviest?", ["D", "C", "A", "B"], 0,
    "D > C > A > B > E.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A number is decreased by 20% to give 240. What was the number?", ["300", "288", "260", "320"], 0,
    "240 is 80% of the number: 240 ÷ 0.8 = 300.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "standard", "Bhutan’s Constitution requires at least 60% of the country to remain under forest. If a region has 2,500 km² of land, at least how much must stay forested to meet the same share?", ["1,500 km²", "1,000 km²", "1,600 km²", "600 km²"], 0,
    "60% of 2,500 = 1,500 km². (The 60% minimum is in Article 5 of the Constitution of Bhutan.)", parent=(2010, "In a class of 125 students"))
add(A, "Rates and cost", "foundation", "A taxi charges Nu. 50 to start plus Nu. 20 per kilometre. What is the fare for 12 km?", ["Nu. 290", "Nu. 240", "Nu. 260", "Nu. 300"], 0,
    "50 + 12 × 20 = 50 + 240 = Nu. 290.")
add(A, "Rates and cost", "standard", "What sum of money earns Nu. 1,800 simple interest in 3 years at 6% per year?", ["Nu. 10,000", "Nu. 9,000", "Nu. 12,000", "Nu. 5,400"], 0,
    "Sum = 1,800 × 100 ÷ (6 × 3) = Nu. 10,000.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nC  F  J  O  ?", ["U", "T", "V", "S"], 0,
    "The gaps grow: +3, +4, +5, +6. O (15) + 6 = U (21).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which pair of letters comes next in the series?\n\nAB  BD  CF  DH  ?", ["EJ", "EI", "FJ", "EK"], 0,
    "The first letters go A, B, C, D, E; the second letters go B, D, F, H, J (every other letter).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n1, 1, 2, 6, 24, ?", ["120", "48", "96", "144"], 0,
    "Multiply by 1, 2, 3, 4, then 5: 24 × 5 = 120.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n5, 9, 17, 33, 65, ?", ["129", "130", "97", "128"], 0,
    "Each term is doubled and 1 is taken away: 65 × 2 − 1 = 129.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 5 = 24\n2, 6 = 16\n4, 4 = 32\nthen 5, 1 = ?", ["30", "26", "36", "25"], 0,
    "Rule: add the numbers and multiply by the first. 3 × 8 = 24, 2 × 8 = 16, 4 × 8 = 32, so 5 × 6 = 30.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nGlove is to hand as sock is to:", ["Foot", "Shoe", "Leg", "Toe"], 0,
    "A glove covers a hand; a sock covers a foot.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\n9 is to 3 as 64 is to:", ["8", "4", "16", "32"], 0,
    "3 is the square root of 9, and 8 is the square root of 64.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters CTAJKE, you get the name of an item of:", ["Clothing", "Fruit", "Furniture", "Transport"], 0,
    "CTAJKE unscrambles to JACKET.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out?", ["Kilogram", "Kilometre", "Metre", "Centimetre"], 0,
    "Kilometre, metre and centimetre measure length; kilogram measures mass.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All doctors are educated. No educated person is dishonest.\n\nConclusion: No doctor is dishonest.\n\nJudging only from the statements, which is true?",
    ["The conclusion follows", "The conclusion does not follow", "The statements contradict each other", "Nothing can be said"], 0,
    "Every doctor is educated, and no educated person is dishonest, so no doctor can be dishonest.")
add(A, "Logical puzzles", "advanced", "Dorji has 10 coins, some worth Nu. 5 and the rest worth Nu. 10. Together they are worth Nu. 70. How many Nu. 10 coins does he have?", ["4", "6", "5", "3"], 0,
    "If all 10 were Nu. 5 coins they would make Nu. 50; each Nu. 10 coin adds 5 more, and 20 more is needed, so 4 coins.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many two-digit numbers have digits that add up to 5?", ["5", "4", "6", "10"], 0,
    "14, 23, 32, 41 and 50.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 1/2 of 1/3 of 1/4 of 240?", ["10", "20", "40", "5"], 0,
    "1/4 of 240 = 60; 1/3 of 60 = 20; 1/2 of 20 = 10.", parent=(2010, "What is 1/4 of half of 1/5 of 200?"))
add(A, "Ratio and proportion", "standard", "A and B share a profit in the ratio 3 : 7. B gets Nu. 2,800 more than A. What is the total profit?", ["Nu. 7,000", "Nu. 4,000", "Nu. 9,800", "Nu. 2,800"], 0,
    "The difference is 4 parts = 2,800, so one part = 700 and the total (10 parts) = Nu. 7,000.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "foundation", "If a > 0, compare Column A and Column B.\n\nColumn A: a + 1\nColumn B: a − 1", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "For any number a, a + 1 is 2 more than a − 1.", parent=(2010, "If y > 2, compare Column A and Column B."))
add(A, "Directions", "standard", "Walking home in the evening, Karma sees the sun setting behind him. In which direction is he walking?", ["East", "West", "North", "South"], 0,
    "The sun sets in the west; if it is behind him, he is walking east.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "If 1 March is a Friday, what day of the week is 1 April of the same year?", ["Monday", "Sunday", "Tuesday", "Friday"], 0,
    "March has 31 days = 4 weeks and 3 days; Friday + 3 days = Monday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following best describes the difference between assets and liabilities?",
    ["Assets are what a person or business owns; liabilities are what it owes.", "Assets are debts; liabilities are savings.", "Both mean money in the bank.", "Assets are taxes; liabilities are profits."], 0,
    "A house or savings are assets; a loan to be repaid is a liability.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nWhat will Figure 5 look like?",
    ["Five black circles", "Five white circles", "Four black circles", "Six white circles"], 0,
    "Each figure has one more circle, and the colour changes each time (black, white, black, white), so Figure 5 has five black circles.", image="/papers/soma/b13-dots.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
PR = "Study the pie chart (real figures; source: National Statistics Bureau) and answer the question.\n\n"
IMG = "/papers/soma/b13-ages.png"
SRC = " Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005."
add(DI, "Pie charts", "foundation", PR + "About what percentage of the population was aged 0–14 in 2005?", ["33%", "62%", "5%", "25%"], 0, "209,959 ÷ 634,982 × 100 ≈ 33.1%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", PR + "How many more people were aged 15–64 than 0–14?", ["185,319", "175,319", "365,533", "195,319"], 0, "395,278 − 209,959 = 185,319." + SRC, image=IMG)
add(DI, "Pie charts", "standard", PR + "About what angle at the centre does the “65 years and over” slice make?", ["17°", "5°", "30°", "47°"], 0, "29,745 ÷ 634,982 × 360° ≈ 16.9°." + SRC, image=IMG)
add(DI, "Pie charts", "advanced", PR + "Children (0–14) and older people (65 and over) are often called dependants. About how many dependants were there for every 100 people aged 15–64?", ["61", "53", "33", "39"], 0, "(209,959 + 29,745) ÷ 395,278 × 100 ≈ 60.6." + SRC, image=IMG)
add(DI, "Pie charts", "standard", PR + "The same census found that 30.9% of people lived in towns. About how many people was that?", ["196,000", "209,000", "122,000", "439,000"], 0, "30.9% of 634,982 ≈ 196,209 ≈ 196,000." + SRC + " (urban share: 30.9%)", image=IMG)
TS = ("Study the table (real figures; source: Department of Tourism) and answer the question.\n\n"
      "The table shows Bhutan’s Sustainable Development Fee (SDF), paid by tourists for each night of their stay, as announced in 2023.\n\n"
      "| Visitor | SDF per person per night |\n|---|---|\n| International tourist, adult | USD 100 |\n| International tourist, child aged 6 to under 12 | USD 50 |\n"
      "| Child under 6 | No fee |\n| Indian national | Nu. 1,200 |\n\n")
SRC = " Source: Department of Tourism press release (2023); CNBC; Skift."
add(DI, "Tables", "standard", TS + "A family from Australia — two adults and a child aged 8 — stays for 5 nights. How much SDF do they pay in total?", ["USD 1,250", "USD 1,500", "USD 1,000", "USD 250"], 0, "Per night: 100 + 100 + 50 = USD 250; × 5 nights = USD 1,250." + SRC)
add(DI, "Tables", "foundation", TS + "An Indian couple stays for 3 nights. How much SDF do they pay in total?", ["Nu. 7,200", "Nu. 3,600", "Nu. 2,400", "Nu. 6,000"], 0, "2 people × Nu. 1,200 × 3 nights = Nu. 7,200." + SRC)
add(DI, "Tables", "foundation", TS + "Before the 2023 change, an international adult paid USD 200 per night. By what percentage was the fee cut?", ["50%", "100%", "25%", "200%"], 0, "(200 − 100) ÷ 200 × 100 = 50%." + SRC)
add(DI, "Tables", "foundation", TS + "An international adult tourist paid USD 700 in SDF. How many nights did she stay?", ["7", "70", "14", "5"], 0, "700 ÷ 100 = 7 nights." + SRC)
add(DI, "Tables", "standard", TS + "An international family — two adults, a 10-year-old and a 4-year-old — stays for 2 nights. How much SDF do they pay?", ["USD 500", "USD 600", "USD 700", "USD 400"], 0, "Per night: 100 + 100 + 50 + 0 = USD 250; × 2 = USD 500." + SRC)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b13-subjects.png"
add(DI, "Bar charts", "foundation", B + "How many students chose an optional subject altogether?", ["250", "240", "260", "230"], 0, "45 + 60 + 35 + 80 + 30 = 250.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What percentage of the students chose IT?", ["32%", "80%", "30%", "25%"], 0, "80 ÷ 250 × 100 = 32%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of students choosing Geography to those choosing History?", ["12 : 7", "7 : 12", "6 : 5", "2 : 1"], 0, "60 : 35 = 12 : 7.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many more students chose IT than Economics?", ["35", "45", "25", "20"], 0, "80 − 45 = 35.", image=IMG)
add(DI, "Bar charts", "standard", B + "If 20% of the IT students moved to Economics, how many students would Economics have?", ["61", "65", "64", "56"], 0, "20% of 80 = 16; 45 + 16 = 61.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b13-plant.png"
add(DI, "Line charts", "foundation", L + "How much did the plant grow from week 1 to week 6?", ["19 cm", "21 cm", "23 cm", "17 cm"], 0, "21 − 2 = 19 cm.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the plant’s average growth per week over the five weeks?", ["3.8 cm", "3.5 cm", "4.2 cm", "19 cm"], 0, "19 cm ÷ 5 weeks = 3.8 cm per week.", image=IMG)
add(DI, "Line charts", "foundation", L + "In which week was the plant first taller than 10 cm?", ["Week 4", "Week 3", "Week 5", "Week 2"], 0, "Week 3: 9 cm; week 4: 14 cm.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two weeks did the plant grow the most?", ["Weeks 3 and 4", "Weeks 4 and 5", "Weeks 2 and 3", "Weeks 5 and 6"], 0, "Growth: 3, 4, 5, 4, 3 cm. The most (5 cm) was from week 3 to week 4.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the mean of 7, 7, 8, 9 and 14?", ["9", "8", "7", "10"], 0,
    "Total = 45; 45 ÷ 5 = 9.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "What is the median of 15, 3, 9, 21, 6 and 12?", ["10.5", "9", "12", "11"], 0,
    "In order: 3, 6, 9, 12, 15, 21. The median is (9 + 12) ÷ 2 = 10.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "A shop sold 120 items on Monday, 150 on Tuesday and 90 on Wednesday. How many must it sell on Thursday to average 120 items a day over the four days?", ["120", "100", "140", "90"], 0,
    "It needs 4 × 120 = 480 in all; 480 − (120 + 150 + 90) = 120.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a country’s land is forest, farmland and other land?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of a whole are best shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best compares the monthly rainfall of Paro and Gelephu over the same twelve months?", ["A line graph with two lines", "Two separate pie charts", "A single bar for each town", "A Venn diagram"], 0,
    "Two lines on one graph show both towns changing month by month and let them be compared.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nWhich number replaces the question mark?", ["12", "27", "11", "18"], 0,
    "In each row the third number is the sum of the first two: 2 + 5 = 7, 4 + 6 = 10, so 3 + 9 = 12.", image="/papers/soma/b13-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a DIALOGUE), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("གཏམ་གླེང་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the conversation and answer the question.)\n\n"
       "ཀརྨ། པདྨ་ ཁྱོད་ ནངས་པ་ ག་ཏེ་ འགྱོ་ནི་ཨིན་ན?\n"
       "པདྨ། ང་ ནངས་པ་ ཨ་པ་དང་ཅིག་ཁར་ སྤ་རོ་ སྟག་ཚང་ལུ་ འགྱོ་ནི་ཨིན།\n"
       "ཀརྨ། ལམ་ ག་དེམ་ཅིག་ རིངམ་ཨིན་ན?\n"
       "པདྨ། ཨ་པ་གིས་ སླབ་མི་ལྟར་ གྱེན་ ཆུ་ཚོད་ གསུམ་ ཕར་ འགྱོ་དགོཔ་ཨིན་ཟེར།\n"
       "ཀརྨ། འ་ནི་ཨིན་པ་ཅིན་ ཆུ་དང་ ཁ་ལག་ ལེགས་ཤོམ་སྦེ་ འབག་འགྱོ།\n"
       "པདྨ། བཀའ་དྲིན་ཆེ། ང་ ལོག་འོངམ་ད་ ཁྱོད་ལུ་ པར་ སྟོན་གེ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("པདྨ་ ནངས་པ་ ག་ཏེ་ འགྱོ་ནི་ཨིན་ན?", "Where is Pema going tomorrow?", ["སྟག་ཚང", "ཐིམ་ཕུ", "སྤུ་ན་ཁ", "བུམ་ཐང"], 0, "Pema is going to Taktshang in Paro.", "foundation"),
    ("པདྨ་ ག་དང་ཅིག་ཁར་ འགྱོ་ནི་ཨིན་ན?", "With whom is Pema going?", ["ཨ་པ", "ཨ་མ", "ཀརྨ", "སློབ་དཔོན"], 0, "She is going with her father (ཨ་པ་དང་ཅིག་ཁར).", "foundation"),
    ("གྱེན་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ འགྱོ་དགོཔ་སྨོ?", "How many hours of uphill walking are needed?", ["གསུམ", "གཉིས", "ལྔ", "གཅིག"], 0, "About three hours uphill (ཆུ་ཚོད་ གསུམ).", "foundation"),
    ("ཀརྨ་གིས་ ག་ཅི་ འབག་འགྱོ་ ཟེར་ སླབ་ཅི་ག?", "What did Karma tell Pema to take?", ["ཆུ་དང་ ཁ་ལག", "པར་ཆས", "དངུལ", "དེབ"], 0, "Karma says to take water and food.", "standard"),
    ("པདྨ་གིས་ ལོག་འོངམ་ད་ ག་ཅི་ འབད་ནི་ཨིན་ན?", "What will Pema do when she comes back?", ["ཀརྨ་ལུ་ པར་ སྟོན་ནི", "ཀརྨ་ལུ་ ཁ་ལག་ བྱིན་ནི", "སྟག་ཚང་ལུ་ ལོག་འགྱོ་ནི", "ཨ་པ་ལུ་ དངུལ་ ཞུ་ནི"], 0, "She will show Karma the photos (པར་ སྟོན་གེ).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b13-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("དགའ་ཚོར", "དགའ་སྤྲོ", ["སྐྱོ་བ", "ཁོང་ཁྲོ", "འཇིགས་སྣང"], "joy"),
    ("ཨམ་སྲུ", "ཆུང་མ", ["ཨམ་ཆུང", "བུམོ", "ཨ་ཞང"], "wife"),
    ("ཁ་ལག", "ཟས", ["ཆུ", "གོ་ལ", "དངུལ"], "food"),
    ("ཡུལ་ཁམས", "རྒྱལ་ཁབ", ["གྲོང་གསེབ", "ཁྱིམ", "ཞིང་ཁ"], "country"),
    ("ཨ་རྟག", "རྟག་པར", ["ནམ་རྐྱང", "ད་ལྟོ", "ནམ་ཡང་མེན"], "always"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nལྟག་ཕྱོགས་ལུ་ ཁང་མིག་ཡོད། ______ ཕྱོགས་ལུ་ ཚོང་ཁང་ཡོད།\n\n(Fill the blank with the opposite: “The rooms are UPSTAIRS. The shops are ___.”)",
    ["གཤམ", "ལྟག", "གཡས", "གཡོན"], 0, "The opposite of ལྟག (above) is གཤམ (below).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ གཡས་ལག་ལུ་ སྨྱུ་གུ་ བཟུང་ཡི། ______ ལག་ལུ་ དེབ་ བཟུང་ཡི།\n\n(Fill the blank with the opposite: “He held a pen in his RIGHT hand and a book in his ___ hand.”)",
    ["གཡོན", "གཡས", "སྟེང", "འོག"], 0, "The opposite of གཡས (right) is གཡོན (left).")
for w, o, wrong, en in [
    ("ཐོག་མ", "མཇུག", ["འགོ", "དབུས", "བར"], "beginning / end"),
    ("སྐྱེ", "འཆི", ["འཚོ", "རྒས", "ན"], "be born / die"),
    ("ཞི", "དྲག", ["དལ", "བཟང", "དུལ"], "peaceful / fierce"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ཨ་ཞང་གི་ ______ ན་ཏེ་ སྨན་ཁང་ལུ་ བྱོན་ཡི།", "Uncle's ___ (eye) hurt, so he went to hospital.", ["སྤྱན", "མིག", "སྙན", "ཞལ"],
     "For an elder, the honorific of མིག (eye) is སྤྱན."),
    ("མི་སེར་ཚུ་གིས་ རྒྱལ་པོ་གི་ ______ ཉན་ཡི།", "The people listened to the King's ___ (address).", ["བཀའ་སློབ", "སླབ", "གཏམ", "སྐད"],
     "His Majesty's address is called བཀའ་སློབ."),
    ("ཨ་པ་གིས་ ན་བཟའ་ ______ ཡི།", "Father ___ (put on) his clothes.", ["གསོལ", "གྱོན", "བཀབ", "བྱིན"],
     "For a respected elder, the honorific of put on clothes (གྱོན) is གསོལ."),
    ("ང་ ནངས་པ་ ཨ་ཞང་གི་ ཁྱིམ་ལུ་ ______ ནི་ཨིན།", "Tomorrow I will ___ (come) to uncle's house.", ["འོང", "ཕེབས", "བྱོན", "གཤེགས"],
     "Honorific verbs are never used for oneself, so the plain verb འོང is correct."),
    ("ང་གིས་ ཁ་ཙ་ རྫོང་བདག་ལུ་ ______ ཡི།", "Yesterday I ___ (met) the Dzongdag.", ["མཇལ", "ཕྲད", "ཐུག", "གཟིགས"],
     "Meeting a higher person takes the humble verb མཇལ."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆབ་སྲིད་______་ཚོགས་པ།\n\n(Choose the correct genitive particle: “political party”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after བ, ད and ས. “ཆབ་སྲིད” ends in ད, so: ཆབ་སྲིད་ཀྱི་ཚོགས་པ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཀུན་ཕེལ་______་ཇ་ བཙོས་ཡི།\n\n(Choose the correct ergative particle: “Kuenphel made tea.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, ར, ལ and མ. “ཀུན་ཕེལ” ends in ལ, so: ཀུན་ཕེལ་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཐིམ་ཕུ་ སྤ་རོ་ ______ ཆེ།\n\n(Choose the correct word: “Thimphu is bigger THAN Paro.”)",
    ["ལས", "ལུ", "དང", "གི"], 0, "Comparison (“than”) is shown by ལས: སྤ་རོ་ལས་ ཆེ།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “sky” is correct?)", ["ནམ་མཁའ", "ནམ་ཁ", "ནམས་མཁའ", "ནམ་མཁར"], 0,
    "The correct spelling is ནམ་མཁའ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the greeting “Tashi Delek” is correct?)", ["བཀྲ་ཤིས་བདེ་ལེགས", "བཀྲ་ཤིས་བདེ་ལེག", "བཀྲ་ཤིས་བད་ལེགས", "བཀྲ་ཤིས་བདེ་ལེགསཔ"], 0,
    "The correct spelling is བཀྲ་ཤིས་བདེ་ལེགས.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch13():
    from collections import Counter
    from fractions import Fraction as F
    a, b, c, tot = 209959, 395278, 29745, 634982  # REAL (NSB PHCB 2005)
    assert a + b + c == tot and round(a / tot * 100) == 33 and b - a == 185319 and round(c / tot * 360) == 17 and round((a + c) / b * 100) == 61
    assert round(tot * .309, -3) == 196000
    assert (100 + 100 + 50) * 5 == 1250 and 2 * 1200 * 3 == 7200 and (200 - 100) / 200 == .5 and 700 / 100 == 7 and (100 + 100 + 50 + 0) * 2 == 500
    s = [45, 60, 35, 80, 30]
    assert sum(s) == 250 and 80 / 250 == .32 and F(60, 35) == F(12, 7) and 80 - 45 == 35 and 45 + .2 * 80 == 61
    h = [2, 5, 9, 14, 18, 21]; g = [h[i + 1] - h[i] for i in range(5)]
    assert h[-1] - h[0] == 19 and 19 / 5 == 3.8 and [i + 1 for i, v in enumerate(h) if v > 10][0] == 4 and g.index(max(g)) == 2 and g.count(max(g)) == 1
    assert sum([7, 7, 8, 9, 14]) / 5 == 9 and (9 + 12) / 2 == 10.5 and 480 - 360 == 120 and 3 + 9 == 12
    assert 30 - 12 + 1 == 19 and round(240 / .8) == 300 and 2500 * .6 == 1500 and 50 + 12 * 20 == 290 and 1800 * 100 / 18 == 10000
    assert chr(ord("O") + 6) == "U" and "".join(chr(65 + i) + chr(66 + 2 * i) for i in range(5))[-2:] == "EJ" and 24 * 5 == 120 and 65 * 2 - 1 == 129
    assert [x * (x + y) for x, y in [(3, 5), (2, 6), (4, 4), (5, 1)]] == [24, 16, 32, 30] and sorted("CTAJKE") == sorted("JACKET")
    assert [n for n in range(10, 100) if n // 10 + n % 10 == 5] == [14, 23, 32, 41, 50] and 240 / 4 / 3 / 2 == 10 and 2800 / 4 * 10 == 7000
    x10 = 4; assert 5 * (10 - x10) + 10 * x10 == 70
    days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]; assert days[(4 + 31) % 7] == "Mon"
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 10


check_batch13()

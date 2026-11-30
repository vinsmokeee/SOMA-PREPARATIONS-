# PE batch 9 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a STORY,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-9"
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
           "When a honeybee finds a rich patch of flowers, she returns to the hive and performs a curious dance on the "
           "honeycomb. She runs in a straight line while waggling her body, then circles back and repeats the run, again and "
           "again. For centuries beekeepers saw this behaviour without understanding it.\n\n"
           "The Austrian scientist Karl von Frisch spent decades decoding the dance, work for which he shared the Nobel Prize "
           "in 1973. He showed that the direction of the waggle run tells other bees where to fly: the angle of the run, "
           "measured from straight up on the comb, matches the angle between the food and the sun. The length of the run tells "
           "them how far to go — the longer the waggle, the farther the flowers.\n\n"
           "Not every scientist was convinced at first. Some argued that bees simply followed the smell of the flowers on the "
           "dancer’s body. Later experiments, including tests with robot bees, showed that the dance itself carries the "
           "message, although smell helps the bees find the exact spot once they arrive.\n\n")
PQ = [
    ("According to the passage, what does the length of the waggle run tell other bees?", ["How far away the flowers are", "Which direction to fly", "How many flowers there are", "What colour the flowers are"], 0,
     "“The length of the run tells them how far to go — the longer the waggle, the farther the flowers.”"),
    ("How does the dancing bee show the direction of the food?", ["The angle of her run from straight up matches the angle between the food and the sun", "She points her head at the flowers", "She dances only on sunny days", "She repeats the run once for each kilometre"], 0,
     "“The angle of the run, measured from straight up on the comb, matches the angle between the food and the sun.”"),
    ("The word “decoding” in the second paragraph most nearly means", ["working out the meaning of", "recording on film", "copying exactly", "putting a stop to"], 0,
     "To decode is to discover the meaning of a message or signal."),
    ("What did some scientists argue at first?", ["Bees followed the smell of the flowers on the dancer’s body", "Bees cannot see the sun", "The dance was only a game", "Robot bees could not dance"], 0,
     "“Some argued that bees simply followed the smell of the flowers on the dancer’s body.”"),
    ("Which conclusion is best supported by the passage?", ["The dance carries the message, and smell helps the bees find the exact spot", "Smell alone guides bees to flowers", "Bees dance only to entertain the hive", "Von Frisch’s ideas were proved wrong by robot bees"], 0,
     "The last paragraph says the dance carries the message, while smell helps once they arrive."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b9-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "You ______ wear a helmet when riding a motorbike; it is the law.", ["must", "may", "might", "could"], 0,
    "“Must” expresses an obligation, such as a legal rule.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The letter ______ by the clerk yesterday.", ["was posted", "posted", "has posted", "is posting"], 0,
    "The letter received the action yesterday, so the past passive is used: “was posted”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "After years on the farm, he is accustomed ______ hard work.", ["to", "with", "for", "at"], 0,
    "“Accustomed” is followed by “to”.")
add(ENG, "Grammar", "advanced", FILL + "I would have come to the party if you ______ me.", ["had invited", "invited", "have invited", "would invite"], 0,
    "An unreal past condition takes the past perfect: “if you had invited me, I would have come”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", "Which of these sentences is punctuated correctly?", ["Pema, who lives in Paro, is a nurse.", "Pema who lives in Paro, is a nurse.", "Pema, who lives in Paro is a nurse.", "Pema who, lives in Paro is a nurse."], 0,
    "Extra information about a named person is enclosed by a pair of commas.")

add(ENG, "Vocabulary", "foundation", "Which of the following makes a correct distinction between “lose” and “loose”?",
    ["“Lose” means to be unable to find or to fail to win; “loose” means not tight.", "“Loose” means to fail to win; “lose” means not tight.", "Both mean not tight.", "Both mean to fail to win."], 0,
    "You may lose your keys; a loose button may fall off.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “pensive” is correct?",
    ["She sat by the window in a pensive mood, thinking about her results.", "The pensive bus left the station early.", "He pensived the money into the bank.", "The soup was too pensive to drink."], 0,
    "Pensive means deep in serious thought.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “cartographer” mean?", ["A person who makes maps", "A person who drives carts", "A person who draws cartoons", "A person who repairs cars"], 0,
    "A cartographer draws or produces maps.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "After months without rain, the land was ______.", ["parched", "flooded", "fertile", "frozen"], 0,
    "Parched means dried out by heat and lack of rain.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "advanced", "Choose one word for: “government by a small group of powerful people”.", ["Oligarchy", "Monarchy", "Democracy", "Anarchy"], 0,
    "Oligarchy is rule by a few; monarchy by one ruler; democracy by the people; anarchy is the absence of government.")

for sent, right, wrong, exp in [
    ("The thief was APPREHENDED near the border.", "arrested", ["released", "warned", "hidden"], "To apprehend a suspect is to arrest him."),
    ("His remarks were IRRELEVANT to the discussion.", "not connected", ["important", "rude", "helpful"], "Irrelevant means not connected with the matter in hand."),
    ("She has an INNATE talent for music.", "natural", ["learnt", "weak", "hidden"], "Innate means present from birth."),
    ("The committee will DELIBERATE on the proposal.", "discuss carefully", ["reject quickly", "vote", "ignore"], "To deliberate is to think about or discuss something carefully."),
    ("The road became TREACHEROUS after the snowfall.", "dangerous", ["crowded", "beautiful", "closed"], "Treacherous roads are full of hidden dangers."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("include", "exclude", ["contain", "involve", "cover"], "To include is to make something part of a group; to exclude is to leave it out."),
    ("artificial", "natural", ["false", "man-made", "synthetic"], "Artificial means made by people, not by nature."),
    ("rare", "common", ["scarce", "unusual", "uncommon"], "Rare means not found often."),
    ("courageous", "cowardly", ["brave", "bold", "daring"], "Courageous means brave."),
    ("ascend", "descend", ["climb", "rise", "mount"], "To ascend is to go up; to descend is to go down."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("include", "ascend") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a queue, Tashi is 14th from the front and there are 9 people behind him. How many people are in the queue?", ["23", "22", "24", "25"], 0,
    "14 people up to and including Tashi, plus 9 behind him: 14 + 9 = 23.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Five buildings stand in a row. The shop is at the left end and the hospital at the right end. The post office is to the left of the school, and the bank is to the right of the school. Which building is in the middle?", ["School", "Bank", "Post office", "Shop"], 0,
    "The middle three places hold the post office, school and bank in that order, so the school is in the middle.", parent=(2010, "Four defenders, A, B, C and D"))
add(A, "Percentages", "standard", "A school has 800 students. 35% are in the lower classes, and 40% of the rest are in the middle classes. How many students are in the middle classes?", ["208", "320", "280", "192"], 0,
    "The rest = 65% of 800 = 520; 40% of 520 = 208.", parent=(2010, "In a class of 125 students"))
add(A, "Percentages", "foundation", "After a 10% discount, a bag costs Nu. 1,350. What was its marked price?", ["Nu. 1,500", "Nu. 1,485", "Nu. 1,450", "Nu. 1,215"], 0,
    "Nu. 1,350 is 90% of the marked price: 1,350 ÷ 0.9 = Nu. 1,500.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "advanced", "A is 25% more than B. By what percentage is B less than A?", ["20%", "25%", "15%", "30%"], 0,
    "If B = 100, A = 125. B is 25 less than A: 25 ÷ 125 × 100 = 20%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "standard", "A shopkeeper marks a shirt 25% above its cost and then gives a 10% discount. What is his profit percentage?", ["12.5%", "15%", "10%", "35%"], 0,
    "1.25 × 0.90 = 1.125 of the cost: a profit of 12.5%.")
add(A, "Rates and cost", "foundation", "Nu. 8,000 is borrowed at 12% simple interest per year. How much must be repaid in total after 2 years?", ["Nu. 9,920", "Nu. 1,920", "Nu. 9,600", "Nu. 10,240"], 0,
    "Interest = 8,000 × 12 × 2 ÷ 100 = 1,920; total = Nu. 9,920.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nA  B  D  G  K  ?", ["P", "O", "Q", "N"], 0,
    "The gaps grow by one: +1, +2, +3, +4, +5. K (11) + 5 = P (16).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nBDF  GIK  LNP  ?", ["QSU", "QRS", "PRT", "RTV"], 0,
    "Each group starts five letters after the last (B, G, L, Q) and skips one letter each time: Q S U.", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 6, 14, 30, 62, ?", ["126", "124", "94", "128"], 0,
    "Each term is doubled and 2 is added: 62 × 2 + 2 = 126.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n11, 13, 17, 19, 23, ?", ["29", "25", "27", "31"], 0,
    "These are the prime numbers in order; the next prime after 23 is 29.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n5, 3 = 16\n6, 2 = 32\n4, 1 = 15\nthen 7, 3 = ?", ["40", "58", "21", "46"], 0,
    "Rule: square both numbers and subtract the second square from the first. 25 − 9 = 16, 36 − 4 = 32, 16 − 1 = 15, so 49 − 9 = 40.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nDoctor is to patient as teacher is to:", ["Student", "School", "Book", "Lesson"], 0,
    "A doctor serves patients; a teacher serves students.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters TTOAOP, you get the name of a:", ["Vegetable", "Bird", "Country", "Tool"], 0,
    "TTOAOP unscrambles to POTATO.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which animal is the odd one out?", ["Eagle", "Tiger", "Leopard", "Snow leopard"], 0,
    "Tiger, leopard and snow leopard are big cats; the eagle is a bird.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: No doctor is lazy. Some officers are doctors.\n\nConclusions:\nI. Some officers are not lazy.\nII. All officers are lazy.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The officers who are doctors are not lazy, so I follows. II contradicts this, so it does not follow.")
add(A, "Logical puzzles", "advanced", "A bat and a ball cost Nu. 110 together. The bat costs Nu. 100 more than the ball. How much does the ball cost?", ["Nu. 5", "Nu. 10", "Nu. 15", "Nu. 100"], 0,
    "Ball = x, bat = x + 100; 2x + 100 = 110, so x = Nu. 5 (not Nu. 10, which would make the bat only Nu. 90 more).", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many diagonals does a six-sided figure (hexagon) have?", ["9", "6", "12", "15"], 0,
    "Each of the 6 corners joins 3 non-neighbouring corners: 6 × 3 ÷ 2 = 9.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "Which of these fractions is the largest?", ["2/3", "3/5", "5/8", "7/12"], 0,
    "As decimals: 2/3 ≈ 0.667, 5/8 = 0.625, 3/5 = 0.6, 7/12 ≈ 0.583.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Milk and water are mixed in the ratio 5 : 2. How much water is in 28 litres of the mixture?", ["8 litres", "20 litres", "10 litres", "14 litres"], 0,
    "28 ÷ 7 = 4 litres per part; water = 2 × 4 = 8 litres.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: the number of seconds in one hour\nColumn B: the number of minutes in 60 hours", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "Both are 3,600 (60 × 60).", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Village B is 5 km north of village A. Village C is 5 km east of B. Village D is 5 km south of C. In which direction is D from A?", ["East", "North", "North-east", "South-east"], 0,
    "Going north 5, east 5 and south 5 leaves D exactly 5 km east of A.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "advanced", "What is the angle between the hour hand and the minute hand of a clock at 6:30?", ["15°", "0°", "30°", "45°"], 0,
    "Minute hand at 180°; hour hand at 6 × 30 + 30 × 0.5 = 195°. The difference is 15°.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following best describes the difference between a direct tax and an indirect tax?",
    ["A direct tax, such as income tax, is paid straight to the government; an indirect tax, such as a sales tax, is included in the price of goods.", "A direct tax is included in prices; an indirect tax is paid on income.", "Both are paid only by companies.", "A direct tax is voluntary; an indirect tax is compulsory."], 0,
    "Income tax is paid directly by the person earning; a sales tax is collected through the price of what is bought.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nWhich part of the square will be shaded in Figure 5?",
    ["The top-left quarter", "The top-right quarter", "The bottom-right quarter", "The bottom-left quarter"], 0,
    "The shaded quarter moves clockwise each time: top-left, top-right, bottom-right, bottom-left, then back to top-left.", image="/papers/soma/b9-quarters.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b9-cranes.png"
add(DI, "Bar charts", "foundation", B + "By what percentage did the number of cranes rise from 2019 to 2023?", ["50%", "20%", "33%", "60%"], 0, "(600 − 400) ÷ 400 × 100 = 50%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the average number of cranes counted per year?", ["490", "500", "480", "520"], 0, "(400 + 450 + 520 + 480 + 600) ÷ 5 = 2,450 ÷ 5 = 490.", image=IMG)
add(DI, "Bar charts", "foundation", B + "In how many years were more than 500 cranes counted?", ["2", "3", "1", "4"], 0, "2021 (520) and 2023 (600).", image=IMG)
add(DI, "Bar charts", "standard", B + "By about what percentage did the count fall from 2021 to 2022?", ["8%", "40%", "4%", "10%"], 0, "(520 − 480) ÷ 520 × 100 ≈ 7.7% ≈ 8%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of the 2023 count to the 2019 count?", ["3 : 2", "2 : 3", "6 : 5", "5 : 4"], 0, "600 : 400 = 3 : 2.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b9-shops.png"
add(DI, "Line charts", "standard", L + "In which month did Shop A’s sales first go above Shop B’s?", ["March", "February", "May", "June"], 0, "January 20 < 30, February 25 < 28, March 30 > 27.", image=IMG)
add(DI, "Line charts", "foundation", L + "What were Shop A’s total sales from January to June?", ["Nu. 178 thousand", "Nu. 181 thousand", "Nu. 168 thousand", "Nu. 190 thousand"], 0, "20 + 25 + 30 + 28 + 35 + 40 = 178 thousand.", image=IMG)
add(DI, "Line charts", "foundation", L + "How much more did Shop A sell than Shop B in June?", ["Nu. 6 thousand", "Nu. 4 thousand", "Nu. 10 thousand", "Nu. 74 thousand"], 0, "40 − 34 = 6 thousand.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many months did Shop B sell more than Shop A?", ["3", "2", "4", "1"], 0, "January, February and April.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did Shop A’s sales rise from January to June?", ["100%", "50%", "20%", "200%"], 0, "(40 − 20) ÷ 20 × 100 = 100%.", image=IMG)
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b9-results.png"
add(DI, "Pie charts", "foundation", P + "How many candidates passed in the first division?", ["84", "72", "36", "96"], 0, "35% of 240 = 84.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many candidates failed?", ["12", "5", "24", "36"], 0, "5% of 240 = 12.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the Second division slice make?", ["108°", "30°", "90°", "120°"], 0, "30% of 360° = 108°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How many candidates passed altogether (any division, including distinction)?", ["228", "204", "216", "240"], 0, "95% of 240 = 228.", image=IMG)
TB = ("The table shows vegetable prices at a market in two weeks (Nu. per kg, illustrative figures).\n\n"
      "| Vegetable | Week 1 | Week 2 |\n|---|---|---|\n| Chilli | 200 | 240 |\n| Potato | 40 | 36 |\n| Cabbage | 30 | 45 |\n| Tomato | 60 | 66 |\n\n")
add(DI, "Tables", "standard", TB + "Which vegetable’s price rose by the largest percentage?", ["Cabbage", "Chilli", "Tomato", "Potato"], 0, "Cabbage +50%, chilli +20%, tomato +10%; potato fell.")
add(DI, "Tables", "foundation", TB + "Which vegetable became cheaper in Week 2?", ["Potato", "Chilli", "Cabbage", "Tomato"], 0, "Potato fell from Nu. 40 to Nu. 36.")
add(DI, "Tables", "standard", TB + "In Week 2, how much do 2 kg of chilli and 3 kg of potato cost together?", ["Nu. 588", "Nu. 552", "Nu. 520", "Nu. 600"], 0, "2 × 240 + 3 × 36 = 480 + 108 = Nu. 588.")
add(DI, "Tables", "foundation", TB + "By what percentage did the price of chilli rise?", ["20%", "40%", "17%", "25%"], 0, "(240 − 200) ÷ 200 × 100 = 20%.")
add(DI, "Tables", "standard", TB + "What was the average price of the four vegetables in Week 1?", ["Nu. 82.50", "Nu. 97.00", "Nu. 80.00", "Nu. 110.00"], 0, "(200 + 40 + 30 + 60) ÷ 4 = 330 ÷ 4 = Nu. 82.50.")
add(DI, "Statistics basics", "foundation", "The mean of five numbers is 12. Four of them are 10, 14, 9 and 15. What is the fifth number?", ["12", "10", "13", "60"], 0,
    "Total = 5 × 12 = 60; 60 − (10 + 14 + 9 + 15) = 60 − 48 = 12.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mode of 3, 7, 7, 2, 9, 3, 7 and 5?", ["7", "3", "5.375", "9"], 0,
    "7 appears three times, more than any other number.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "advanced", "A car travels 60 km at 30 km/h and then another 60 km at 60 km/h. What is its average speed for the whole trip?", ["40 km/h", "45 km/h", "50 km/h", "35 km/h"], 0,
    "Time = 2 h + 1 h = 3 h for 120 km: 120 ÷ 3 = 40 km/h (not the simple average 45).", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows the percentage of 500 blood donors in each blood group?", ["Pie chart", "Line graph", "Distance–time graph", "Scatter graph"], 0,
    "Percentages of one whole are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a patient’s temperature changed every hour for a day?", ["Line graph", "Pie chart", "Pictogram", "Venn diagram"], 0,
    "A line graph shows change over time.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nHow many matchsticks will Figure 5 need?", ["11", "10", "12", "15"], 0,
    "The figures use 3, 5, 7 and 9 matchsticks: each new triangle needs 2 more. Figure 5 needs 11.", image="/papers/soma/b9-sticks.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a STORY: the Four Harmonious Friends), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("དཔེ་གཏམ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the story and answer the question.)\n\n"
       "མཐུན་པ་སྤུན་བཞི།\n"
       "ཧེ་མ་ ནགས་ཚལ་ནང་ གླང་པོ་ཆེ་དང་ སྤྲེའུ་ རི་བོང་ བྱ་ ཟེར་ ཆ་རོགས་བཞི་ སྡོད་ཡོདཔ་ཨིན། ཁོང་བཞི་ ཤིང་སྡོང་ཅིག་གི་འོག་ལུ་ འཛོམས་ཏེ་ "
       "ང་བཅས་ནང་ ག་ ཆེ་ཤོས་ཨིན་ན་ ཟེར་ གྲོས་བསྡུར་འབད་ཡི།\n"
       "གླང་པོ་ཆེ་གིས་ “ང་གིས་ མཐོང་བའི་སྐབས་ ཤིང་འདི་ ད་ལྟོ་བཟུམ་ ཆེ་ཏོག་ཏོ་ཡོད།” ཟེར་ཡི།\n"
       "སྤྲེའུ་གིས་ “ང་གིས་ མཐོང་བའི་སྐབས་ ཤིང་འདི་ ཆུང་ཀུ་ཨིན་ཏེ་ ང་གིས་ འདི་གི་ འབྲས་བུ་ ཟ་ཡི།” ཟེར་ཡི།\n"
       "རི་བོང་གིས་ “ང་གིས་ མཐོང་བའི་སྐབས་ ཤིང་འདི་ སྡོང་ཕྲུག་ཅིག་ཨིན་ཏེ་ ང་གིས་ འདི་གི་ ལོ་མ་ ཟ་ཡི།” ཟེར་ཡི།\n"
       "བྱ་གིས་ “ང་གིས་ ཤིང་འདི་གི་ ས་བོན་ ཟ་སྟེ་ ས་ཁར་ བཏང་བའི་ ཤུལ་ལས་ ཤིང་འདི་ སྐྱེ་ཡི།” ཟེར་ཡི།\n"
       "དེ་ལས་ ཁོང་གིས་ བྱ་འདི་ ཆེ་ཤོས་ཨིན་པར་ ཤེས་ཏེ་ ཁོ་ལུ་ གུས་ཞབས་ འབད་ཡི།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཆ་རོགས་བཞི་ ག་ཏེ་ སྡོད་ཡོདཔ་སྨོ?", "Where did the four friends live?", ["ནགས་ཚལ་ནང", "ཁྲོམ་ནང", "ཞིང་ཁ་ནང", "ཆུ་ཁ་ལུ"], 0, "They lived in the forest (ནགས་ཚལ་ནང).", "foundation"),
    ("སྤྲེའུ་གིས་ ཤིང་འདི་གི་ ག་ཅི་ ཟ་ཡི་ག?", "What did the monkey eat from the tree?", ["འབྲས་བུ", "ལོ་མ", "ས་བོན", "རྩ་བ"], 0, "The monkey ate its fruit (འབྲས་བུ).", "foundation"),
    ("རི་བོང་གིས་ མཐོང་བའི་སྐབས་ ཤིང་འདི་ ག་དེ་སྦེ་ ཡོད་ག?", "What was the tree like when the rabbit saw it?", ["སྡོང་ཕྲུག་ཅིག", "ཤིང་ཆེན་པོ་ཅིག", "ས་བོན་ཅིག", "ཤིང་རྒསཔ་ཅིག"], 0, "It was a young sapling (སྡོང་ཕྲུག).", "foundation"),
    ("ཆ་རོགས་བཞི་ནང་ ག་ ཆེ་ཤོས་ཨིན་ན?", "Which of the four friends was the eldest?", ["བྱ", "གླང་པོ་ཆེ", "སྤྲེའུ", "རི་བོང"], 0, "The bird ate the seed from which the tree grew, so it was the eldest.", "standard"),
    ("དཔེ་གཏམ་འདི་ལས་ ག་ཅི་ སློབ་ཚུགས་ག?", "What lesson does the story teach?", ["རྒན་མི་ལུ་ གུས་ཞབས་འབད་དགོ", "སྟོབས་ཆེ་མི་ ག་ཡང་ ཆེ", "ཤིང་ཚུ་ བཏོག་དགོ", "ཟས་ ལེགས་ཤོམ་ ཟ་དགོ"], 0, "The friends honour the eldest: respect for elders and harmony.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b9-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("མི", "སྐྱེ་བོ", ["སེམས་ཅན", "ལྷ", "བྱ"], "person"),
    ("ལོ", "ལོ་ངོ", ["ཟླ་བ", "ཉིནམ", "ཞག"], "year"),
    ("ས", "ས་གཞི", ["ནམ་མཁའ", "ཆུ", "རླུང"], "earth, ground"),
    ("ཤེས་རབ", "བློ་གྲོས", ["ནོར", "སྟོབས", "གཟུགས"], "wisdom"),
    ("ལམ", "ལམ་ཁ", ["ཟམ", "ཁྱིམ", "རི"], "road, path"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསྔ་དྲོ་ ཉི་མ་ ཤརཝ་ཨིན། ______ ཉི་མ་ ནུབ་ཨིན།\n\n(Fill the blank with the opposite: “The sun rises in the MORNING. It sets in the ___.”)",
    ["ཕྱི་རུ", "སྔ་དྲོ", "ཉིམ་གུང", "ནངས་པ"], 0, "The opposite of སྔ་དྲོ (morning) is ཕྱི་རུ (evening).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁ་ཙ་ ཆར་པ་ རྐྱབ་ཅི། ______ ཉི་མ་ ཤར་འོང་།\n\n(Fill the blank with the opposite: “It rained YESTERDAY. The sun will shine ___.”)",
    ["ནངས་པ", "ཁ་ཙ", "ད་རིས", "ཁ་ཉིམ"], 0, "The opposite of ཁ་ཙ (yesterday) is ནངས་པ (tomorrow).")
for w, o, wrong, en in [
    ("ཕོ", "མོ", ["བུ", "ཕ", "མི"], "male / female"),
    ("སྟོང", "གང", ["ཆུང", "ཕྱེད", "ཉུང"], "empty / full"),
    ("བདེན", "རྫུན", ["དྲང", "ངེས", "ཏག"], "true / false"),
]:
    add(DZ, "Antonyms", "foundation", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("རྒྱལ་པོ་ ཐིམ་ཕུ་ལུ་ ______ ཡི།", "The King ___ (arrived) in Thimphu.", ["ཕེབས", "འོང", "ལྷོད", "ཡོང"],
     "For His Majesty the honorific verb ཕེབས (arrive, come) is used."),
    ("ང་གིས་ སློབ་དཔོན་ལུ་ དྲི་བ་ ______ ཡི།", "I ___ (asked) the teacher a question.", ["ཞུ", "གནང", "གསུངས", "བཀའ་གནང"],
     "Speaking or asking up to a respected person takes the humble verb ཞུ."),
    ("ཨ་ཡི་ ______ ཡོདཔ་ལས་ སྨན་ཁང་ལུ་ བྱོན་ཡི།", "Grandmother had an ___ (illness), so she went to hospital.", ["སྙུང་གཞི", "ན་ཚ", "ནད", "ཟུག"],
     "For an elder, the honorific of ན་ཚ / ནད (illness) is སྙུང་གཞི."),
    ("ང་ ད་ལྟོ་ ______ ཟ་དོ།", "I am eating my ___ (food) now.", ["ཁ་ལག", "ཞལ་ལག", "གསོལ་ཚིགས", "ཞལ་ཟས"],
     "For oneself the plain word ཁ་ལག is used; the others are honorific."),
    ("དཔོན་པོ་གིས་ ང་བཅས་རའི་ ཞིང་ཁ་ ______ ཡི།", "The officer ___ (looked at) our field.", ["གཟིགས", "མཐོང", "བལྟ", "ཞུ"],
     "For a respected person, the honorific of see / look (མཐོང / བལྟ) is གཟིགས."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆུ་ཚན་______་ཆུ།\n\n(Choose the correct genitive particle: “the water of the hot spring”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, ར, ལ and མ. “ཆུ་ཚན” ends in ན, so: ཆུ་ཚན་གྱི་ཆུ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་______་དཔེ་དེབ་ ལྷག་ཡི།\n\n(Choose the correct ergative particle: “The student read a book.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “སློབ་ཕྲུག” ends in ག, so: སློབ་ཕྲུག་གིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "སྟོང་ས་ནང་ ཚིག་ཕྲད་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་ ཨ་ཞང་ ______ མཉམ་སྦེ་ སྤ་རོ་ལུ་ འགྱོ་ཡི།\n\n(Choose the correct particle: “I went to Paro together WITH uncle.”)",
    ["དང", "ལས", "གི", "ལུ"], 0, "“With / and” is shown by the particle དང: ཨ་ཞང་དང་ མཉམ་སྦེ།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the name of the capital, Thimphu, is correct?)", ["ཐིམ་ཕུ", "ཐིམ་ཕྱུ", "ཐིམ་ཕུག", "ཐིམས་ཕུ"], 0,
    "The capital is spelt ཐིམ་ཕུ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Paro is correct?)", ["སྤ་རོ", "པ་རོ", "སྤ་རོས", "དཔ་རོ"], 0,
    "Paro is spelt སྤ་རོ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch9():
    from fractions import Fraction as F
    from collections import Counter
    c = [400, 450, 520, 480, 600]
    assert (600 - 400) / 400 == .5 and sum(c) / 5 == 490 and sum(v > 500 for v in c) == 2 and round((520 - 480) / 520 * 100) == 8 and F(600, 400) == F(3, 2)
    a, b = [20, 25, 30, 28, 35, 40], [30, 28, 27, 32, 30, 34]
    assert [i for i in range(6) if a[i] > b[i]][0] == 2 and sum(a) == 178 and 40 - 34 == 6 and sum(y > x for x, y in zip(a, b)) == 3 and (40 - 20) / 20 == 1
    assert 240 * .35 == 84 and 240 * .05 == 12 and 360 * .3 == 108 and 240 * .95 == 228
    p = {"Chilli": (200, 240), "Potato": (40, 36), "Cabbage": (30, 45), "Tomato": (60, 66)}
    assert max(p, key=lambda k: p[k][1] / p[k][0]) == "Cabbage" and [k for k in p if p[k][1] < p[k][0]] == ["Potato"]
    assert 2 * 240 + 3 * 36 == 588 and (240 - 200) / 200 == .2 and sum(v[0] for v in p.values()) / 4 == 82.5
    assert 60 - (10 + 14 + 9 + 15) == 12 and Counter([3, 7, 7, 2, 9, 3, 7, 5]).most_common(1)[0][0] == 7 and 120 / (60 / 30 + 60 / 60) == 40 and 3 + 2 * 4 == 11
    assert 14 + 9 == 23 and .4 * (800 * .65) == 208 and round(1350 / .9) == 1500 and 25 / 125 == .2 and round(1.25 * .9, 3) == 1.125
    assert 8000 + 8000 * 12 * 2 / 100 == 9920 and chr(ord("K") + 5) == "P" and 62 * 2 + 2 == 126 and [x * x - y * y for x, y in [(5, 3), (6, 2), (4, 1), (7, 3)]] == [16, 32, 15, 40]
    assert sorted("TTOAOP") == sorted("POTATO") and 6 * 3 // 2 == 9 and max([F(2, 3), F(3, 5), F(5, 8), F(7, 12)]) == F(2, 3) and 28 // 7 * 2 == 8
    assert 60 * 60 == 60 * 60 and abs((6 * 30 + 30 * .5) - 180) == 15 and (110 - 100) / 2 == 5
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en


check_batch9()

# PE batch 12 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a DESCRIPTION (Punakha Dzong),
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the hydropower capacity bar chart, the census population table and their questions use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-12"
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
           "Bhutan’s national animal, the takin, looks as if it had been put together from spare parts. It has the thick body "
           "of a cow, the face of a moose and short horns that sweep back like a wildebeest’s. A popular legend says that the "
           "saint Drukpa Kunley made the first takin by placing a goat’s head on the bones of a cow he had just eaten, and "
           "bringing the creature to life with a snap of his fingers.\n\n"
           "Scientists place the takin in the same family as goats and sheep. Its odd shape suits its home. In summer, herds "
           "climb to alpine meadows above 4,000 metres to graze; in winter they move down into forested valleys. A large, "
           "arched nose warms the freezing air before it reaches the lungs, and an oily coat sheds rain and snow.\n\n"
           "Like many large mountain animals, the takin depends on undisturbed forests and grazing land. Protecting its "
           "habitat also protects the rivers and plants on which Bhutan’s farmers depend.\n\n")
PQ = [
    ("According to the legend, how was the first takin made?", ["A goat’s head was placed on the bones of a cow", "A cow’s head was placed on a goat’s body", "It was carved from a tree", "A moose and a goat were joined together"], 0,
     "The legend says Drukpa Kunley placed “a goat’s head on the bones of a cow he had just eaten”."),
    ("Where do takin herds graze in summer?", ["In alpine meadows above 4,000 metres", "In forested valleys", "Near farms in the towns", "On the banks of large rivers"], 0,
     "“In summer, herds climb to alpine meadows above 4,000 metres to graze.”"),
    ("In the phrase “an oily coat sheds rain and snow”, the word “sheds” most nearly means", ["lets run off", "collects", "melts", "produces"], 0,
     "The oily coat makes rain and snow run off instead of soaking in."),
    ("Why does the takin have a large, arched nose?", ["It warms the freezing air before it reaches the lungs", "It helps the takin smell flowers", "It is used for digging", "It frightens other animals"], 0,
     "“A large, arched nose warms the freezing air before it reaches the lungs.”"),
    ("What does the last paragraph suggest?", ["Protecting the takin’s habitat also helps people", "Takins harm farmers’ crops", "Takins should be kept in zoos", "Rivers are more important than animals"], 0,
     "Protecting the habitat “also protects the rivers and plants on which Bhutan’s farmers depend”."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b12-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Hardly anyone ______ the answer to the last question.", ["knew", "know", "knowing", "have known"], 0,
    "“Hardly anyone” is singular and the sentence is about the past: “knew”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Pema is taller ______ her sister.", ["than", "then", "from", "to"], 0,
    "Comparisons use “than”; “then” refers to time.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "We have run ______ of sugar, so please buy some on your way home.", ["out", "off", "over", "away"], 0,
    "To run out of something is to have none left.")
add(ENG, "Grammar", "foundation", FILL + "He did not attend the meeting ______ he was ill.", ["because", "although", "unless", "so"], 0,
    "“Because” gives the reason.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", "Which of these sentences uses “its” or “it’s” correctly?", ["The cat licked its paw.", "The cat licked it’s paw.", "Its raining today.", "The dog wagged it’s tail."], 0,
    "“Its” shows possession; “it’s” means “it is”.")

add(ENG, "Vocabulary", "foundation", "Which of the following makes a correct distinction between “advice” and “advise”?",
    ["“Advice” is a noun meaning a suggestion; “advise” is a verb meaning to give a suggestion.", "“Advise” is a noun; “advice” is a verb.", "Both are verbs.", "Both are nouns."], 0,
    "The teacher advised me; her advice was useful.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “impeccable” is correct?",
    ["After thirty years of service, she retired with an impeccable record.", "The impeccable rain ruined the harvest.", "He impeccabled the table with a cloth.", "The road was impeccable with potholes."], 0,
    "Impeccable means without any fault.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “nomad” mean?", ["A person who moves from place to place, often with herds", "A person who never leaves home", "A person who builds houses", "A person who studies maps"], 0,
    "Herders who move their yaks between summer and winter pastures live a nomadic life.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The dzong was built on a ______ ridge above the river, which made it easy to defend.", ["strategic", "careless", "temporary", "hidden"], 0,
    "Strategic means well placed to gain an advantage.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person who works without being paid”.", ["Volunteer", "Employee", "Contractor", "Pensioner"], 0,
    "A volunteer offers to work without payment.")

for sent, right, wrong, exp in [
    ("The villagers were ADAMANT that the road should be built.", "firm and unwilling to change", ["unsure", "angry", "pleased"], "Adamant means refusing to change one’s mind."),
    ("The report contained ERRONEOUS figures.", "wrong", ["exact", "large", "secret"], "Erroneous means incorrect."),
    ("She showed great PERSEVERANCE in learning Dzongkha.", "persistence", ["talent", "laziness", "pride"], "Perseverance is continuing in spite of difficulty."),
    ("The children were ELATED by the news.", "overjoyed", ["frightened", "bored", "confused"], "Elated means extremely happy."),
    ("The plan was ABANDONED after the floods.", "given up", ["started", "improved", "approved"], "To abandon a plan is to give it up completely."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("ally", "enemy", ["friend", "partner", "supporter"], "An ally is a friend or supporter; an enemy is an opponent."),
    ("majority", "minority", ["most", "bulk", "greater part"], "The majority is the larger part; the minority is the smaller part."),
    ("expensive", "cheap", ["costly", "dear", "valuable"], "Expensive means costing a lot of money."),
    ("polite", "rude", ["courteous", "respectful", "kind"], "Polite means having good manners."),
    ("wide", "narrow", ["broad", "large", "open"], "A wide road has a lot of space from side to side; a narrow one has little."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("expensive", "wide") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of trees, one tree is 7th from either end. How many trees are in the row?", ["13", "14", "15", "12"], 0,
    "7 + 7 − 1 = 13 (the tree is counted twice).", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Dawa got more marks than Karma but fewer than Sonam. Pema got more than Sonam. Tashi got the fewest. Who got the third-highest marks?", ["Dawa", "Sonam", "Karma", "Pema"], 0,
    "Pema > Sonam > Dawa > Karma > Tashi.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A football team won 18 of its 24 matches. What percentage of its matches did it win?", ["75%", "70%", "80%", "66%"], 0,
    "18 ÷ 24 × 100 = 75%.", parent=(2010, "In a class of 125 students"))
add(A, "Percentages", "foundation", "After a 20% increase, a shirt costs Nu. 900. What was its price before the increase?", ["Nu. 750", "Nu. 720", "Nu. 700", "Nu. 780"], 0,
    "Nu. 900 is 120% of the old price: 900 ÷ 1.2 = Nu. 750.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "standard", "What is 20% of 30% of 500?", ["30", "50", "250", "150"], 0,
    "30% of 500 = 150; 20% of 150 = 30.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "A car uses 8 litres of petrol for every 100 km. How much petrol does it need for 350 km?", ["28 litres", "35 litres", "24 litres", "32 litres"], 0,
    "350 ÷ 100 × 8 = 28 litres.")
add(A, "Rates and cost", "foundation", "A trader buys 50 kg of rice for Nu. 2,500 and sells it at Nu. 60 per kg. What is his profit?", ["Nu. 500", "Nu. 600", "Nu. 300", "Nu. 1,000"], 0,
    "He sells for 50 × 60 = 3,000; 3,000 − 2,500 = Nu. 500.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nA  E  I  M  ?", ["Q", "P", "R", "O"], 0,
    "Each letter is four places after the one before: M (13) + 4 = Q (17).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nXYZ  UVW  RST  ?", ["OPQ", "NOP", "PQR", "QRS"], 0,
    "Each group starts three letters before the last group started: X, U, R, O.", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n2, 10, 30, 68, 130, ?", ["222", "210", "200", "232"], 0,
    "Each term is n³ + n: 1+1, 8+2, 27+3, 64+4, 125+5, so next is 216 + 6 = 222.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n4, 2 = 12\n6, 3 = 27\n5, 1 = 6\nthen 7, 2 = ?", ["18", "16", "14", "21"], 0,
    "Rule: multiply the numbers and add the square of the second. 8 + 4 = 12, 18 + 9 = 27, 5 + 1 = 6, so 14 + 4 = 18.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nHot is to cold as tall is to:", ["Short", "High", "Big", "Thin"], 0,
    "Hot and cold are opposites; the opposite of tall is short.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nCar is to garage as aeroplane is to:", ["Hangar", "Airport", "Runway", "Pilot"], 0,
    "A car is kept in a garage; an aeroplane is kept in a hangar.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters PLHENTAE, you get the name of an:", ["Animal", "Fruit", "Country", "Instrument"], 0,
    "PLHENTAE unscrambles to ELEPHANT.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which number is the odd one out?\n\n3, 9, 27, 81, 90", ["90", "3", "27", "81"], 0,
    "3, 9, 27 and 81 are powers of 3 (each is 3 times the last); 90 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some fruits are sweet. All mangoes are fruits.\n\nConclusions:\nI. All mangoes are sweet.\nII. Some mangoes are sweet.",
    ["Neither follows", "Only conclusion I follows", "Only conclusion II follows", "Both follow"], 0,
    "The sweet fruits may not include any mangoes, so neither conclusion must be true.")
add(A, "Logical puzzles", "foundation", "A is B’s brother. C is A’s mother. D is C’s father. How is D related to B?", ["Grandfather", "Father", "Uncle", "Great-grandfather"], 0,
    "C is the mother of A and B; D is C’s father, so D is B’s grandfather.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many minutes are there in one week?", ["10,080", "1,440", "8,640", "10,800"], 0,
    "60 × 24 × 7 = 10,080.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "Which of these fractions is the smallest?", ["2/5", "3/7", "4/9", "5/11"], 0,
    "As decimals: 2/5 = 0.400, 3/7 ≈ 0.429, 4/9 ≈ 0.444, 5/11 ≈ 0.455.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "The length and width of a rectangle are in the ratio 5 : 3 and its perimeter is 64 cm. What is its length?", ["20 cm", "12 cm", "32 cm", "24 cm"], 0,
    "2 × (5 + 3) parts = 64, so one part = 4 cm; length = 5 × 4 = 20 cm.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "foundation", "Compare Column A and Column B.\n\nColumn A: 3/4\nColumn B: 0.75", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "3/4 = 0.75.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Sonam faces west. He turns 90° clockwise, then 90° clockwise again, then 90° anticlockwise. Which direction is he facing now?", ["North", "East", "South", "West"], 0,
    "West → north → east → back to north.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "If the day before yesterday was Thursday, what day will it be tomorrow?", ["Sunday", "Saturday", "Monday", "Friday"], 0,
    "Today is Saturday, so tomorrow is Sunday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following best describes the difference between a fixed deposit and a savings account?",
    ["A fixed deposit keeps money for a set period, usually at higher interest; a savings account allows withdrawals at any time.", "A savings account locks money for years; a fixed deposit can be withdrawn any time.", "Both pay no interest.", "A fixed deposit is a loan from the bank."], 0,
    "Money in a fixed deposit stays for an agreed term; a savings account is flexible but usually earns less interest.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nInto how many equal parts will the circle in Figure 5 be divided?",
    ["10", "9", "12", "16"], 0,
    "The circle is divided into 2, 4, 6 and 8 equal parts (2 more each time), so Figure 5 has 10.", image="/papers/soma/b12-circles.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
TR = "Study the bar chart (real figures; source: Druk Green Power Corporation) and answer the question.\n\n"
IMG = "/papers/soma/b12-hydro.png"
SRC = " Source: Druk Green Power Corporation, Corporate Profile 2024; Embassy of India, Thimphu."
add(DI, "Bar charts", "foundation", TR + "What is the total installed capacity of the five power plants?", ["2,262 MW", "2,162 MW", "2,326 MW", "1,920 MW"], 0, "1,020 + 720 + 336 + 126 + 60 = 2,262 MW." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", TR + "Tala’s capacity is how many times Kurichhu’s?", ["17 times", "10 times", "15 times", "20 times"], 0, "1,020 ÷ 60 = 17." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "About what percentage of the five plants’ total capacity does Tala have?", ["45%", "50%", "40%", "32%"], 0, "1,020 ÷ 2,262 × 100 ≈ 45%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", TR + "How much more capacity does Tala have than Mangdechhu?", ["300 MW", "200 MW", "380 MW", "720 MW"], 0, "1,020 − 720 = 300 MW." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "Chhukha has four generating units of equal size. What is the capacity of each unit?", ["84 MW", "68 MW", "112 MW", "96 MW"], 0, "336 ÷ 4 = 84 MW (Chhukha has four 84 MW units)." + SRC, image=IMG)
TP = ("Study the table (real figures; source: National Statistics Bureau, Population and Housing Census of Bhutan) "
      "and answer the question.\n\n"
      "| | 2005 census | 2017 census |\n|---|---|---|\n| Bhutan, total | 634,982 | 735,553 |\n| Thimphu Dzongkhag | 92,928 | 138,736 |\n"
      "| Bhutan, males | 333,595 | — |\n| Bhutan, females | 301,387 | — |\n\n")
SRC = " Source: NSB, Population and Housing Census of Bhutan 2005 and 2017 (2017 total also reported by Kuensel and BBS)."
add(DI, "Tables", "foundation", TP + "By how many did Bhutan’s population grow from 2005 to 2017?", ["100,571", "110,571", "98,571", "45,808"], 0, "735,553 − 634,982 = 100,571." + SRC)
add(DI, "Tables", "standard", TP + "By about what percentage did Bhutan’s population grow from 2005 to 2017?", ["16%", "10%", "14%", "21%"], 0, "100,571 ÷ 634,982 × 100 ≈ 15.8% ≈ 16%." + SRC)
add(DI, "Tables", "standard", TP + "By about what percentage did Thimphu Dzongkhag’s population grow from 2005 to 2017?", ["49%", "33%", "46%", "16%"], 0, "(138,736 − 92,928) ÷ 92,928 × 100 ≈ 49.3%." + SRC)
add(DI, "Tables", "standard", TP + "About what percentage of Bhutan’s 2017 population lived in Thimphu Dzongkhag?", ["19%", "14%", "25%", "9%"], 0, "138,736 ÷ 735,553 × 100 ≈ 18.9%." + SRC)
add(DI, "Tables", "foundation", TP + "In 2005, how many more males than females were there?", ["32,208", "31,208", "22,208", "42,208"], 0, "333,595 − 301,387 = 32,208." + SRC)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b12-rice.png"
add(DI, "Line charts", "foundation", L + "By what percentage did the price of rice rise from January to June?", ["25%", "12%", "20%", "30%"], 0, "(60 − 48) ÷ 48 × 100 = 25%.", image=IMG)
add(DI, "Line charts", "foundation", L + "In which month did the price fall?", ["May", "April", "February", "June"], 0, "April 60 → May 58 is the only fall.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average price over the six months?", ["Nu. 55", "Nu. 54", "Nu. 56", "Nu. 58"], 0, "(48 + 50 + 54 + 60 + 58 + 60) ÷ 6 = 330 ÷ 6 = Nu. 55.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two months did the price rise the most?", ["March and April", "February and March", "May and June", "January and February"], 0, "Rises: 2, 4, 6, −2, 2. The largest (6) is March to April.", image=IMG)
add(DI, "Line charts", "foundation", L + "How much did 5 kg of rice cost in April?", ["Nu. 300", "Nu. 290", "Nu. 270", "Nu. 240"], 0, "5 × 60 = Nu. 300.", image=IMG)
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b12-day.png"
add(DI, "Pie charts", "standard", P + "What angle at the centre does the School slice make?", ["105°", "70°", "120°", "90°"], 0, "7 hours out of 24: 7 ÷ 24 × 360° = 105°.", image=IMG)
add(DI, "Pie charts", "standard", P + "What percentage of the day does the student spend on homework?", ["12.5%", "3%", "15%", "10%"], 0, "3 ÷ 24 × 100 = 12.5%.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What is the ratio of sleep time to play time?", ["4 : 1", "1 : 4", "8 : 3", "2 : 1"], 0, "8 : 2 = 4 : 1.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many more hours does the student spend at school than on homework?", ["4", "3", "5", "10"], 0, "7 − 3 = 4 hours.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of the first seven odd numbers (1, 3, 5, 7, 9, 11, 13)?", ["7", "6", "9", "8"], 0,
    "The middle (4th) of seven ordered numbers is 7.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "The blood groups of seven donors are A, B, B, O, A, B and AB. What is the mode?", ["B", "A", "O", "AB"], 0,
    "B appears three times, more than any other group.", parent=(2011, "Which one of the following variables is NOT categorical?"))
add(DI, "Averages", "foundation", "What is the average of the first ten counting numbers (1 to 10)?", ["5.5", "5", "6", "55"], 0,
    "1 + 2 + … + 10 = 55; 55 ÷ 10 = 5.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how many cars, buses, trucks and motorbikes passed a junction in one hour?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Separate categories are compared with a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows a car’s speed at each minute of a journey?", ["Line graph", "Pie chart", "Pictogram", "Venn diagram"], 0,
    "A quantity changing over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nEach brick is the sum of the two bricks below it. What number goes in the top brick?", ["30", "15", "28", "60"], 0,
    "Bottom row 2, 5, 3, 4 gives 7, 8, 7, then 15, 15, and the top is 15 + 15 = 30.", image="/papers/soma/b12-pyramid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a DESCRIPTION of Punakha Dzong), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "སྤུ་ན་ཁ་རྫོང་།\n"
       "སྤུ་ན་ཁ་རྫོང་འདི་ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱིས་ སྤྱི་ལོ་ ༡༦༣༧ ལུ་ བཞེངས་གནང་ཡི། རྫོང་འདི་ ཕོ་ཆུ་དང་ མོ་ཆུ་ གཉིས་ཀྱི་ བར་ན་ ཡོདཔ་ཨིན། "
       "འབྲུག་ནང་ རྫོང་ རྙིངམ་ཤོས་ ཨང་ ༢ པ་ཨིན། དགུན་ཁ་ རྗེ་མཁན་པོ་དང་ གཞུང་གྲྭ་ཚང་ཚུ་ རྫོང་འདི་ནང་ བཞུགསཔ་ཨིན། "
       "ལོ་ལྟར་ རྫོང་འདི་ནང་ སྤུ་ན་ཁ་ཚེས་བཅུ་ འབདཝ་ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("སྤུ་ན་ཁ་རྫོང་ ག་གིས་ བཞེངས་གནང་ཡི་ག?", "Who built Punakha Dzong?", ["ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ", "འབྲུག་པ་ཀུན་ལེགས", "པདྨ་འབྱུང་གནས", "རྗེ་མཁན་པོ"], 0, "It was built by Zhabdrung Ngawang Namgyal.", "foundation"),
    ("རྫོང་འདི་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ལུ་ བཞེངས་ཡི་ག?", "In which year was the dzong built?", ["༡༦༣༧", "༡༦༧༣", "༡༩༠༧", "༡༥༣༧"], 0, "It was built in 1637 (སྤྱི་ལོ་ ༡༦༣༧).", "foundation"),
    ("རྫོང་འདི་ ཆུ་ ག་འདི་ཚུ་གི་ བར་ན་ ཡོདཔ་སྨོ?", "Between which rivers does the dzong stand?", ["ཕོ་ཆུ་དང་ མོ་ཆུ", "ཝང་ཆུ་དང་ པ་ཆུ", "མང་སྡེ་ཆུ་དང་ ཀུ་རི་ཆུ", "ཧཱ་ཆུ་དང་ ཐིམ་ཆུ"], 0, "It stands between the Pho Chhu and the Mo Chhu.", "foundation"),
    ("དགུན་ཁ་ རྫོང་འདི་ནང་ ག་ བཞུགསཔ་སྨོ?", "Who stays in the dzong in winter?", ["རྗེ་མཁན་པོ་དང་ གཞུང་གྲྭ་ཚང", "རྫོང་བདག་ རྐྱངམ་ཅིག", "སློབ་ཕྲུག་ཚུ", "ཚོང་པ་ཚུ"], 0, "The Je Khenpo and the central monk body stay there in winter.", "standard"),
    ("ཚིག་ཚན་འདི་ ག་ཅི་གི་ སྐོར་ལས་ཨིན་ན?", "What is the passage mainly about?", ["སྤུ་ན་ཁ་རྫོང་གི་ ལོ་རྒྱུས་དང་ ཁྱད་ཆོས", "ཚེས་བཅུ་ ག་དེ་སྦེ་ འབད་ནི", "ཆུ་ཚུ་གི་ ཆུ་ཚད", "རྗེ་མཁན་པོ་གི་ ལོ་རྒྱུས"], 0, "The passage describes the history and features of Punakha Dzong.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b12-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཆུ་བོ", "གཙང་པོ", ["མཚོ", "རི", "ཐང"], "river"),
    ("རི", "རི་བོ", ["ཆུ་བོ", "ལུང་པ", "ཐང་ཁ"], "mountain"),
    ("སེམས", "ཡིད", ["ལུས", "ངག", "མིག"], "mind"),
    ("ཕ", "ཨ་པ", ["ཨ་ཞང", "ཨ་མ", "ཨ་ཡི"], "father"),
    ("སྔོན་མ", "ཧེ་མ", ["ཤུལ་མ", "ད་ལྟོ", "ནངས་པ"], "before, earlier"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ ཕར་ འགྱོ་ཡི། ཤུལ་ལས་ ______ ལོག་འོང་ཡི།\n\n(Fill the blank with the opposite: “He went over THERE. Later he came back ___.”)",
    ["ཚུར", "ཕར", "ཡར", "མར"], 0, "The opposite of ཕར (away, there) is ཚུར (towards, here).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཨ་རྟག་ར་ རྫུན་ མ་སླབ། ______ སླབ་དགོ།\n\n(Fill the blank with the opposite: “Never tell LIES. Always tell the ___.”)",
    ["བདེན་པ", "རྫུན", "ཁ་རྒྱུན", "གཏམ"], 0, "The opposite of རྫུན (a lie) is བདེན་པ (the truth).")
for w, o, wrong, en in [
    ("ཉམ་ཆུང", "སྟོབས་ཅན", ["ནད་པ", "སྐྱོ་བ", "ཆུང་ཀུ"], "weak / strong"),
    ("མགྱོགས", "དལ", ["མྱུར", "བྲེལ", "ཚབ"], "fast / slow"),
    ("བཟོ", "བཤིག", ["བརྩིག", "བསྐྲུན", "བཏོན"], "build / destroy"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་གྱིས་ གསོལ་ཇ་ ______ ཡི།", "The lama ___ (drank) the tea.", ["མཆོད", "འཐུང", "ཟ", "ཞུ"],
     "For a lama drinking, the honorific verb མཆོད is used; འཐུང is the plain verb."),
    ("ཨ་ཞང་གི་ ______ ཁམས་ བཟང་པོ་ཨིན་ན?", "Is uncle's ___ (health) good?", ["སྐུ", "ལུས", "གཟུགས", "ཤ"],
     "Asking about an elder's health uses the honorific སྐུ་ཁམས."),
    ("ང་གིས་ རྫོང་བདག་གི་ ______ ཐོབ་ཅི།", "I received the Dzongdag's ___ (letter).", ["ཕྱག་བྲིས", "ཡི་གུ", "ཤོག་བུ", "དེབ"],
     "A letter from a respected person is called ཕྱག་བྲིས (honorific)."),
    ("རྫོང་བདག་གི་ ______ སློབ་གྲྭ་ལུ་ འགྱོཝ་ཨིན།", "The Dzongdag's ___ (son) goes to school.", ["སྲས", "བུ", "ཨ་ལོ", "ཕྲུགུ"],
     "The son of a respected person is called སྲས (honorific); བུ is the plain word."),
    ("ང་གིས་ ______ ཁྲུས་ འབད་ཡི།", "I washed my ___ (hands).", ["ལག་པ", "ཕྱག", "ཞབས", "སྐུ"],
     "Honorific words are never used for oneself, so the plain word ལག་པ is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལྷ་ཁང་______་ལྷ་སྐུ།\n\n(Choose the correct genitive particle: “the statue of the temple”.)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ལྷ་ཁང” ends in ང, so: ལྷ་ཁང་གི་ལྷ་སྐུ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདམག་དཔོན་______་དམག་མི་ཚུ་ལུ་ བཀའ་ གནང་ཡི།\n\n(Choose the correct ergative particle: “The commander gave orders to the soldiers.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, ར, ལ and མ. “དམག་དཔོན” ends in ན, so: དམག་དཔོན་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁོ་ སེང་གེ་ ______ དཔའ་བོ་ཨིན།\n\n(Choose the correct word: “He is brave LIKE a lion.”)",
    ["བཟུམ", "ལས", "ནང", "ཁར"], 0, "“Like / as” is shown by བཟུམ: སེང་གེ་བཟུམ་ དཔའ་བོ།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for the annual masked-dance festival is correct?)", ["ཚེས་བཅུ", "ཚེ་བཅུ", "ཚེས་བཅུག", "ཚེས་བཅོ"], 0,
    "The correct spelling is ཚེས་བཅུ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “fortress” is correct?)", ["རྫོང", "རྫོངས", "རྗོང", "ཛོང"], 0,
    "The correct spelling is རྫོང.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch12():
    from collections import Counter
    from fractions import Fraction as F
    h = {"Tala": 1020, "Mangdechhu": 720, "Chhukha": 336, "Dagachhu": 126, "Kurichhu": 60}  # REAL (DGPC; Embassy of India)
    assert sum(h.values()) == 2262 and 1020 / 60 == 17 and round(1020 / 2262 * 100) == 45 and 1020 - 720 == 300 and 336 / 4 == 84
    p05, p17, t05, t17, m05, f05 = 634982, 735553, 92928, 138736, 333595, 301387  # REAL (NSB census 2005, 2017)
    assert m05 + f05 == p05 and p17 - p05 == 100571 and round((p17 - p05) / p05 * 100) == 16 and round((t17 - t05) / t05 * 100) == 49
    assert round(t17 / p17 * 100) == 19 and m05 - f05 == 32208
    r = [48, 50, 54, 60, 58, 60]; ch = [r[i + 1] - r[i] for i in range(5)]
    assert (60 - 48) / 48 == .25 and [i for i in range(5) if ch[i] < 0] == [3] and sum(r) / 6 == 55 and ch.index(max(ch)) == 2 and ch.count(max(ch)) == 1 and 5 * 60 == 300
    assert 7 / 24 * 360 == 105 and 3 / 24 == .125 and F(8, 2) == 4 and 7 - 3 == 4
    assert sorted([1, 3, 5, 7, 9, 11, 13])[3] == 7 and Counter("A B B O A B AB".split()).most_common(1)[0][0] == "B" and sum(range(1, 11)) / 10 == 5.5
    assert 2 + 5 + 5 + 3 + 3 + 4 == 22 and (2 + 5) + (5 + 3) + (5 + 3) + (3 + 4) == 30
    assert 7 + 7 - 1 == 13 and 18 / 24 == .75 and round(900 / 1.2) == 750 and .2 * .3 * 500 == 30 and 350 / 100 * 8 == 28 and 50 * 60 - 2500 == 500
    assert chr(ord("M") + 4) == "Q" and [n ** 3 + n for n in range(1, 7)] == [2, 10, 30, 68, 130, 222]
    assert [a * b + b * b for a, b in [(4, 2), (6, 3), (5, 1), (7, 2)]] == [12, 27, 6, 18] and sorted("PLHENTAE") == sorted("ELEPHANT")
    assert 60 * 24 * 7 == 10080 and min([F(2, 5), F(3, 7), F(4, 9), F(5, 11)]) == F(2, 5) and 64 // 16 * 5 == 20 and F(3, 4) == F(75, 100)
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 10


check_batch12()

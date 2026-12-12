# PE batch 30 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a BOOK REVIEW,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the National Assembly primary round 2023 votes bar chart and vote-share pie (ECB declaration, 1 Dec 2023; turnout 63%) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-30"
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
           "Before paper, people wrote on clay tablets, animal skins, bamboo strips and silk. Each had problems: clay was "
           "heavy, skins were costly and silk was too precious for everyday use. According to Chinese records, an official "
           "named Cai Lun improved the making of paper around the year 105 CE, using tree bark, old rags and fishing nets "
           "beaten into a pulp.\n\n"
           "The new material was light, cheap and easy to write on, and the skill slowly spread along trade routes to the "
           "rest of Asia and, much later, to Europe.\n\n"
           "Bhutan has its own paper-making tradition. Deh-sho, the traditional Bhutanese paper, is made by hand from the "
           "inner bark of the Daphne shrub. It is strong and long-lasting, which is why it has long been used for "
           "religious texts and is still made today.\n\n")
PQ = [
    ("Why were clay tablets unsuitable for writing, according to the passage?", ["They were heavy", "They were too precious", "They were costly", "They tore easily"], 0,
     "“Clay was heavy, skins were costly and silk was too precious for everyday use.”"),
    ("Around when did Cai Lun improve paper-making?", ["About 105 CE", "About 1050 CE", "About 105 BCE", "About 1500 CE"], 0,
     "“Cai Lun improved the making of paper around the year 105 CE.”"),
    ("What materials did Cai Lun use?", ["Tree bark, old rags and fishing nets", "Clay and sand", "Silk and gold", "Animal skins and bamboo"], 0,
     "He used “tree bark, old rags and fishing nets beaten into a pulp.”"),
    ("What is deh-sho made from?", ["The inner bark of the Daphne shrub", "Bamboo strips", "Rice straw", "Old cotton cloth"], 0,
     "“Deh-sho … is made by hand from the inner bark of the Daphne shrub.”"),
    ("Why has deh-sho long been used for religious texts?", ["It is strong and long-lasting", "It is the cheapest paper", "It is made by machines", "It is very thin"], 0,
     "“It is strong and long-lasting, which is why it has long been used for religious texts.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b30-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The poor ______ helped by the new housing scheme.", ["are", "is", "was", "has"], 0,
    "“The poor” means poor people, so it takes a plural verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "I wish I ______ taller.", ["were", "am", "will be", "have been"], 0,
    "A wish about the present uses the past subjunctive “were”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The old man is too weak ______ walk to the lhakhang.", ["to", "for", "that", "so"], 0,
    "The pattern is “too + adjective + to + verb”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "This shirt is ______ than that one.", ["cheaper", "cheap", "cheapest", "more cheaper"], 0,
    "Comparing two things uses the comparative “cheaper”.")
add(ENG, "Grammar", "advanced", FILL + "She has two brothers, ______ are doctors.", ["both of whom", "both of them", "who both of", "both whom"], 0,
    "A relative clause after a comma uses “both of whom”.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “discreet” and “discrete”?",
    ["Discreet means careful not to attract attention; discrete means separate and distinct.", "Discrete means careful; discreet means separate.", "Both mean separate.", "Both mean careful."], 0,
    "A discreet servant; discrete steps in a process.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “apathetic” is correct?",
    ["Few people voted because many young people were apathetic about politics.", "The apathetic river overflowed.", "He apathetically the door.", "The apathetic food was spicy."], 0,
    "Apathetic means showing no interest or concern.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “unanimous” mean?", ["Agreed by everyone", "Agreed by most people", "Without a name", "Happening once a year"], 0,
    "A unanimous decision has the support of every member.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The ______ of paper made writing much cheaper.", ["invention", "intention", "invitation", "inspection"], 0,
    "An invention is something new that is created.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person who makes pots and dishes from clay”.", ["Potter", "Painter", "Carpenter", "Weaver"], 0,
    "A potter shapes and fires clay.")

for sent, right, wrong, exp in [
    ("The host gave us a GENIAL welcome.", "friendly and cheerful", ["cold", "short", "formal"], "Genial means friendly and cheerful."),
    ("The volcano has been DORMANT for centuries.", "inactive", ["erupting", "growing", "dangerous"], "Dormant means temporarily inactive."),
    ("The HAUGHTY official would not listen to anyone.", "proud and arrogant", ["humble", "busy", "tired"], "Haughty means arrogantly superior."),
    ("A VAST forest covers the hills.", "huge", ["small", "young", "thin"], "Vast means of very great size."),
    ("We walked for hours under the SCORCHING sun.", "very hot", ["mild", "pale", "setting"], "Scorching means extremely hot."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("early", "late", ["soon", "prompt", "first"], "Early means before the usual time; late means after it."),
    ("full", "empty", ["packed", "crowded", "complete"], "Full and empty are opposites."),
    ("ask", "answer", ["question", "enquire", "request"], "To ask is to put a question; to answer is to reply."),
    ("guest", "host", ["visitor", "caller", "friend"], "A guest visits; a host receives the guest."),
    ("minor", "major", ["small", "slight", "petty"], "Minor means less important; major means more important."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("early", "full") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a class of 35 students, Kezang is 10th from the bottom. What is his rank from the top?", ["26th", "25th", "27th", "24th"], 0,
    "35 − 10 + 1 = 26th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Paro is warmer than Haa in winter. Punakha is warmer than Paro. Which of the three is the coldest?", ["Haa", "Paro", "Punakha", "They are all the same"], 0,
    "Punakha > Paro > Haa in warmth, so Haa is coldest.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 0.5% of 2,000?", ["10", "100", "1", "5"], 0,
    "2,000 × 0.005 = 10.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "The number of households in a village grew from 800 to 1,000. What is the percentage increase?", ["25%", "20%", "200%", "80%"], 0,
    "200 ÷ 800 × 100 = 25%.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A bus travels 240 km in 6 hours. What is its average speed?", ["40 km/h", "36 km/h", "48 km/h", "60 km/h"], 0,
    "240 ÷ 6 = 40 km/h.")
add(A, "Rates and cost", "foundation", "Tea costs Nu. 350 a kilogram and sugar Nu. 60 a kilogram. What do 2 kg of tea and 3 kg of sugar cost?", ["Nu. 880", "Nu. 820", "Nu. 410", "Nu. 1,230"], 0,
    "2 × 350 + 3 × 60 = 700 + 180 = Nu. 880.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nZ  V  R  N  ?", ["J", "K", "I", "L"], 0,
    "Each letter is four places before the one before: N (14) − 4 = J (10).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nACE  GIK  MOQ  ?", ["SUW", "RTV", "SVY", "TUV"], 0,
    "Every other letter of the alphabet: A C E, G I K, M O Q, S U W.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n10, 9, 7, 4, 0, ?", ["−5", "−4", "−6", "5"], 0,
    "Take away 1, 2, 3, 4, then 5: 0 − 5 = −5.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n1, 2, 6, 15, 31, ?", ["56", "47", "62", "57"], 0,
    "The differences are 1, 4, 9, 16 (square numbers), so the next is 25: 31 + 25 = 56.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "standard", "If:\n1, 2 = 9\n2, 3 = 25\n3, 1 = 16\nthen 4, 2 = ?", ["36", "20", "12", "18"], 0,
    "Rule: add the numbers and square the result. (1 + 2)² = 9, (2 + 3)² = 25, (3 + 1)² = 16, so (4 + 2)² = 36.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nNose is to smell as tongue is to:", ["Taste", "Mouth", "Speak", "Teeth"], 0,
    "The nose is used to smell; the tongue is used to taste.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nGold is to jeweller as wood is to:", ["Carpenter", "Forest", "Axe", "Tailor"], 0,
    "A jeweller works with gold; a carpenter works with wood.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters RGANOE, you get the name of a:", ["Fruit", "Colourless gas", "Musical note", "River"], 0,
    "RGANOE unscrambles to ORANGE.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which number is the odd one out: 11, 13, 17, 21?", ["21", "11", "13", "17"], 0,
    "11, 13 and 17 are prime; 21 = 3 × 7 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: No fish are mammals. All whales are mammals.\n\nConclusions:\nI. No whales are fish.\nII. Some mammals are whales.",
    ["Both follow", "Only conclusion I follows", "Only conclusion II follows", "Neither follows"], 0,
    "Whales are mammals and no mammal is a fish, so no whale is a fish (I); since all whales are mammals, some mammals are whales (II).")
add(A, "Logical puzzles", "standard", "A ribbon 60 cm long is cut into pieces 12 cm long. How many cuts are needed?", ["4", "5", "6", "12"], 0,
    "60 ÷ 12 = 5 pieces, which needs 5 − 1 = 4 cuts.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many edges does a triangular pyramid (tetrahedron) have?", ["6", "4", "3", "8"], 0,
    "3 edges round the base and 3 rising to the top: 6.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 1 − (1/2 + 1/4)?", ["1/4", "1/2", "3/4", "1/8"], 0,
    "1/2 + 1/4 = 3/4; 1 − 3/4 = 1/4.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "The angles of a triangle are in the ratio 3 : 4 : 5. What is the largest angle?", ["75°", "60°", "90°", "45°"], 0,
    "180 ÷ 12 = 15° per part; 5 × 15 = 75°.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 6² + 8²\nColumn B: 10²", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "36 + 64 = 100 = 10².", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Facing north, Tenzin turns 90° clockwise twice and then 90° anticlockwise once. Which direction is he facing now?", ["East", "West", "South", "North"], 0,
    "North → east → south, then back anticlockwise to east.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "How many days are there in July and August together?", ["62", "61", "60", "59"], 0,
    "31 + 31 = 62.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "How many bones are there in the body of an adult human?", ["206", "106", "306", "256"], 0,
    "An adult skeleton has 206 bones.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is an L-shape of dots. How many dots will Figure 5 have?",
    ["9", "10", "8", "11"], 0,
    "1, 3, 5, 7 - two more each time - so Figure 5 has 9.", image="/papers/soma/b30-lshape.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
V = "Study the bar chart (real figures; source: Election Commission of Bhutan) and answer the question.\n\n"
IMG = "/papers/soma/b30-primary.png"
SRC = " Source: Election Commission of Bhutan, declaration of results of the National Assembly primary round, 1 December 2023."
add(DI, "Bar charts", "foundation", V + "How many votes did the five parties receive altogether?", ["313,162", "303,162", "323,162", "133,217"], 0, "133,217 + 61,331 + 46,694 + 41,106 + 30,814 = 313,162." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", V + "By how many votes did PDP lead BTP?", ["71,886", "61,886", "72,886", "86,523"], 0, "133,217 − 61,331 = 71,886." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", V + "How many parties won more than 40,000 votes?", ["4", "3", "5", "2"], 0, "PDP, BTP, DPT and DNT; DTT had 30,814." + SRC, image=IMG)
add(DI, "Bar charts", "standard", V + "PDP’s votes were about how many times BTP’s votes?", ["About 2.2 times", "About 1.5 times", "About 3 times", "About 4.3 times"], 0, "133,217 ÷ 61,331 ≈ 2.17." + SRC, image=IMG)
P = "Study the pie chart (real figures; source: Election Commission of Bhutan) and answer the question.\n\n"
IMG = "/papers/soma/b30-shares.png"
add(DI, "Pie charts", "standard", P + "Only the top two parties went on to the general round. What share of the primary-round votes did they win together?", ["62.11%", "57.44%", "42.53%", "34.49%"], 0, "42.53 + 19.58 = 62.11%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", P + "By how many percentage points did DPT’s share exceed DNT’s?", ["1.79", "2.79", "1.21", "4.67"], 0, "14.91 − 13.12 = 1.79 percentage points." + SRC, image=IMG)
add(DI, "Pie charts", "advanced", P + "About what angle at the centre does PDP’s slice make?", ["About 153°", "About 143°", "About 120°", "About 180°"], 0, "42.53% of 360° ≈ 153°." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", P + "The Election Commission reported a turnout of 63% in the primary round. At that rate, how many of every 1,000 registered voters voted?", ["630", "370", "425", "63"], 0, "63% of 1,000 = 630." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b30-temps.png"
add(DI, "Line charts", "foundation", L + "When was the valley warmest during the day?", ["3 p.m.", "12 noon", "6 p.m.", "9 a.m."], 0, "17 °C at 3 p.m.", image=IMG)
add(DI, "Line charts", "foundation", L + "By how many degrees did the temperature rise from 6 a.m. to 3 p.m.?", ["14 °C", "12 °C", "17 °C", "9 °C"], 0, "17 − 3 = 14 °C.", image=IMG)
add(DI, "Line charts", "foundation", L + "By how many degrees did the temperature fall from 3 p.m. to 9 p.m.?", ["11 °C", "6 °C", "9 °C", "14 °C"], 0, "17 − 6 = 11 °C.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the mean of the six temperature readings?", ["10 °C", "11 °C", "9 °C", "12 °C"], 0, "(3 + 8 + 15 + 17 + 11 + 6) ÷ 6 = 60 ÷ 6 = 10 °C.", image=IMG)
add(DI, "Line charts", "foundation", L + "What is the difference between the 12 noon and the 6 p.m. readings?", ["4 °C", "6 °C", "2 °C", "5 °C"], 0, "15 − 11 = 4 °C.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Sales at a school canteen on one day\n\n| Item | Number sold | Price each (Nu.) |\n|---|---|---|\n| Momo (plate) | 120 | 50 |\n| Noodles (bowl) | 80 | 40 |\n| Tea (cup) | 200 | 10 |\n| Rice meal | 60 | 70 |\n\n")
add(DI, "Tables", "foundation", T + "How much money did the momo bring in?", ["Nu. 6,000", "Nu. 5,000", "Nu. 600", "Nu. 7,200"], 0, "120 × 50 = Nu. 6,000.")
add(DI, "Tables", "standard", T + "What was the canteen’s total income for the day?", ["Nu. 15,400", "Nu. 14,400", "Nu. 16,400", "Nu. 13,200"], 0, "6,000 + 3,200 + 2,000 + 4,200 = Nu. 15,400.")
add(DI, "Tables", "foundation", T + "Which item brought in the most money?", ["Momo", "Rice meal", "Noodles", "Tea"], 0, "Momo Nu. 6,000; rice Nu. 4,200; noodles Nu. 3,200; tea Nu. 2,000.")
add(DI, "Tables", "foundation", T + "Which item sold in the greatest number?", ["Tea", "Momo", "Noodles", "Rice meal"], 0, "200 cups of tea.")
add(DI, "Tables", "foundation", T + "How much more did the momo earn than the noodles?", ["Nu. 2,800", "Nu. 2,000", "Nu. 3,200", "Nu. 1,800"], 0, "6,000 − 3,200 = Nu. 2,800.")
add(DI, "Statistics basics", "standard", "The mean of seven numbers is 10. Six of them are 8, 9, 10, 11, 12 and 13. What is the seventh?", ["7", "10", "8", "6"], 0,
    "7 × 10 = 70; 70 − 63 = 7.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 0.5, 2.25, 1.75 and 3?", ["2.5", "3", "1.75", "2.25"], 0,
    "3 − 0.5 = 2.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "advanced", "A cyclist rides 30 km at 60 km/h and another 30 km at 30 km/h. What is the average speed for the whole 60 km?", ["40 km/h", "45 km/h", "50 km/h", "35 km/h"], 0,
    "Time = 0.5 h + 1 h = 1.5 h; 60 ÷ 1.5 = 40 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "standard", "The average age of a husband and wife is 30. With their child, the average age of the three is 21. How old is the child?", ["3", "9", "21", "6"], 0,
    "3 × 21 − 2 × 30 = 63 − 60 = 3.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of books sold on each day of one week?", ["Bar chart", "Pie chart", "Scatter graph", "Distance–time graph"], 0,
    "Separate days are compared in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the value of a car falls each year over ten years?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figure and answer the question.\n\nWhich fraction comes next in the series?", ["4/5", "4/6", "5/6", "3/5"], 0,
    "The top and bottom numbers each go up by one: 1/2, 2/3, 3/4, 4/5.", image="/papers/soma/b30-fracs.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a BOOK REVIEW), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "དཔེ་དེབ་ བསྐྱར་ཞིབ།\n"
       "“བྱམས་པའི་ སྒྲུང་” ཟེར་མི་ དཔེ་དེབ་འདི་ནང་ ཤོག་ངོས་ ༡༢༠ དང་ སྒྲུང་ ༡༠ ཡོད། སྒྲུང་ག་ར་ གཡུས་ཁའི་ མི་ཚེ་ལས་ "
       "ལེན་ཏེ་ བྲིས་ཡོདཔ་ཨིན། ཚིག་ ལཱ་སླ་ཏོག་ཏོ་ བཀོལ་ཡོདཔ་ལས་ ལོ་ ༡༠ ལས་ལྷག་པའི་ ཨ་ལོ་ཚུ་གིས་ ལྷག་ཚུགས། ང་གིས་ "
       "དཔེ་དེབ་འདི་ ཆ་རོགས་ག་ར་ལུ་ ལྷག་ཟེར་ བསམ་འཆར་ བཀོད་ནི་ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("དཔེ་དེབ་འདི་ནང་ ཤོག་ངོས་ ག་དེམ་ཅིག་ ཡོདཔ་སྨོ?", "How many pages does the book have?", ["༡༢༠", "༡༠", "༡༢", "༢༠"], 0, "120 pages.", "foundation"),
    ("དཔེ་དེབ་འདི་ནང་ སྒྲུང་ ག་དེམ་ཅིག་ ཡོདཔ་སྨོ?", "How many stories are in the book?", ["༡༠", "༡༢༠", "༥", "༢༠"], 0, "10 stories.", "foundation"),
    ("སྒྲུང་ཚུ་ ག་ཅི་ལས་ ལེན་ཏེ་ བྲིས་ཡོདཔ་སྨོ?", "What are the stories based on?", ["གཡུས་ཁའི་ མི་ཚེ", "ཁྲོམ་གྱི་ མི་ཚེ", "ཕྱི་རྒྱལ་གྱི་ ལོ་རྒྱུས", "སེམས་ཅན་གྱི་ རྩེད་མོ"], 0, "Village life (གཡུས་ཁའི་ མི་ཚེ).", "standard"),
    ("དཔེ་དེབ་འདི་ ག་གིས་ ལྷག་ཚུགསཔ་སྨོ?", "Who can read the book?", ["ལོ་ ༡༠ ལས་ལྷག་པའི་ ཨ་ལོ་ཚུ", "ལོ་ ༥ ལས་ཉུང་བའི་ ཨ་ལོ་ཚུ", "སློབ་དཔོན་ རྐྱངམ་ཅིག", "རྒན་རྒས་ རྐྱངམ་ཅིག"], 0, "Children older than 10.", "standard"),
    ("བསྐྱར་ཞིབ་ འབད་མི་གིས་ ག་ཅི་ བསམ་འཆར་ བཀོད་ཡི་ག?", "What does the reviewer recommend?", ["ཆ་རོགས་ག་ར་གིས་ ལྷག་དགོ", "ཨ་ལོ་ཚུ་གིས་ ལྷག་མི་དགོ", "དཔེ་དེབ་འདི་ ཉོ་མི་དགོ", "སྒྲུང་ཚུ་ ཡུན་རིང་དྲགས་ཨིན"], 0, "That all friends should read it.", "foundation"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b30-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཤོག་ངོས", "ཤོག་ལྷེ", ["ཤོག་སྒྲིལ", "ཡིག་སྣོད", "སྨྱུ་གུ"], "page"),
    ("བསམ་འཆར", "བསམ་ཚུལ", ["དྲི་བ", "ལན", "གཏམ་རྒྱུད"], "opinion, suggestion"),
    ("ཉམས་ལེན", "ལག་ལེན", ["ཐ་སྙད", "ཡིད་ཆེས", "ངལ་གསོ"], "practice"),
    ("རྩོམ་པ་པོ", "རྩོམ་བྲིས་པ", ["ཀློག་པ་པོ", "ཚོང་པ", "དཔར་སྐྲུན་པ"], "author, writer"),
    ("མཛེས་སྡུག", "མཛེས་ཆ", ["ཉེས་པ", "སྐྱོན", "བཙོག་པ"], "beauty"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nདཔེ་དེབ་འདི་ གོང་ ཆུང་ ཨིན། འ་ནི་འདི་ གོང་ ______ ཨིན།\n\n(Fill the blank with the opposite: “This book is CHEAP (low price). That one is ___.”)",
    ["ཆེ", "ཆུང", "ཉུང", "མེད"], 0, "The opposite of གོང་ཆུང (cheap) is གོང་ཆེ (expensive).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nདཔེ་དེབ་ སྒྲོམ་གྱི་ སྟེང་ལུ་ ཡོད། ཤོག་བུ་ སྒྲོམ་གྱི་ ______ ལུ་ ཡོད།\n\n(Fill the blank with the opposite: “The book is ON the box. The paper is ___ the box.”)",
    ["འོག", "སྟེང", "ནང", "རྒྱབ"], 0, "The opposite of སྟེང (on, above) is འོག (under, below).")
for w, o, wrong, en in [
    ("ལེགས་བཤད", "ཉེས་བཤད", ["བཀའ་སློབ", "ལམ་སྟོན", "བསླབ་བྱ"], "good counsel / bad, harmful speech"),
    ("བློ་ཚིམ", "བློ་ཕམ", ["ཡིད་ཚིམ", "དགའ་བ", "སྤྲོ་བ"], "satisfied / disappointed"),
    ("མཐོ་རིམ", "དམའ་རིམ", ["བར་རིམ", "གོང་རིམ", "སློབ་རིམ"], "higher level / lower level"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ སྒྲོམ་ནང་ ཡོད།", "The lama's ___ (scripture, book) is in the box.", ["ཕྱག་དཔེ", "དཔེ་དེབ", "ཤོག་བུ", "ཡི་གུ"],
     "A lama's book or scripture is called ཕྱག་དཔེ (honorific)."),
    ("སློབ་དཔོན་གྱི་ ______ ཆག་སོ་ཡི།", "The teacher's ___ (pen) broke.", ["ཕྱག་སྨྱུག", "སྨྱུ་གུ", "ཤོག་བུ", "ཡིག་སྣོད"],
     "For a teacher, the honorific of སྨྱུ་གུ (pen) is ཕྱག་སྨྱུག."),
    ("ཨ་ཞང་གི་ ______ ན་ཡི།", "Uncle's ___ (finger) hurts.", ["ཕྱག་མཛུབ", "མཛུབ་མོ", "ལག་པ", "རྐང་པ"],
     "For an elder, the honorific of མཛུབ་མོ (finger) is ཕྱག་མཛུབ."),
    ("བླམ་གྱི་ ______ དཀརཔོ་ ཨིན།", "The lama's ___ (pillow) is white.", ["དབུ་སྔས", "སྔས་སྟན", "ཉལ་ཁྲི", "གདན"],
     "A lama's pillow is called དབུ་སྔས (honorific)."),
    ("ང་གི་ ______ ཆག་སོ་ཡི།", "My ___ (pen) broke.", ["སྨྱུ་གུ", "ཕྱག་སྨྱུག", "ཕྱག་དཔེ", "ཕྱག་ཡིག"],
     "Honorific words are never used for oneself, so the plain word སྨྱུ་གུ is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nརྫོང་དཔོན་______་ལས་ཁུངས།\n\n(Choose the correct genitive particle: “the dzongdag’s office”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “རྫོང་དཔོན” ends in ན, so: རྫོང་དཔོན་གྱི་ལས་ཁུངས། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདཔལ་འབྱོར་______་དཔེ་དེབ་ཅིག་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Peljor wrote a book.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, མ, ར and ལ. “དཔལ་འབྱོར” ends in ར, so: དཔལ་འབྱོར་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁོ་ སྨན་པ་ ______ སླབ་ཨིན།\n\n(Choose the correct word: “He talks LIKE a doctor.”)",
    ["བཟུམ", "ལས", "ལུ", "གིས"], 0, "Likeness (“like”) is shown by བཟུམ: སྨན་པ་བཟུམ་།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “author” is correct?)", ["རྩོམ་པ་པོ", "རྩོམ་པོ་པ", "ཙོམ་པ་པོ", "རྩོམས་པ་པོ"], 0,
    "Author is spelt རྩོམ་པ་པོ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “review, re-examination” is correct?)", ["བསྐྱར་ཞིབ", "སྐྱར་ཞིབ", "བསྐྱར་ཞིབས", "བསྐར་ཞིབ"], 0,
    "Review is spelt བསྐྱར་ཞིབ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch30():
    from collections import Counter
    from fractions import Fraction as F
    v = [133217, 61331, 46694, 41106, 30814]  # REAL (ECB)
    sh = [42.53, 19.58, 14.91, 13.12, 9.83]  # REAL (ECB published)
    assert sum(v) == 313162 and v[0] - v[1] == 71886 and sum(x > 40000 for x in v) == 4 and round(v[0] / v[1], 1) == 2.2
    assert round(sh[0] + sh[1], 2) == 62.11 and round(sh[2] - sh[3], 2) == 1.79 and round(sh[0] * 3.6) == 153 and 1000 * .63 == 630
    assert all(abs(round(x / sum(v) * 100, 2) - s) <= .02 for x, s in zip(v, sh))
    t = [3, 8, 15, 17, 11, 6]; assert t.index(max(t)) == 3 and 17 - 3 == 14 and 17 - 6 == 11 and sum(t) / 6 == 10 and 15 - 11 == 4
    inc = [120 * 50, 80 * 40, 200 * 10, 60 * 70]; assert inc == [6000, 3200, 2000, 4200] and sum(inc) == 15400 and inc.index(max(inc)) == 0 and 6000 - 3200 == 2800
    assert 70 - 63 == 7 and 3 - .5 == 2.5 and 60 / 1.5 == 40 and 63 - 60 == 3 and F(4, 5) == F(3 + 1, 4 + 1) and 7 + 2 == 9
    assert 35 - 10 + 1 == 26 and 2000 * .005 == 10 and 200 / 800 == .25 and 240 / 6 == 40 and 2 * 350 + 3 * 60 == 880
    assert chr(ord("N") - 4) == "J" and 0 - 5 == -5 and 31 + 25 == 56 and [(a + b) ** 2 for a, b in [(1, 2), (2, 3), (3, 1), (4, 2)]] == [9, 25, 16, 36]
    assert sorted("RGANOE") == sorted("ORANGE") and 60 // 12 - 1 == 4 and 1 - (F(1, 2) + F(1, 4)) == F(1, 4) and 180 // 12 * 5 == 75 and 6 ** 2 + 8 ** 2 == 10 ** 2 and 31 + 31 == 62
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 8


check_batch30()

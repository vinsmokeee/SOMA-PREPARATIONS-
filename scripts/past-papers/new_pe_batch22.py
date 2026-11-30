# PE batch 22 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a WEATHER FORECAST,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the unemployment bar chart (NSB Labour Force Survey Q4 2024, Q3 2025) and the Punatsangchhu-II capacity line (Embassy of India Thimphu; BBS) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-22"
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
           "Most bats hunt at night, when their eyes are of little use. Instead they find their way by sound. A flying bat "
           "sends out a stream of very high-pitched calls, far too high for human ears to hear. When the sound strikes an "
           "object, such as a tree, a wall or a moth, an echo bounces back. From the time the echo takes to return, the bat "
           "can judge how far away the object is, and from small differences between what its two ears hear, it can tell "
           "where the object is and even how it is moving.\n\n"
           "This skill is called echolocation. As a bat closes in on an insect, it calls faster and faster, so that it "
           "receives more information in the last moments before the catch.\n\n"
           "Dolphins use echolocation under water, and engineers have borrowed the same idea for sonar, which ships use to "
           "measure the depth of the sea and to find objects beneath the surface.\n\n")
PQ = [
    ("How do most bats find their way at night?", ["By listening to the echoes of their own calls", "By their excellent eyesight", "By following the Moon", "By smell alone"], 0,
     "“Instead they find their way by sound … an echo bounces back.”"),
    ("What tells a bat how far away an object is?", ["The time the echo takes to return", "The colour of the object", "How loud the wind is", "The size of the bat’s wings"], 0,
     "“From the time the echo takes to return, the bat can judge how far away the object is.”"),
    ("Why does a bat call faster as it closes in on an insect?", ["To receive more information just before the catch", "To frighten the insect", "To call other bats", "Because it is tired"], 0,
     "“It calls faster and faster, so that it receives more information in the last moments before the catch.”"),
    ("The phrase “closes in on” in the second paragraph most nearly means", ["comes nearer to", "runs away from", "shuts the door on", "hides behind"], 0,
     "To close in on something is to get nearer to it."),
    ("According to the passage, what is sonar used for?", ["Measuring the depth of the sea and finding objects under water", "Catching insects", "Helping bats see", "Sending radio messages"], 0,
     "Ships use sonar “to measure the depth of the sea and to find objects beneath the surface”."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b22-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "These trousers ______ too long for me.", ["are", "is", "was", "has"], 0,
    "“Trousers” is a plural noun, so it takes “are”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "She can swim very well, ______?", ["can’t she", "doesn’t she", "isn’t she", "can she"], 0,
    "A positive statement with “can” takes the negative tag “can’t she?”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "Each of the girls ______ given a prize.", ["was", "were", "are", "have"], 0,
    "“Each” is singular, so the verb is “was”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "I am looking forward to ______ you at the tshechu.", ["seeing", "see", "saw", "be seeing"], 0,
    "In “look forward to”, “to” is a preposition, so it is followed by the -ing form.")
add(ENG, "Grammar", "foundation", FILL + "She has lived in Bumthang ______ she was a child.", ["since", "for", "from", "during"], 0,
    "“Since” is used with a point in time (when she was a child).")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “prescribe” and “proscribe”?",
    ["Prescribe means to order or advise a treatment; proscribe means to forbid.", "Proscribe means to advise a treatment; prescribe means to forbid.", "Both mean to forbid.", "Both mean to advise."], 0,
    "The doctor prescribed rest; the law proscribes smoking in public.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “superfluous” is correct?",
    ["Remove the superfluous words so that the notice is short and clear.", "The superfluous river flooded the town.", "He superfluoused the meeting.", "She was superfluous of the exam."], 0,
    "Superfluous means more than is needed.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “ambidextrous” mean?", ["Able to use both hands equally well", "Afraid of heights", "Able to speak many languages", "Born in two countries"], 0,
    "An ambidextrous archer can shoot with either hand.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The two reports were so ______ that they could not both be true.", ["contradictory", "similar", "accurate", "detailed"], 0,
    "Contradictory means opposing each other.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a word that has the same meaning as another word”.", ["Synonym", "Antonym", "Homonym", "Acronym"], 0,
    "“Big” is a synonym of “large”.")

for sent, right, wrong, exp in [
    ("The DOCILE yak let the children lead it.", "gentle and obedient", ["wild", "hungry", "noisy"], "Docile means easily led or managed."),
    ("Delays were INEVITABLE in such heavy snow.", "unavoidable", ["unusual", "short", "planned"], "Inevitable means certain to happen."),
    ("The family held a LAVISH feast for the wedding.", "rich and generous", ["simple", "small", "late"], "Lavish means very generous or costly."),
    ("Most of the staff RESIDE in the town.", "live", ["work", "shop", "travel"], "To reside is to live in a place."),
    ("The meeting came to an ABRUPT end.", "sudden", ["happy", "expected", "slow"], "Abrupt means sudden and unexpected."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("sorrow", "joy", ["grief", "sadness", "pain"], "Sorrow means deep sadness; joy means great happiness."),
    ("wealth", "poverty", ["riches", "money", "fortune"], "Wealth means riches; poverty means lack of money."),
    ("hollow", "solid", ["empty", "open", "deep"], "Hollow means empty inside; solid means filled throughout."),
    ("forbid", "allow", ["ban", "stop", "refuse"], "To forbid is to refuse to allow."),
    ("dull", "bright", ["dim", "faint", "grey"], "A dull colour lacks brightness."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("forbid", "dull") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Nima ranks 7th from the top in a class of 25 students. What is his rank from the bottom?", ["19th", "18th", "20th", "17th"], 0,
    "25 − 7 + 1 = 19th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Lhamo is shorter than Phurba but taller than Jamyang. Kinzang is taller than Phurba. Who is the second tallest?", ["Phurba", "Kinzang", "Lhamo", "Jamyang"], 0,
    "Kinzang > Phurba > Lhamo > Jamyang.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "The price of a bag falls from Nu. 500 to Nu. 400. What is the percentage decrease?", ["20%", "25%", "10%", "80%"], 0,
    "100 ÷ 500 × 100 = 20%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "Pema scored 45 out of 60 in a test. What is her percentage?", ["75%", "70%", "80%", "45%"], 0,
    "45 ÷ 60 × 100 = 75%.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "standard", "A man walks 4 km in 50 minutes. How far will he walk in 2½ hours at the same speed?", ["12 km", "10 km", "15 km", "8 km"], 0,
    "2½ hours = 150 minutes = 3 × 50 minutes, so 3 × 4 = 12 km.")
add(A, "Rates and cost", "standard", "3 notebooks and 2 pens cost Nu. 110. One notebook costs Nu. 30. What does one pen cost?", ["Nu. 10", "Nu. 20", "Nu. 15", "Nu. 40"], 0,
    "3 × 30 = 90; 110 − 90 = 20 for 2 pens, so Nu. 10 each.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nY  V  S  P  ?", ["M", "N", "L", "O"], 0,
    "Each letter is three places before the one before: P (16) − 3 = M (13).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nZY  XW  VU  ?", ["TS", "ST", "UT", "SR"], 0,
    "The alphabet is written backwards in pairs: ZY, XW, VU, TS.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n7, 14, 28, 56, ?", ["112", "84", "98", "70"], 0,
    "Each term is doubled: 56 × 2 = 112.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 3, 5, 9, 17, ?", ["33", "25", "34", "31"], 0,
    "Each term is doubled and 1 is taken away: 17 × 2 − 1 = 33.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 2 = 11\n4, 4 = 24\n1, 6 = 13\nthen 8, 3 = ?", ["35", "24", "11", "27"], 0,
    "Rule: add the numbers and add their product. 3 + 2 + 6 = 11, 4 + 4 + 16 = 24, 1 + 6 + 6 = 13, so 8 + 3 + 24 = 35.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nPilot is to aeroplane as captain is to:", ["Ship", "Sea", "Sailor", "Port"], 0,
    "A pilot commands an aeroplane; a captain commands a ship.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nShoe is to foot as hat is to:", ["Head", "Hair", "Cap", "Neck"], 0,
    "A shoe is worn on the foot; a hat is worn on the head.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters CPLENI, you get the name of something used for:", ["Writing", "Cooking", "Digging", "Sleeping"], 0,
    "CPLENI unscrambles to PENCIL.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which of these is the odd one out: copper, iron, silver, wood?", ["Wood", "Copper", "Iron", "Silver"], 0,
    "Copper, iron and silver are metals; wood is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: No dog is a cat. Some pets are dogs.\n\nConclusions:\nI. Some pets are not cats.\nII. No pet is a cat.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The pets that are dogs cannot be cats, so some pets are not cats (I). Other pets may be cats, so II does not follow.")
add(A, "Logical puzzles", "standard", "In a code, each letter stands for its position in the alphabet and a word is coded as the sum. If CAT = 24, what is DOG?", ["26", "24", "27", "30"], 0,
    "C (3) + A (1) + T (20) = 24; D (4) + O (15) + G (7) = 26.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many faces does a pentagonal prism have?", ["7", "5", "10", "15"], 0,
    "2 pentagonal ends and 5 rectangular sides: 7 faces.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "Which of these fractions is the smallest: 4/7, 3/5, 5/9, 2/3?", ["5/9", "4/7", "3/5", "2/3"], 0,
    "As decimals: 0.571, 0.6, 0.556, 0.667. 5/9 is the smallest.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 1,200 is divided between Dorji and Pema in the ratio 7 : 8. How much does Dorji get?", ["Nu. 560", "Nu. 640", "Nu. 600", "Nu. 700"], 0,
    "1,200 ÷ 15 = 80 per part; 7 × 80 = Nu. 560.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 15% of 200\nColumn B: 20% of 150", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "Both are 30.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Wangchuk walks 8 km east and then 6 km north. How far is he from his starting point in a straight line?", ["10 km", "14 km", "2 km", "12 km"], 0,
    "√(8² + 6²) = √100 = 10 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "advanced", "A meeting is held every 9 days. If one meeting is on a Monday, on which day of the week is the 4th meeting after it?", ["Tuesday", "Monday", "Wednesday", "Thursday"], 0,
    "4 × 9 = 36 days = 5 weeks + 1 day, so it falls on a Tuesday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "At sea level, at what temperature does pure water boil?", ["100 °C", "90 °C", "0 °C", "212 °C"], 0,
    "Pure water boils at 100 °C at sea level (it boils at a lower temperature high in the mountains).", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nEach figure is a large triangle divided into small triangles. How many small triangles will Figure 4 have?",
    ["16", "12", "10", "15"], 0,
    "The figures have 1, 4 and 9 small triangles (1², 2², 3²), so Figure 4 has 4² = 16.", image="/papers/soma/b22-trigrid.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
U = "Study the bar chart (real figures; source: National Statistics Bureau, Labour Force Survey) and answer the question.\n\n"
IMG = "/papers/soma/b22-lfs.png"
SRC = " Source: National Statistics Bureau, Quarterly Labour Force Survey (Q4 2024; Q3 2025)."
add(DI, "Bar charts", "standard", U + "In Q4 2024, the youth unemployment rate was about how many times the rate for all workers?", ["About 5.7 times", "About 3 times", "About 14.6 times", "About 2 times"], 0, "17.7 ÷ 3.12 ≈ 5.7." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", U + "By how many percentage points did the youth rate exceed the rate for all workers in Q3 2025?", ["14.6", "14.58", "21.0", "13.6"], 0, "17.8 − 3.2 = 14.6 percentage points." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", U + "By how many percentage points did the rate for all workers change from Q4 2024 to Q3 2025?", ["Rose by 0.08", "Fell by 0.08", "Rose by 0.8", "Did not change"], 0, "3.2 − 3.12 = 0.08 percentage points higher." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", U + "At the Q4 2024 youth rate, about how many of every 1,000 young people in the labour force were unemployed?", ["177", "31", "17", "823"], 0, "17.7% of 1,000 = 177." + SRC, image=IMG)
P = "Study the line graph (real figures; sources: Embassy of India, Thimphu; BBS) and answer the question.\n\n"
IMG = "/papers/soma/b22-phpa.png"
SRC = " Sources: Embassy of India, Thimphu; BBS (Punatsangchhu-II, six units of 170 MW)."
add(DI, "Line charts", "foundation", P + "How many units were running by May 2025?", ["4", "3", "5", "6"], 0, "680 ÷ 170 = 4 units." + SRC, image=IMG)
add(DI, "Line charts", "foundation", P + "How many megawatts came online after December 2024?", ["680 MW", "340 MW", "1,020 MW", "850 MW"], 0, "1,020 − 340 = 680 MW." + SRC, image=IMG)
add(DI, "Line charts", "standard", P + "By May 2025, about what fraction of the plant’s full capacity was in operation?", ["Two-thirds", "One-half", "Three-quarters", "One-third"], 0, "680 ÷ 1,020 = 2/3." + SRC, image=IMG)
add(DI, "Line charts", "advanced", P + "Running at full capacity for one whole day, how much energy would the plant produce?", ["24,480 MWh", "1,020 MWh", "4,080 MWh", "42,500 MWh"], 0, "1,020 MW × 24 h = 24,480 MWh." + SRC, image=IMG)
D = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b22-day.png"
add(DI, "Pie charts", "foundation", D + "What angle at the centre does the Sleep slice make?", ["120°", "80°", "90°", "100°"], 0, "8 ÷ 24 × 360° = 120°.", image=IMG)
add(DI, "Pie charts", "foundation", D + "About what percentage of the day does Tshering spend at school?", ["29%", "7%", "25%", "35%"], 0, "7 ÷ 24 × 100 ≈ 29%.", image=IMG)
add(DI, "Pie charts", "foundation", D + "What fraction of the day is spent on study and play together?", ["5/24", "1/5", "5/12", "1/4"], 0, "3 + 2 = 5 hours out of 24.", image=IMG)
add(DI, "Pie charts", "foundation", D + "How many more hours does Tshering sleep than study?", ["5", "4", "3", "6"], 0, "8 − 3 = 5 hours.", image=IMG)
add(DI, "Pie charts", "foundation", D + "What angle at the centre does the Other slice make?", ["60°", "40°", "45°", "90°"], 0, "4 ÷ 24 × 360° = 60°.", image=IMG)
V = ("Study the table (illustrative figures) and answer the question.\n\n"
     "| Vegetable (per kg) | Last year (Nu.) | This year (Nu.) |\n|---|---|---|\n| Carrot | 30 | 36 |\n| Beans | 40 | 50 |\n| Garlic | 120 | 144 |\n| Peas | 25 | 35 |\n\n")
add(DI, "Tables", "standard", V + "For which vegetable was the percentage rise in price the greatest?", ["Peas", "Garlic", "Beans", "Carrot"], 0, "Rises: carrot 20%, beans 25%, garlic 20%, peas 40%.")
add(DI, "Tables", "foundation", V + "What do 2 kg of beans and 1 kg of garlic cost this year?", ["Nu. 244", "Nu. 194", "Nu. 200", "Nu. 288"], 0, "2 × 50 + 144 = Nu. 244.")
add(DI, "Tables", "standard", V + "What was the average price of the four vegetables last year?", ["Nu. 53.75", "Nu. 66.25", "Nu. 50", "Nu. 215"], 0, "(30 + 40 + 120 + 25) ÷ 4 = 215 ÷ 4 = Nu. 53.75.")
add(DI, "Tables", "foundation", V + "Which vegetable’s price rose by the most ngultrum?", ["Garlic", "Peas", "Beans", "Carrot"], 0, "Rises: carrot 6, beans 10, garlic 24, peas 10.")
add(DI, "Tables", "foundation", V + "By how much did the price of beans rise?", ["Nu. 10", "Nu. 5", "Nu. 25", "Nu. 50"], 0, "50 − 40 = Nu. 10.")
add(DI, "Statistics basics", "foundation", "What is the mode of 2, 4, 4, 6, 6, 6 and 8?", ["6", "4", "5", "8"], 0,
    "6 appears three times, more often than any other value.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "The mean of five numbers is 12. Four of them are 10, 14, 9 and 15. What is the fifth?", ["12", "10", "14", "48"], 0,
    "5 × 12 = 60; 60 − (10 + 14 + 9 + 15) = 60 − 48 = 12.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of three consecutive even numbers is 20. What is the largest of them?", ["22", "20", "24", "21"], 0,
    "The numbers are 18, 20 and 22.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "Section A has 20 students with an average mark of 60. Section B has 30 students with an average of 70. What is the average mark of all 50 students?", ["66", "65", "64", "68"], 0,
    "(20 × 60 + 30 × 70) ÷ 50 = (1,200 + 2,100) ÷ 50 = 66.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the price of cooking gas changed every month for two years?", ["Line graph", "Pie chart", "Venn diagram", "Scatter graph"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of students in six schools?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Separate categories are compared in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the Venn diagram and answer the question.\n\nHow many of the 40 students like neither tea nor coffee?", ["5", "15", "10", "0"], 0,
    "15 + 10 + 10 = 35 like tea, coffee or both; 40 − 35 = 5 like neither.", image="/papers/soma/b22-venn.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a WEATHER FORECAST), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "གནམ་གཤིས་ སྔོན་བརྡ།\n"
       "ནངས་པ་ ཐིམ་ཕུ་ལུ་ ཉིན་མ་ ཉི་མ་ ཤར་འོང་། ཚ་ཚད་ མཐོ་ཤོས་ ཚད་ ༡༨ དང་ དམའ་ཤོས་ ཚད་ ༤ ཨིན། ཕྱི་རུ་ ཆརཔ་ "
       "ཕབ་ནིའི་ རེ་བ་ ཡོད། ཧཱ་དང་ མགར་ས་ལུ་ ཁ་ བབ་འོང་ནི་ཨིན་མས། དེ་འབདཝ་ལས་ ལམ་འགྲུལ་པ་ཚུ་གིས་ ཉེན་བརྟག་ "
       "ལེགས་ཤོམ་ འབད་དགོ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ནངས་པ་ ཐིམ་ཕུ་ལུ་ ཉིན་མ་ གནམ་གཤིས་ ག་དེ་སྦེ་ འོང་ནི་སྨོ?", "What will the weather be like in Thimphu tomorrow during the day?", ["ཉི་མ་ ཤར་འོང", "ཆརཔ་ ཕབ་འོང", "ཁ་ བབ་འོང", "རླུང་ཤུགས་ཅན་ འཕུར་འོང"], 0, "Sunny (ཉི་མ་ ཤར་འོང).", "foundation"),
    ("ཐིམ་ཕུ་ལུ་ ཚ་ཚད་ མཐོ་ཤོས་ ག་དེམ་ཅིག་ ཨིན་ན?", "What is the highest temperature in Thimphu?", ["ཚད་ ༡༨", "ཚད་ ༤", "ཚད་ ༢༢", "ཚད་ ༡༤"], 0, "18 degrees.", "foundation"),
    ("ཆརཔ་ ནམ་ ཕབ་ནིའི་ རེ་བ་ ཡོདཔ་སྨོ?", "When is rain expected?", ["ཕྱི་རུ", "ནངས་པ་ ཉིན་མ", "ཉིན་གུང", "ཉིན་ཆ་ག་ར"], 0, "In the evening (ཕྱི་རུ).", "standard"),
    ("ཁ་ ག་ཏེ་ བབ་འོང་ནི་ ཨིན་ན?", "Where is snow expected?", ["ཧཱ་དང་ མགར་ས", "ཐིམ་ཕུ", "ཐིམ་ཕུ་དང་ ཧཱ", "མགར་ས་ རྐྱངམ་ཅིག"], 0, "In Haa and Gasa.", "standard"),
    ("སྔོན་བརྡ་ནང་ ག་ལུ་ ཉེན་བརྟག་ འབད་དགོ་ ཟེར་ཡི་ག?", "Who are told to take care?", ["ལམ་འགྲུལ་པ་ཚུ", "སློབ་ཕྲུག་ཚུ", "ཞིང་པ་ཚུ", "ཚོང་པ་ཚུ"], 0, "Travellers (ལམ་འགྲུལ་པ་ཚུ).", "foundation"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b22-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("མི་སེར", "འབངས", ["དམག་མི", "དགྲ", "མགྲོན་པོ"], "citizens, the people"),
    ("ཉིན་རེ", "ཉིན་བསྟར", ["ལོ་རེ", "ཟླ་རེ", "ཐེངས་ཅིག"], "every day"),
    ("གཡུས", "གྲོང་གསེབ", ["ཁྲོམ", "ཕོ་བྲང", "རྫོང"], "village"),
    ("ཐབས་ལམ", "ཐབས་བྱུས", ["དཀའ་ངལ", "ནོར་འཁྲུལ", "བར་ཆད"], "method, way"),
    ("འབྲས་བུ", "གྲུབ་འབྲས", ["རྒྱུ", "འགོ་ཐོག", "དམིགས་ཡུལ"], "result, outcome"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཨ་ལོ་ ཉིན་མ་ སད་ཡི། ནུབ་མོ་ ______ ཡི།\n\n(Fill the blank with the opposite: “The baby was AWAKE during the day. At night it ___.”)",
    ["ཉལ", "སད", "ལོང", "རྩེད"], 0, "The opposite of སད (be awake) is ཉལ (sleep).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀརྨ་གི་ དཔེ་དེབ་ ཁ་ཙ་ བརླག་སོ་ཡི། ད་རེས་ ______ ཡི།\n\n(Fill the blank with the opposite: “Karma LOST his book yesterday. Today he ___ it.”)",
    ["འཐོབ", "བརླག", "བཙོང", "བཀོ"], 0, "The opposite of བརླག (lose) is འཐོབ (find).")
for w, o, wrong, en in [
    ("ཚེ་རིང", "ཚེ་ཐུང", ["ཚེ་ལོ", "ཚེ་དཔག", "ཚེ་སྲོག"], "long life / short life"),
    ("སྲ་བ", "འཇམ་པ", ["མཁྲེགས་པ", "ལྗིད་པ", "སྦོམ་པ"], "hard / soft"),
    ("སྔོན་ལ", "རྗེས་ལ", ["ཧེ་མ", "སྔོན་མ", "ཐོག་མ"], "before / after"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ང་བཅས་ཀྱིས་ བླམ་གྱི་ ______ ལུ་ ཕྱག་ འཚལ་ཡི།", "We prostrated at the lama's ___ (feet).", ["ཞབས", "རྐང་པ", "ལག་པ", "མགོ"],
     "For a lama, the honorific of རྐང་པ (foot) is ཞབས."),
    ("ཨ་ཞང་ ཁྲི་གུ་ལུ་ ______ ཡི།", "Uncle ___ (sat) on the chair.", ["བཞུགས", "སྡོད", "ལང", "ཉལ"],
     "For an elder, the honorific of སྡོད (sit) is བཞུགས."),
    ("ཨ་ཞང་ ཁ་ཙ་ ལས་ ______ ཡི།", "Uncle has been ___ (ill) since yesterday.", ["སྙུང", "ན", "ལང", "གཟིམ"],
     "For an elder, the honorific of ན (be ill) is སྙུང."),
    ("བླམ་གྱིས་ སློབ་ཕྲུག་ཚུ་ ______ ཡི།", "The lama ___ (looked at) the students.", ["གཟིགས", "མཐོང", "བལྟ", "ཉན"],
     "For a lama, the honorific of བལྟ/མཐོང (see) is གཟིགས."),
    ("ང་ ཁྲི་གུ་ལུ་ ______ ཡི།", "I ___ (sat) on the chair.", ["སྡོད", "བཞུགས", "ཕེབས", "གཟིམ"],
     "Honorific words are never used for oneself, so the plain word སྡོད is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་______་ཡིག་སྣོད།\n\n(Choose the correct genitive particle: “the student’s bag”.)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “སློབ་ཕྲུག” ends in ག, so: སློབ་ཕྲུག་གི་ཡིག་སྣོད། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཀུན་བཟང་______་ཞིང་ རྨོས་ཡི།\n\n(Choose the correct ergative particle: “Kunzang ploughed the field.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “ཀུན་བཟང” ends in ང, so: ཀུན་བཟང་གིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆུ་ ལེན་ ______ ཆུ་ཁ་ལུ་ འགྱོ་ཡི།\n\n(Choose the correct word: “(She) went to the river IN ORDER TO fetch water.”)",
    ["ནི་གི་དོན་ལུ", "ཞིནམ་ལས", "རུང", "པ་ཅིན"], 0, "Purpose (“in order to”) is shown by ནི་གི་དོན་ལུ: ཆུ་ལེན་ནི་གི་དོན་ལུ།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Tsirang is correct?)", ["རྩི་རང", "ཙི་རང", "རྩི་རངས", "རྩེ་རང"], 0,
    "Tsirang is spelt རྩི་རང.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Dagana is correct?)", ["དར་དཀར་ནང", "དར་དཀར་ན", "དར་གར་ནང", "དར་དཀར་གནང"], 0,
    "Dagana is spelt དར་དཀར་ནང.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch22():
    from collections import Counter
    from fractions import Fraction as F
    o24, y24, o25, y25 = 3.12, 17.7, 3.2, 17.8  # REAL (NSB LFS)
    assert round(y24 / o24, 1) == 5.7 and round(y25 - o25, 1) == 14.6 and round(o25 - o24, 2) == .08 and round(y24 * 10) == 177
    cap = [340, 510, 680, 850, 1020]  # REAL (6 x 170 MW)
    assert all(c % 170 == 0 for c in cap) and 680 // 170 == 4 and 1020 - 340 == 680 and F(680, 1020) == F(2, 3) and 1020 * 24 == 24480
    d = {"sleep": 8, "school": 7, "study": 3, "play": 2, "other": 4}; assert sum(d.values()) == 24
    assert 8 / 24 * 360 == 120 and round(7 / 24 * 100) == 29 and F(5, 24) == F(3 + 2, 24) and 4 / 24 * 360 == 60
    last, now = [30, 40, 120, 25], [36, 50, 144, 35]
    pct = [(b - a) / a for a, b in zip(last, now)]; rise = [b - a for a, b in zip(last, now)]
    assert pct.index(max(pct)) == 3 and pct.count(max(pct)) == 1 and 2 * 50 + 144 == 244 and sum(last) / 4 == 53.75
    assert rise.index(max(rise)) == 2 and rise.count(max(rise)) == 1 and rise[1] == 10
    assert Counter([2, 4, 4, 6, 6, 6, 8]).most_common(1)[0][0] == 6 and 60 - 48 == 12 and (20 * 60 + 30 * 70) / 50 == 66 and 40 - 35 == 5
    assert 25 - 7 + 1 == 19 and 100 / 500 == .2 and 45 / 60 == .75 and 150 / 50 * 4 == 12 and (110 - 90) / 2 == 10
    assert chr(ord("P") - 3) == "M" and 56 * 2 == 112 and 17 * 2 - 1 == 33 and [a + b + a * b for a, b in [(3, 2), (4, 4), (1, 6), (8, 3)]] == [11, 24, 13, 35]
    assert sorted("CPLENI") == sorted("PENCIL") and 3 + 1 + 20 == 24 and 4 + 15 + 7 == 26 and min([F(4, 7), F(3, 5), F(5, 9), F(2, 3)]) == F(5, 9)
    assert 1200 // 15 * 7 == 560 and .15 * 200 == .2 * 150 and (8 ** 2 + 6 ** 2) ** .5 == 10 and 36 % 7 == 1
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 8


check_batch22()

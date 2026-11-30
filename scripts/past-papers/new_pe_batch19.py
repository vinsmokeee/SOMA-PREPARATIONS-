# PE batch 19 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a REPORT,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the 2017 census males/females chart, the urban-share chart and the population-density item (NSB, PHCB 2005/2017) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-19"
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
           "The Moon makes no light of its own. What we see is sunlight reflected from its surface. At every moment the Sun "
           "lights up half of the Moon, just as it lights up half of the Earth, but how much of that bright half we can see "
           "depends on where the Moon is in its journey around us.\n\n"
           "When the Moon lies between the Earth and the Sun, its lit side faces away from us and we see almost nothing: "
           "this is the new moon. Over the following days a thin crescent appears, then a half moon, until the Moon reaches "
           "the far side of the Earth from the Sun and its whole lit face is turned towards us: the full moon. The shape "
           "then shrinks again in the opposite order. The whole cycle takes about twenty-nine and a half days, which is why "
           "many calendars, including the Bhutanese lunar calendar, are based on it.\n\n"
           "A common mistake is to think that the phases are caused by the Earth’s shadow. In fact the Earth’s shadow falls "
           "on the Moon only during a lunar eclipse, which happens just a few times a year.\n\n")
PQ = [
    ("Why can we see the Moon?", ["It reflects light from the Sun", "It makes its own light", "It is lit by the Earth’s cities", "It glows because it is hot"], 0,
     "“What we see is sunlight reflected from its surface.”"),
    ("When does a new moon occur, according to the passage?", ["When the Moon lies between the Earth and the Sun", "When the Earth’s shadow covers the Moon", "When the Moon is farthest from the Sun", "When the Sun lights the whole Moon"], 0,
     "“When the Moon lies between the Earth and the Sun … this is the new moon.”"),
    ("About how long does the full cycle of phases take?", ["About twenty-nine and a half days", "About seven days", "Exactly one year", "About fifteen days"], 0,
     "“The whole cycle takes about twenty-nine and a half days.”"),
    ("The word “shrinks” in the second paragraph most nearly means", ["becomes smaller", "becomes brighter", "turns around", "disappears at once"], 0,
     "After the full moon the visible shape becomes smaller again."),
    ("What mistaken idea does the writer correct?", ["That the phases are caused by the Earth’s shadow", "That the Moon goes around the Earth", "That calendars are based on the Moon", "That the Sun lights the Moon"], 0,
     "“A common mistake is to think that the phases are caused by the Earth’s shadow.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b19-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The quality of these apples ______ poor this year.", ["is", "are", "were", "have"], 0,
    "The subject is “the quality” (singular), so the verb is “is”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "You will miss the bus ______ you hurry.", ["unless", "if", "because", "although"], 0,
    "“Unless” means “if not”: you will miss it if you do not hurry.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "My sister is fond ______ reading novels.", ["of", "in", "with", "about"], 0,
    "The fixed phrase is “fond of”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "I have never seen ______ beautiful sunrise.", ["such a", "so a", "such", "a so"], 0,
    "“Such a” comes before an adjective + singular noun.")
add(ENG, "Grammar", "standard", FILL + "The thief was caught ______ he was climbing over the wall.", ["while", "during", "since", "until"], 0,
    "“While” introduces a clause (he was climbing); “during” is followed by a noun.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “disinterested” and “uninterested”?",
    ["Disinterested means fair and not taking sides; uninterested means not interested.", "Uninterested means fair; disinterested means bored.", "Both mean bored.", "Both mean fair."], 0,
    "A judge should be disinterested (impartial); a bored student is uninterested.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “procrastinate” is correct?",
    ["If you procrastinate, the work will pile up before the exam.", "The procrastinate was delicious.", "She wore a procrastinate dress.", "He procrastinately the car."], 0,
    "To procrastinate is to keep delaying something.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “pedestrian” mean, as a noun?", ["A person walking along a road", "A person driving a car", "A kind of bicycle", "A road for heavy trucks"], 0,
    "Pedestrians cross at zebra crossings.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "His handwriting was so ______ that nobody could read the note.", ["illegible", "eligible", "elegant", "legal"], 0,
    "Illegible means impossible to read.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a doctor who treats children”.", ["Paediatrician", "Dermatologist", "Cardiologist", "Optician"], 0,
    "A paediatrician specialises in children’s health.")

for sent, right, wrong, exp in [
    ("Rain was ABUNDANT this summer.", "plentiful", ["scarce", "light", "late"], "Abundant means existing in large quantities."),
    ("The villagers were HOSTILE to the plan.", "unfriendly", ["grateful", "helpful", "neutral"], "Hostile means unfriendly or opposed."),
    ("The old man gave a FEEBLE cry for help.", "weak", ["loud", "angry", "sudden"], "Feeble means lacking strength."),
    ("The book had a PROFOUND effect on her thinking.", "deep", ["slight", "strange", "harmful"], "Profound means very great or deep."),
    ("The team was ELATED after the win.", "overjoyed", ["tired", "worried", "surprised"], "Elated means very happy and excited."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("flexible", "rigid", ["bendable", "elastic", "soft"], "Flexible means able to bend; rigid means stiff."),
    ("shrink", "expand", ["reduce", "contract", "lessen"], "To shrink is to become smaller; to expand is to become larger."),
    ("exterior", "interior", ["outside", "surface", "outer"], "Exterior means outside; interior means inside."),
    ("inferior", "superior", ["lower", "poorer", "lesser"], "Inferior means lower in quality; superior means higher."),
    ("ascent", "descent", ["climb", "rise", "mounting"], "An ascent goes up; a descent goes down."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("exterior", "shrink") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "standard", "In a row of 36 children, Dawa is 10th from the left and Yeshi is 7th from the right. How many children are standing between them?", ["19", "20", "18", "21"], 0,
    "Yeshi is 36 − 7 + 1 = 30th from the left; between 10th and 30th there are 30 − 10 − 1 = 19 children.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Pema is older than Sonam but younger than Tashi. Dorji is older than Tashi. Who is the oldest?", ["Dorji", "Tashi", "Pema", "Sonam"], 0,
    "Dorji > Tashi > Pema > Sonam.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A number increased by 10% gives 66. What is the number?", ["60", "56", "59.4", "72.6"], 0,
    "1.1 × n = 66, so n = 60.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "If 35% of a number is 70, what is 60% of the same number?", ["120", "105", "140", "200"], 0,
    "The number is 70 ÷ 0.35 = 200; 60% of 200 = 120.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "advanced", "A train 200 m long passes a signal pole in 10 seconds. What is its speed in km/h?", ["72 km/h", "20 km/h", "60 km/h", "36 km/h"], 0,
    "200 m ÷ 10 s = 20 m/s; 20 × 3.6 = 72 km/h.")
add(A, "Rates and cost", "foundation", "5 pens cost Nu. 75. How much do 12 such pens cost?", ["Nu. 180", "Nu. 150", "Nu. 160", "Nu. 192"], 0,
    "One pen costs Nu. 15; 12 × 15 = Nu. 180.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nZ  X  U  Q  ?", ["L", "M", "K", "N"], 0,
    "The letters go back by 2, 3, 4, then 5: Q (17) − 5 = L (12).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which group of letters comes next in the series?\n\nCDE  GHI  KLM  ?", ["OPQ", "NOP", "PQR", "MNO"], 0,
    "Each group starts four letters after the last one began (C, G, K, O): OPQ.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 11, 22, 37, 56, ?", ["79", "75", "77", "81"], 0,
    "The differences are 7, 11, 15, 19, growing by 4, so the next is 23: 56 + 23 = 79.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n100, 95, 85, 70, 50, ?", ["25", "30", "20", "35"], 0,
    "The amounts taken away grow by 5: 5, 10, 15, 20, 25. 50 − 25 = 25.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n6, 1 = 14\n2, 8 = 20\n5, 5 = 20\nthen 9, 3 = ?", ["24", "27", "12", "18"], 0,
    "Rule: add the numbers and double the result. (6 + 1) × 2 = 14, (2 + 8) × 2 = 20, (5 + 5) × 2 = 20, so (9 + 3) × 2 = 24.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nCow is to calf as horse is to:", ["Foal", "Puppy", "Kid", "Lamb"], 0,
    "A calf is a young cow; a foal is a young horse.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nBook is to library as painting is to:", ["Gallery", "Brush", "Artist", "Canvas"], 0,
    "Books are kept and shown in a library; paintings in a gallery.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters LTAEB, you get the name of a piece of:", ["Furniture", "Fruit", "Clothing", "Sports equipment"], 0,
    "LTAEB unscrambles to TABLE.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which shape is the odd one out?", ["Cube", "Triangle", "Square", "Pentagon"], 0,
    "A cube is a solid (three-dimensional); the others are flat shapes.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All pilots are trained. Some trained people are teachers.\n\nConclusions:\nI. Some pilots are teachers.\nII. Some teachers are trained.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "The trained teachers need not be pilots, so I does not follow; “some trained people are teachers” means some teachers are trained (II).")
add(A, "Logical puzzles", "advanced", "A snail climbs a 10 m pole. Each day it climbs 3 m, and each night it slips back 2 m. On which day does it reach the top?", ["8th day", "10th day", "7th day", "5th day"], 0,
    "After 7 days and nights it is at 7 m; on the 8th day it climbs 3 m to 10 m and reaches the top before slipping.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many faces does a hexagonal prism have?", ["8", "6", "12", "18"], 0,
    "2 hexagonal ends and 6 rectangular sides: 8 faces.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "Which of these fractions is the largest: 3/5, 5/8, 2/3, 7/12?", ["2/3", "5/8", "3/5", "7/12"], 0,
    "As decimals: 0.6, 0.625, 0.667, 0.583. 2/3 is the largest.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 1,500 is shared among three friends in the ratio 2 : 3 : 5. How much is the largest share?", ["Nu. 750", "Nu. 500", "Nu. 450", "Nu. 300"], 0,
    "1,500 ÷ 10 = 150 per part; 5 × 150 = Nu. 750.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 2⁵\nColumn B: 5²", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "2⁵ = 32 and 5² = 25.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Karma faces east and turns 225° clockwise. Which direction is he facing now?", ["North-west", "South-west", "North-east", "South"], 0,
    "East + 180° = west; another 45° clockwise from west is north-west.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "How many days are there in February 2028?", ["29", "28", "30", "31"], 0,
    "2028 is divisible by 4 (and is not a century year), so it is a leap year: February has 29 days.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which gas do green plants take in from the air to make food by photosynthesis?", ["Carbon dioxide", "Oxygen", "Nitrogen", "Hydrogen"], 0,
    "Plants use carbon dioxide and water, with sunlight, to make sugar, and give out oxygen.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nHow many sides will the shape in Figure 5 have?",
    ["7", "6", "8", "5"], 0,
    "Each shape has one more side than the last: 3, 4, 5, 6, so Figure 5 has 7 sides (a heptagon).", image="/papers/soma/b19-polygons.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
X = "Study the bar chart (real figures; source: National Statistics Bureau, Census 2017) and answer the question.\n\n"
IMG = "/papers/soma/b19-sex.png"
SRC = " Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017."
add(DI, "Bar charts", "foundation", X + "How many more males than females were counted?", ["33,761", "43,761", "34,761", "32,761"], 0, "380,453 − 346,692 = 33,761." + SRC, image=IMG)
add(DI, "Bar charts", "standard", X + "About what percentage of the population was male?", ["52%", "48%", "55%", "50%"], 0, "380,453 ÷ 727,145 × 100 ≈ 52.3%." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", X + "About how many males were there for every 100 females?", ["110", "90", "105", "120"], 0, "380,453 ÷ 346,692 × 100 ≈ 109.7, about 110." + SRC, image=IMG)
add(DI, "Bar charts", "standard", X + "About what percentage of the population was female?", ["48%", "52%", "45%", "50%"], 0, "346,692 ÷ 727,145 × 100 ≈ 47.7%." + SRC, image=IMG)
U = "Study the bar chart (real figures; source: National Statistics Bureau) and answer the question.\n\n"
IMG = "/papers/soma/b19-urban.png"
SRC = " Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017."
add(DI, "Bar charts", "foundation", U + "By how many percentage points did the urban share rise from 2005 to 2017?", ["6.9", "7.9", "5.9", "68.7"], 0, "37.8 − 30.9 = 6.9 percentage points." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", U + "What percentage of the population lived in rural areas in 2017?", ["62.2%", "37.8%", "69.1%", "52.2%"], 0, "100 − 37.8 = 62.2%." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", U + "By about what percentage did the urban share itself grow between the two censuses?", ["22%", "7%", "18%", "38%"], 0, "6.9 ÷ 30.9 × 100 ≈ 22.3%." + SRC, image=IMG)
add(DI, "Tables", "standard", "Use the real figures (source: National Statistics Bureau): Bhutan’s 2017 census counted 727,145 people, and the country’s area is 38,394 km². About how many people were there per square kilometre?",
    ["19", "53", "190", "9"], 0, "727,145 ÷ 38,394 ≈ 18.9, about 19 people per km². Source: National Statistics Bureau (Census 2017; Statistical Yearbook).")
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b19-grant.png"
add(DI, "Pie charts", "foundation", P + "How much of the grant is spent on books?", ["Nu. 2.4 lakh", "Nu. 3 lakh", "Nu. 2 lakh", "Nu. 0.3 lakh"], 0, "30% of Nu. 8 lakh = Nu. 2.4 lakh.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the Sports slice make?", ["72°", "20°", "90°", "60°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How much is spent on electricity and events combined?", ["Nu. 2 lakh", "Nu. 1.2 lakh", "Nu. 2.5 lakh", "Nu. 0.8 lakh"], 0, "15% + 10% = 25% of Nu. 8 lakh = Nu. 2 lakh.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How much more is spent on books than on events?", ["Nu. 1.6 lakh", "Nu. 2.4 lakh", "Nu. 0.8 lakh", "Nu. 2 lakh"], 0, "30% − 10% = 20% of Nu. 8 lakh = Nu. 1.6 lakh.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What fraction of the grant goes on sports?", ["1/5", "1/4", "1/2", "2/5"], 0, "20% = 1/5.", image=IMG)
add(DI, "Pie charts", "standard", P + "If next year’s grant is Nu. 10 lakh and the percentages stay the same, how much will go on repairs?", ["Nu. 2.5 lakh", "Nu. 2 lakh", "Nu. 3 lakh", "Nu. 1.5 lakh"], 0, "25% of Nu. 10 lakh = Nu. 2.5 lakh.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b19-temp.png"
add(DI, "Line charts", "foundation", L + "Between which two months did the temperature rise the most?", ["February and March", "January and February", "May and June", "April and May"], 0, "Rises: 3, 5, 3, 3, 4. The largest is 5 °C, from February to March.", image=IMG)
add(DI, "Line charts", "foundation", L + "What is the range of the six temperatures?", ["18 °C", "21 °C", "15 °C", "12 °C"], 0, "21 − 3 = 18 °C.", image=IMG)
add(DI, "Line charts", "standard", L + "What is the average of the six monthly temperatures?", ["12 °C", "11 °C", "14 °C", "12.5 °C"], 0, "(3 + 6 + 11 + 14 + 17 + 21) ÷ 6 = 72 ÷ 6 = 12 °C.", image=IMG)
add(DI, "Line charts", "standard", L + "In how many months was the temperature above the six-month average?", ["3", "2", "4", "1"], 0, "Average 12 °C: April (14), May (17) and June (21).", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the median of 7, 3, 9, 4 and 8?", ["7", "4", "6.2", "9"], 0,
    "In order: 3, 4, 7, 8, 9. The middle value is 7.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "The mean of four numbers is 15. Three of them are 10, 12 and 20. What is the fourth number?", ["18", "15", "13", "20"], 0,
    "4 × 15 = 60; 60 − (10 + 12 + 20) = 18.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "Choki scored 72, 65 and 80 in three tests. What must she score in the fourth test to have an average of 75?", ["83", "75", "80", "88"], 0,
    "4 × 75 = 300; 300 − (72 + 65 + 80) = 300 − 217 = 83.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "foundation", "What is the average of the whole numbers from 1 to 10?", ["5.5", "5", "6", "55"], 0,
    "1 + 2 + … + 10 = 55; 55 ÷ 10 = 5.5.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a student divides the 24 hours of one day among sleep, school, study and play?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole (24 hours) are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best compares the number of boys and the number of girls in each of five classes?", ["Double (compound) bar chart", "Pie chart", "Single line graph", "Scatter graph"], 0,
    "A double bar chart shows two values side by side for each class.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nThe numbers in each row follow the same rule. What is the missing number?", ["21", "10", "17", "24"], 0,
    "In each row the third number is the first multiplied by the second: 2 × 3 = 6, 4 × 5 = 20, so 3 × 7 = 21.", image="/papers/soma/b19-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a REPORT), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "སྙན་ཞུ།\n"
       "ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥ ལུ་ ང་བཅས་རའི་ སློབ་གྲྭ་གིས་ ཆུ་ཁ་ གཙང་སྦྲ་གི་ ལས་འགུལ་ཅིག་ འགོ་འདྲེན་ འབད་ཡི། "
       "ལས་འགུལ་འདི་ནང་ སློབ་ཕྲུག་ ༣༠༠ དང་ སློབ་དཔོན་ ༢༠ ཞུགས་ཡི། ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ གསུམ་གྱི་ནང་འཁོད་ ཆུ་ཁ་ལས་ "
       "གད་རྙིགས་ཀྱི་ ཁུག་མ་ ༡༥༠ བསྡུ་ཡི། ལས་འགུལ་འདི་གི་ དམིགས་དོན་འདི་ ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ མི་ཚུ་ལུ་ "
       "གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི་ ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ལས་འགུལ་འདི་ ནམ་ འབད་ཡི་ག?", "When was the campaign held?", ["ཟླ་ ༡༡ པའི་ ཚེས་ ༡༥", "ཟླ་ ༡༥ པའི་ ཚེས་ ༡༡", "ཟླ་ ༣ པའི་ ཚེས་ ༢༠", "ཟླ་ ༡༢ པའི་ ཚེས་ ༡༥"], 0, "On the 15th day of the 11th month.", "foundation"),
    ("ལས་འགུལ་ནང་ སློབ་ཕྲུག་ ག་དེམ་ཅིག་ ཞུགས་ཡི་ག?", "How many students took part?", ["༣༠༠", "༢༠", "༡༥༠", "༣"], 0, "300 students (and 20 teachers).", "foundation"),
    ("ཁོང་ཚུ་གིས་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ ལཱ་ འབད་ཡི་ག?", "For how many hours did they work?", ["གསུམ", "གཉིས", "ལྔ", "བཅུ"], 0, "Within three hours (ཆུ་ཚོད་ གསུམ).", "foundation"),
    ("གད་རྙིགས་ཀྱི་ ཁུག་མ་ ག་དེམ་ཅིག་ བསྡུ་ཡི་ག?", "How many bags of rubbish did they collect?", ["༡༥༠", "༣༠༠", "༢༠", "༡༥"], 0, "150 bags.", "standard"),
    ("ལས་འགུལ་འདི་གི་ དམིགས་དོན་ ག་ཅི་སྨོ?", "What was the aim of the campaign?", ["ཆུ་ཁ་ གཙང་སྦྲ་ བཞག་ནི་དང་ གད་རྙིགས་ ས་ཁར་ མ་བཀོ་ནིའི་ གོ་བ་ སྤེལ་ནི", "སློབ་ཕྲུག་ཚུ་ལུ་ ཆུ་རྐྱལ་ སློབ་ནི", "ཆུ་ཁ་ལས་ ཉ་ འཛིན་ནི", "ཆུ་ཁ་གི་ ཟམ་ བཟོ་ནི"], 0, "To keep the river clean and teach people not to throw rubbish on the ground.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b19-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཕྱིས་ཕྱགས", "གད་རྙིགས", ["ཟས", "གོ་ལ", "ཤིང"], "rubbish, waste"),
    ("རོགས་རམ", "ཕན་རོགས", ["གནོད་པ", "འཐབ་རྩོད", "ཁ་རྗེ"], "help"),
    ("ནོར་འཁྲུལ", "འཛོལ་བ", ["བདེན་པ", "ལེགས་པ", "ཡར་རྒྱས"], "mistake, error"),
    ("ཡི་གུ", "འཕྲིན་ཡིག", ["དཔེ་དེབ", "ཤོག་བུ", "སྨྱུ་གུ"], "letter (message)"),
    ("ཞིབ་འཚོལ", "ཞིབ་འཇུག", ["རྩེད་མོ", "ཉལ་ཁྲི", "བཟོ་རིག"], "research, study"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀརྨ་ ནངས་པ་ སྔ་ཏོག་ཏོ་ ལོང་ཡི། ཁོ་གི་ ཆ་རོགས་ ______ ལོང་ཡི།\n\n(Fill the blank with the opposite: “Karma got up EARLY in the morning. His friend got up ___.”)",
    ["ཕྱི་ཏོག་ཏོ", "སྔ་ཏོག་ཏོ", "མགྱོགས་དྲགས", "ལེགས་ཤོམ"], 0, "The opposite of སྔ (early) is ཕྱི (late).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསློབ་ཚན་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་ བཙུགས་ཡི། ཆུ་ཚོད་ ༡༠ ལུ་ ______ ཡི།\n\n(Fill the blank with the opposite: “The class BEGAN at 9 o’clock. It ___ at 10 o’clock.”)",
    ["མཇུག་བསྡུ", "འགོ་བཙུགས", "ཡར་སོང", "ལོག་འོང"], 0, "The opposite of འགོ་བཙུགས (begin) is མཇུག་བསྡུ (end).")
for w, o, wrong, en in [
    ("སྐྱིད་པོ", "སྡུག་པོ", ["དགའ་བ", "བདེ་བ", "ལེགས་ཤོམ"], "happy, comfortable / miserable"),
    ("ཕན", "གནོད", ["ལེགས", "བཟང", "དགའ"], "benefit / harm"),
    ("དམག", "ཞི་བདེ", ["འཐབ་རྩོད", "དགྲ", "རྒོལ་བ"], "war / peace"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ང་བཅས་ཀྱིས་ བླམ་ལུ་ ______ ཕུལ་ཡི།", "We offered a ___ (meal) to the lama.", ["ཞལ་ལག", "ཁ་ལག", "ཟས", "ལྟོ"],
     "For a lama, the honorific word for a meal is ཞལ་ལག."),
    ("ཨ་ཞང་ ཕྱི་རུ་ ཆུ་ཚོད་ ༩ ལུ་ ______ ཡི།", "Uncle ___ (slept) at 9 o'clock at night.", ["གཟིམ", "ཉལ", "ལོང", "སྡོད"],
     "For an elder, the honorific of ཉལ (sleep) is གཟིམ."),
    ("སློབ་དཔོན་གྱི་ ______ ག་ཅི་ ཨིན་ན?", "What is the teacher's ___ (name)?", ["མཚན", "མིང", "ཁ", "གཟུགས"],
     "For a teacher, the honorific of མིང (name) is མཚན."),
    ("ང་བཅས་ཀྱིས་ རྒྱལ་པོ་གི་ ______ ལུ་ ཕྱག་ འཚལ་ཡི།", "We prostrated before His Majesty's ___ (photograph).", ["སྐུ་པར", "པར", "གཟུགས་བརྙན", "རི་མོ"],
     "His Majesty's photograph is called སྐུ་པར (honorific)."),
    ("ང་ ཁ་ཙ་ ཆུ་ཚོད་ ༡༠ ལུ་ ______ ཡི།", "I ___ (slept) at 10 o'clock yesterday.", ["ཉལ", "གཟིམ", "མནལ", "བཞུགས"],
     "Honorific words are never used for oneself, so the plain word ཉལ is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་དཔོན་______་དཔེ་ཆ།\n\n(Choose the correct genitive particle: “the teacher’s book”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “སློབ་དཔོན” ends in ན, so: སློབ་དཔོན་གྱི་དཔེ་ཆ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསངས་རྒྱས་______་ཆོས་ གསུངས་ཡི།\n\n(Choose the correct ergative particle: “The Buddha taught the Dharma.”)",
    ["ཀྱིས", "གིས", "གྱིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after ད, བ and ས. “སངས་རྒྱས” ends in ས, so: སངས་རྒྱས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆརཔ་ ཕབ་ ______ ང་བཅས་ ཁྱིམ་ནང་ སྡོད་ཡི།\n\n(Choose the correct word: “BECAUSE it rained, we stayed at home.”)",
    ["བཅིན", "ཞིནམ་ལས", "ནི་ཧེ་མ", "རུང"], 0, "Cause (“since, because”) is shown by བཅིན: ཆརཔ་ཕབ་བཅིན།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Wangdue Phodrang is correct?)", ["དབང་འདུས་ཕོ་བྲང", "དབང་འདུས་ཕོ་དྲང", "དབང་དུས་ཕོ་བྲང", "ཝང་འདུས་ཕོ་བྲང"], 0,
    "Wangdue Phodrang is spelt དབང་འདུས་ཕོ་བྲང.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Haa is correct?)", ["ཧཱ", "ཧ", "ཧཱའ", "ཧཱ་ཡ"], 0,
    "Haa is spelt ཧཱ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch19():
    from collections import Counter
    from fractions import Fraction as F
    m, f = 380453, 346692  # REAL (NSB, PHCB 2017)
    assert m + f == 727145 and m - f == 33761 and round(m / (m + f) * 100) == 52 and round(m / f * 100) == 110 and round(f / (m + f) * 100) == 48
    u05, u17 = 30.9, 37.8  # REAL (NSB)
    assert round(u17 - u05, 1) == 6.9 and round(100 - u17, 1) == 62.2 and round((u17 - u05) / u05 * 100) == 22
    assert round(727145 / 38394) == 19
    assert round(8 * .3, 1) == 2.4 and 360 * .2 == 72 and 8 * .25 == 2 and round(8 * .2, 1) == 1.6 and 10 * .25 == 2.5
    t = [3, 6, 11, 14, 17, 21]; d = [b - a for a, b in zip(t, t[1:])]
    assert d.index(max(d)) == 1 and d.count(max(d)) == 1 and max(t) - min(t) == 18 and sum(t) / 6 == 12 and sum(x > 12 for x in t) == 3
    assert sorted([7, 3, 9, 4, 8])[2] == 7 and 60 - 42 == 18 and 300 - 217 == 83 and sum(range(1, 11)) / 10 == 5.5 and 3 * 7 == 21
    assert 36 - 7 + 1 - 10 - 1 == 19 and round(66 / 1.1, 6) == 60 and round(70 / .35 * .6) == 120 and round(200 / 10 * 3.6, 6) == 72 and 75 / 5 * 12 == 180
    assert chr(ord("Q") - 5) == "L" and [b - a for a, b in zip([4, 11, 22, 37, 56, 79], [11, 22, 37, 56, 79])] == [7, 11, 15, 19, 23] and 50 - 25 == 25
    assert [(a + b) * 2 for a, b in [(6, 1), (2, 8), (5, 5), (9, 3)]] == [14, 20, 20, 24] and sorted("LTAEB") == sorted("TABLE")
    pos = 0; day = 0
    while True:
        day += 1; pos += 3
        if pos >= 10: break
        pos -= 2
    assert day == 8 and max([F(3, 5), F(5, 8), F(2, 3), F(7, 12)]) == F(2, 3) and 1500 // 10 * 5 == 750 and 2 ** 5 > 5 ** 2
    assert (90 + 225) % 360 == 315 and 2028 % 4 == 0
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 8


check_batch19()

# PE batch 31 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on an INTERVIEW,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the GDP-growth chart (NSB National Accounts Statistics 2026, via Kuensel) and the youth-unemployment chart (NSB Labour Force Survey 2022, 2025) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-31"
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
           "Every spring, from about March to May, the hillsides of Bhutan glow with the red, pink, white and yellow "
           "flowers of rhododendrons. Some kinds grow as low shrubs no higher than a person’s knee; others become trees "
           "taller than a house. Bhutan is home to around forty-six different kinds of rhododendron.\n\n"
           "Each kind grows best at a particular height. The deep red tree rhododendron is common in the warmer middle "
           "hills, while small shrubs with pale flowers cover the high, cold slopes near the tree line.\n\n"
           "To celebrate these flowers, the Royal Botanical Park at Lamperi, near Dochula, holds a rhododendron festival, "
           "which teaches visitors about the plants and the need to protect the forests in which they grow.\n\n")
PQ = [
    ("When do rhododendrons bloom in Bhutan, according to the passage?", ["About March to May", "About June to August", "In winter", "All year round"], 0,
     "“Every spring, from about March to May, the hillsides … glow with … rhododendrons.”"),
    ("About how many kinds of rhododendron grow in Bhutan?", ["Around forty-six", "Around six", "Around four hundred", "Around sixteen"], 0,
     "“Bhutan is home to around forty-six different kinds of rhododendron.”"),
    ("Where do small shrubs with pale flowers grow?", ["On the high, cold slopes near the tree line", "In the warm southern plains", "Only in gardens", "Beside rivers in the valleys"], 0,
     "“Small shrubs with pale flowers cover the high, cold slopes near the tree line.”"),
    ("The word “glow” in the first paragraph most nearly means", ["shine brightly", "burn down", "grow slowly", "become dark"], 0,
     "The hillsides shine brightly with colour."),
    ("What is one purpose of the festival at Lamperi?", ["To teach visitors about the plants and the need to protect forests", "To sell rhododendron wood", "To plant new rice fields", "To hold archery matches"], 0,
     "The festival “teaches visitors about the plants and the need to protect the forests in which they grow.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b31-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "A pair of shoes ______ under the bed.", ["is", "are", "were", "have"], 0,
    "The subject is “a pair”, which is singular.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "If I were you, I ______ take the job.", ["would", "will", "shall", "am"], 0,
    "An imaginary condition (“If I were you”) is followed by “would”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "Her parents are proud ______ her results.", ["of", "for", "with", "at"], 0,
    "The fixed phrase is “proud of”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "Dorji drives ______ than his brother.", ["more carefully", "carefuller", "more careful", "most carefully"], 0,
    "An adverb (carefully) forms its comparative with “more”.")
add(ENG, "Grammar", "foundation", FILL + "You ______ not park here; it is forbidden.", ["must", "need", "may to", "ought"], 0,
    "“Must not” expresses a prohibition.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “emigrate” and “immigrate”?",
    ["To emigrate is to leave one’s country to live abroad; to immigrate is to come into a new country to live.", "To immigrate is to leave; to emigrate is to arrive.", "Both mean to leave.", "Both mean to arrive."], 0,
    "He emigrated from Bhutan and immigrated to Australia.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “erratic” is correct?",
    ["The old bus kept stopping and starting in an erratic way.", "The erratic mountain was covered in snow.", "She erratically the tea.", "The erratic book had red covers and was smooth."], 0,
    "Erratic means not even or regular.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “autonomous” mean?", ["Self-governing; acting independently", "Automatic and noisy", "Belonging to everyone", "Happening every autumn"], 0,
    "An autonomous body makes its own decisions.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The museum has a fine ______ of old coins.", ["collection", "correction", "connection", "collision"], 0,
    "A collection is a group of things gathered together.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “the scientific study of plants”.", ["Botany", "Zoology", "Geology", "Biology of animals"], 0,
    "Botany is the study of plants; zoology is the study of animals.")

for sent, right, wrong, exp in [
    ("The garden was full of FRAGRANT flowers.", "sweet-smelling", ["dry", "faded", "thorny"], "Fragrant means having a pleasant smell."),
    ("The speaker gave a BRIEF talk.", "short", ["long", "boring", "loud"], "Brief means lasting a short time."),
    ("The bride wore a RADIANT smile.", "bright and joyful", ["sad", "forced", "small"], "Radiant means shining with happiness."),
    ("Lunana is one of the most REMOTE places in Bhutan.", "far away and hard to reach", ["crowded", "modern", "warm"], "Remote means far from towns."),
    ("Her VIVACIOUS manner made her popular.", "lively", ["shy", "rude", "slow"], "Vivacious means attractively lively."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("inside", "outside", ["within", "indoors", "interior"], "Inside and outside are opposites."),
    ("sell", "buy", ["trade", "market", "vend"], "To sell is to give for money; to buy is to get for money."),
    ("blunt", "sharp", ["dull", "rounded", "flat"], "A blunt knife does not cut well; a sharp one does."),
    ("dawn", "dusk", ["sunrise", "morning", "daybreak"], "Dawn is the start of the day; dusk is its end."),
    ("tall", "short", ["high", "long", "big"], "Tall and short are opposites in height."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("inside", "tall") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 33 people, Kinga is 14th from the left. What is his position from the right?", ["20th", "19th", "21st", "18th"], 0,
    "33 − 14 + 1 = 20th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Bag P is heavier than bag Q. Bag R is lighter than Q. Bag S is heavier than P. Bag T is lighter than R. Which bag is the heaviest?", ["S", "P", "Q", "T"], 0,
    "S > P > Q > R > T.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 150% of 60?", ["90", "75", "100", "150"], 0,
    "1.5 × 60 = 90.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "Of 250 apples, 8% were rotten. How many were good?", ["230", "20", "242", "200"], 0,
    "8% of 250 = 20 rotten; 250 − 20 = 230 good.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A leaking tap wastes 3 litres of water an hour. How much does it waste in one week?", ["504 litres", "72 litres", "21 litres", "168 litres"], 0,
    "3 × 24 = 72 litres a day; 72 × 7 = 504 litres.")
add(A, "Rates and cost", "foundation", "A monthly rent of Nu. 12,000 rises by 5%. What is the new rent?", ["Nu. 12,600", "Nu. 12,500", "Nu. 13,200", "Nu. 12,060"], 0,
    "5% of 12,000 = 600; 12,000 + 600 = Nu. 12,600.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nA  D  I  P  ?", ["Y", "X", "W", "Z"], 0,
    "The gaps are the odd numbers +3, +5, +7, +9. P (16) + 9 = Y (25).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nBC  EF  HI  ?", ["KL", "JK", "LM", "IJ"], 0,
    "Each pair starts three letters after the last one began (B, E, H, K): KL.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n1, 4, 10, 22, 46, ?", ["94", "92", "70", "96"], 0,
    "Each term is doubled and 2 is added: 46 × 2 + 2 = 94.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n2, 3, 5, 7, 11, 13, ?", ["17", "15", "19", "16"], 0,
    "These are the prime numbers; the next after 13 is 17.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 3 = 5\n3, 7 = 20\n4, 4 = 60\nthen 5, 25 = ?", ["100", "125", "30", "75"], 0,
    "Rule: cube the first number and subtract the second. 8 − 3 = 5, 27 − 7 = 20, 64 − 4 = 60, so 125 − 25 = 100.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nWool is to sheep as silk is to:", ["Silkworm", "Cotton", "Spider", "Cloth"], 0,
    "Wool comes from sheep; silk comes from the silkworm.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nMonday is to week as January is to:", ["Year", "Month", "Winter", "Day"], 0,
    "Monday is part of a week; January is part of a year.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters RHSOE, you get the name of an:", ["Animal", "Island", "Insect", "Instrument"], 0,
    "RHSOE unscrambles to HORSE.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which number is the odd one out: 27, 64, 81, 125?", ["81", "27", "64", "125"], 0,
    "27, 64 and 125 are cubes (3³, 4³, 5³); 81 is not a cube.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "foundation", "Statements: All farmers work hard. Dorji is a farmer.\n\nConclusions:\nI. Dorji works hard.\nII. Everyone who works hard is a farmer.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "Dorji is a farmer, so he works hard; many hard workers are not farmers.")
add(A, "Logical puzzles", "foundation", "If the day before yesterday was Tuesday, what day will tomorrow be?", ["Friday", "Thursday", "Saturday", "Wednesday"], 0,
    "Today is Thursday, so tomorrow is Friday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many sides do 3 triangles and 2 squares have altogether?", ["17", "15", "12", "20"], 0,
    "3 × 3 + 2 × 4 = 9 + 8 = 17.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "Which fraction is equal to 6/8?", ["3/4", "2/3", "4/6", "3/8"], 0,
    "6/8 = 3/4 (divide top and bottom by 2).", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "A map has a scale of 1 : 100,000. Two places are 4 cm apart on the map. How far apart are they on the ground?", ["4 km", "40 km", "400 m", "0.4 km"], 0,
    "4 × 100,000 = 400,000 cm = 4 km.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 7²\nColumn B: 2⁷", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "7² = 49 and 2⁷ = 128.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Choki faces north-east and turns 90° clockwise. Which direction is she facing now?", ["South-east", "North-west", "South-west", "East"], 0,
    "90° clockwise from north-east is south-east.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "How many weeks are there in 98 days?", ["14", "13", "12", "15"], 0,
    "98 ÷ 7 = 14.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "What is the national sport of Bhutan?", ["Archery", "Football", "Cricket", "Khuru"], 0,
    "Archery (dha) is Bhutan’s national sport.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a plus sign made of squares. How many squares will Figure 5 have?",
    ["17", "16", "15", "21"], 0,
    "1, 5, 9, 13: four more each time, so Figure 5 has 17.", image="/papers/soma/b31-plus.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Statistics Bureau, National Accounts Statistics 2026) and answer the question.\n\n"
IMG = "/papers/soma/b31-growth.png"
SRC = " Source: National Statistics Bureau, National Accounts Statistics 2026 (reported by Kuensel)."
add(DI, "Bar charts", "foundation", G + "By how many percentage points did the growth rate rise from 2024 to 2025?", ["0.68", "0.78", "1.68", "16.36"], 0, "8.52 − 7.84 = 0.68 percentage points." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "The electricity sector grew by 27.16% in 2025. About how many times the overall growth rate was this?", ["About 3.2 times", "About 2 times", "About 5 times", "About 1.5 times"], 0, "27.16 ÷ 8.52 ≈ 3.2." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", G + "If an economy worth Nu. 100 billion (at constant prices) grew at the 2025 rate, how much bigger would it be after one year?", ["Nu. 8.52 billion", "Nu. 0.85 billion", "Nu. 85.2 billion", "Nu. 7.84 billion"], 0, "8.52% of Nu. 100 billion = Nu. 8.52 billion." + SRC, image=IMG)
Y = "Study the bar chart (real figures; source: National Statistics Bureau, Labour Force Survey) and answer the question.\n\n"
IMG = "/papers/soma/b31-youth.png"
SRC = " Source: National Statistics Bureau, Labour Force Survey reports 2022 and 2025."
add(DI, "Bar charts", "foundation", Y + "By how many percentage points did youth unemployment fall from 2022 to 2025?", ["10.6", "11.6", "9.6", "46.6"], 0, "28.6 − 18.0 = 10.6 percentage points." + SRC, image=IMG)
add(DI, "Bar charts", "standard", Y + "By about what percentage did the youth unemployment rate fall from 2022 to 2025?", ["37%", "11%", "63%", "59%"], 0, "10.6 ÷ 28.6 × 100 ≈ 37%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", Y + "At the 2025 rate, how many of every 500 young people in the labour force were unemployed?", ["90", "143", "180", "18"], 0, "18% of 500 = 90." + SRC, image=IMG)
add(DI, "Bar charts", "standard", Y + "The 2025 survey found that young people made up 45.1% of all unemployed people. Of 1,000 unemployed people, about how many were young?", ["451", "180", "549", "45"], 0, "45.1% of 1,000 = 451." + SRC, image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b31-pocket.png"
add(DI, "Pie charts", "foundation", P + "How much does Sonam spend on books?", ["Nu. 300", "Nu. 250", "Nu. 360", "Nu. 240"], 0, "25% of 1,200 = Nu. 300.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the Savings slice make?", ["54°", "15°", "45°", "60°"], 0, "15% of 360° = 54°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How much goes on food and transport together?", ["Nu. 600", "Nu. 500", "Nu. 360", "Nu. 240"], 0, "50% of 1,200 = Nu. 600.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What fraction of the money is spent on “Other”?", ["1/10", "1/5", "1/8", "1/12"], 0, "10% = 1/10.", image=IMG)
add(DI, "Pie charts", "standard", P + "If Sonam’s pocket money rises to Nu. 1,500 with the same shares, how much will be saved?", ["Nu. 225", "Nu. 180", "Nu. 150", "Nu. 300"], 0, "15% of 1,500 = Nu. 225.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Road distances between four towns (km)\n\n| | A | B | C | D |\n|---|---|---|---|---|\n| A | – | 40 | 70 | 100 |\n| B | 40 | – | 30 | 60 |\n| C | 70 | 30 | – | 30 |\n| D | 100 | 60 | 30 | – |\n\n")
add(DI, "Tables", "foundation", T + "How far is it from A to C by way of B?", ["70 km", "100 km", "40 km", "30 km"], 0, "A–B 40 + B–C 30 = 70 km.")
add(DI, "Tables", "foundation", T + "Which two towns are the farthest apart?", ["A and D", "A and C", "B and D", "C and D"], 0, "A–D is 100 km, the longest distance.")
add(DI, "Tables", "foundation", T + "How far is a return trip from B to D and back?", ["120 km", "60 km", "90 km", "160 km"], 0, "2 × 60 = 120 km.")
add(DI, "Tables", "standard", T + "At 40 km/h, how long does it take to drive from A to C?", ["1 hour 45 minutes", "1 hour 30 minutes", "2 hours", "1 hour 10 minutes"], 0, "70 ÷ 40 = 1.75 hours = 1 h 45 min.")
add(DI, "Tables", "foundation", T + "At 50 km/h, how long does it take to drive from A to D?", ["2 hours", "1.5 hours", "2.5 hours", "5 hours"], 0, "100 ÷ 50 = 2 hours.")
add(DI, "Statistics basics", "foundation", "What is the median of 5, 15, 10, 25 and 20?", ["15", "10", "20", "75"], 0,
    "In order: 5, 10, 15, 20, 25. The middle value is 15.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of 0, 10, 20, 30, 40 and 50?", ["25", "30", "20", "150"], 0,
    "150 ÷ 6 = 25.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mode of 2, 3, 3, 4, 4 and 4?", ["4", "3", "2", "3.3"], 0,
    "4 appears three times.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "Pema’s average over 4 tests is 70. What must she score in the 5th test to raise her average to 75?", ["95", "75", "80", "85"], 0,
    "5 × 75 − 4 × 70 = 375 − 280 = 95.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "foundation", "A train travels 300 km in 5 hours. What is its average speed?", ["60 km/h", "50 km/h", "75 km/h", "1,500 km/h"], 0,
    "300 ÷ 5 = 60 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a student’s marks changed across six tests in a year?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows whether taller students in a class tend to have larger shoe sizes?", ["Scatter graph", "Pie chart", "Single bar chart", "Distance–time graph"], 0,
    "A scatter graph shows the relationship between two measurements for each student.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nEach row of the square uses the same rule to get its third number. What is the missing number?", ["16", "15", "8", "30"], 0,
    "Add the first two numbers and double the result: (1 + 2) × 2 = 6, (3 + 4) × 2 = 14, so (3 + 5) × 2 = 16.", image="/papers/soma/b31-rowrule.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (an INTERVIEW), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "བཅར་འདྲི།\n"
       "གསར་འགྱུར་པ། ཨ་ཞང་ ཁྱེད་ ཞིང་ལཱ་ ལོ་ ག་དེམ་ཅིག་ འབད་ཡི?\n"
       "རྡོ་རྗེ། ང་ ཞིང་ལཱ་ ལོ་ ༢༠ འབད་ཡི།\n"
       "གསར་འགྱུར་པ། ཁྱེད་ཀྱིས་ ག་ཅི་ཚུ་ བཏབ་ཨིན?\n"
       "རྡོ་རྗེ། ང་གིས་ འབྲས་དང་ ཨེ་མ་ བཏབ་ཨིན།\n"
       "གསར་འགྱུར་པ། དཀའ་ངལ་ ག་ཅི་ ཡོདཔ་སྨོ?\n"
       "རྡོ་རྗེ། ཕག་རྒོད་ཚུ་གིས་ ལོ་ཐོག་ མེདཔ་ བཏང་ཨིན། ད་ལྟོ་ གློག་གི་ ལྕགས་རི་ བཙུགས་ཡོདཔ་ལས་ ལེགས་ཤོམ་ ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("བཅར་འདྲི་འདི་ ག་གིས་ འབད་ཡི་ག?", "Who conducted the interview?", ["གསར་འགྱུར་པ", "རྡོ་རྗེ", "སློབ་དཔོན", "ཞིང་པ་ གཞན་ཅིག"], 0, "The reporter (གསར་འགྱུར་པ).", "foundation"),
    ("རྡོ་རྗེ་གིས་ ཞིང་ལཱ་ ལོ་ ག་དེམ་ཅིག་ འབད་ཡི་ག?", "For how many years has Dorji been farming?", ["༢༠", "༡༠", "༢", "༡༢"], 0, "20 years.", "foundation"),
    ("རྡོ་རྗེ་གིས་ ག་ཅི་ཚུ་ བཏབ་ཨིན་ན?", "What does Dorji grow?", ["འབྲས་དང་ ཨེ་མ", "ཀེ་དང་ ཁྲེ", "ཨ་ལུ་དང་ ཀོ་བི", "ཤིང་ཏོག་ རྐྱངམ་ཅིག"], 0, "Rice and chillies.", "foundation"),
    ("རྡོ་རྗེ་གི་ དཀའ་ངལ་ ག་ཅི་སྨོ?", "What is Dorji's problem?", ["ཕག་རྒོད་ཚུ་གིས་ ལོ་ཐོག་ མེདཔ་ བཏང་ནི", "ཆུ་ མེདཔ", "ས་ཆ་ ཆུང་ཀུ", "ཞིང་ལཱ་ འབད་མི་ མེདཔ"], 0, "Wild boars destroy the crops.", "standard"),
    ("དཀའ་ངལ་འདི་ ག་དེ་སྦེ་ སེལ་ཡི་ག?", "How was the problem solved?", ["གློག་གི་ ལྕགས་རི་ བཙུགས་ཏེ", "ཁྱི་ བཞག་སྟེ", "ཞིང་ བཀོ་སྟེ", "ཕག་རྒོད་ བསད་དེ"], 0, "By putting up an electric fence.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b31-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཞིང་ལཱ", "སོ་ནམ", ["ཚོང་ལཱ", "གཞུང་ལཱ", "ལམ་ལཱ"], "farming, agriculture"),
    ("ཁ་གསལ", "གསལ་པོ", ["མུན་ནག", "སྦ་སྦ", "རྙོག་དྲ"], "clear"),
    ("ཉམས་ཞིབ", "ཞིབ་དཔྱད", ["རྩེད་མོ", "ངལ་གསོ", "བརྗེད་ངས"], "research, study"),
    ("བཀོད་རྒྱ", "བཀོད་ཁྱབ", ["ཞུ་བ", "དྲི་བ", "སྨོན་ལམ"], "instruction, order"),
    ("ཡོངས་གྲགས", "མིང་གྲགས", ["མིང་མེད", "སྦས་པ", "དམའ་བ"], "famous, well known"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nདཔྱིད་ཀ་ འབྲས་ བཏབ་ཡི། སྟོན་ཁ་ ______ ཡི།\n\n(Fill the blank with the opposite: “In spring (we) PLANTED rice. In autumn (we) ___ it.”)",
    ["བསྡུ", "བཏབ", "བཙོང", "སྦེད"], 0, "The opposite of བཏབ (plant, sow) is བསྡུ (harvest, gather).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཕག་རྒོད་ཚུ་གིས་ ལོ་ཐོག་ མེདཔ་ བཏང་ཡི། ལྕགས་རི་གིས་ ལོ་ཐོག་ ______ འབད་ཡི།\n\n(Fill the blank with the opposite: “Wild boars DESTROYED the crops. The fence ___ the crops.”)",
    ["སྲུང་སྐྱོབ", "མེདཔ་ བཏང", "བཀོ", "ཟ"], 0, "The opposite of མེདཔ་བཏང (destroy) is སྲུང་སྐྱོབ (protect).")
for w, o, wrong, en in [
    ("སྲབ", "མཐུག", ["ཕྲ", "ཡངམ", "ཆུང"], "thin / thick"),
    ("མཐུན་རྐྱེན", "འགལ་རྐྱེན", ["རྒྱབ་སྐྱོར", "ཕན་ཐོགས", "ལེགས་སྐྱེས"], "favourable condition / obstacle"),
    ("སྔོན་རབས", "ཕྱི་རབས", ["དེང་རབས", "སྔོན་མ", "རྙིང་པ"], "past generations / future generations"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་གྱིས་ ______ གནང་ཡི།", "The lama ___ (smiled).", ["ཞལ་འཛུམ", "འཛུམ", "གད་མོ", "ངུ"],
     "A lama's smile is called ཞལ་འཛུམ (honorific)."),
    ("བླམ་གྱི་ ______ ན་ཡི།", "The lama's ___ (eye) hurts.", ["སྤྱན", "མིག", "ཁ", "རྣམ་ཅོ"],
     "For a lama, the honorific of མིག (eye) is སྤྱན."),
    ("བླམ་གྱིས་ ང་བཅས་ལུ་ ______ གནང་ཡི།", "The lama gave us ___ (advice).", ["བཀའ་སློབ", "བསླབ་བྱ", "གཏམ", "ལབ"],
     "Advice from a lama or other respected person is called བཀའ་སློབ (honorific)."),
    ("ང་གིས་ ཆ་རོགས་ལུ་ ______ བྱིན་ཡི།", "I gave my friend some ___ (advice).", ["བསླབ་བྱ", "བཀའ་སློབ", "བཀའ་རྒྱ", "ཞལ་གདམས"],
     "Honorific words are not used for one's own speech, so the plain word བསླབ་བྱ is correct."),
    ("ང་གི་ ______ ན་ཡི།", "My ___ (eye) hurts.", ["མིག", "སྤྱན", "ཞལ", "སྙན"],
     "Honorific words are never used for oneself, so the plain word མིག is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nའབྲུག་______་རྒྱལ་ཁབ།\n\n(Choose the correct genitive particle: “the country of Druk (Bhutan)”.)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “འབྲུག” ends in ག, so: འབྲུག་གི་རྒྱལ་ཁབ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདབང་ཆེན་______་ཞིང་ རྨོས་ཡི།\n\n(Choose the correct ergative particle: “Wangchen ploughed the field.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, མ, ར and ལ. “དབང་ཆེན” ends in ན, so: དབང་ཆེན་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁོ་ སློབ་དཔོན་ ཨིན། ཞིང་པ་ ______ ཨིན།\n\n(Choose the correct word: “He is a teacher. He is ALSO a farmer.”)",
    ["ཡང", "ལས", "ལུ", "གིས"], 0, "“Also, too” is shown by ཡང: ཞིང་པ་ཡང་ཨིན།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “agriculture” is correct?)", ["སོ་ནམ", "སོ་ནམས", "སོ་གནམ", "སོ་ནཾ"], 0,
    "Agriculture is spelt སོ་ནམ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “news” is correct?)", ["གསར་འགྱུར", "སར་འགྱུར", "གསར་འགྱུ", "གསར་གྱུར"], 0,
    "News is spelt གསར་འགྱུར.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch31():
    from collections import Counter
    from fractions import Fraction as F
    g24, g25 = 7.84, 8.52  # REAL (NSB NAS 2026)
    assert round(g25 - g24, 2) == .68 and round(27.16 / g25, 1) == 3.2 and 100 * g25 / 100 == 8.52
    y22, y25 = 28.6, 18.0  # REAL (NSB LFS)
    assert round(y22 - y25, 1) == 10.6 and round((y22 - y25) / y22 * 100) == 37 and 500 * .18 == 90 and round(1000 * .451) == 451
    assert 1200 * .25 == 300 and 360 * .15 == 54 and 1200 * .5 == 600 and F(10, 100) == F(1, 10) and 1500 * .15 == 225
    d = {("A", "B"): 40, ("A", "C"): 70, ("A", "D"): 100, ("B", "C"): 30, ("B", "D"): 60, ("C", "D"): 30}
    assert d[("A", "B")] + d[("B", "C")] == 70 and max(d, key=d.get) == ("A", "D") and 2 * d[("B", "D")] == 120 and 70 / 40 == 1.75 and 100 / 50 == 2
    assert sorted([5, 15, 10, 25, 20])[2] == 15 and sum([0, 10, 20, 30, 40, 50]) / 6 == 25 and Counter([2, 3, 3, 4, 4, 4]).most_common(1)[0][0] == 4
    assert 375 - 280 == 95 and 300 / 5 == 60 and (3 + 5) * 2 == 16 and [1 + 4 * k for k in range(5)] == [1, 5, 9, 13, 17]
    assert 33 - 14 + 1 == 20 and 1.5 * 60 == 90 and 250 - 20 == 230 and 3 * 24 * 7 == 504 and 12000 * 1.05 == 12600
    assert chr(ord("P") + 9) == "Y" and 46 * 2 + 2 == 94 and [a ** 3 - b for a, b in [(2, 3), (3, 7), (4, 4), (5, 25)]] == [5, 20, 60, 100]
    assert sorted("RHSOE") == sorted("HORSE") and 3 * 3 + 2 * 4 == 17 and F(6, 8) == F(3, 4) and 4 * 100000 == 400000 and 7 ** 2 < 2 ** 7 and 98 // 7 == 14
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7


check_batch31()

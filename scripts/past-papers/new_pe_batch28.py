# PE batch 28 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a TRAVEL ACCOUNT,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the civil-service size chart (RCSC Civil Service Statistics 2023, 2025) and the mobile-subscribers line (BICMA annual reports) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-28"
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
           "A magnetic compass works because the Earth itself behaves like a giant magnet. Deep inside the planet, moving "
           "molten iron creates a magnetic field that stretches from near the South Pole to near the North Pole. A compass "
           "needle is a small magnet that is free to turn, so it lines up with this field and points roughly north.\n\n"
           "The earliest compasses were made in China more than a thousand years ago, using lodestone, a rock that is "
           "naturally magnetic. Sailors soon found them invaluable on cloudy nights when the stars could not be seen.\n\n"
           "A compass does not point exactly to the geographic North Pole, however. It points to the magnetic north pole, "
           "which lies some distance away and slowly moves over the years. Map-readers must therefore make a small "
           "correction to find true north.\n\n")
PQ = [
    ("Why does a compass needle point roughly north?", ["It lines up with the Earth’s magnetic field", "It is attracted by the Sun", "It follows the stars", "It is heavier at one end"], 0,
     "A compass needle “lines up with this field and points roughly north.”"),
    ("What creates the Earth’s magnetic field, according to the passage?", ["Moving molten iron deep inside the planet", "The North Pole’s ice", "Lodestone on the surface", "The Moon’s pull"], 0,
     "“Moving molten iron creates a magnetic field.”"),
    ("What was used to make the earliest compasses?", ["Lodestone, a naturally magnetic rock", "Copper wire", "Glass and water", "Bamboo"], 0,
     "The earliest compasses used “lodestone, a rock that is naturally magnetic.”"),
    ("The word “invaluable” in the second paragraph most nearly means", ["extremely useful", "worthless", "expensive", "dangerous"], 0,
     "Invaluable means so useful that its value is hard to measure."),
    ("Why must map-readers make a small correction?", ["A compass points to the magnetic north pole, not the geographic North Pole", "Compasses stop working at night", "Maps are always drawn upside down", "The needle points south"], 0,
     "“It points to the magnetic north pole, which lies some distance away … Map-readers must therefore make a small correction.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b28-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The number of applicants ______ increased this year.", ["has", "have", "are", "were"], 0,
    "“The number of …” is singular, so it takes “has”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "Not until the rain stopped ______ we leave the shelter.", ["did", "do", "had", "were"], 0,
    "After a negative opening such as “Not until …”, the subject and auxiliary are inverted: “did we leave”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "My sister is very good ______ drawing.", ["at", "in", "on", "with"], 0,
    "The fixed phrase is “good at”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "I have ______ friends in Paro than in Thimphu.", ["fewer", "less", "little", "lesser"], 0,
    "“Fewer” is used with countable nouns such as friends.")
add(ENG, "Grammar", "standard", FILL + "Neither you nor I ______ to blame for the accident.", ["am", "are", "is", "be"], 0,
    "With “neither … nor”, the verb agrees with the nearer subject (“I”), so “am”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “sight” and “site”?",
    ["Sight is the ability to see or something seen; a site is a place where something is located.", "A site is the ability to see; sight is a place.", "Both mean a place.", "Both mean the ability to see."], 0,
    "The dzong was a fine sight; the building site was closed.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “inquisitive” is correct?",
    ["The inquisitive child asked questions about everything.", "The inquisitive rock fell down the hill.", "She inquisitived the visitors.", "The soup was inquisitive and thick."], 0,
    "Inquisitive means eager to find things out.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “anthology” mean?", ["A collection of poems or stories by different writers", "The study of ants", "A long novel", "A list of words and meanings"], 0,
    "An anthology gathers writings from several authors.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "Months of training improved the runner’s ______.", ["stamina", "stammer", "stanza", "stamp"], 0,
    "Stamina is the ability to keep going for a long time.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “an instrument for measuring air pressure”.", ["Barometer", "Thermometer", "Speedometer", "Hygrometer"], 0,
    "A barometer measures air pressure; a thermometer measures temperature.")

for sent, right, wrong, exp in [
    ("The ceremony will COMMENCE at nine o’clock.", "begin", ["end", "pause", "move"], "To commence is to begin."),
    ("The moor looked BLEAK in winter.", "bare and cheerless", ["green", "crowded", "warm"], "Bleak means bare, cold and unwelcoming."),
    ("Yaks are ROBUST animals.", "strong and healthy", ["weak", "small", "lazy"], "Robust means sturdy and strong."),
    ("High fines DETER people from littering.", "discourage", ["encourage", "allow", "force"], "To deter is to discourage someone from doing something."),
    ("The meaning of the old text is OBSCURE.", "unclear", ["obvious", "short", "famous"], "Obscure means not clear or not well known."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("hope", "despair", ["wish", "trust", "faith"], "Hope is expecting good things; despair is the loss of all hope."),
    ("clean", "dirty", ["tidy", "spotless", "neat"], "Clean and dirty are opposites."),
    ("wet", "dry", ["damp", "moist", "soaked"], "Wet and dry are opposites."),
    ("pull", "push", ["drag", "tow", "draw"], "To pull is to move towards you; to push is to move away."),
    ("wild", "tame", ["savage", "fierce", "untamed"], "Wild animals are not used to people; tame animals are."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("clean", "wet") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 42 children, Karma is 17th from the left. What is his position from the right?", ["26th", "25th", "27th", "24th"], 0,
    "42 − 17 + 1 = 26th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Dawa scored higher than Pema but lower than Kinley. Sonam scored lower than Pema. Tashi scored the highest. Who scored the lowest?", ["Sonam", "Pema", "Dawa", "Kinley"], 0,
    "Tashi > Kinley > Dawa > Pema > Sonam.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 125% of 80?", ["100", "90", "105", "125"], 0,
    "1.25 × 80 = 100.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "A football team won 27 of its 36 matches. What percentage did it win?", ["75%", "70%", "80%", "27%"], 0,
    "27 ÷ 36 × 100 = 75%.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "advanced", "Pipe A fills a tank in 4 hours and pipe B fills it in 12 hours. How long will they take together?", ["3 hours", "8 hours", "16 hours", "6 hours"], 0,
    "1/4 + 1/12 = 4/12 = 1/3 of the tank each hour, so 3 hours.")
add(A, "Rates and cost", "standard", "A car worth Nu. 5 lakh loses 10% of its value each year. What is it worth after 2 years?", ["Nu. 4.05 lakh", "Nu. 4 lakh", "Nu. 4.5 lakh", "Nu. 3.95 lakh"], 0,
    "5 × 0.9 = 4.5 lakh after one year; 4.5 × 0.9 = 4.05 lakh after two.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nA  E  J  P  ?", ["W", "V", "X", "U"], 0,
    "The gaps grow by one: +4, +5, +6, +7. P (16) + 7 = W (23).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nCY  DX  EW  ?", ["FV", "FW", "GV", "EV"], 0,
    "The first letter moves forward (C, D, E, F) and the second moves back (Y, X, W, V).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n2, 9, 28, 65, ?", ["126", "124", "100", "129"], 0,
    "Each term is a cube plus 1: 1³ + 1, 2³ + 1, 3³ + 1, 4³ + 1, so 5³ + 1 = 126.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 7, 13, 25, 49, ?", ["97", "98", "73", "96"], 0,
    "Each term is doubled and 1 is taken away: 49 × 2 − 1 = 97.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "standard", "If:\n2, 3 = 12\n4, 1 = 8\n5, 2 = 20\nthen 3, 6 = ?", ["36", "18", "27", "9"], 0,
    "Rule: multiply the numbers and double the result. 2 × 3 × 2 = 12, 4 × 1 × 2 = 8, 5 × 2 × 2 = 20, so 3 × 6 × 2 = 36.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nFish is to school as bird is to:", ["Flock", "Nest", "Sky", "Herd"], 0,
    "A group of fish is a school; a group of birds is a flock.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nSpeedometer is to speed as odometer is to:", ["Distance travelled", "Fuel", "Temperature", "Time"], 0,
    "A speedometer shows speed; an odometer shows the distance travelled.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters AHCIR, you get the name of a piece of:", ["Furniture", "Fruit", "Clothing", "Jewellery"], 0,
    "AHCIR unscrambles to CHAIR.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which is the odd one out: rose, lotus, tulip, mango?", ["Mango", "Rose", "Lotus", "Tulip"], 0,
    "Rose, lotus and tulip are flowers; mango is a fruit.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some teachers are poets. All poets are writers.\n\nConclusions:\nI. Some teachers are writers.\nII. All writers are poets.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The teachers who are poets are writers, so I follows; not every writer need be a poet.")
add(A, "Logical puzzles", "foundation", "In a code, MOON is written NPPO. How is STAR written in the same code?", ["TUBS", "RSZQ", "TUAS", "SUBS"], 0,
    "Each letter moves one place forward: S→T, T→U, A→B, R→S.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many edges does a pentagonal prism have?", ["15", "10", "7", "12"], 0,
    "5 edges on each pentagonal end (10) and 5 joining them: 15.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 3/5 + 1/4?", ["17/20", "4/9", "4/20", "7/10"], 0,
    "12/20 + 5/20 = 17/20.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "The length and width of a rectangle are in the ratio 3 : 2, and its perimeter is 50 cm. What is its length?", ["15 cm", "10 cm", "30 cm", "25 cm"], 0,
    "Length + width = 25 cm = 5 parts, so 5 cm per part; length = 3 × 5 = 15 cm.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 13 × 13\nColumn B: 12 × 14", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "13 × 13 = 169 and 12 × 14 = 168.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Ugyen walks 7 km south and then 24 km east. How far is he from his starting point in a straight line?", ["25 km", "31 km", "17 km", "24 km"], 0,
    "√(7² + 24²) = √625 = 25 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "advanced", "What day of the week will it be 1,000 days after a Monday?", ["Sunday", "Monday", "Saturday", "Tuesday"], 0,
    "1,000 = 142 weeks + 6 days. Six days after Monday is Sunday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which gas makes up most of the air around the Earth?", ["Nitrogen", "Oxygen", "Carbon dioxide", "Hydrogen"], 0,
    "Nitrogen is about 78% of the air; oxygen is about 21%.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nThe dot moves around the corners of the pentagon in the same way each time. At which corner will it be in Figure 5?",
    ["D", "A", "C", "E"], 0,
    "The dot jumps two corners clockwise each time: A, C, E, B, so next is D.", image="/papers/soma/b28-pentagon.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
C = "Study the bar chart (real figures; source: Royal Civil Service Commission) and answer the question.\n\n"
IMG = "/papers/soma/b28-civil.png"
SRC = " Source: Royal Civil Service Commission, Civil Service Statistics 2023 and 2025."
add(DI, "Bar charts", "foundation", C + "By how many did the number of civil servants grow from 2023 to 2025?", ["1,753", "1,653", "2,753", "58,565"], 0, "30,159 − 28,406 = 1,753." + SRC, image=IMG)
add(DI, "Bar charts", "standard", C + "By about what percentage did the civil service grow from 2023 to 2025?", ["6.2%", "5.8%", "17.5%", "1.8%"], 0, "1,753 ÷ 28,406 × 100 ≈ 6.2%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", C + "In 2025 there were 17,523 men and 12,636 women in the civil service. How many more men than women were there?", ["4,887", "5,887", "4,787", "30,159"], 0, "17,523 − 12,636 = 4,887." + SRC, image=IMG)
add(DI, "Bar charts", "standard", C + "In 2025, 24,689 civil servants were regular staff and the rest were on contract. About what percentage were on contract?", ["18%", "82%", "22%", "5%"], 0, "30,159 − 24,689 = 5,470; 5,470 ÷ 30,159 × 100 ≈ 18%." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", C + "Women made up 40.03% of the civil service in 2023. About how many women civil servants were there in 2023?", ["About 11,370", "About 12,640", "About 17,040", "About 10,370"], 0, "40.03% of 28,406 ≈ 11,371." + SRC, image=IMG)
M = "Study the line graph (real figures; source: BICMA annual reports) and answer the question.\n\n"
IMG = "/papers/soma/b28-mobile.png"
SRC = " Source: Bhutan InfoComm and Media Authority (BICMA), annual reports."
add(DI, "Line charts", "foundation", M + "By how many did mobile subscribers increase from 2020-21 to 2021-22?", ["3,907", "4,907", "39,070", "101,899"], 0, "766,882 − 762,975 = 3,907." + SRC, image=IMG)
add(DI, "Line charts", "foundation", M + "By how many did mobile subscribers increase from 2021-22 to 2024-25?", ["101,899", "105,806", "100,899", "3,907"], 0, "868,781 − 766,882 = 101,899." + SRC, image=IMG)
add(DI, "Line charts", "standard", M + "By about what percentage did subscribers grow from 2021-22 to 2024-25?", ["13%", "10%", "18%", "1%"], 0, "101,899 ÷ 766,882 × 100 ≈ 13.3%." + SRC, image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b28-farm.png"
add(DI, "Pie charts", "foundation", P + "How many acres are used for paddy?", ["14", "35", "10", "16"], 0, "35% of 40 = 14 acres.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the Vegetables slice make?", ["72°", "20°", "60°", "80°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many acres are used for maize and orchard together?", ["16", "10", "14", "20"], 0, "40% of 40 = 16 acres.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What fraction of the land is left fallow?", ["1/20", "1/5", "1/10", "1/40"], 0, "5% = 1/20.", image=IMG)
add(DI, "Pie charts", "standard", P + "If the farm grows to 50 acres with the same shares, how many acres will be paddy?", ["17.5", "14", "20", "15"], 0, "35% of 50 = 17.5 acres.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Bus seats sold for a festival (each bus has 150 seats)\n\n| Day | Seats sold |\n|---|---|\n| Day 1 | 120 |\n| Day 2 | 135 |\n| Day 3 | 150 |\n| Day 4 | 90 |\n\n")
add(DI, "Tables", "foundation", T + "What percentage of the seats were sold on Day 1?", ["80%", "75%", "120%", "20%"], 0, "120 ÷ 150 × 100 = 80%.")
add(DI, "Tables", "foundation", T + "How many seats were sold over the four days?", ["495", "485", "500", "600"], 0, "120 + 135 + 150 + 90 = 495.")
add(DI, "Tables", "standard", T + "What was the average number of seats sold per day?", ["123.75", "125", "120", "130"], 0, "495 ÷ 4 = 123.75.")
add(DI, "Tables", "foundation", T + "On which day was the bus full?", ["Day 3", "Day 2", "Day 1", "Day 4"], 0, "150 of 150 seats on Day 3.")
add(DI, "Tables", "foundation", T + "How many seats were empty on Day 4?", ["60", "90", "50", "40"], 0, "150 − 90 = 60.")
add(DI, "Statistics basics", "foundation", "What is the median of 21, 14, 9, 30 and 18?", ["18", "21", "14", "18.4"], 0,
    "In order: 9, 14, 18, 21, 30. The middle value is 18.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of 2.5, 3.5, 4 and 6?", ["4", "3.5", "4.5", "16"], 0,
    "16 ÷ 4 = 4.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "advanced", "A group of 25 students has an average mark of 64. Five students whose average is 80 leave the group. What is the average of the remaining students?", ["60", "62", "56", "64"], 0,
    "25 × 64 = 1,600; 5 × 80 = 400; (1,600 − 400) ÷ 20 = 60.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "foundation", "An aeroplane flies 900 km in 1.5 hours. What is its average speed?", ["600 km/h", "450 km/h", "1,350 km/h", "500 km/h"], 0,
    "900 ÷ 1.5 = 600 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a child’s height changed on each birthday from age 1 to 10?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of students who like each of six sports?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Counts for separate categories are best compared in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figures and answer the question.\n\nIn each square, the bottom-right number is found from the other three numbers in the same way. What is the missing number?", ["5", "4", "6", "21"], 0,
    "The bottom-right number is the sum of the other three: 2 + 3 + 4 = 9, 5 + 1 + 6 = 12, so 3 + 7 + ? = 15 and ? = 5.", image="/papers/soma/b28-quad.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a TRAVEL ACCOUNT), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ང་གི་ ལམ་འགྲུལ།\n"
       "ལོ་ན་ ང་དང་ ང་གི་ ཆ་རོགས་ གཉིས་ ཐིམ་ཕུ་ལས་ བུམ་ཐང་ལུ་ འགྱོ་ཡི། ང་བཅས་ ནངས་པ་ ཆུ་ཚོད་ ༦ ལུ་ ཐོན་ཏེ་ ཕྱི་རུ་ "
       "ཆུ་ཚོད་ ༥ ལུ་ ལྷོད་ཡི། ལམ་ཁར་ རྡོ་ཆུ་ལ་ལུ་ མཆོད་རྟེན་ ༡༠༨ མཐོང་ཡི། བུམ་ཐང་ལུ་ ང་བཅས་ ཉིན་ གསུམ་ སྡོད་ཡི། "
       "ང་བཅས་ བྱམས་པའི་ལྷ་ཁང་ལུ་ མཇལ་ཁ་ ཞུ་ཡི།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ལམ་འགྲུལ་འདི་ ག་ཏེ་ལས་ ག་ཏེ་ལུ་ སྨོ?", "From where to where was the journey?", ["ཐིམ་ཕུ་ལས་ བུམ་ཐང་ལུ", "བུམ་ཐང་ལས་ ཐིམ་ཕུ་ལུ", "ཐིམ་ཕུ་ལས་ སྤ་རོ་ལུ", "རྡོ་ཆུ་ལ་ལས་ བུམ་ཐང་ལུ"], 0, "From Thimphu to Bumthang.", "foundation"),
    ("ཁོང་ཚུ་ ལམ་ཁར་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ འགྱོ་ཡི་ག?", "How many hours were they on the road?", ["བཅུ་གཅིག", "ལྔ", "དྲུག", "བཅུ་གཉིས"], 0, "From 6 a.m. to 5 p.m. is 11 hours (བཅུ་གཅིག).", "standard"),
    ("རྡོ་ཆུ་ལ་ལུ་ ག་ཅི་ མཐོང་ཡི་ག?", "What did they see at Dochula?", ["མཆོད་རྟེན་ ༡༠༨", "ལྷ་ཁང་ ༡༠༨", "རྫོང་ ༡༠༨", "ཁ་བ"], 0, "108 chortens.", "foundation"),
    ("ཁོང་ཚུ་ བུམ་ཐང་ལུ་ ཉིན་ ག་དེམ་ཅིག་ སྡོད་ཡི་ག?", "How many days did they stay in Bumthang?", ["གསུམ", "གཉིས", "ལྔ", "ཅིག"], 0, "Three days.", "foundation"),
    ("ཁོང་ཚུ་ ལྷ་ཁང་ ག་ཅི་ལུ་ མཇལ་ཁ་ ཞུ་ཡི་ག?", "Which lhakhang did they visit?", ["བྱམས་པའི་ལྷ་ཁང", "སྐྱེར་ཆུ་ལྷ་ཁང", "སྟག་ཚང", "ཀུར་རྗེ་ལྷ་ཁང"], 0, "Jambay Lhakhang (བྱམས་པའི་ལྷ་ཁང).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b28-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ལམ་འགྲུལ", "འགྲུལ་སྐྱོད", ["ལམ་ཁ", "ལམ་ལུགས", "ལམ་སྟོན"], "travel, journey"),
    ("སྤྱི་ཚོགས", "མི་སྡེ", ["ཁྱིམ་ཚང", "ལས་ཁུངས", "སློབ་གྲྭ"], "society, community"),
    ("ཁྱད་འཕགས", "ཕུལ་བྱུང", ["དམའ་བ", "ཞན་པ", "ཕལ་པ"], "excellent, outstanding"),
    ("ཉེན་སྲུང", "བདེ་འཇགས", ["ཉེན་ཁ", "གནོད་པ", "དཀའ་ངལ"], "safety, security"),
    ("དགོས་མཁོ", "དགོས་པ", ["བློ་ཕམ", "ལྷག་པ", "མི་དགོ"], "need, requirement"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nང་བཅས་ ནངས་པ་ ཆུ་ཚོད་ ༦ ལུ་ ཐོན་ཡི། ཕྱི་རུ་ ཆུ་ཚོད་ ༥ ལུ་ ______ ཡི།\n\n(Fill the blank with the opposite: “We SET OFF at 6 in the morning. We ___ at 5 in the evening.”)",
    ["ལྷོད", "ཐོན", "འགྱོ", "ལོག"], 0, "The opposite of ཐོན (set off, leave) is ལྷོད (arrive).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཐིམ་ཕུ་ལས་ བུམ་ཐང་ ལམ་ རིངམ་ ཨིན། ཐིམ་ཕུ་ལས་ སྤ་རོ་ ལམ་ ______ ཨིན།\n\n(Fill the blank with the opposite: “The road from Thimphu to Bumthang is LONG. The road from Thimphu to Paro is ___.”)",
    ["ཐུང་ཀུ", "རིངམ", "ཡངམ", "དཀའཝ"], 0, "The opposite of རིངམ (long) is ཐུང་ཀུ (short).")
for w, o, wrong, en in [
    ("རྒྱས་པ", "ཉམས་པ", ["འཕེལ་བ", "ཡར་རྒྱས", "དར་བ"], "flourish / decline"),
    ("བདག་པོ", "གཡོག་པོ", ["དཔོན་པོ", "ཇོ་བདག", "འགོ་དཔོན"], "master, owner / servant"),
    ("རྒྱ་ཆེ", "རྒྱ་ཆུང", ["རྒྱ་ཡངས", "རྒྱ་སྐྱེད", "རྒྱ་མཚོ"], "vast, broad / narrow, limited"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("སློབ་དཔོན་གྱིས་ ཡི་གུ་ ______ ཡི།", "The teacher ___ (wrote) a letter.", ["ཕྱག་བྲིས་ གནང", "བྲིས", "ལྷག", "ཤོག་བུ་ བཏང"],
     "When a respected person writes, the honorific is ཕྱག་བྲིས་ གནང."),
    ("བླམ་ ནངས་པ་ ཆུ་ཚོད་ ༤ ལུ་ ______ ཡི།", "The lama ___ (got up) at 4 in the morning.", ["བཞེངས", "ལོང", "སད", "ཕེབས"],
     "For a lama, the honorific of ལོང (get up) is བཞེངས."),
    ("བླམ་གྱི་ ______ ལུ་ འཛུམ་ ཤར་ཡི།", "A smile appeared on the lama's ___ (face).", ["ཞལ", "གདོང", "ངོ", "མགོ"],
     "For a lama, the honorific of གདོང/ངོ (face) is ཞལ."),
    ("རྒྱལ་པོ་གི་ ______ རིང་ཐུབ་པར་ སྨོན་ལམ་ བཏབ་ཡི།", "We prayed for His Majesty's long ___ (life).", ["སྐུ་ཚེ", "ཚེ", "ལོ", "སྲོག"],
     "The honorific of ཚེ (life) is སྐུ་ཚེ."),
    ("ང་ ནངས་པ་ ཆུ་ཚོད་ ༦ ལུ་ ______ ཡི།", "I ___ (got up) at 6 in the morning.", ["ལོང", "བཞེངས", "གཟིམ", "ཕེབས"],
     "Honorific words are never used for oneself, so the plain word ལོང is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལོ་ཐོག་______་ཐོན་སྐྱེད།\n\n(Choose the correct genitive particle: “the yield of the harvest”.)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ལོ་ཐོག” ends in ག, so: ལོ་ཐོག་གི་ཐོན་སྐྱེད། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཡབ་______་ཤིང་ བཙུགས་ཡི།\n\n(Choose the correct ergative particle: “Father (honorific) planted a tree.”)",
    ["ཀྱིས", "གིས", "གྱིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after ད, བ and ས. “ཡབ” ends in བ, so: ཡབ་ཀྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་ ལོང་ ______ ཁ་ཏོག་ བཀྲུ་ཡི།\n\n(Choose the correct word: “I got up AND THEN washed my face.”)",
    ["སྟེ", "རུང", "བཅིན", "ནི་ཧེ་མ"], 0, "One action followed by the next is joined with སྟེ: ལོང་སྟེ།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the town name Jakar is correct?)", ["བྱ་དཀར", "བྱ་ཀར", "ཇ་དཀར", "བྱ་དཀརཔོ"], 0,
    "Jakar is spelt བྱ་དཀར.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the pass name Dochula is correct?)", ["རྡོ་ཆུ་ལ", "རྡོ་ཆུ་ལཱ", "དོ་ཆུ་ལ", "རྡོ་ཆུའི་ལ"], 0,
    "Dochula is spelt རྡོ་ཆུ་ལ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch28():
    from collections import Counter
    from fractions import Fraction as F
    c23, c25 = 28406, 30159  # REAL (RCSC)
    assert c25 - c23 == 1753 and round((c25 - c23) / c23 * 100, 1) == 6.2 and 17523 + 12636 == c25 and 17523 - 12636 == 4887
    assert c25 - 24689 == 5470 and round(5470 / c25 * 100) == 18 and round(c23 * .4003) == 11371
    m = [762975, 766882, 868781]  # REAL (BICMA)
    assert m[1] - m[0] == 3907 and m[2] - m[1] == 101899 and round((m[2] - m[1]) / m[1] * 100) == 13
    assert 40 * .35 == 14 and 360 * .2 == 72 and 40 * .4 == 16 and F(5, 100) == F(1, 20) and 50 * .35 == 17.5
    s = [120, 135, 150, 90]; assert 120 / 150 == .8 and sum(s) == 495 and sum(s) / 4 == 123.75 and s.index(150) == 2 and 150 - 90 == 60
    assert sorted([21, 14, 9, 30, 18])[2] == 18 and (2.5 + 3.5 + 4 + 6) / 4 == 4 and (1600 - 400) / 20 == 60 and 900 / 1.5 == 600 and 15 - 3 - 7 == 5
    assert 42 - 17 + 1 == 26 and 1.25 * 80 == 100 and 27 / 36 == .75 and F(1, 4) + F(1, 12) == F(1, 3) and round(5 * .9 * .9, 2) == 4.05
    assert chr(ord("P") + 7) == "W" and 5 ** 3 + 1 == 126 and 49 * 2 - 1 == 97 and [a * b * 2 for a, b in [(2, 3), (4, 1), (5, 2), (3, 6)]] == [12, 8, 20, 36]
    assert sorted("AHCIR") == sorted("CHAIR") and "".join(chr(ord(c) + 1) for c in "STAR") == "TUBS" and F(3, 5) + F(1, 4) == F(17, 20) and 25 // 5 * 3 == 15
    assert 13 * 13 > 12 * 14 and (7 ** 2 + 24 ** 2) ** .5 == 25 and 1000 % 7 == 6 and [0, 2, 4, 1, 3][4] == 3
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 8


check_batch28()

# PE batch 32 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a PERSONAL LETTER
# (ཡི་གུ), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI (theme HEALTH): the life-expectancy chart (NSB Population and Housing Census 2005 and 2017, via Kuensel), the
# health-facilities chart (MoH Annual Health Bulletin 2024, cited in The Druk Journal and The Lancet Regional Health -
# Southeast Asia) and the immunisation figure (MoH data quoted by UNICEF, April 2024) use REAL published figures
# (founder rule 30 Nov 2026), each with its source named; all other charts are illustrative.
# English passage sources (facts checked 10 Dec 2026, written in Claude's own words):
#   Black-necked cranes in Bhutan (Wikipedia): arrive late October from the Tibetan Plateau, leave about mid-February;
#   Wangdue Phodrang Dzongkhag, "Black Necked Crane Festival" https://wangduephodrang.gov.bt/tourism/black-necked-crane-festival/
#   and Daily Bhutan: festival on 11 November at Gangtey Monastery, started 1998 by RSPN;
#   Outlook Traveller / Audubon: Phobjikha's power cables were laid underground so cranes do not hit overhead lines;
#   Asia News Network (Kuensel), "Bhutan's black-necked crane population increases ..." and RSPN: about 700 cranes in
#   Bhutan in winter 2024-25, most of them in Phobjikha.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-32"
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
           "Late every October, black-necked cranes fly south over the Himalayas from the Tibetan Plateau to spend the "
           "winter in Bhutan. Most of them settle in Phobjikha, a broad, marshy valley about 3,000 metres above sea level "
           "in Wangdue Phodrang. Through the cold months the birds feed in the wetlands and in fallow potato fields, and "
           "around the middle of February they set off on the long journey north again.\n\n"
           "The people of the valley treat the tall grey birds with great affection. Since 1998, a festival has been held "
           "every year on 11 November in the courtyard of Gangtey Monastery to welcome them, with songs and dances that "
           "carry a message about protecting the cranes.\n\n"
           "Care for the birds also shaped the way the valley received electricity. Instead of stringing wires on poles, "
           "the power cables were laid underground, because cranes can be killed when they fly into overhead lines. In "
           "the winter of 2024–25, about 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.\n\n")
PQ = [
    ("From where do the cranes fly to Bhutan, according to the passage?", ["The Tibetan Plateau", "The plains of India", "The forests of southern Bhutan", "The coast of Bangladesh"], 0,
     "“Black-necked cranes fly south over the Himalayas from the Tibetan Plateau.”"),
    ("When do the cranes leave Phobjikha?", ["Around the middle of February", "Late in October", "On 11 November", "In the middle of summer"], 0,
     "“Around the middle of February they set off on the long journey north again.”"),
    ("Why were the valley’s power cables laid underground?", ["Cranes can be killed by flying into overhead lines", "Poles were too costly to carry up the valley", "Snow breaks overhead wires every winter", "The festival needed an open courtyard"], 0,
     "“The power cables were laid underground, because cranes can be killed when they fly into overhead lines.”"),
    ("The word “fallow” in the first paragraph most nearly means", ["left unplanted for a season", "freshly ploughed", "flooded with water", "fenced off"], 0,
     "A fallow field is one left without a crop for a while; the cranes feed in such fields in winter."),
    ("Which statement is supported by the passage?", ["Most of the cranes counted in Bhutan in 2024–25 stayed in Phobjikha.", "The crane festival began in 2024.", "The cranes stay in Phobjikha all year round.", "Only about 70 cranes reach Bhutan each winter."], 0,
     "“About 700 cranes were counted across Bhutan, and most of them stayed in Phobjikha.” The festival began in 1998."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b32-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Neither the nurse nor the doctors ______ told about the change in duty hours.", ["were", "was", "has been", "is"], 0,
    "With “neither … nor”, the verb agrees with the nearer subject, “the doctors”, which is plural.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Karma has worked at the district hospital ______ 2019.", ["since", "for", "from", "by"], 0,
    "“Since” is used with a point in time (2019); “for” is used with a length of time.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Vocabulary", "standard", "What does “migratory” mean?", ["Moving from one region to another with the seasons", "Living in one place all its life", "Hunting only at night", "Feeding only on fish"], 0,
    "Migratory birds, such as the black-necked crane, move between regions with the seasons.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Grammar", "standard", FILL + "By the time we reached the hall, the prize-giving ______.", ["had already ended", "has already ended", "already ends", "was already end"], 0,
    "An action finished before another past action takes the past perfect: “had ended”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "Herders in the high valleys are used to ______ in very cold weather.", ["working", "work", "worked", "be work"], 0,
    "“Be used to” (be accustomed to) is followed by the -ing form.")
add(ENG, "Grammar", "foundation", FILL + "The cranes arrived ______ the end of October.", ["at", "in", "on", "to"], 0,
    "The fixed phrase is “at the end of”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “eligible” and “legible”?",
    ["Eligible means qualified or allowed to do something; legible means clear enough to be read.", "Legible means qualified; eligible means easy to read.", "Both mean easy to read.", "Both mean qualified to apply."], 0,
    "Only graduates are eligible for the exam; the doctor’s handwriting was hardly legible.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “hibernate” is correct?",
    ["Some bears hibernate in caves through the winter.", "The bus hibernated quickly down the hill.", "She hibernated her friend with a gift.", "The hibernate river flooded the fields."], 0,
    "To hibernate is to spend the winter in a deep sleep or rest.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", FILL + "The selection board will ______ every application closely before choosing the candidates.", ["scrutinise", "scatter", "scribble", "scorch"], 0,
    "To scrutinise is to examine something carefully and in detail.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a doctor who treats diseases of the skin”.", ["Dermatologist", "Cardiologist", "Dentist", "Optician"], 0,
    "A dermatologist treats skin; a cardiologist treats the heart; a dentist the teeth; an optician makes glasses.")

for sent, right, wrong, exp in [
    ("Handle the old manuscript gently; its pages are FRAGILE.", "easily broken", ["heavy", "valuable", "colourful"], "Fragile means delicate and easily broken or damaged."),
    ("The lake was PLACID in the early morning.", "calm", ["frozen", "deep", "muddy"], "Placid means calm and not disturbed."),
    ("The TENACIOUS student solved the problem after many attempts.", "determined", ["lazy", "careless", "noisy"], "Tenacious means holding firmly to a purpose; not giving up."),
    ("The cranes are CONSPICUOUS against the brown fields.", "easy to see", ["hidden", "afraid", "silent"], "Conspicuous means standing out and easy to notice."),
    ("The seeds lay DORMANT in the soil until the rains came.", "inactive", ["rotten", "growing fast", "burnt"], "Dormant means alive but not active for a time."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("vacant", "occupied", ["empty", "unused", "free"], "A vacant seat is empty; an occupied one is taken."),
    ("frequent", "rare", ["regular", "common", "usual"], "Frequent means happening often; rare means seldom happening."),
    ("gradual", "sudden", ["slow", "steady", "gentle"], "A gradual change happens slowly; a sudden one happens all at once."),
    ("visible", "invisible", ["clear", "obvious", "seen"], "Visible means able to be seen; invisible means unable to be seen."),
    ("stingy", "generous", ["mean", "miserly", "careful"], "A stingy person does not like to give; a generous person gives freely."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("vacant", "frequent") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a queue of 41 patients at a hospital, Ugyen is 17th from the front. What is his position from the back?", ["25th", "24th", "26th", "23rd"], 0,
    "41 − 17 + 1 = 25th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "In a race, Pelden finished first. Tandin finished before Yangchen but after Lhamo. Kezang finished after Yangchen. Who finished third?", ["Tandin", "Lhamo", "Yangchen", "Kezang"], 0,
    "The order is Pelden, Lhamo, Tandin, Yangchen, Kezang, so Tandin is third.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A school’s enrolment rose from 480 to 552 students. What was the percentage increase?", ["15%", "12%", "72%", "13%"], 0,
    "Increase = 552 − 480 = 72; 72 ÷ 480 × 100 = 15%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "35% of a number is 84. What is the number?", ["240", "294", "210", "250"], 0,
    "84 ÷ 0.35 = 240.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A health assistant gives 18 vaccinations an hour. How many does she give in 6½ hours?", ["117", "108", "126", "113"], 0,
    "18 × 6.5 = 117.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nD  G  K  P  ?", ["V", "U", "W", "T"], 0,
    "The gaps grow by one: +3, +4, +5, +6. P (16) + 6 = V (22).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Counting", "standard", "Seven health workers meet, and each shakes hands once with every other. How many handshakes are there?", ["21", "42", "14", "49"], 0,
    "7 × 6 ÷ 2 = 21.", parent=(2010, "Five teams from Thimphu"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nAZ  BY  CX  ?", ["DW", "DV", "EW", "XD"], 0,
    "The first letter moves forward (A, B, C, D) and the second moves back from the end (Z, Y, X, W): DW.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 7, 14, 23, 34, ?", ["47", "45", "46", "49"], 0,
    "Each term is two less than a square: 2²−2, 3²−2, 4²−2, 5²−2, 6²−2, so next is 7² − 2 = 47.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n6, 11, 21, 41, 81, ?", ["161", "162", "121", "160"], 0,
    "Each term is doubled and 1 is taken away: 81 × 2 − 1 = 161.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n4 ★ 3 = 19\n5 ★ 2 = 27\n2 ★ 7 = 11\nthen 6 ★ 4 = ?", ["40", "36", "24", "28"], 0,
    "Rule: square the first number and add the second. 16 + 3 = 19, 25 + 2 = 27, 4 + 7 = 11, so 36 + 4 = 40.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nCrane is to bird as trout is to:", ["Fish", "River", "Water", "Net"], 0,
    "A crane is a kind of bird; a trout is a kind of fish.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nStethoscope is to doctor as chisel is to:", ["Carpenter", "Tailor", "Farmer", "Pilot"], 0,
    "A stethoscope is a doctor’s tool; a chisel is a carpenter’s tool.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters NARCE, you get the name of a:", ["Bird", "Fruit", "River", "Tool"], 0,
    "NARCE unscrambles to CRANE.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out: kilometre, metre, litre, centimetre?", ["Litre", "Kilometre", "Metre", "Centimetre"], 0,
    "Kilometre, metre and centimetre measure length; a litre measures volume.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All nurses at the hospital wear white uniforms. Sonam wears a white uniform.\n\nConclusions:\nI. Sonam is a nurse at the hospital.\nII. Some people who wear white uniforms are nurses.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "Others besides nurses may wear white, so I does not follow; since the nurses wear white, some people in white are nurses, so II follows.")
add(A, "Logical puzzles", "foundation", "If three days after tomorrow is Sunday, what day was yesterday?", ["Tuesday", "Wednesday", "Monday", "Thursday"], 0,
    "Three days after tomorrow is four days from today, so today is Wednesday and yesterday was Tuesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Fractions", "foundation", "What is 2/5 of 3/4 of 200?", ["60", "80", "150", "75"], 0,
    "3/4 of 200 = 150; 2/5 of 150 = 60.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 4,500 is shared between Dawa and Choden in the ratio 4 : 5. How much does Choden get?", ["Nu. 2,500", "Nu. 2,000", "Nu. 2,250", "Nu. 900"], 0,
    "4 + 5 = 9 parts; one part = 4,500 ÷ 9 = 500; Choden gets 5 × 500 = Nu. 2,500.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 2⁶\nColumn B: 6²", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "2⁶ = 64 and 6² = 36.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Jigme walks 5 km north and then 12 km east. How far is he from his starting point in a straight line?", ["13 km", "17 km", "7 km", "15 km"], 0,
    "5² + 12² = 25 + 144 = 169, and √169 = 13 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A bus leaves Thimphu at 9:45 a.m. and the journey takes 3 hours 40 minutes. When does it arrive?", ["1:25 p.m.", "1:15 p.m.", "12:25 p.m.", "1:35 p.m."], 0,
    "9:45 + 3 h = 12:45; + 40 min = 1:25 p.m.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which vitamin does the human skin make when it is exposed to sunlight?", ["Vitamin D", "Vitamin C", "Vitamin A", "Vitamin B12"], 0,
    "Sunlight on the skin lets the body make vitamin D, which helps keep bones strong.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "Which is the longest bone in the human body?", ["Femur (thigh bone)", "Humerus (upper-arm bone)", "Tibia (shin bone)", "Spine"], 0,
    "The femur, in the thigh, is the longest bone in the body.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a triangle of dots. How many dots will Figure 5 have?",
    ["15", "14", "16", "12"], 0,
    "1, 3, 6, 10: each new row adds one more dot than the last (+2, +3, +4), so Figure 5 has 10 + 5 = 15.", image="/papers/soma/b32-dots.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Statistics Bureau, Population and Housing Census 2005 and 2017) and answer the question.\n\n"
IMG = "/papers/soma/b32-life.png"
SRC = " Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017 (reported by Kuensel)."
add(DI, "Bar charts", "foundation", G + "By how many years did the total life expectancy rise from 2005 to 2017?", ["3.9 years", "4.9 years", "2.9 years", "3.1 years"], 0, "70.2 − 66.3 = 3.9 years." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "In 2017, how many more years could a woman expect to live than a man?", ["2.9 years", "1.2 years", "3.9 years", "4.8 years"], 0, "71.7 − 68.8 = 2.9 years." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Which group gained the most years of life expectancy between 2005 and 2017, and by how much?", ["Females, by 4.8 years", "Males, by 3.1 years", "Total, by 3.9 years", "Females, by 2.9 years"], 0,
    "Females 71.7 − 66.9 = 4.8; males 68.8 − 65.7 = 3.1; total 70.2 − 66.3 = 3.9." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "By what percentage did the total life expectancy rise from 2005 to 2017 (to the nearest whole number)?", ["6%", "4%", "8%", "5%"], 0, "3.9 ÷ 66.3 × 100 ≈ 5.9%, about 6%." + SRC, image=IMG)
H = "Study the bar chart (real figures; source: Ministry of Health, Annual Health Bulletin 2024) and answer the question.\n\n"
IMG = "/papers/soma/b32-facilities.png"
SRC = " Source: Ministry of Health, Annual Health Bulletin 2024 (as cited in The Druk Journal and The Lancet Regional Health – Southeast Asia)."
add(DI, "Bar charts", "foundation", H + "How many health facilities of the three kinds were there altogether?", ["799", "789", "742", "612"], 0, "55 + 187 + 557 = 799." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", H + "How many more primary health centres than hospitals were there?", ["132", "142", "122", "370"], 0, "187 − 55 = 132." + SRC, image=IMG)
add(DI, "Bar charts", "standard", H + "The number of outreach clinics was about how many times the number of primary health centres?", ["About 3 times", "About 2 times", "About 4 times", "About 10 times"], 0, "557 ÷ 187 ≈ 2.98, about 3 times." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", H + "The hospitals had 1,660 in-patient beds in all. On average, about how many beds did each hospital have?", ["About 30", "About 9", "About 55", "About 3"], 0, "1,660 ÷ 55 ≈ 30.2, about 30 beds." + SRC, image=IMG)
add(DI, "Statistics basics", "standard", "Study the information (real figure; source: Ministry of Health data, quoted by UNICEF in April 2024) and answer the question.\n\n"
    "In 2023, 99.6% of Bhutanese children under one year of age received all three doses of the pentavalent vaccine. At this rate, how many of 11,000 such children would NOT have received all three doses?",
    ["44", "440", "4", "96"], 0, "100% − 99.6% = 0.4%; 0.4% of 11,000 = 44. Source: UNICEF press release “UNICEF commends Bhutan for vaccinating almost all children with life-saving vaccines”, April 2024, quoting Ministry of Health data.")
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b32-clinic.png"
add(DI, "Line charts", "foundation", L + "In which month did the centre see the most patients?", ["May", "April", "June", "February"], 0, "210 patients in May.", image=IMG)
add(DI, "Line charts", "foundation", L + "How many more patients were seen in May than in January?", ["90", "60", "45", "75"], 0, "210 − 120 = 90.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the mean number of patients per month over the six months?", ["160", "155", "165", "150"], 0, "(120 + 150 + 135 + 180 + 210 + 165) ÷ 6 = 960 ÷ 6 = 160.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two months was the largest fall in patients?", ["May and June", "February and March", "April and May", "March and April"], 0, "May to June fell by 210 − 165 = 45; February to March fell by only 15.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many months were more than 150 patients seen?", ["3", "4", "2", "5"], 0, "April (180), May (210) and June (165); February had exactly 150.", image=IMG)
D = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b32-walk.png"
add(DI, "Distance–time graphs", "foundation", D + "For how long did the health worker rest during the walk?", ["1 hour", "2 hours", "30 minutes", "3 hours"], 0, "The line is flat (8 km) from 2 to 3 hours: a rest of 1 hour.", image=IMG)
add(DI, "Distance–time graphs", "foundation", D + "What was her speed during the first 2 hours?", ["4 km/h", "8 km/h", "2 km/h", "6 km/h"], 0, "8 km ÷ 2 h = 4 km/h.", image=IMG)
add(DI, "Distance–time graphs", "standard", D + "What was her average speed for the whole 4 hours, including the rest?", ["3 km/h", "4 km/h", "12 km/h", "2 km/h"], 0, "12 km ÷ 4 h = 3 km/h.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Donors at a blood donation camp, by blood group\n\n| Blood group | Men | Women | Total |\n|---|---|---|---|\n| O | 34 | 26 | 60 |\n| A | 18 | 14 | 32 |\n| B | 25 | 21 | 46 |\n| AB | 7 | 5 | 12 |\n\n")
add(DI, "Tables", "foundation", T + "How many people gave blood at the camp?", ["150", "140", "84", "160"], 0, "60 + 32 + 46 + 12 = 150.")
add(DI, "Tables", "foundation", T + "What percentage of the donors had blood group O?", ["40%", "60%", "34%", "45%"], 0, "60 ÷ 150 × 100 = 40%.")
add(DI, "Tables", "foundation", T + "How many more men than women gave blood?", ["18", "84", "66", "12"], 0, "Men 34 + 18 + 25 + 7 = 84; women 26 + 14 + 21 + 5 = 66; 84 − 66 = 18.")
add(DI, "Tables", "standard", T + "Each donor gave 450 ml of blood. How much blood was collected from group B donors?", ["20.7 litres", "2.07 litres", "207 litres", "14.4 litres"], 0, "46 × 450 ml = 20,700 ml = 20.7 litres.")
add(DI, "Statistics basics", "standard", "What is the median of 12, 7, 3, 9, 15 and 10?", ["9.5", "9", "10", "11"], 0,
    "In order: 3, 7, 9, 10, 12, 15. With six values the median is the mean of the middle two: (9 + 10) ÷ 2 = 9.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The mean weight of five newborn babies is 3.2 kg. A sixth baby weighing 3.8 kg is born. What is the new mean weight?", ["3.3 kg", "3.5 kg", "3.4 kg", "3.25 kg"], 0,
    "5 × 3.2 = 16 kg; 16 + 3.8 = 19.8 kg; 19.8 ÷ 6 = 3.3 kg.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a hospital’s yearly budget is divided among medicines, salaries, equipment and other costs?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nEach triangle uses the same rule to get the number in its centre from its three corner numbers. What is the missing number?", ["45", "11", "35", "40"], 0,
    "The centre is the product of the corners: 2 × 3 × 4 = 24, 1 × 5 × 6 = 30, so 3 × 3 × 5 = 45.", image="/papers/soma/b32-triangles.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a PERSONAL LETTER, ཡི་གུ), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. Every word pair is from the DDC Dzongkha-English Dictionary (2013) [SYN]/[OPP]/[HON] marks and
# every particle rule from The Grammar of Dzongkha (2019). A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ཡི་གུ།\n"
       "ཨ་པ་ལུ།\n"
       "ང་ སློབ་གྲྭ་ནང་ ལེགས་ཤོམ་སྦེ་ སྡོད་དེ་ཡོད། ཚེས་ ༥ ལས་ ང་བཅས་ཀྱི་ རྒྱུགས་ འགོ་བཙུགས་འོང་། དེ་འབདཝ་ལས་ ང་ ཉིནམ་རེ་ "
       "ཆུ་ཚོད་ ༣ ལྷབ་དོ་ཡོད། ང་གི་ ཆ་རོགས་ བདེ་ཆེན་གྱིས་ ང་ལུ་ རྩིས་ སླབ་བྱིན་དོ་ཡོད། རྒྱུགས་ ཚར་ཞིནམ་ལས་ ང་ ཚེས་ ༢༠ ལུ་ "
       "ཁྱིམ་ནང་ ལོག་འོང་། ཨ་མ་ལུ་ ང་གི་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་གནང་།\n"
       "བུམོ་ བཀྲ་ཤིས་སྒྲོལ་མ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཡི་གུ་འདི་ ག་ལུ་ བྲིས་ཡི་ག?", "To whom is the letter written?", ["ཨ་པ", "ཨ་མ", "བདེ་ཆེན", "སློབ་དཔོན"], 0, "To her father (ཨ་པ་ལུ།).", "foundation"),
    ("རྒྱུགས་ ཚེས་ ག་དེམ་ཅིག་ལས་ འགོ་བཙུགས་འོང་ག?", "From which date will the exams start?", ["༥", "༢༠", "༣", "༡༥"], 0, "From the 5th (ཚེས་ ༥ ལས་).", "foundation"),
    ("བཀྲ་ཤིས་སྒྲོལ་མ་ ཉིནམ་རེ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ ལྷབ་དོ་ཡོདཔ་སྨོ?", "How many hours a day does Tashi Drolma study?", ["༣", "༥", "༢", "༢༠"], 0, "Three hours a day.", "foundation"),
    ("བདེ་ཆེན་གྱིས་ བཀྲ་ཤིས་སྒྲོལ་མ་ལུ་ ག་ཅི་ སླབ་བྱིན་དོ་ཡོདཔ་སྨོ?", "What is Dechen teaching Tashi Drolma?", ["རྩིས", "རྫོང་ཁ", "ཚན་རིག", "ལོ་རྒྱུས"], 0, "Mathematics (རྩིས).", "standard"),
    ("བཀྲ་ཤིས་སྒྲོལ་མ་ ཁྱིམ་ནང་ ནམ་ ལོག་འོང་ག?", "When will Tashi Drolma come home?", ["རྒྱུགས་ ཚར་ཞིནམ་ལས་ ཚེས་ ༢༠ ལུ", "རྒྱུགས་ མ་འགོ་བཙུགས་པའི་ ཧེ་མ་ ཚེས་ ༣ ལུ", "ཚེས་ ༥ ལུ", "ཚེས་ ༡༥ ལུ"], 0, "After the exams, on the 20th.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b32-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཉི་ཟེར", "ཉི་འོད", ["མུན་པ", "སྐར་མ", "ཟླཝ"], "sunshine, sun rays", 288),
    ("ངོ་ཚ", "སྐྱེངས", ["ན་ཚ", "ཚན་རིག", "སྒོ་ར"], "shame, shyness", 209),
    ("ནུས་ཤུགས", "ནུས་སྟོབས", ["ངལ་གསོ", "ཉེས་པ", "ལོ་རྒྱུས"], "strength, energy", 491),
    ("སྐྱེ་ཡུལ", "སྐྱེ་ས", ["ཚོང་ཁང", "ལམ་ཁ", "ཐབ་ཚང"], "birthplace, homeland", 43),
    ("དམ་བཅའ", "ཁས་བླངས", ["དྲི་བ", "བཀག་ཆ", "ཞུ་ཡིག"], "promise, vow", 427),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, p. {pg}.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nང་བཅས་ སློབ་གྲྭ་ལུ་ གཅིག་ཁར་ འགྱོཝ་ཨིན། ཁྱིམ་ལུ་ ______ ལོག་འོངམ་ཨིན།\n\n(Fill the blank with the opposite: “We go to school TOGETHER. We come back home ___.”)",
    ["སོ་སོར", "གཅིག་ཁར", "ཧ་ལས", "ནངས་པ"], 0, "The opposite of གཅིག་ཁར (together) is སོ་སོར (separately). Source: DDC Dzongkha-English Dictionary, p. 229.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཨ་པ་ ཉི་ཤར་ལུ་ ལོངམ་ཨིན། ______ ལུ་ ཉལཝ་ཨིན།\n\n(Fill the blank with the opposite: “Father gets up at SUNRISE. He goes to bed at ___.”)",
    ["ཉི་ནུབ", "ཉི་ཤར", "ཉི་མ", "ནངས་པ"], 0, "The opposite of ཉི་ཤར (sunrise) is ཉི་ནུབ (sunset). Source: DDC Dzongkha-English Dictionary, p. 288.")
for w, o, wrong, en, pg in [
    ("གཤིན་པོ", "གསོན་པོ", ["ན་ཚ", "རོ", "ངན་པ"], "dead / alive", 994),
    ("གོང་མ", "འོག་མ", ["བར་མ", "མཐོ་བ", "ཆེ་བ"], "higher, upper / lower", 114),
    ("ངན་སྤྱོད", "བཟང་སྤྱོད", ["ངན་པ", "ཉེས་པ", "དྲི་བ"], "bad conduct / good conduct", 203),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, p. {pg}.")
for s, en, o, exp in [
    ("ང་ལུ་ བླམ་གྱི་ ______ ཐོབ་ཅི།", "I received the lama's ___ (written message).", ["གསུང་འཕྲིན", "ཡིག་འཕྲིན", "ཞུ་ཡིག", "དྲི་བ"],
     "A written message from a lama is called གསུང་འཕྲིན, the honorific of ཡིག་འཕྲིན. Source: DDC Dzongkha-English Dictionary, p. 879."),
    ("སློབ་དཔོན་གྱི་ ______ ཚེས་ ༡༠ ལུ་ ཨིན།", "The teacher's ___ (birthday) is on the 10th.", ["འཁྲུངས་ཚེས", "སྐྱེས་ཚེས", "སྐྱེས་ལོ", "ཟླཝ"],
     "For a respected person, the honorific of སྐྱེས་ཚེས (birthday) is འཁྲུངས་ཚེས. Source: DDC Dzongkha-English Dictionary, p. 45."),
    ("ང་གི་ ______ ཚེས་ ༡༨ ལུ་ ཨིན།", "My ___ (birthday) is on the 18th.", ["སྐྱེས་ཚེས", "འཁྲུངས་ཚེས", "སྐྱེས་ལོ", "གཟིམ་ས"],
     "Honorific words are never used for oneself, so the plain word སྐྱེས་ཚེས is correct. Source: DDC Dzongkha-English Dictionary, p. 45."),
    ("བླམ་གྱི་ ______ བསིལ་ཡི།", "The lama shed ___ (tears).", ["སྤྱན་ཆབ", "མིག་ཆུ", "ཆུ", "ན་ཚ"],
     "For a lama, the honorific of མིག་ཆུ (tear) is སྤྱན་ཆབ; “to cry” (hon.) is སྤྱན་ཆབ་བསིལ. Source: DDC Dzongkha-English Dictionary, p. 684."),
    ("བླམ་ ______ ནང་ བཞུགས་ཡོད།", "The lama is in his ___ (bedroom).", ["གཟིམ་ས", "ཉལ་ས", "ཐབ་ཚང", "སྒོ་ར"],
     "A lama's bedroom is called གཟིམ་ས, the honorific of ཉལ་ས. Source: DDC Dzongkha-English Dictionary, p. 287."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆོས་______་དཔེ་དེབ།\n\n(Choose the correct genitive particle: “a book of the dharma (religion)”.)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “ཆོས” ends in ས, so: ཆོས་ཀྱི་དཔེ་དེབ། (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཀུན་ལེགས་______་ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Kuenleg wrote a letter.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after ད, བ and ས. “ཀུན་ལེགས” ends in ས, so: ཀུན་ལེགས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་ ཐིམ་ཕུ་ ______ ཡི་གུ་ བྲིས་དོ།\n\n(Choose the correct word: “I am writing a letter FROM Thimphu.”)",
    ["ལས", "ལུ", "གི", "དང"], 0, "“From” is shown by the ablative suffix ལས, e.g. ཕུན་ཚོགས་གླིང་ལས་ “from Phuentsholing” (The Grammar of Dzongkha, ch. 4, p. 104).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “written message” is correct?)", ["ཡིག་འཕྲིན", "ཡིག་ཕྲིན", "ཡིག་འཕྲེན", "ཡིགས་འཕྲིན"], 0,
    "Written message is spelt ཡིག་འཕྲིན. Source: DDC Dzongkha-English Dictionary, p. 879.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “crane” (the bird) is correct?)", ["བྱ་ཁྲུང་ཁྲུང", "བྱ་ཁྲུང་ཁྲུངས", "བྱ་ཁྲུན་ཁྲུང", "བྱ་ཀྲུང་ཀྲུང"], 0,
    "Crane is spelt བྱ་ཁྲུང་ཁྲུང. Source: DDC Dzongkha-English Dictionary, p. 607.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch32():
    from collections import Counter
    from fractions import Fraction as F
    m05, f05, t05, m17, f17, t17 = 65.7, 66.9, 66.3, 68.8, 71.7, 70.2  # REAL (NSB PHCB 2005, 2017)
    assert round(t17 - t05, 1) == 3.9 and round(f17 - m17, 1) == 2.9 and round(f17 - f05, 1) == 4.8 and round(m17 - m05, 1) == 3.1
    assert max([(round(f17 - f05, 1), "F"), (round(m17 - m05, 1), "M"), (round(t17 - t05, 1), "T")])[1] == "F" and round((t17 - t05) / t05 * 100) == 6
    h, p, o = 55, 187, 557  # REAL (MoH AHB 2024)
    assert h + p + o == 799 and p - h == 132 and round(o / p) == 3 and round(1660 / h) == 30
    assert round(11000 * (100 - 99.6) / 100) == 44  # REAL (MoH via UNICEF)
    v = [120, 150, 135, 180, 210, 165]; mo = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"]
    assert mo[v.index(max(v))] == "May" and 210 - 120 == 90 and sum(v) / 6 == 160 and sum(x > 150 for x in v) == 3
    falls = {(mo[i], mo[i + 1]): v[i] - v[i + 1] for i in range(5)}; assert max(falls, key=falls.get) == ("May", "Jun") and falls[("May", "Jun")] == 45
    dist = [0, 4, 8, 8, 12]; assert dist[2] == dist[3] and dist[2] / 2 == 4 and dist[4] / 4 == 3
    men, wom = [34, 18, 25, 7], [26, 14, 21, 5]; tot = [a + b for a, b in zip(men, wom)]
    assert tot == [60, 32, 46, 12] and sum(tot) == 150 and 60 / 150 * 100 == 40 and sum(men) - sum(wom) == 18 and tot.index(min(tot)) == 3 and 46 * 450 / 1000 == 20.7
    s = sorted([12, 7, 3, 9, 15, 10]); assert (s[2] + s[3]) / 2 == 9.5 and round((5 * 3.2 + 3.8) / 6, 2) == 3.3 and 2 * 3 * 4 == 24 and 1 * 5 * 6 == 30 and 3 * 3 * 5 == 45
    assert 41 - 17 + 1 == 25 and (552 - 480) / 480 * 100 == 15 and round(84 / .35) == 240 and 18 * 6.5 == 117
    assert chr(ord("P") + 6) == "V" and [ord(c) - ord(b) for b, c in zip("DGKP", "GKPV")] == [3, 4, 5, 6] and [n * n - 2 for n in range(2, 8)] == [2, 7, 14, 23, 34, 47] and 81 * 2 - 1 == 161 and [6 * 2 ** k - (2 ** k - 1) for k in range(6)] == [6, 11, 21, 41, 81, 161]
    assert [a * a + b for a, b in [(4, 3), (5, 2), (2, 7), (6, 4)]] == [19, 27, 11, 40] and sorted("NARCE") == sorted("CRANE")
    assert 7 * 6 // 2 == 21 and F(2, 5) * F(3, 4) * 200 == 60 and 4500 // 9 * 5 == 2500 and 2 ** 6 == 64 > 6 ** 2 == 36 and (5 ** 2 + 12 ** 2) ** .5 == 13
    assert (9 * 60 + 45 + 3 * 60 + 40) == 13 * 60 + 25 and [k * (k + 1) // 2 for k in range(1, 6)] == [1, 3, 6, 10, 15]
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figure" in x["stem"] for x in Q) == 9


check_batch32()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

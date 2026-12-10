# PE batch 33 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a PUBLIC NOTICE
# (གསལ་བསྒྲགས), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: three EDUCATION data sets use REAL published figures (founder rule 30 Nov 2026), each with its source named:
#   - government schools by level 2024 (NSB Socio-Economic Indicators Q4 2024, from Annual Education Statistics 2024)
#     https://nsb.gov.bt/wp-content/uploads/2026/08/4th-Qtr-SEI-Report-2024-Print.pdf
#   - students in schools and institutes 2022/2023 (MoESD Annual Education Statistics 2023, reported by Business Bhutan)
#     https://businessbhutan.bt/student-enrollment-in-schools-and-institutions-slump
#   - teachers 2023/2024 and school enrolment 2023 (NSB Socio-Economic Indicators Q2 and Q4 2024)
#     https://nsb.gov.bt/wp-content/uploads/dlm_uploads/2024/08/2nd-QTR-Report.pdf
#   - government schools 500 in 2022 -> 491 in 2024 (NSB, same SEI series)
#   all other charts are illustrative.
# English passage facts (own words): herders live at about 2,500-6,000 m and move up in summer, down in winter
#   (Bhutan Journal of Animal Science, ojs.moal.gov.bt/index.php/bjas/article/download/278/169/756); Brokpa herders of Merak
#   and Sakteng (ojs.moal.gov.bt/index.php/bjas/article/download/342/202/935); timing of moves shifting with warmer weather
#   (dawn.com/news/2049546, asianews.network/?p=246751); yak herding declining (bhutanstudies.org.bt Yak-Herding.pdf).
# Dzongkha items: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019), pages cited in explanations.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-33"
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
           "In the far north of Bhutan, from Laya in the west to Merak and Sakteng in the east, many families still earn "
           "their living by herding yaks. They live at heights of roughly 2,500 to 6,000 metres, where very few crops can grow.\n\n"
           "The herders’ year is shaped by the seasons. In summer they drive their animals up to high alpine meadows, where fresh "
           "grass is plentiful; as winter approaches, they bring the herds down to lower, more sheltered valleys. The Brokpa "
           "herders of Merak and Sakteng have followed such routes for generations.\n\n"
           "Hardly anything from a yak goes to waste. Its milk is made into butter and hard cheese, its long hair is woven into "
           "ropes and tents, and its dried dung is burnt as fuel. In recent years, however, warmer weather and uncertain snowfall "
           "have started to change the timing of the herders’ journeys, and fewer young people now choose this demanding life.\n\n")
PQ = [
    ("At about what heights do the yak herders live, according to the passage?", ["About 2,500 to 6,000 metres", "About 500 to 1,500 metres", "Above 8,000 metres", "Only at sea level"], 0,
     "“They live at heights of roughly 2,500 to 6,000 metres.”"),
    ("Where do the herders take their yaks in summer?", ["Up to high alpine meadows", "Down to sheltered valleys", "To towns to be sold", "Into barns for the season"], 0,
     "“In summer they drive their animals up to high alpine meadows.” They come down to the valleys in winter."),
    ("Who are the Brokpa, according to the passage?", ["The herders of Merak and Sakteng", "The herders of Laya", "Traders from the south", "A kind of yak"], 0,
     "“The Brokpa herders of Merak and Sakteng have followed such routes for generations.”"),
    ("The word “demanding” in the last paragraph most nearly means", ["needing much effort", "asking politely", "well paid", "very easy"], 0,
     "A demanding life is hard and needs a great deal of effort."),
    ("What has begun to change the timing of the herders’ journeys?", ["Warmer weather and uncertain snowfall", "New roads and markets", "A shortage of butter", "Fewer yaks being born"], 0,
     "“Warmer weather and uncertain snowfall have started to change the timing of the herders’ journeys.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b33-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "If the snow ______ early this year, the herders will move down sooner.", ["falls", "will fall", "fell", "falling"], 0,
    "In a first conditional, the “if” clause takes the present simple (falls) and the main clause takes “will”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "By the time we reached the pasture, the yaks ______ to the next valley.", ["had already moved", "have already moved", "already move", "will already move"], 0,
    "An action finished before another past action takes the past perfect: “had already moved”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The meeting was put ______ until next week because of the snow.", ["off", "out", "up", "on"], 0,
    "To put off means to delay or postpone.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The soup was so hot that I ______ drink it at once.", ["could not", "cannot to", "must not to", "was not able"], 0,
    "“So … that” is followed by a full clause; “could not drink” is the correct past form.")
add(ENG, "Grammar", "foundation", FILL + "My uncle has been teaching in Gasa ______ 2017.", ["since", "for", "from", "during"], 0,
    "“Since” is used with a starting point in time (2019); “for” is used with a length of time.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “wander” and “wonder”?",
    ["To wander is to walk about with no fixed aim; to wonder is to feel curious or amazed.", "To wonder is to walk about; to wander is to feel curious.", "Both mean to walk slowly.", "Both mean to be surprised."], 0,
    "The yaks wandered over the hill, and the children wondered where they had gone.",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “detrimental” is correct?",
    ["Too much screen time can be detrimental to children’s sleep.", "She detrimental the book on the shelf.", "The detrimental cake was sweet and fresh.", "He walked detrimental to the shop."], 0,
    "Detrimental is an adjective meaning harmful.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “pastoral” mean?", ["Relating to herding animals on grassland and to country life", "Relating to the sea and ships", "Relating to cities and factories", "Relating to the past only"], 0,
    "Pastoral describes the life of herders and their grazing animals.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The herders built a stone ______ to keep the calves safe at night.", ["enclosure", "enclave", "endorsement", "encounter"], 0,
    "An enclosure is an area surrounded by a wall or fence.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a word or number that reads the same backwards as forwards”.", ["Palindrome", "Pseudonym", "Paradox", "Synonym"], 0,
    "Words such as “level” and “madam” are palindromes.")

for sent, right, wrong, exp in [
    ("The path to the summer pasture is RUGGED.", "rough and uneven", ["smooth", "short", "busy"], "Rugged ground is rough, rocky and uneven."),
    ("A SOLITARY hut stood on the hillside.", "single and alone", ["crowded", "brightly painted", "ruined"], "Solitary means alone, with no others nearby."),
    ("The old herder is still VIGOROUS at seventy.", "strong and energetic", ["tired", "forgetful", "unkind"], "Vigorous means full of strength and energy."),
    ("She is a FERVENT supporter of the school football team.", "passionate", ["lazy", "former", "silent"], "Fervent means having or showing very strong feeling."),
    ("As a NOVICE, he made many mistakes.", "beginner", ["expert", "leader", "judge"], "A novice is a person new to an activity."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("opaque", "transparent", ["dark", "solid", "cloudy"], "Opaque means light cannot pass through; transparent means it can."),
    ("barren", "fertile", ["empty", "dry", "bare"], "Barren land produces nothing; fertile land produces plenty."),
    ("adjacent", "distant", ["nearby", "next", "beside"], "Adjacent means next to; distant means far away."),
    ("transient", "permanent", ["brief", "passing", "short-lived"], "Transient means lasting only a short time; permanent means lasting for ever."),
    ("thrive", "wither", ["flourish", "prosper", "grow"], "To thrive is to grow well; to wither is to dry up and die."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("barren",) else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a class of 41 students, Lhendup is 17th from the top. What is his rank from the bottom?", ["25th", "24th", "26th", "23rd"], 0,
    "41 − 17 + 1 = 25th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Yak A is older than yak B. Yak C is older than A. Yak D is younger than B. Yak E is older than C. Which yak is the youngest?", ["D", "B", "A", "E"], 0,
    "E > C > A > B > D, so D is the youngest.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A herder had 80 yaks and sold 15% of them. How many yaks did he keep?", ["68", "12", "65", "72"], 0,
    "15% of 80 = 12 sold; 80 − 12 = 68 kept.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "The price of a bag rises from Nu. 400 to Nu. 460. What is the percentage increase?", ["15%", "60%", "13%", "6%"], 0,
    "Increase = 60; 60 ÷ 400 × 100 = 15%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "A herder sells 6 kg of butter at Nu. 550 a kilogram. How much does he receive?", ["Nu. 3,300", "Nu. 3,000", "Nu. 3,550", "Nu. 2,750"], 0,
    "6 × 550 = Nu. 3,300.")
add(A, "Work and time", "standard", "Four workers can build a fence in 6 days. Working at the same rate, how many days would three workers take?", ["8", "4.5", "7", "9"], 0,
    "Total work = 4 × 6 = 24 worker-days; 24 ÷ 3 = 8 days.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nB  D  G  K  ?", ["P", "O", "Q", "N"], 0,
    "The gaps grow by one: +2, +3, +4, +5. K (11) + 5 = P (16).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 7, 12, 19, 28, ?", ["39", "37", "38", "41"], 0,
    "The differences are 3, 5, 7, 9, so the next is 11: 28 + 11 = 39.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n3, 12, 48, 192, ?", ["768", "384", "576", "960"], 0,
    "Each term is multiplied by 4: 192 × 4 = 768.", parent=(2010, "Which number comes next in the series?"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nButter is to churn as flour is to:", ["Mill", "Bread", "Wheat", "Oven"], 0,
    "Butter is made in a churn; flour is made in a mill.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nNeedle is to sew as axe is to:", ["Chop", "Wood", "Sharp", "Handle"], 0,
    "A needle is used to sew; an axe is used to chop.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "standard", "If you unscramble the letters TAPELAU, you get the name of a:", ["Landform", "Fruit", "Bird", "Musical instrument"], 0,
    "TAPELAU unscrambles to PLATEAU, a high, flat area of land.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which number is the odd one out: 16, 36, 49, 72?", ["72", "16", "36", "49"], 0,
    "16, 36 and 49 are square numbers (4², 6², 7²); 72 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: No yak is a goat. All goats are animals.\n\nConclusions:\nI. No yak is an animal.\nII. Some animals are goats.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "All goats are animals, so some animals are goats (II). Yaks not being goats tells us nothing against yaks being animals, so I does not follow.")
add(A, "Logical puzzles", "standard", "If the day before yesterday was a Friday, what day will the day after tomorrow be?", ["Tuesday", "Monday", "Wednesday", "Sunday"], 0,
    "The day before yesterday was Friday, so today is Sunday; the day after tomorrow is Tuesday.",
    parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many two-digit numbers have digits that add up to 7?", ["7", "6", "8", "5"], 0,
    "16, 25, 34, 43, 52, 61 and 70: seven numbers.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 2/3 of 3/4 of 96?", ["48", "72", "64", "36"], 0,
    "3/4 of 96 = 72; 2/3 of 72 = 48.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Butter and cheese from a farm are in the ratio 2 : 7 by weight. Together they weigh 72 kg. How much cheese is there?", ["56 kg", "16 kg", "49 kg", "63 kg"], 0,
    "72 ÷ 9 = 8 kg per part; cheese = 7 × 8 = 56 kg.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 3/5 of 40\nColumn B: 40% of 60", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "3/5 of 40 = 24 and 40% of 60 = 24.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Ugyen walks 5 km north and then 12 km east. How far is he from his starting point in a straight line?", ["13 km", "17 km", "7 km", "12 km"], 0,
    "√(5² + 12²) = √169 = 13 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A bus leaves at 9:35 a.m. and the trip takes 4 hours 40 minutes. When does it arrive?", ["2:15 p.m.", "1:15 p.m.", "2:05 p.m.", "1:55 p.m."], 0,
    "9:35 + 4 h = 1:35 p.m.; + 40 min = 2:15 p.m.", parent=(2010, "I am a time of the day"))
add(A, "Time and calendars", "standard", "In a year that is not a leap year, 1 March is a Monday. What day is 1 April?", ["Thursday", "Wednesday", "Friday", "Monday"], 0,
    "March has 31 days = 4 weeks + 3 days, so 1 April is 3 days after Monday: Thursday.")
add(A, "General awareness", "foundation", "On which date is Bhutan’s National Day celebrated?", ["17 December", "21 February", "2 June", "11 November"], 0,
    "National Day (17 December) marks the crowning of the first King, Gongsar Ugyen Wangchuck, in 1907.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "standard", "Gangkhar Puensum is Bhutan’s highest mountain. About how high is it?", ["7,570 m", "8,848 m", "6,190 m", "5,050 m"], 0,
    "Gangkhar Puensum is about 7,570 m high and has never been climbed; 8,848 m is Mount Everest.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a square floor of small tiles. How many tiles will Figure 5 have?",
    ["25", "20", "16", "24"], 0,
    "1, 4, 9, 16 are the square numbers 1², 2², 3², 4², so Figure 5 has 5² = 25 tiles.", image="/papers/soma/b33-tiles.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Statistics Bureau, Socio-Economic Indicators 2024) and answer the question.\n\n"
IMG = "/papers/soma/b33-schools.png"
SRC = " Source: National Statistics Bureau, Socio-Economic Indicators, 4th quarter 2024 (from the Annual Education Statistics 2024)."
add(DI, "Bar charts", "foundation", G + "How many government schools were there altogether in 2024?", ["491", "481", "501", "413"], 0, "78 + 63 + 32 + 318 = 491." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "How many more primary schools than higher secondary schools were there?", ["240", "255", "286", "230"], 0, "318 − 78 = 240." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About what percentage of the government schools were primary schools?", ["About 65%", "About 50%", "About 75%", "About 32%"], 0, "318 ÷ 491 × 100 ≈ 64.8%, about 65%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "The NSB reports that there were 500 government schools in 2022. By about what percentage had the number fallen by 2024?", ["About 1.8%", "About 9%", "About 0.9%", "About 18%"], 0, "500 − 491 = 9; 9 ÷ 500 × 100 = 1.8%." + SRC, image=IMG)
E = "Study the bar chart (real figures; source: Annual Education Statistics 2023) and answer the question.\n\n"
IMG = "/papers/soma/b33-enrol.png"
SRC = " Source: Ministry of Education and Skills Development, Annual Education Statistics 2023 (reported by Business Bhutan)."
add(DI, "Bar charts", "foundation", E + "By how many students did the number fall from 2022 to 2023?", ["8,484", "8,584", "9,484", "7,484"], 0, "190,621 − 182,137 = 8,484." + SRC, image=IMG)
add(DI, "Bar charts", "standard", E + "By about what percentage did the number of students fall from 2022 to 2023?", ["About 4.5%", "About 8.5%", "About 2.5%", "About 45%"], 0, "8,484 ÷ 190,621 × 100 ≈ 4.45%, about 4.5%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", E + "If the number had fallen by the same amount again the next year, how many students would there have been?", ["173,653", "174,653", "182,137", "172,653"], 0, "182,137 − 8,484 = 173,653." + SRC, image=IMG)
T = ("Study the table (real figures; source: National Statistics Bureau, Socio-Economic Indicators 2024) and answer the question.\n\n"
     "Schools in Bhutan\n\n| Year | School students | Teachers |\n|---|---|---|\n| 2023 | 155,159 | 10,158 |\n| 2024 | – | 10,096 |\n\n")
SRC = " Source: National Statistics Bureau, Socio-Economic Indicators, 2nd quarter 2024 (from the Annual Education Statistics 2023) and 4th quarter 2024."
add(DI, "Tables", "foundation", T + "By how many did the number of teachers change from 2023 to 2024?", ["It fell by 62", "It rose by 62", "It fell by 162", "It fell by 58"], 0, "10,158 − 10,096 = 62 fewer teachers." + SRC)
add(DI, "Tables", "standard", T + "In 2023, about how many school students were there for each teacher?", ["About 15", "About 10", "About 20", "About 1.5"], 0, "155,159 ÷ 10,158 ≈ 15.3, about 15 students per teacher." + SRC)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Class results at a school\n\n| Class | Students | Passed |\n|---|---|---|\n| IX | 120 | 108 |\n| X | 110 | 88 |\n| XI | 90 | 84 |\n\n")
add(DI, "Tables", "foundation", T + "What percentage of Class X students passed?", ["80%", "88%", "90%", "22%"], 0, "88 ÷ 110 × 100 = 80%.")
add(DI, "Tables", "standard", T + "Which class had the highest pass rate?", ["XI", "IX", "X", "IX and XI equally"], 0, "IX 108/120 = 90%; X 88/110 = 80%; XI 84/90 ≈ 93.3%.")
add(DI, "Tables", "standard", T + "What was the pass rate for the three classes together?", ["87.5%", "85%", "90%", "88.3%"], 0, "Passed 108 + 88 + 84 = 280 of 320 students; 280 ÷ 320 = 87.5%.")
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b33-herd.png"
add(DI, "Line charts", "foundation", L + "In which year did the family own the most yaks?", ["2022", "2020", "2024", "2019"], 0, "52 yaks in 2022.", image=IMG)
add(DI, "Line charts", "foundation", L + "Between which two years did the number of yaks fall the most?", ["2022 and 2023", "2020 and 2021", "2023 and 2024", "2019 and 2020"], 0, "52 − 38 = 14, the largest fall (2020–21 fell by only 3).", image=IMG)
add(DI, "Line charts", "standard", L + "What was the mean number of yaks over the six years?", ["44", "45", "43", "46"], 0, "(40 + 46 + 43 + 52 + 38 + 45) ÷ 6 = 264 ÷ 6 = 44.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did the herd grow from 2019 to 2022?", ["30%", "12%", "23%", "25%"], 0, "52 − 40 = 12; 12 ÷ 40 × 100 = 30%.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many of the six years did the family own more than 44 yaks?", ["3", "2", "4", "1"], 0, "2020 (46), 2022 (52) and 2024 (45).", image=IMG)
D = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b33-trek.png"
add(DI, "Distance–time graphs", "foundation", D + "For how long did the herder stop to rest?", ["1 hour", "2 hours", "3 hours", "30 minutes"], 0, "The line is flat from 2 h to 3 h: 1 hour.", image=IMG)
add(DI, "Distance–time graphs", "foundation", D + "What was the herder’s speed during the first 2 hours?", ["4 km/h", "8 km/h", "2 km/h", "3 km/h"], 0, "8 km ÷ 2 h = 4 km/h.", image=IMG)
add(DI, "Distance–time graphs", "standard", D + "What was the herder’s speed after the rest?", ["3 km/h", "4 km/h", "9 km/h", "2.8 km/h"], 0, "(17 − 8) km ÷ (6 − 3) h = 9 ÷ 3 = 3 km/h.", image=IMG)
add(DI, "Distance–time graphs", "advanced", D + "What was the average speed for the whole journey, including the rest?", ["About 2.8 km/h", "3.5 km/h", "4 km/h", "About 3.4 km/h"], 0, "17 km ÷ 6 h ≈ 2.83 km/h.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 12, 7, 3, 14, 9 and 10?", ["9.5", "9", "10", "9.2"], 0,
    "In order: 3, 7, 9, 10, 12, 14. The median is the mean of the two middle values: (9 + 10) ÷ 2 = 9.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of five numbers is 18. When one number is removed, the average of the other four is 16. Which number was removed?", ["26", "18", "2", "34"], 0,
    "5 × 18 = 90; 4 × 16 = 64; 90 − 64 = 26.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a student’s weekly study time goes to each subject?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nEvery row follows the same rule to make its third number. Which number replaces the question mark?", ["28", "18", "15", "34"], 0,
    "Square the first number and add the second: 1² + 4 = 5, 3² + 2 = 11, so 5² + 3 = 28.", image="/papers/soma/b33-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a PUBLIC NOTICE, གསལ་བསྒྲགས), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
# Words of the notice checked in the DDC dictionary: གསལ་བསྒྲགས p.1045, གཡུས་ཚན p.896, ཕྱི་རུ p.578, ཆུ་ཚོད p.253, ལྷ་ཁང p.1073,
# ཁྱམས་ར p.78, ཚོགས་འདུ p.768, ཆུ་ལམ p.254, གསར་བཟོ p.1044, ཕྱགས་སྙིགས་བཀོ་ས p.574, གྲོས་བསྡུར p.127, གུང (household) p.108,
# ངེས་པར་དུ p.206, ཉེས་ཆད p.297, དངུལ་ཀྲམ p.212, ཚོགས་ཆུང p.768.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "གསལ་བསྒྲགས།\n"
       "གཡུས་ཚན་གྱི་ མི་ཚུ་ག་ར་ལུ་ གསལ་བསྒྲགས་ཞུ་མི་ནི། ཟླ་ ༣ པའི་ ཚེས་ ༡༥ ལུ་ ཕྱི་རུ་ ཆུ་ཚོད་ ༦ ལུ་ ལྷ་ཁང་གི་ ཁྱམས་ར་ནང་ "
       "ཚོགས་འདུ་ཅིག་ ཡོདཔ་ཨིན། ཚོགས་འདུ་ནང་ ཆུ་ལམ་ གསར་བཟོ་དང་ ཕྱགས་སྙིགས་བཀོ་སའི་ སྐོར་ལས་ གྲོས་བསྡུར་ འབད་ནི་ཨིན། "
       "གུང་རེ་ལས་ མི་ གཅིག་ ངེས་པར་དུ་ འོང་དགོ། མ་འོང་མི་ལུ་ ཉེས་ཆད་ དངུལ་ཀྲམ་ ༢༠༠ བཀལ་ནི་ཨིན།\n"
       "གཡུས་ཚན་ཚོགས་ཆུང་།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཚོགས་འདུ་ ག་ཏེ་ ཡོདཔ་སྨོ?", "Where is the meeting?", ["ལྷ་ཁང་གི་ ཁྱམས་ར་ནང", "སློབ་གྲྭའི་ ནང", "རྫོང་ཁག་ ཡིག་ཚང་ནང", "ཞིང་ཁ་ནང"], 0, "In the temple courtyard (ལྷ་ཁང་གི་ ཁྱམས་ར).", "foundation"),
    ("ཚོགས་འདུ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ལུ་ ཡོདཔ་སྨོ?", "At what time is the meeting?", ["ཕྱི་རུ་ ཆུ་ཚོད་ ༦", "དྲོ་པ་ ཆུ་ཚོད་ ༦", "ཉིན་ཕྱེད་ ཆུ་ཚོད་ ༡༢", "ཕྱི་རུ་ ཆུ་ཚོད་ ༣"], 0, "At 6 in the evening (ཕྱི་རུ་ ཆུ་ཚོད་ ༦).", "foundation"),
    ("ཚོགས་འདུ་ནང་ ག་ཅི་གི་ སྐོར་ལས་ གྲོས་བསྡུར་ འབད་ནི་སྨོ?", "What will the meeting discuss?", ["ཆུ་ལམ་ གསར་བཟོ་དང་ ཕྱགས་སྙིགས་བཀོ་ས", "ལམ་ གསར་བཟོ་དང་ སློབ་གྲྭ", "ལྷ་ཁང་ གསར་བཟོ", "ཚོང་ཁང་ གསར་བཟོ"], 0, "A new drain and the rubbish dump.", "standard"),
    ("གུང་རེ་ལས་ མི་ ག་དེམ་ཅིག་ འོང་དགོཔ་སྨོ?", "How many people must come from each household?", ["གཅིག", "གཉིས", "གསུམ", "ག་ར"], 0, "One person from each household (གུང་རེ་ལས་ མི་ གཅིག).", "standard"),
    ("ཚོགས་འདུ་ལུ་ མ་འོང་མི་ལུ་ ག་ཅི་ འབྱུངམ་ཨིན་ན?", "What happens to someone who does not come?", ["ཉེས་ཆད་ དངུལ་ཀྲམ་ ༢༠༠ བཀལ་འོང", "ཉེས་ཆད་ དངུལ་ཀྲམ་ ༢༠ བཀལ་འོང", "ལེགས་སྐྱེས་ དངུལ་ཀྲམ་ ༢༠༠ ཐོབ་འོང", "ཉེས་ཆད་ ག་ནི་ཡང་ མེད"], 0, "A fine of Nu. 200 (ཉེས་ཆད་ དངུལ་ཀྲམ་ ༢༠༠).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b33-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("བཀག་ཆ", "བཀག་དམ", ["རོགས་རམ", "ཞུ་ཡིག", "ལེགས་སྐྱེས"], "prohibition, restriction", "p. 12"),
    ("དྲན་གསོ", "དྲན་སྐུལ", ["ཉེས་ཆད", "ལེགས་བཤད", "དྲི་བ"], "reminder", "p. 418"),
    ("མི་འབོར", "མི་རློབས", ["སེམས་ཕམ", "ཁོང་ཁྲོ", "ངལ་བ"], "population", "p. 678"),
    ("ཟས་སྟོན", "ལྟོ་ཁ", ["ཚོང་པ", "ཞིང་པ", "རྫོང་བདག"], "feast, party", "p. 837"),
    ("འོས་འཚམས", "འོས་འབབ", ["ཉེས་ཆད", "ཞན་པ", "སེམས་ཕམ"], "suitable, appropriate", "p. 867"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning (DDC Dzongkha-English Dictionary, {pg}).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nང་ ན་ཧིང་ བུམ་ཐང་ལུ་ སོང་ཡི། ______ ལྷུན་རྩེ་ལུ་ འགྱོ་འོང་།\n\n(Fill the blank with the opposite: “LAST YEAR I went to Bumthang. ___ I will go to Lhuentse.”)",
    ["སང་ཕོད", "ན་ཧིང", "ད་རིས", "ཁ་ཙ"], 0, "The opposite of ན་ཧིང (last year) is སང་ཕོད (next year) (DDC Dzongkha-English Dictionary, p. 478).")
add(DZ, "Antonyms", "standard", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nགཡག་ཚུ་ ཁ་ཡར་ འགྱོ་ཡི། ཁྱི་ ______ འགྱོ་ཡི།\n\n(Fill the blank with the opposite: “The yaks went UPWARD. The dog went ___.”)",
    ["ཁ་མར", "ཁ་ཡར", "ཁ་ཙ", "ད་རིས"], 0, "The opposite of ཁ་ཡར (upward) is ཁ་མར (downward) (DDC Dzongkha-English Dictionary, pp. 63 and 61).")
for w, o, wrong, en, pg in [
    ("ཚེ་སྔ་མ", "ཚེ་ཕྱི་མ", ["ཚེ་རིངམོ", "ལོ་རྒྱུས", "དུས་ཚོད"], "past life / next life", "p. 765"),
    ("ཡ་མཆུ", "མ་མཆུ", ["ཡ་སོ", "ཁ", "ལྕེ་ཤ"], "upper lip / lower lip", "pp. 869 and 661"),
    ("གཉིད་ཚོར་བ", "གཉིད་ལོག་པ", ["མནལ་ཚོར", "ངལ་གསོ", "ལྟོ་ཟ"], "to wake up / to fall asleep", "p. 302"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}) (DDC Dzongkha-English Dictionary, {pg}).")
for s, en, o, exp in [
    ("བླམ་གྱིས་ དཔེ་དེབ་ལུ་ ______ བཀོད་གནང་ཡི།", "The lama put his ___ (signature, hand print) on the book.", ["ཕྱག་རྗེས", "ལག་རྗེས", "ཕྱག་གདུབ", "བཞེས་ཕོར"],
     "For a lama the honorific of ལག་རྗེས (signature, hand print) is ཕྱག་རྗེས (DDC Dzongkha-English Dictionary, p. 943)."),
    ("ང་གི་ ______ ཀྲོང་གསར་ ཨིན།", "My ___ (birthplace) is Trongsa.", ["སྐྱེ་ཡུལ", "འཁྲུངས་ཡུལ", "ཞབས་སྐོར", "ལྟ་བཤལ"],
     "Honorific words are never used for oneself, so the plain word སྐྱེ་ཡུལ is correct (DDC Dzongkha-English Dictionary, p. 43)."),
    ("ཨ་ཞེ་གི་ ______ གསེར་གྱི་ ཨིན།", "The royal lady's (Ashi's) ___ (bracelet) is made of gold.", ["ཕྱག་གདུབ", "ལག་གདུབ", "བཞེས་ཕོར", "ཞིབ་ལྟ"],
     "For a royal lady (ཨ་ཞེ, p. 1083) the honorific of ལག་གདུབ (bangle, bracelet) is ཕྱག་གདུབ (DDC Dzongkha-English Dictionary, p. 943)."),
    ("ང་གིས་ བླམ་གྱི་ ______ ནང་ ཇ་ བླུགས་ཡི།", "I poured tea into the lama's ___ (cup).", ["བཞེས་ཕོར", "ཕོརཔ", "ཕྱག་གདུབ", "སྐྱེ་ཡུལ"],
     "For a lama the honorific of ཕོརཔ (cup, bowl) is བཞེས་ཕོར (DDC Dzongkha-English Dictionary, p. 572)."),
    ("རྫོང་བདག་གིས་ སློབ་གྲྭ་ ______ གནང་ཡི།", "The Dzongdag ___ (inspected) the school.", ["ཞིབ་གཟིགས", "ཞིབ་ལྟ", "ལྟ་བཤལ", "ཡིག་འཕྲིན"],
     "For a senior official the honorific of ཞིབ་ལྟ (inspection, looking over) is ཞིབ་གཟིགས (DDC Dzongkha-English Dictionary, p. 812)."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁྲིམས་______་ལམ་ལུགས།\n\n(Choose the correct genitive particle: “the legal system”, literally “the system of law”.)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after བ, ད and ས. “ཁྲིམས” ends in ས, so: ཁྲིམས་ཀྱི་ (The Grammar of Dzongkha, p. 103; the DDC dictionary, p. 85, lists ཁྲིམས་ཀྱི་ལམ་ལུགས).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསངས་རྒྱས་______་ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Sangay wrote a letter.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the same rule as the genitive: ཀྱིས after བ, ད and ས. “སངས་རྒྱས” ends in ས, so: སངས་རྒྱས་ཀྱིས་ (The Grammar of Dzongkha, pp. 103 and 169).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nགཡུས་ཚན་______་ཚོགས་འདུ།\n\n(Choose the correct genitive particle: “the village meeting”.)",
    ["གྱི", "ཀྱི", "གི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “གཡུས་ཚན” ends in ན, so: གཡུས་ཚན་གྱི་ (The Grammar of Dzongkha, p. 103).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “notice, announcement” is correct?)", ["གསལ་བསྒྲགས", "གསལ་སྒྲགས", "སལ་བསྒྲགས", "གསལ་བསྒྲག"], 0,
    "Notice is spelt གསལ་བསྒྲགས (DDC Dzongkha-English Dictionary, p. 1045).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “yak” is correct?)", ["གཡག", "ཡག", "གཡགས", "གྱག"], 0,
    "Yak is spelt གཡག (DDC Dzongkha-English Dictionary, p. 892).")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch33():
    from collections import Counter
    from fractions import Fraction as F
    import math
    # REAL: government schools by level 2024 (NSB SEI Q4 2024)
    hss, mss, lss, ps = 78, 63, 32, 318
    assert hss + mss + lss + ps == 491 and ps - hss == 240 and round(ps / 491 * 100) == 65 and round((500 - 491) / 500 * 100, 1) == 1.8
    # REAL: students in schools and institutes (AES 2023)
    e22, e23 = 190621, 182137
    assert e22 - e23 == 8484 and round((e22 - e23) / e22 * 100, 1) == 4.5 and e23 - 8484 == 173653
    # REAL: teachers and school students (NSB SEI Q2 and Q4 2024)
    assert 10158 - 10096 == 62 and round(155159 / 10158) == 15
    # illustrative
    assert round(88 / 110 * 100, 6) == 80 and max([("IX", F(108, 120)), ("X", F(88, 110)), ("XI", F(84, 90))], key=lambda t: t[1])[0] == "XI"
    assert F(108 + 88 + 84, 120 + 110 + 90) == F(7, 8)
    h = [40, 46, 43, 52, 38, 45]
    assert h.index(max(h)) == 3 and max(range(5), key=lambda i: h[i] - h[i + 1]) == 3 and h[3] - h[4] == 14
    assert sum(h) / 6 == 44 and round((h[3] - h[0]) / h[0] * 100) == 30 and sum(v > 44 for v in h) == 3
    assert 8 / 2 == 4 and (17 - 8) / (6 - 3) == 3 and round(17 / 6, 1) == 2.8
    s = sorted([12, 7, 3, 14, 9, 10]); assert (s[2] + s[3]) / 2 == 9.5 and 5 * 18 - 4 * 16 == 26
    assert [a * a + b for a, b in [(1, 4), (3, 2), (5, 3)]] == [5, 11, 28] and [k * k for k in range(1, 6)] == [1, 4, 9, 16, 25]
    # aptitude
    assert 41 - 17 + 1 == 25 and 80 - 80 * 15 // 100 == 68 and (460 - 400) / 400 * 100 == 15 and 6 * 550 == 3300 and 4 * 6 / 3 == 8
    assert [ord(c) - 64 for c in "BDGKP"] == [2, 4, 7, 11, 16] and 28 + 11 == 39 and [3 * 4 ** k for k in range(5)] == [3, 12, 48, 192, 768]
    assert sorted("TAPELAU") == sorted("PLATEAU") and all(math.isqrt(n) ** 2 == n for n in (16, 36, 49)) and math.isqrt(72) ** 2 != 72
    assert ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"][(2 + 4) % 7] == "Sunday"  # today Wed (index 2)
    assert [n for n in range(10, 100) if n // 10 + n % 10 == 7] == [16, 25, 34, 43, 52, 61, 70]
    assert F(2, 3) * F(3, 4) * 96 == 48 and 72 // 9 * 7 == 56 and F(3, 5) * 40 == F(40, 100) * 60 == 24 and math.hypot(5, 12) == 13
    assert (9 * 60 + 35 + 4 * 60 + 40) == 14 * 60 + 15 and 31 % 7 == 3
    # layout
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 9
    assert all(x["diff"] in ("foundation", "standard", "advanced") and x["exp"] and x["topic"] for x in Q)


check_batch33()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

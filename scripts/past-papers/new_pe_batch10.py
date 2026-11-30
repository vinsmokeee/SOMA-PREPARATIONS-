# PE batch 10 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a SPEECH,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the tourism bar chart, the 2024 market pie chart and their questions use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-10"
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
           "Most people credit Johannes Gutenberg with inventing printing, but the story is older and wider. In China, around "
           "1040, a craftsman named Bi Sheng made movable characters from baked clay, each of which could be set in a frame, "
           "inked and used again. In Korea, the Buddhist text known as the Jikji was printed with movable metal type in 1377, "
           "some seventy years before Gutenberg’s work.\n\n"
           "What, then, made Gutenberg’s press, built in Mainz around 1440, so important? Part of the answer lies in the "
           "alphabet. Chinese writing uses thousands of characters, so a printer needed an enormous store of type, while a "
           "European printer could set any text with a few dozen letters. Gutenberg also combined several inventions: a hand "
           "mould for casting letters quickly, an oil-based ink that clung to metal, and a screw press adapted from those used "
           "to make wine.\n\n"
           "Within fifty years, presses were working in more than two hundred European towns, and books that once took months "
           "to copy by hand could be produced in days.\n\n")
PQ = [
    ("According to the passage, where was a book printed with movable metal type in 1377?", ["Korea", "China", "Mainz", "Japan"], 0,
     "“In Korea, the Buddhist text known as the Jikji was printed with movable metal type in 1377.”"),
    ("Why was movable type easier to use in Europe than in China?", ["European writing needs only a few dozen letters", "European printers had more money", "Clay was not available in China", "Chinese printers did not use ink"], 0,
     "Chinese writing uses thousands of characters; a European printer could set any text with a few dozen letters."),
    ("Which of the following was NOT one of the inventions Gutenberg combined?", ["Movable characters made of baked clay", "A hand mould for casting letters", "An oil-based ink", "A screw press"], 0,
     "Baked clay characters were Bi Sheng’s invention in China; the other three are named as Gutenberg’s."),
    ("The word “clung” in the second paragraph most nearly means", ["stuck firmly", "dried quickly", "washed off", "spread thinly"], 0,
     "Ink that clung to metal stuck to it firmly."),
    ("Which statement best gives the main idea of the passage?", ["Printing began in Asia, but Gutenberg’s combination of inventions made it spread quickly in Europe", "Gutenberg invented printing without any help", "Chinese printing was better than European printing", "Books were cheaper before printing"], 0,
     "The passage shows earlier printing in China and Korea, then explains why Gutenberg’s press made printing spread fast."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b10-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Either the manager or his assistants ______ to sign the form.", ["have", "has", "is", "was"], 0,
    "With “either … or”, the verb agrees with the nearer subject, “his assistants” (plural).", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "She speaks English as ______ as her teacher.", ["fluently", "fluent", "more fluently", "most fluently"], 0,
    "“Speaks” needs an adverb, and “as … as” takes the plain form: as fluently as.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "I wish I ______ more time to finish the paper.", ["had", "have", "will have", "am having"], 0,
    "A wish about the present uses the past form: “I wish I had…”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "He was so tired that he could hardly keep his eyes ______.", ["open", "opened", "opening", "to open"], 0,
    "“Keep + object + adjective”: keep his eyes open.")
add(ENG, "Grammar", "standard", "Which of these sentences is in the passive voice?", ["The dzong was built in the seventeenth century.", "The workers built the dzong long ago.", "The dzong stands on a hill.", "Many people visit the dzong every year."], 0,
    "In the passive the subject receives the action: “was built”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “economic” and “economical”?",
    ["“Economic” relates to the economy; “economical” means careful with money or resources.", "“Economical” relates to the economy; “economic” means careful with money.", "Both mean careful with money.", "Both relate only to farming."], 0,
    "Economic growth concerns the economy; an economical car uses little fuel.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “notorious” is correct?",
    ["The bend near the bridge is notorious for accidents.", "She was notorious for her kind and gentle manner.", "The notorious sunrise was beautiful.", "He notoriously the letter to the office."], 0,
    "Notorious means famous for something bad.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “herbivore” mean?", ["An animal that eats only plants", "An animal that eats only meat", "A person who grows herbs", "A plant that eats insects"], 0,
    "Herbivores, such as yaks and takins, eat plants; carnivores eat meat.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The witness gave a ______ account; every detail matched the evidence.", ["credible", "doubtful", "vague", "false"], 0,
    "Credible means believable.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “the scientific study of earthquakes”.", ["Seismology", "Geography", "Meteorology", "Astronomy"], 0,
    "Seismology studies earthquakes; meteorology studies weather.")

for sent, right, wrong, exp in [
    ("The farmers were JUBILANT after the good harvest.", "very happy", ["worried", "tired", "angry"], "Jubilant means full of joy."),
    ("The guard remained VIGILANT all night.", "watchful", ["asleep", "careless", "silent"], "Vigilant means carefully watching for danger."),
    ("The noise from the construction site was INCESSANT.", "never stopping", ["very soft", "occasional", "pleasant"], "Incessant means continuing without a pause."),
    ("The doctor gave her medicine to ALLEVIATE the pain.", "reduce", ["increase", "examine", "cause"], "To alleviate is to make pain or a problem less severe."),
    ("He made a TENTATIVE offer to buy the land.", "not yet final", ["generous", "secret", "firm"], "Tentative means not certain or fixed."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("maximum", "minimum", ["highest", "greatest", "largest"], "Maximum is the greatest amount; minimum the least."),
    ("superior", "inferior", ["better", "higher", "senior"], "Superior means higher in rank or quality."),
    ("temporary", "permanent", ["brief", "short", "passing"], "Temporary means lasting only for a time."),
    ("fertile", "barren", ["fruitful", "rich", "productive"], "Fertile land produces good crops; barren land produces none."),
    ("punctual", "late", ["prompt", "timely", "early"], "Punctual means on time."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("maximum", "temporary") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Pema is 11th from the top and 20th from the bottom of her class. How many students are in the class?", ["30", "31", "29", "32"], 0,
    "11 + 20 − 1 = 30 (Pema is counted twice).", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "A is taller than B. C is shorter than B. D is taller than A. E is shorter than C. Who is in the middle by height?", ["B", "A", "C", "D"], 0,
    "D > A > B > C > E, so B is in the middle.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "A village had 1,500 people. Its population grew by 10% in the first year and by another 10% in the second year. What is the population now?", ["1,815", "1,800", "1,650", "1,830"], 0,
    "1,500 × 1.1 = 1,650; 1,650 × 1.1 = 1,815.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "What percentage of 250 is 40?", ["16%", "25%", "40%", "6.25%"], 0,
    "40 ÷ 250 × 100 = 16%.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "In a class, 60% of the students are girls. If there are 24 boys, how many students are in the class?", ["60", "40", "64", "48"], 0,
    "Boys are 40%, so 24 ÷ 0.4 = 60 students.", parent=(2010, "In a class of 125 students"))
add(A, "Rates and cost", "standard", "A shopkeeper buys oranges at 4 for Nu. 30 and sells them at 3 for Nu. 30. What is his profit percentage?", ["33⅓%", "25%", "20%", "30%"], 0,
    "Cost per orange Nu. 7.50, selling price Nu. 10: profit 2.50 ÷ 7.50 = 33⅓%.")
add(A, "Rates and cost", "standard", "Nu. 10,000 is invested at 10% per year, compounded yearly. What is the amount after 3 years?", ["Nu. 13,310", "Nu. 13,000", "Nu. 13,100", "Nu. 12,100"], 0,
    "10,000 × 1.1³ = Nu. 13,310.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nB  D  H  N  ?", ["V", "T", "U", "W"], 0,
    "The gaps are +2, +4, +6, then +8: N (14) + 8 = V (22).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nKM  LN  MO  NP  ?", ["OQ", "OP", "PQ", "NQ"], 0,
    "Both letters move one place forward each time: NP → OQ.", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n1, 3, 7, 15, 31, ?", ["63", "62", "47", "61"], 0,
    "Each term is doubled and 1 is added: 31 × 2 + 1 = 63.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n6, 2 = 32\n5, 3 = 19\n7, 1 = 47\nthen 8, 4 = ?", ["56", "48", "60", "52"], 0,
    "Rule: square the first number and subtract twice the second. 36 − 4 = 32, 25 − 6 = 19, 49 − 2 = 47, so 64 − 8 = 56.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nPainter is to brush as writer is to:", ["Pen", "Book", "Paper", "Story"], 0,
    "A painter works with a brush; a writer works with a pen.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\n4 is to 16 as 7 is to:", ["49", "28", "14", "64"], 0,
    "16 = 4², so the answer is 7² = 49.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters NRGEE, you get the name of a:", ["Colour", "Fruit", "Country", "Animal"], 0,
    "NRGEE unscrambles to GREEN.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which is the odd one out?\n\n16, 25, 36, 48, 64", ["48", "16", "36", "64"], 0,
    "16, 25, 36 and 64 are square numbers; 48 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All birds can fly. Penguins are birds.\n\nConclusion: Penguins can fly.\n\nJudging only from the statements, which is true?",
    ["The conclusion follows from the statements", "The conclusion does not follow", "The statements contradict each other", "Nothing can be said"], 0,
    "In a logic question we accept the statements as true. If all birds can fly and penguins are birds, the conclusion follows, even though real penguins cannot fly.")
add(A, "Logical puzzles", "advanced", "It takes 5 machines 5 minutes to make 5 chairs. How long would 100 machines take to make 100 chairs?", ["5 minutes", "100 minutes", "20 minutes", "1 minute"], 0,
    "Each machine makes one chair in 5 minutes, so 100 machines make 100 chairs in 5 minutes.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "A strip is made of three squares in a row. How many rectangles (squares included) can be seen in it?", ["6", "3", "4", "5"], 0,
    "3 single squares + 2 made of two squares + 1 made of all three = 6.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 0.375 written as a fraction in its lowest terms?", ["3/8", "3/5", "37/100", "5/8"], 0,
    "0.375 = 375/1000 = 3/8.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "The angles of a triangle are in the ratio 2 : 3 : 4. What is the largest angle?", ["80°", "60°", "90°", "40°"], 0,
    "The angles add up to 180°: 180 ÷ 9 = 20 per part; the largest is 4 × 20 = 80°.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 0.5 × 0.5\nColumn B: 0.5", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "0.5 × 0.5 = 0.25, which is less than 0.5.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A clock lies flat on a table so that its minute hand points north at 3:00. In which direction does the hour hand point?", ["East", "West", "South", "North"], 0,
    "At 3:00 the minute hand points to 12 (north), so the 3 is a quarter turn clockwise: east.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "In a year that is not a leap year, how many days are there from 25 January to 5 March, counting both days?", ["40", "39", "41", "38"], 0,
    "25–31 January: 7 days; February: 28 days; 1–5 March: 5 days. 7 + 28 + 5 = 40.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following best describes the difference between a census and a sample survey?",
    ["A census counts every member of a population; a sample survey studies only a chosen part of it.", "A census studies only a part; a sample survey counts everyone.", "A census is about money; a survey is about people.", "They are the same thing."], 0,
    "A population and housing census counts everyone; a survey questions a sample and estimates for the whole.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nThe letter turns in the same way each time. How will it look in Figure 5?",
    ["Upright, exactly as in Figure 1", "Lying on its side, as in Figure 2", "Upside down, as in Figure 3", "As a mirror image of Figure 1"], 0,
    "The letter turns 90° clockwise each time; after four turns it is back to upright, as in Figure 1.", image="/papers/soma/b10-letterf.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
TR = "Study the bar chart (real figures; source: Department of Tourism) and answer the question.\n\n"
IMG = "/papers/soma/b10-tourists.png"
SRC = " Source: Department of Tourism, Tashel Melong 2025; The Bhutanese."
add(DI, "Bar charts", "foundation", TR + "How many tourists visited Bhutan in the three years altogether?", ["457,507", "354,441", "248,131", "447,507"], 0, "103,066 + 145,065 + 209,376 = 457,507." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "By about what percentage did arrivals rise from 2024 to 2025?", ["44%", "41%", "64%", "31%"], 0, "(209,376 − 145,065) ÷ 145,065 × 100 ≈ 44.3%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", TR + "How many more tourists came in 2025 than in 2023?", ["106,310", "64,311", "41,999", "112,310"], 0, "209,376 − 103,066 = 106,310." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "The target for 2024 was 150,000 arrivals. By how many did 2024 fall short of it?", ["4,935", "5,065", "46,934", "14,935"], 0, "150,000 − 145,065 = 4,935." + SRC + " (2024 target: The Bhutanese.)", image=IMG)
add(DI, "Bar charts", "foundation", TR + "Arrivals in 2025 were about how many times those in 2023?", ["About 2 times", "About 1.4 times", "About 3 times", "About 1.5 times"], 0, "209,376 ÷ 103,066 ≈ 2.03." + SRC, image=IMG)
PR = "Study the pie chart (real figures; source: Department of Tourism data) and answer the question.\n\n"
IMG = "/papers/soma/b10-markets.png"
SRC = " Source: Department of Tourism data, reported by The Bhutanese and Daily Bhutan."
add(DI, "Pie charts", "foundation", PR + "About what percentage of the 2024 tourists came from India?", ["65%", "55%", "35%", "75%"], 0, "94,280 ÷ 145,065 × 100 ≈ 65%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", PR + "How many more tourists came from India than from all other countries in 2024?", ["43,495", "50,785", "94,280", "33,495"], 0, "94,280 − 50,785 = 43,495." + SRC, image=IMG)
add(DI, "Pie charts", "standard", PR + "About what angle at the centre does the India slice make?", ["234°", "126°", "180°", "254°"], 0, "94,280 ÷ 145,065 × 360° ≈ 234°." + SRC, image=IMG)
add(DI, "Pie charts", "standard", PR + "Roughly what is the ratio of tourists from India to tourists from other countries?", ["About 2 : 1", "About 1 : 2", "About 3 : 1", "About 1 : 1"], 0, "94,280 : 50,785 ≈ 1.86 : 1, roughly 2 : 1." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b10-library.png"
add(DI, "Line charts", "foundation", L + "How many books did the girls borrow from January to June altogether?", ["340", "285", "338", "350"], 0, "52 + 48 + 52 + 58 + 60 + 70 = 340.", image=IMG)
add(DI, "Line charts", "standard", L + "In which month was the difference between girls and boys the largest?", ["March", "January", "June", "April"], 0, "Differences: 12, 3, 17, 8, 5, 10. The largest is 17 in March.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many months did the boys borrow fewer than 50 books?", ["3", "2", "4", "1"], 0, "January (40), February (45) and March (35).", image=IMG)
add(DI, "Line charts", "foundation", L + "By what percentage did the boys’ borrowing rise from January to June?", ["50%", "20%", "33%", "60%"], 0, "(60 − 40) ÷ 40 × 100 = 50%.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the boys’ average monthly borrowing?", ["47.5", "45", "50", "57"], 0, "(40 + 45 + 35 + 50 + 55 + 60) ÷ 6 = 285 ÷ 6 = 47.5.", image=IMG)
TB = ("The table shows four mobile data plans (illustrative figures).\n\n"
      "| Plan | Data | Price (Nu.) |\n|---|---|---|\n| P | 2 GB | 99 |\n| Q | 5 GB | 199 |\n| R | 12 GB | 399 |\n| S | 30 GB | 899 |\n\n")
add(DI, "Tables", "standard", TB + "Which plan gives data at the lowest price per GB?", ["S", "R", "Q", "P"], 0, "Per GB: P 49.50, Q 39.80, R 33.25, S 29.97.")
add(DI, "Tables", "foundation", TB + "How much more does Plan S cost than Plan R?", ["Nu. 500", "Nu. 400", "Nu. 300", "Nu. 18"], 0, "899 − 399 = Nu. 500.")
add(DI, "Tables", "foundation", TB + "What is the price per GB of Plan Q, to the nearest ngultrum?", ["Nu. 40", "Nu. 50", "Nu. 33", "Nu. 30"], 0, "199 ÷ 5 = 39.80 ≈ Nu. 40.")
add(DI, "Tables", "standard", TB + "If the price of Plan Q rises by 10%, what will it cost?", ["Nu. 218.90", "Nu. 209.00", "Nu. 219.90", "Nu. 199.10"], 0, "199 × 1.1 = Nu. 218.90.")
add(DI, "Tables", "foundation", TB + "A student buys Plan P and Plan R. How much data does she get in total?", ["14 GB", "12 GB", "17 GB", "10 GB"], 0, "2 GB + 12 GB = 14 GB.")
add(DI, "Statistics basics", "standard", "What is the median of 2, 9, 4, 7, 5 and 8?", ["6", "5", "7", "5.8"], 0,
    "In order: 2, 4, 5, 7, 8, 9. With six numbers, the median is the mean of the middle two: (5 + 7) ÷ 2 = 6.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "foundation", "The mean of three numbers is 20. Two of them are 15 and 25. What is the third?", ["20", "15", "25", "30"], 0,
    "Total = 60; 60 − 15 − 25 = 20.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "advanced", "A cricketer’s average after 10 innings is 32 runs. How many runs must he score in the 11th innings to raise his average to 34?", ["54", "34", "36", "44"], 0,
    "He needs 11 × 34 = 374 in all; he has 10 × 32 = 320; 374 − 320 = 54.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "standard", "Which type of graph best compares the number of tourists from India and from other countries in each of five years?", ["Double (grouped) bar chart", "Single pie chart", "Distance–time graph", "Pictogram of one year"], 0,
    "Two groups compared over several years are best shown with side-by-side bars for each year.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the height of a plant changes over eight weeks?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "Change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nHow many shaded squares will Figure 5 have?", ["24", "20", "25", "49"], 0,
    "Only the border is shaded: 8, 12, 16, 20 (4 more each time), so Figure 5 has 24.", image="/papers/soma/b10-borders.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a SPEECH), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("གསུང་བཤད་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the speech and answer the question.)\n\n"
       "གསུང་བཤད།\n"
       "མགྲོན་པོ་གཙོ་བོ་ རྫོང་བདག་དང་ སློབ་དཔོན་ ཆ་མཉམ་ དེ་ལས་ ཕ་མ་ ཆ་མཉམ་ལུ་ སྐུ་གཟུགས་བཟང་པོ།\n"
       "ད་རིས་ ང་བཅས་རའི་ སློབ་གྲྭ་གི་ ལོ་བསྟར་ ཉིན་མོ་ཨིན། ད་ལོ་ སློབ་ཕྲུག་ ༡༢ གིས་ རྒྱལ་ཡོངས་ ཆོས་ཚན་ནང་ ཨང་ཐོབ་ ལེགས་ཤོམ་ ཐོབ་ཅི། "
       "སློབ་གྲྭ་ནང་ ཀློག་ཁང་ གསརཔ་ཅིག་ཡང་ བརྩིགས་ཡི།\n"
       "ང་གིས་ སློབ་ཕྲུག་ཚུ་ལུ་ ཞུ་ནི་ཨིན་མི་འདི་ ལེགས་ཤོམ་སྦེ་ སློབ་སྦྱོང་འབད་ཞིནམ་ལས་ རྩ་བ་གསུམ་ལུ་ ཞབས་ཏོག་ སྒྲུབ་དགོ།\n"
       "བཀའ་དྲིན་ཆེ།\n"
       "སློབ་དཔོན་ཆེན་པོ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("གསུང་བཤད་འདི་ ག་གིས་ གནང་ཡི་ག?", "Who gave this speech?", ["སློབ་དཔོན་ཆེན་པོ", "རྫོང་བདག", "སློབ་ཕྲུག", "ཕ་མ"], 0, "The speech is signed by the principal (སློབ་དཔོན་ཆེན་པོ).", "foundation"),
    ("མགྲོན་པོ་གཙོ་བོ་ ག་ཨིན་ན?", "Who was the chief guest?", ["རྫོང་བདག", "སློབ་དཔོན་ཆེན་པོ", "བླམ", "ཕ་མ"], 0, "The speech greets the chief guest, the Dzongdag (མགྲོན་པོ་གཙོ་བོ་ རྫོང་བདག).", "foundation"),
    ("ད་ལོ་ སློབ་ཕྲུག་ ག་དེམ་ཅིག་གིས་ ཨང་ཐོབ་ ལེགས་ཤོམ་ ཐོབ་ཅི་ག?", "How many students got good marks this year?", ["༡༢", "༢༡", "༡༠", "༢"], 0, "Twelve students (སློབ་ཕྲུག་ ༡༢) got good marks in the national examination.", "foundation"),
    ("སློབ་གྲྭ་ནང་ ག་ཅི་ གསརཔ་ བརྩིགས་ཡི་ག?", "What new building was built at the school?", ["ཀློག་ཁང", "སྨན་ཁང", "རྩེད་ཐང", "ཟ་ཁང"], 0, "A new library (ཀློག་ཁང) was built.", "standard"),
    ("སློབ་དཔོན་ཆེན་པོ་གིས་ སློབ་ཕྲུག་ཚུ་ལུ་ ཞུ་མི་ དོན་ཚན་གཙོ་བོ་ ག་ཅི་སྨོ?", "What is the principal's main message to the students?", ["ལེགས་ཤོམ་སྦེ་ སློབ་སྦྱོང་འབད་ཞིནམ་ལས་ རྩ་བ་གསུམ་ལུ་ ཞབས་ཏོག་སྒྲུབ་དགོ", "ཀློག་ཁང་ནང་ མ་འགྱོ", "རྩེད་མོ་ རྐྱངམ་ཅིག་ རྩེ་དགོ", "ཕ་མ་ལུ་ དངུལ་ ཞུ་དགོ"], 0, "Study well and serve the Tsa-Wa-Sum (King, Country and People).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b10-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("དངུལ", "ཏི་རུ", ["ནོར་བུ", "གསེར", "ཟངས"], "money"),
    ("ལཱ", "ལས་ཀ", ["ངལ་གསོ", "རྩེད་མོ", "གཉིད"], "work"),
    ("བཟའ་ཚང", "ནང་མི", ["ཆ་རོགས", "ཡུལ་མི", "མགྲོན་པོ"], "family, household"),
    ("དཀའ་ངལ", "དཀའ་ཁག", ["སྐྱིད་པོ", "ཁེ་ཕན", "ལས་དོན"], "difficulty, hardship"),
    ("ཨ་ལོ", "བྱིས་པ", ["རྒན་པོ", "ན་གཞོན", "རྒན་མོ"], "child"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nདགུན་ཁ་ གྲང་ཏོག་ཏོ་ཨིན། ______ ཚ་ཏོག་ཏོ་ཨིན།\n\n(Fill the blank with the opposite: “WINTER is cold. ___ is hot.”)",
    ["དབྱར་ཁ", "དགུན་ཁ", "སྟོན་ཁ", "དཔྱིད་ཁ"], 0, "The opposite of དགུན་ཁ (winter) is དབྱར་ཁ (summer).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ ཕྱི་ཁ་ལས་ ______ ལུ་ ཛུལ་ཡི།\n\n(Fill the blank with the opposite: “He came from OUTSIDE to the ___.”)",
    ["ནང", "ཕྱི", "སྟེང", "འོག"], 0, "The opposite of ཕྱི (outside) is ནང (inside).")
for w, o, wrong, en in [
    ("སྟེང", "འོག", ["ཡར", "མཐོ", "རྩེ"], "above / below"),
    ("ཚ", "གྲང", ["དྲོ", "སྐམ", "ཚ་བ"], "hot / cold"),
    ("རྒས", "གཞོན", ["རྙིང", "ཆེ", "རིང"], "old / young"),
]:
    add(DZ, "Antonyms", "foundation", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("སློབ་དཔོན་གྱིས་ ང་གི་ ཞུ་བ་ ______ ཡི།", "The teacher ___ (listened to) my request.", ["གསན", "ཉན", "ཐོས", "ཞུ"],
     "For a respected person, the honorific of listen (ཉན) is གསན."),
    ("རྫོང་བདག་གིས་ གནས་ཚུལ་འདི་ ______ ནུག", "The Dzongdag ___ (knows) about this matter.", ["མཁྱེན", "ཤེས", "གོ", "ཞུ"],
     "For a respected person, the honorific of know (ཤེས) is མཁྱེན."),
    ("བླམ་འདི་ བུམ་ཐང་ལུ་ ______ ཡི།", "This lama was ___ (born) in Bumthang.", ["འཁྲུངས", "སྐྱེས", "བཙས", "ཐོན"],
     "For a lama or other respected person, the honorific of be born (སྐྱེས) is འཁྲུངས."),
    ("ང་གི་ ______ པདྨ་ཨིན།", "My ___ (name) is Pema.", ["མིང", "མཚན", "ཞབས", "སྐུ"],
     "Honorific words are never used for oneself, so the plain word མིང is correct."),
    ("བླམ་གྱི་ ______ ནང་ མི་མང་ འཛོམས་ཡི།", "Many people gathered at the lama's ___ (residence).", ["གཟིམ་ཤག", "ཁྱིམ", "ཁང་མིག", "ཉལ་ཁང"],
     "A lama's residence takes the honorific word གཟིམ་ཤག; ཁྱིམ is the plain word for house."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལམ་______་རིང་ཚད།\n\n(Choose the correct genitive particle: “the length of the road”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, ར, ལ and མ. “ལམ” ends in མ, so: ལམ་གྱི་རིང་ཚད། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདྲུང་ཡིག་______་ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “The clerk wrote a letter.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “དྲུང་ཡིག” ends in ག, so: དྲུང་ཡིག་གིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "སྟོང་ས་ནང་ ཚིག་ཕྲད་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁོ་ ཁྱིམ་ ______ སྡོད་ཡི།\n\n(Choose the correct word: “He stayed IN the house.”)",
    ["ནང", "ལས", "གིས", "དང"], 0, "“In / inside” is shown by ནང: ཁྱིམ་ནང་ སྡོད་ཡི།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “teacher” is correct?)", ["སློབ་དཔོན", "སློབ་དབོན", "སློབས་དཔོན", "སློབ་དཔོནམ"], 0,
    "The correct spelling is སློབ་དཔོན.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “country” is correct?)", ["རྒྱལ་ཁབ", "རྒྱལ་ཁང", "རྒྱལ་ཁཔ", "རྒལ་ཁབ"], 0,
    "The correct spelling is རྒྱལ་ཁབ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch10():
    from fractions import Fraction as F
    from collections import Counter
    t = [103066, 145065, 209376]  # REAL (Department of Tourism; The Bhutanese)
    assert sum(t) == 457507 and round((t[2] - t[1]) / t[1] * 100) == 44 and t[2] - t[0] == 106310 and 150000 - t[1] == 4935 and round(t[2] / t[0], 1) == 2.0
    india, other = 94280, 50785  # REAL, 2024
    assert india + other == t[1] and round(india / t[1] * 100) == 65 and india - other == 43495 and round(india / t[1] * 360) == 234 and round(india / other, 2) == 1.86
    b, g = [40, 45, 35, 50, 55, 60], [52, 48, 52, 58, 60, 70]
    diff = [y - x for x, y in zip(b, g)]
    assert sum(g) == 340 and diff.index(max(diff)) == 2 and diff.count(max(diff)) == 1 and sum(v < 50 for v in b) == 3 and (60 - 40) / 40 == .5 and sum(b) / 6 == 47.5
    plans = {"P": (2, 99), "Q": (5, 199), "R": (12, 399), "S": (30, 899)}
    assert min(plans, key=lambda k: plans[k][1] / plans[k][0]) == "S" and 899 - 399 == 500 and round(199 / 5) == 40 and round(199 * 1.1, 2) == 218.9 and 2 + 12 == 14
    m = sorted([2, 9, 4, 7, 5, 8]); assert (m[2] + m[3]) / 2 == 6 and 60 - 15 - 25 == 20 and 11 * 34 - 10 * 32 == 54
    assert [n * n - (n - 2) ** 2 for n in (3, 4, 5, 6, 7)] == [8, 12, 16, 20, 24]
    assert 11 + 20 - 1 == 30 and round(1500 * 1.1 * 1.1) == 1815 and 40 / 250 == .16 and round(24 / .4) == 60
    assert F(10, 1) / F(30, 4) - 1 == F(1, 3) and round(10000 * 1.1 ** 3) == 13310 and chr(ord("N") + 8) == "V" and 31 * 2 + 1 == 63
    assert [a * a - 2 * b for a, b in [(6, 2), (5, 3), (7, 1), (8, 4)]] == [32, 19, 47, 56] and sorted("NRGEE") == sorted("GREEN")
    assert 3 + 2 + 1 == 6 and F(375, 1000) == F(3, 8) and 180 // 9 * 4 == 80 and .5 * .5 < .5 and 7 + 28 + 5 == 40
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 9


check_batch10()

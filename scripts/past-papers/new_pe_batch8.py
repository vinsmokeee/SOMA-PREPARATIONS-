# PE batch 8 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a NEWS REPORT,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-8"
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
           "In many villages, a common pasture is shared by every family. Each herder gains the full benefit of adding one more "
           "cow, while the cost — a little less grass for everyone — is spread across the whole village. Acting sensibly on "
           "his own account, each herder keeps adding animals, until the pasture is grazed bare and every family suffers. The "
           "ecologist Garrett Hardin made this pattern famous in 1968 under the name “the tragedy of the commons”.\n\n"
           "Hardin believed that the only remedies were to divide the land into private plots or to place it under strict "
           "government control. Later research, however, showed that many communities had avoided the tragedy for centuries "
           "without either. The political scientist Elinor Ostrom, who shared the Nobel Prize in Economics in 2009, studied "
           "forests, fisheries and pastures that local people managed themselves. Where users could watch one another, agree "
           "on clear rules and punish those who cheated, the shared resource often lasted for generations.\n\n"
           "The lesson is not that shared resources are doomed, but that they need rules made and respected by the people "
           "who use them.\n\n")
PQ = [
    ("Why does each herder keep adding animals to the common pasture?", ["He gets the whole benefit, while the cost is shared by everyone", "The government orders him to", "The grass grows faster with more cows", "He wants to punish the other herders"], 0,
     "“Each herder gains the full benefit of adding one more cow, while the cost… is spread across the whole village.”"),
    ("According to the passage, what did Hardin believe were the only remedies?", ["Dividing the land into private plots or strict government control", "Rules made by the villagers themselves", "Keeping fewer cows in every village", "Moving the herders to towns"], 0,
     "“Hardin believed that the only remedies were to divide the land into private plots or to place it under strict government control.”"),
    ("What did Elinor Ostrom’s research show?", ["Many communities managed shared resources well with their own rules", "Shared resources always end in ruin", "Only governments can protect forests", "Fisheries last longer than pastures"], 0,
     "She found communities that avoided the tragedy for centuries when users agreed rules and punished cheats."),
    ("The word “doomed” in the last paragraph most nearly means", ["certain to fail", "very valuable", "carefully planned", "widely shared"], 0,
     "Doomed means certain to suffer a bad end."),
    ("Which statement best gives the main idea of the passage?", ["Shared resources can last when the users make and respect their own rules", "Common pastures should be divided among families", "Hardin’s ideas about pastures were completely correct", "Herders are careless with land"], 0,
     "The last paragraph states the lesson: shared resources need rules made and respected by those who use them."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b8-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "The news from the hospital ______ better than we expected.", ["is", "are", "were", "have been"], 0,
    "“News” is uncountable and takes a singular verb.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "This is the officer ______ car was stolen last night.", ["whose", "who", "whom", "which"], 0,
    "“Whose” shows possession: the officer’s car.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "The new building will be finished ______ Friday.", ["by", "until", "since", "during"], 0,
    "“By Friday” means not later than Friday; “until” would need an action that continues.")
add(ENG, "Grammar", "foundation", FILL + "The bus was late, ______ we missed the start of the meeting.", ["so", "but", "because", "although"], 0,
    "“So” introduces the result of the bus being late.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", "Which of the following sentences uses capital letters correctly?", ["We visited Punakha Dzong in March.", "we visited punakha dzong in march.", "We visited Punakha dzong in march.", "We Visited Punakha Dzong In March."], 0,
    "Sentences, names of places (Punakha Dzong) and months (March) start with capital letters.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “council” and “counsel”?",
    ["A council is a group of people who govern or advise; counsel is advice.", "Counsel is a group of people who govern; a council is advice.", "Both mean a group of people.", "Both mean advice."], 0,
    "The town council met and asked a lawyer for counsel.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “frugal” is correct?",
    ["Living on a small salary, Pema had to be frugal and save wherever she could.", "The frugal river flooded the whole valley.", "He frugaled all the way to Paro.", "Their wedding was a frugal of colour and music."], 0,
    "Frugal means careful and economical with money or food.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “polyglot” mean?", ["A person who speaks many languages", "A person who writes poems", "A shape with many sides", "A person who studies plants"], 0,
    "A polyglot knows and uses several languages.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The judge remained ______ and did not favour either side.", ["impartial", "biased", "partial", "hostile"], 0,
    "Impartial means treating all sides equally.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "advanced", "Choose one word for: “a person who walks in their sleep”.", ["Somnambulist", "Insomniac", "Pedestrian", "Nomad"], 0,
    "A somnambulist sleepwalks; an insomniac cannot sleep.")

for sent, right, wrong, exp in [
    ("The two reports CORROBORATE each other.", "confirm", ["contradict", "copy", "replace"], "To corroborate is to support or confirm."),
    ("Her ADROIT handling of the crisis impressed everyone.", "skilful", ["slow", "careless", "nervous"], "Adroit means clever and skilful."),
    ("The new rule is MANDATORY for all officers.", "compulsory", ["optional", "unfair", "temporary"], "Mandatory means required by a rule."),
    ("The market looked DESOLATE after the shops closed.", "empty and deserted", ["crowded", "noisy", "colourful"], "Desolate means empty of people and bleak."),
    ("The team showed great FORTITUDE after the defeat.", "courage", ["anger", "weakness", "joy"], "Fortitude is courage in pain or difficulty."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("reluctant", "willing", ["unwilling", "hesitant", "doubtful"], "Reluctant means unwilling."),
    ("hinder", "help", ["block", "delay", "obstruct"], "To hinder is to get in the way of something."),
    ("complex", "simple", ["complicated", "difficult", "detailed"], "Complex means made of many connected parts."),
    ("ancient", "modern", ["old", "antique", "historic"], "Ancient means very old."),
    ("generous", "stingy", ["kind", "liberal", "giving"], "Generous means ready to give; stingy means unwilling to give."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("ancient", "complex") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "standard", "In a row of 30 people, Sonam is 12th from the left and Pema is 10th from the right. How many people stand between them?", ["8", "9", "7", "10"], 0,
    "Pema is 30 − 10 + 1 = 21st from the left. Between 12th and 21st there are 21 − 12 − 1 = 8 people.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "In a test, P scored more than Q. R scored less than Q but more than S. T scored more than P. Who scored the second highest?", ["P", "T", "Q", "R"], 0,
    "T > P > Q > R > S, so P is second.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "A student needs 40% to pass. She scored 180 marks and failed by 20 marks. What are the maximum marks?", ["500", "450", "400", "600"], 0,
    "The pass mark is 180 + 20 = 200, which is 40%; 200 ÷ 0.4 = 500.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "The price of petrol rises from Nu. 80 to Nu. 92 a litre. What is the percentage increase?", ["15%", "12%", "13%", "18%"], 0,
    "Increase = 12; 12 ÷ 80 × 100 = 15%.", parent=(2011, "The value of a company share drops"))
add(A, "Rates and cost", "advanced", "A trader sells two bags for Nu. 1,200 each. On one he makes a 20% profit and on the other a 20% loss. What is his overall result?", ["A loss of Nu. 100", "No profit or loss", "A profit of Nu. 100", "A loss of Nu. 240"], 0,
    "Costs: 1,200 ÷ 1.2 = 1,000 and 1,200 ÷ 0.8 = 1,500. Total cost 2,500, total sales 2,400: a loss of Nu. 100.")
add(A, "Rates and cost", "standard", "At what rate of simple interest will Nu. 5,000 earn Nu. 1,500 in 3 years?", ["10% per year", "15% per year", "5% per year", "30% per year"], 0,
    "Rate = 1,500 × 100 ÷ (5,000 × 3) = 10%.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nD  H  L  P  ?", ["T", "S", "U", "Q"], 0,
    "Each letter is 4 places after the one before: P (16) + 4 = T (20).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nACE  BDF  CEG  ?", ["DFH", "DEF", "CEH", "EGI"], 0,
    "Each group moves every letter one place forward: CEG → DFH.", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n5, 10, 20, 35, 55, ?", ["80", "75", "85", "70"], 0,
    "The differences are 5, 10, 15, 20, so the next is 25: 55 + 25 = 80.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n100, 96, 88, 76, 60, ?", ["40", "44", "36", "48"], 0,
    "The differences are −4, −8, −12, −16, so the next is −20: 60 − 20 = 40.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 3 = 11\n4, 1 = 9\n3, 3 = 15\nthen 5, 2 = ?", ["17", "10", "27", "12"], 0,
    "Rule: multiply the numbers and add both of them. 6 + 5 = 11, 4 + 5 = 9, 9 + 6 = 15, so 10 + 7 = 17.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nBird is to nest as bee is to:", ["Hive", "Honey", "Flower", "Wax"], 0,
    "A bird lives in a nest; a bee lives in a hive.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nDOG is to GOD as LIVE is to:", ["EVIL", "VILE", "VEIL", "LEVI"], 0,
    "GOD is DOG written backwards; LIVE backwards is EVIL.", parent=(2011, "Which choice makes the best comparison?\n\nPEACH"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters AMNOG, you get the name of a:", ["Fruit", "Country", "Bird", "Tool"], 0,
    "AMNOG unscrambles to MANGO.", parent=(2011, "If you unscramble the letters ITNKA"))
add(A, "Odd one out", "foundation", "Which is the odd one out?\n\n2, 3, 5, 9, 11", ["9", "2", "5", "11"], 0,
    "2, 3, 5 and 11 are prime numbers; 9 = 3 × 3 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All pens are tools. Some tools are costly.\n\nConclusions:\nI. Some pens are costly.\nII. All tools are pens.",
    ["Neither follows", "Only conclusion I follows", "Only conclusion II follows", "Both follow"], 0,
    "The costly tools may not be pens, so I does not follow; nothing says every tool is a pen, so II does not follow.")
add(A, "Counting", "standard", "How many three-digit numbers can be made from the digits 1, 2, 3, 4 and 5 if no digit is repeated?", ["60", "125", "10", "120"], 0,
    "5 × 4 × 3 = 60.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "Karma spends 1/3 of his salary on rent and 1/4 on food. What fraction of his salary is left?", ["5/12", "7/12", "1/2", "2/7"], 0,
    "1/3 + 1/4 = 7/12 is spent, so 5/12 is left.", parent=(2010, "What is 1/4 of half of 1/5 of 200?"))
add(A, "Ratio and proportion", "standard", "On a map with a scale of 1 : 50,000, two villages are 6 cm apart. What is the real distance between them?", ["3 km", "30 km", "300 m", "6 km"], 0,
    "6 × 50,000 = 300,000 cm = 3,000 m = 3 km.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 25% of 80\nColumn B: 80% of 25", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "Both equal 20 (x% of y = y% of x).", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A man faces south. He turns 135° clockwise. Which direction is he facing now?", ["North-west", "North-east", "South-west", "West"], 0,
    "From south, 90° clockwise is west; 45° more is north-west.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "If yesterday was Sunday, what day will it be the day after tomorrow?", ["Wednesday", "Tuesday", "Thursday", "Monday"], 0,
    "Today is Monday, so the day after tomorrow is Wednesday.", parent=(2010, "I am a time of the day"))
add(A, "Ages", "advanced", "The ages of a mother and her daughter add up to 50. Five years ago the mother was 7 times as old as the daughter. How old is the daughter now?", ["10", "8", "12", "15"], 0,
    "m + d = 50 and m − 5 = 7(d − 5), so m = 7d − 30. Then 8d − 30 = 50 and d = 10.", parent=(2010, "Pema is sixteen years old"))
add(A, "General awareness", "foundation", "Which of the following best describes the difference between renewable and non-renewable energy?",
    ["Renewable sources, such as hydropower, are naturally replaced; non-renewable sources, such as coal, run out.", "Renewable sources run out; non-renewable sources never run out.", "Both kinds are replaced naturally every day.", "Renewable energy is used only in factories."], 0,
    "Running water, sun and wind are replaced naturally; coal, oil and gas take millions of years to form.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nWhich shape comes next in Figure 5?",
    ["A shape with 7 sides", "A shape with 8 sides", "A shape with 6 sides", "A circle"], 0,
    "Each figure has one more side: 3, 4, 5, 6, so Figure 5 has 7 sides.", image="/papers/soma/b8-shapes.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b8-crops.png"
add(DI, "Bar charts", "foundation", B + "How much maize did the four dzongkhags produce altogether?", ["6,400 tonnes", "7,500 tonnes", "640 tonnes", "64 tonnes"], 0, "5 + 4 + 25 + 30 = 64 hundred tonnes = 6,400 tonnes.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many of the dzongkhags produced more maize than rice?", ["2", "1", "3", "4"], 0, "Samtse (25 > 15) and Mongar (30 > 10).", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of Punakha’s rice to Paro’s rice?", ["3 : 2", "2 : 3", "3 : 1", "6 : 5"], 0, "30 : 20 = 3 : 2.", image=IMG)
add(DI, "Bar charts", "standard", B + "What percentage of all the rice came from Punakha?", ["40%", "30%", "25%", "45%"], 0, "Total rice = 75; 30 ÷ 75 × 100 = 40%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How much more maize did Mongar produce than Paro?", ["2,600 tonnes", "26 tonnes", "260 tonnes", "3,400 tonnes"], 0, "(30 − 4) hundred = 2,600 tonnes.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b8-internet.png"
add(DI, "Line charts", "foundation", L + "By how many thousand did internet users rise from 2019 to 2024?", ["23 thousand", "31 thousand", "21 thousand", "39 thousand"], 0, "31 − 8 = 23 thousand.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two years did the number of users rise the most?", ["2021 and 2022", "2019 and 2020", "2022 and 2023", "2023 and 2024"], 0, "Rises: 4, 3, 7, 4, 5. The largest (7) is from 2021 to 2022.", image=IMG)
add(DI, "Line charts", "foundation", L + "By what percentage did users rise from 2019 to 2020?", ["50%", "4%", "33%", "40%"], 0, "(12 − 8) ÷ 8 × 100 = 50%.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average number of users per year over the six years?", ["19 thousand", "18 thousand", "20 thousand", "22 thousand"], 0, "(8 + 12 + 15 + 22 + 26 + 31) ÷ 6 = 114 ÷ 6 = 19 thousand.", image=IMG)
add(DI, "Line charts", "foundation", L + "In which year did the number of users first go above 20 thousand?", ["2022", "2021", "2023", "2020"], 0, "2021: 15 thousand; 2022: 22 thousand.", image=IMG)
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b8-spending.png"
add(DI, "Pie charts", "foundation", P + "What is the family’s monthly spending on food?", ["Nu. 20,000", "Nu. 40,000", "Nu. 12,500", "Nu. 25,000"], 0, "40% of 50,000 = Nu. 20,000.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the Rent slice make?", ["90°", "25°", "100°", "72°"], 0, "25% of 360° = 90°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How much is spent on education and transport together?", ["Nu. 12,500", "Nu. 7,500", "Nu. 5,000", "Nu. 25,000"], 0, "15% + 10% = 25% of 50,000 = Nu. 12,500.", image=IMG)
add(DI, "Pie charts", "standard", P + "If the income rises to Nu. 60,000 and the shares stay the same, how much will the family save?", ["Nu. 6,000", "Nu. 5,000", "Nu. 10,000", "Nu. 1,000"], 0, "10% of 60,000 = Nu. 6,000.", image=IMG)
TB = ("The table shows a bus timetable from Thimphu to Phuentsholing (illustrative figures).\n\n"
      "| Stop | Thimphu | Chhuzom | Gedu | Phuentsholing |\n|---|---|---|---|---|\n| Time | 7:00 AM | 8:15 AM | 10:40 AM | 12:10 PM |\n\n")
add(DI, "Tables", "foundation", TB + "How long does the whole journey take?", ["5 hours 10 minutes", "5 hours 50 minutes", "4 hours 10 minutes", "6 hours 10 minutes"], 0, "7:00 AM to 12:10 PM is 5 hours 10 minutes.")
add(DI, "Tables", "standard", TB + "Which part of the journey takes the longest?", ["Chhuzom to Gedu", "Thimphu to Chhuzom", "Gedu to Phuentsholing", "All parts take the same time"], 0, "Thimphu–Chhuzom 1 h 15 min; Chhuzom–Gedu 2 h 25 min; Gedu–Phuentsholing 1 h 30 min.")
add(DI, "Tables", "foundation", TB + "How long does the bus take from Thimphu to Gedu?", ["3 hours 40 minutes", "3 hours 25 minutes", "2 hours 25 minutes", "4 hours 40 minutes"], 0, "7:00 AM to 10:40 AM is 3 hours 40 minutes.")
add(DI, "Tables", "advanced", TB + "The road from Thimphu to Phuentsholing is 155 km. What is the bus’s average speed, to the nearest km/h?", ["30 km/h", "31 km/h", "26 km/h", "35 km/h"], 0, "155 km ÷ 5⅙ h = 155 × 6 ÷ 31 = 30 km/h.")
add(DI, "Tables", "foundation", TB + "If the bus leaves Gedu 20 minutes late and takes its usual time, when will it reach Phuentsholing?", ["12:30 PM", "12:10 PM", "11:50 AM", "12:20 PM"], 0, "It leaves at 11:00 AM and takes 1 h 30 min: 12:30 PM.")
add(DI, "Statistics basics", "foundation", "What is the mean of 4, 8, 15, 16, 23 and 42?", ["18", "15.5", "16", "21"], 0,
    "Total = 108; 108 ÷ 6 = 18.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "Five numbers in order are 3, 7, x, 12 and 15. Their median is 9. What is x?", ["9", "8", "10", "7.5"], 0,
    "With five numbers in order, the median is the 3rd number, so x = 9.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "foundation", "The average of 10 numbers is 7. If every number is multiplied by 3, what is the new average?", ["21", "10", "7", "30"], 0,
    "Multiplying every number by 3 multiplies the average by 3: 7 × 3 = 21.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows whether taller students also tend to be heavier, using the height and weight of 40 students?", ["Scatter graph", "Pie chart", "Pictogram", "Line graph of the years"], 0,
    "A scatter graph shows the relationship between two measurements for many individuals.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of students in five colleges?", ["Bar chart", "Pie chart", "Distance–time graph", "Scatter graph"], 0,
    "A bar chart compares separate categories.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figures and answer the question.\n\nHow many small squares will Figure 5 have?", ["25", "20", "16", "24"], 0,
    "The figures are 1 × 1, 2 × 2, 3 × 3 and 4 × 4 squares, so Figure 5 is 5 × 5 = 25 small squares.", image="/papers/soma/b8-squares.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a NEWS REPORT), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("གསར་འགྱུར་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the news report and answer the question.)\n\n"
       "གསར་འགྱུར།\n"
       "ཐིམ་ཕུ། ཟླ་བ་བཅུ་གཅིག་པའི་ཚེས་ ༢༠ ལུ་ ཐིམ་ཕུ་རྫོང་ཁག་ནང་ ནགས་ཚལ་ལུ་ མེ་ཤོར་ཏེ་ ཨེ་ཀ་ ༡༥ ཚུན་ ཚིག་ཡི། "
       "མེ་འདི་ ཕྱི་རུ་ ཆུ་ཚོད་ ༥ ལུ་ འགོ་བཙུགས་ཡི། ས་གནས་མི་སེར་དང་ མེ་བསད་སྡེ་ཚན་ཚུ་གིས་ ཆུ་ཚོད་ ༦ རིང་ ལཱ་འབད་དེ་ མེ་བསད་ཚུགས་ཅི། "
       "མི་ལུ་ གནོད་པ་ ག་ནི་ཡང་ མ་བྱུང་། ནགས་ཚལ་ལས་ཁུངས་ཀྱིས་ མི་སེར་ཚུ་ལུ་ ནགས་ཚལ་ནང་ མེ་ མ་བཏང་ནིའི་ བརྡ་བསྐུལ་ ཞུ་ཡི།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("མེ་ ག་ཏེ་ ཤོར་ཡི་ག?", "Where did the fire break out?", ["ཐིམ་ཕུ་རྫོང་ཁག་གི་ ནགས་ཚལ་ནང", "ཐིམ་ཕུ་ཁྲོམ་ནང", "སྤ་རོ་རྫོང་ཁག་ནང", "སློབ་གྲྭ་ནང"], 0, "The fire was in a forest in Thimphu Dzongkhag.", "foundation"),
    ("ནགས་ཚལ་ ཨེ་ཀ་ ག་དེམ་ཅིག་ ཚིག་ཡི་ག?", "About how many acres of forest burned?", ["༡༥", "༥", "༦", "༢༠"], 0, "About 15 acres (ཨེ་ཀ་ ༡༥) burned.", "foundation"),
    ("མེ་ བསད་ནི་ལུ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ གོཝ་སྨོ?", "How many hours did it take to put out the fire?", ["༦", "༥", "༡༥", "༢"], 0, "They worked for 6 hours (ཆུ་ཚོད་ ༦ རིང་).", "foundation"),
    ("ནགས་ཚལ་ལས་ཁུངས་ཀྱིས་ མི་སེར་ཚུ་ལུ་ ག་ཅི་ཞུ་ཡི་ག?", "What did the forest department ask people to do?", ["ནགས་ཚལ་ནང་ མེ་ མ་བཏང་ནི", "ཤིང་ མ་བཏོག་ནི", "ཆུ་ མ་འཐུང་ནི", "ཁྱིམ་ནང་ སྡོད་ནི"], 0, "It asked people not to light fires in the forest.", "standard"),
    ("གསར་འགྱུར་འདི་གི་ དོན་ཚན་གཙོ་བོ་ ག་ཅི་སྨོ?", "What is the main point of the news report?", ["ནགས་ཚལ་ལུ་ མེ་ཤོར་ཏེ་ བསད་ཚུགས་མི", "ཁྲོམ་གསརཔ་ཅིག་ བཟོ་མི", "ཆར་པ་ཧེང་སྐལ་ རྐྱབ་མི", "ལམ་ཁར་ ཉེན་ཁ་ བྱུང་མི"], 0, "The report is about a forest fire that was put out.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b8-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("དཔེ་ཆ", "དཔེ་དེབ", ["སྨྱུ་གུ", "ཤོག་ལེབ", "ཅོག་ཙེ"], "book"),
    ("གཞོན་ནུ", "ན་གཞོན", ["རྒན་པོ", "ཨ་ལོ", "བུམོ"], "young person"),
    ("ཁྱིམ", "ཁང་ཁྱིམ", ["ཞིང་ཁ", "ལམ་ཁ", "ཚོང་ཁང"], "house"),
    ("གཟུགས་པོ", "ལུས", ["སེམས", "མིང", "སྐད"], "body"),
    ("ཡིག་ཚང", "ལས་ཁང", ["སྨན་ཁང", "ལྷ་ཁང", "ཉལ་ཁང"], "office"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nལྷོ་ཕྱོགས་ལུ་ ཚ་བ་ཨིན་རུང་ ______ ཕྱོགས་ལུ་ གྲང་ཏོག་ཏོ་ཨིན།\n\n(Fill the blank with the opposite: “It is hot in the SOUTH but cold in the ___.”)",
    ["བྱང", "ཤར", "ནུབ", "ལྷོ"], 0, "The opposite of ལྷོ (south) is བྱང (north).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཆུ་ མར་ བབསཔ་ཨིན། དུ་བ་ ______ འཐོནམ་ཨིན།\n\n(Fill the blank with the opposite: “Water flows DOWN. Smoke rises ___.”)",
    ["ཡར", "མར", "ཕར", "ནང"], 0, "The opposite of མར (down) is ཡར (up).")
for w, o, wrong, en in [
    ("ཉེ", "ཐག་རིང", ["ཉེ་འདབས", "མཉམ", "ཕྱི"], "near / far"),
    ("སྐམ", "རློན", ["ཚ", "སྦོམ", "ཡང"], "dry / wet"),
    ("དགའ", "སྐྱོ", ["སྤྲོ", "སྐྱིད", "བདེ"], "happy / sad"),
]:
    add(DZ, "Antonyms", "foundation", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ང་གིས་ ལྷ་ཁང་ནང་ དཀར་མེ་ ______ ཡི།", "I ___ (offered) a butter lamp in the temple.", ["ཕུལ", "གནང", "བྱིན", "བཞེས"],
     "An offering to a higher being takes the humble verb ཕུལ."),
    ("བླམ་ ཆོས་ ______ ཡི།", "The lama ___ (taught / spoke) the dharma.", ["གསུངས", "སླབ", "ཞུ", "བཤད"],
     "For a lama speaking, the honorific verb གསུངས is used; སླབ is the plain verb."),
    ("ཨ་ཞང་ ད་ལྟོ་ ______ དོ།", "Uncle is ___ (sleeping) now.", ["གཟིམ", "ཉལ", "ལོག", "བཞེས"],
     "For an elder, the honorific of sleep (ཉལ) is གཟིམ."),
    ("སློབ་དཔོན་ ལཱ་ཁང་ནང་ ______ ཡོད།", "The teacher is ___ (staying / present) in the office.", ["བཞུགས", "སྡོད", "གཟིམ", "གནང"],
     "For a respected person, the honorific of stay or sit (སྡོད) is བཞུགས."),
    ("ང་ ད་ལྟོ་ ཇ་ ______ དོ།", "I am ___ (drinking) tea now.", ["འཐུང", "བཞེས", "མཆོད", "གསོལ"],
     "Honorific verbs are never used for oneself, so the plain verb འཐུང is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་______་དེབ།\n\n(Choose the correct genitive particle: “the student’s book”.)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “སློབ་ཕྲུག” ends in ག, so: སློབ་ཕྲུག་གི་དེབ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབློན་ཆེན་______་ཚོགས་འདུ་ནང་ གསུང་བཤད་ གནང་ཡི།\n\n(Choose the correct ergative particle: “The Prime Minister gave a speech at the meeting.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, ར, ལ and མ. “བློན་ཆེན” ends in ན, so: བློན་ཆེན་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཕྲད་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་གིས་ ཨ་ཞང་ ______ ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct particle: “I wrote a letter TO uncle.”)",
    ["ལུ", "ལས", "གི", "དང"], 0, "“To” a person is shown by the particle ལུ: ཨ་ཞང་ལུ་ ཡི་གུ་ བྲིས་ཡི།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the name of the national language is correct?)", ["རྫོང་ཁ", "རྗོང་ཁ", "རྫོང་ག", "རྫོངས་ཁ"], 0,
    "The national language is spelt རྫོང་ཁ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the name of our country, the land of the Drukpa, is correct?)", ["འབྲུག་ཡུལ", "འབྲུགས་ཡུལ", "བྲུག་ཡུལ", "འབྲུག་ཡོལ"], 0,
    "The correct spelling is འབྲུག་ཡུལ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch8():
    from fractions import Fraction as F
    from collections import Counter
    rice, maize = [30, 20, 15, 10], [5, 4, 25, 30]
    assert sum(maize) == 64 and sum(m > r for r, m in zip(rice, maize)) == 2 and F(30, 20) == F(3, 2) and 30 / sum(rice) == .4 and 30 - 4 == 26
    u = [8, 12, 15, 22, 26, 31]; rises = [u[i + 1] - u[i] for i in range(5)]
    assert u[-1] - u[0] == 23 and rises.index(max(rises)) == 2 and rises.count(max(rises)) == 1 and (12 - 8) / 8 == .5 and sum(u) / 6 == 19
    assert [2019 + i for i, v in enumerate(u) if v > 20][0] == 2022
    assert 50000 * .4 == 20000 and 360 * .25 == 90 and 50000 * .25 == 12500 and 60000 * .1 == 6000
    t = [7 * 60, 8 * 60 + 15, 10 * 60 + 40, 12 * 60 + 10]; legs = [t[i + 1] - t[i] for i in range(3)]
    assert t[3] - t[0] == 310 and legs.index(max(legs)) == 1 and t[2] - t[0] == 220 and round(155 / (310 / 60)) == 30
    assert t[2] + 20 + legs[2] == 12 * 60 + 30
    assert sum([4, 8, 15, 16, 23, 42]) / 6 == 18 and 7 * 3 == 21 and 5 * 5 == 25
    assert 30 - 10 + 1 - 12 - 1 == 8 and round(200 / .4) == 500 and (92 - 80) / 80 == .15
    assert round(1200 / 1.2) + round(1200 / .8) - 2400 == 100 and 1500 * 100 / (5000 * 3) == 10
    assert chr(ord("P") + 4) == "T" and 55 + 25 == 80 and 60 - 20 == 40 and [a * b + a + b for a, b in [(2, 3), (4, 1), (3, 3), (5, 2)]] == [11, 9, 15, 17]
    assert "DOG"[::-1] == "GOD" and "LIVE"[::-1] == "EVIL" and sorted("AMNOG") == sorted("MANGO") and 5 * 4 * 3 == 60
    assert 1 - F(1, 3) - F(1, 4) == F(5, 12) and 6 * 50000 == 300000 and .25 * 80 == .8 * 25
    d = 10; m = 50 - d; assert m - 5 == 7 * (d - 5)
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en


check_batch8()

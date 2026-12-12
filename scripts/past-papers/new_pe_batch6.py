# PE batch 6 (written by Claude, 30 Nov 2026) — one PE-style "paper": English 30 (ONE passage × 5), Aptitude 30,
# Data Interpretation 30 (chart pictures, illustrative figures), Dzongkha 30 (ONE passage × 5 — a notice this time;
# needs a Dzongkha speaker's check). parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-6"
ENG, APT, DI, DZ = "english", "aptitude", "data", "dzongkha"
FILL = "Choose the word or phrase that correctly completes the sentence.\n\n"
CW = "Choose the word or phrase closest in meaning to the word in capitals.\n\n"
Q = []


def add(sec, topic, diff, stem, opts, ans, exp, parent=None, kind=None, **extra):
    d = dict(sec=sec, topic=topic, diff=diff, stem=stem, opts=opts, ans=ans, exp=exp, **extra)
    if parent:
        d["parent"], d["kind"] = parent, kind or "same_objective"
    Q.append(d)


# ======================= ENGLISH (30) =======================
PASSAGE = ("Read the passage and answer the question.\n\n"
           "When the builders of a new office block promise that it will be finished in eighteen months, few people who have "
           "watched such projects are surprised when it takes thirty. The pattern is so common that psychologists have given it "
           "a name: the planning fallacy. It describes our tendency to underestimate the time, cost and risk of future actions, "
           "even when we know that similar tasks in the past have overrun.\n\n"
           "The fallacy does not come from laziness or dishonesty. When we plan, we picture the task from the inside, step by "
           "step, imagining how it ought to go. Delays caused by illness, bad weather or a missing part do not appear in this "
           "picture, because each one on its own seems unlikely. Yet over a long project, something unlikely almost always "
           "happens.\n\n"
           "One remedy is to take an “outside view”. Instead of asking how long this particular task should take, planners ask "
           "how long similar tasks have actually taken in the past, and start from that figure. The method feels less "
           "satisfying, because it ignores what makes our own project special, but it is right far more often.\n\n")
PQ = [
    ("According to the passage, the planning fallacy is", ["the tendency to underestimate the time, cost and risk of future tasks", "a dishonest way of winning building contracts", "the habit of copying other people’s plans", "the belief that every project will fail"], 0,
     "The passage defines it as “our tendency to underestimate the time, cost and risk of future actions”."),
    ("Why, according to the passage, are possible delays left out of our plans?", ["Each delay on its own seems unlikely", "Planners are lazy", "Delays are impossible to describe", "Builders hide them on purpose"], 0,
     "“Delays… do not appear in this picture, because each one on its own seems unlikely.”"),
    ("The word “overrun” in the first paragraph most nearly means", ["gone beyond the planned time or cost", "been cancelled", "finished early", "been copied"], 0,
     "Tasks that overrun take longer or cost more than planned."),
    ("Taking an “outside view” means", ["starting from how long similar tasks have actually taken", "asking people outside the project for money", "planning each step of the task in detail", "working outdoors whenever possible"], 0,
     "Planners “ask how long similar tasks have actually taken in the past, and start from that figure”."),
    ("Which statement would the author most likely agree with?", ["An estimate based on similar past projects is usually more accurate than one built step by step", "Large projects should never be planned", "The planning fallacy is caused by dishonest builders", "Every project is too special to compare with others"], 0,
     "The author says the outside view “feels less satisfying” but “is right far more often”."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b6-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The furniture in these offices ______ very old.", ["is", "are", "were", "have been"], 0,
    "“Furniture” is an uncountable noun, so it takes a singular verb: “is”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The driver denied ______ the red light.", ["jumping", "to jump", "jump", "to have jump"], 0,
    "The verb “deny” is followed by the -ing form: “denied jumping”.")
add(ENG, "Grammar", "advanced", FILL + "By next June, she ______ in the ministry for ten years.", ["will have worked", "will work", "has worked", "worked"], 0,
    "An action continuing up to a point in the future uses the future perfect: “will have worked”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "The officer, along with his assistants, ______ expected at the meeting.", ["is", "are", "were", "have been"], 0,
    "Words joined by “along with” do not change the subject; “the officer” is singular, so “is”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "After ten years in Haa, she is used to ______ in the cold.", ["working", "work", "worked", "have worked"], 0,
    "“Be used to” (meaning accustomed to) is followed by the -ing form.")
add(ENG, "Grammar", "standard", "Which sentence uses the apostrophe correctly?",
    ["The ministry’s new rules take effect in March.", "The ministrys’ new rules take effect in March.", "The ministry’s new rule’s take effect in March.", "The ministries’s new rules take effect in March."], 0,
    "One ministry owns the rules, so “ministry’s”; the plural “rules” needs no apostrophe.")

add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “ambivalent” is correct?",
    ["She felt ambivalent about the transfer; she wanted the promotion but did not want to leave Paro.", "He ran ambivalent all the way to the bus stop.", "The ambivalent bridge was built in 1990.", "They ate an ambivalent meal of rice and ema datshi."], 0,
    "Ambivalent means having mixed or opposite feelings about something.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “principal” and “principle”?",
    ["A principal is the head of a school (or means main); a principle is a basic rule or belief.", "A principle is the head of a school; a principal is a basic rule.", "Both mean a basic rule.", "Both mean the head of a school."], 0,
    "The school principal follows the principle of fairness.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “affect” and “effect”?",
    ["“Affect” is usually a verb meaning to influence; “effect” is usually a noun meaning a result.", "“Effect” is usually a verb; “affect” is usually a noun meaning a result.", "They mean exactly the same thing.", "“Affect” is used only for weather."], 0,
    "Rain can affect the harvest; the effect of the rain was a poor harvest.", parent=(2010, "Which of the following makes a correct distinction between the words “aggravate” and “irritate”"))
add(ENG, "Vocabulary", "standard", "What does “ornithologist” mean?", ["A person who studies birds", "A person who studies rocks", "A person who studies insects", "A person who studies stars"], 0,
    "Ornithology is the study of birds (rocks: geologist; insects: entomologist; stars: astronomer).", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", "What does “nocturnal” mean?", ["Active at night", "Living in water", "Eating only plants", "Living in trees"], 0,
    "Nocturnal animals, such as owls, are active at night.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The speech was so ______ that half the audience fell asleep.", ["monotonous", "riveting", "eloquent", "inspiring"], 0,
    "Monotonous means dull and unchanging in tone, which would send listeners to sleep.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Idioms", "foundation", "What does the idiom “to burn the midnight oil” mean?", ["To work or study late into the night", "To waste money", "To start a fire", "To go to bed early"], 0,
    "To burn the midnight oil is to stay up late working or studying.")

for sent, right, wrong, exp in [
    ("The committee will SCRUTINISE every application.", "examine closely", ["ignore", "approve quickly", "reject"], "To scrutinise is to examine something very carefully."),
    ("His EXEMPLARY conduct earned him a medal.", "outstanding", ["poor", "ordinary", "careless"], "Exemplary means so good that it serves as an example to others."),
    ("The two families reached an AMICABLE settlement.", "friendly", ["hostile", "secret", "hasty"], "Amicable means friendly and without quarrelling."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("tenacious", "persistent", ["timid", "careless", "lazy"], "A tenacious person holds on firmly and does not give up."),
    ("obsolete", "outdated", ["modern", "expensive", "useful"], "Something obsolete is no longer used because it is out of date."),
    ("eloquent", "fluent and persuasive", ["silent", "rude", "confused"], "An eloquent speaker expresses ideas fluently and persuasively."),
]:
    add(ENG, "Synonyms", "standard", f"Which of the following words has the same meaning as “{w}”?", [right] + wrong, 0, exp,
        parent=(2010, "Which of the following words has the same meaning as “disparage”?"))
for w, right, wrong, exp in [
    ("affluent", "poor", ["wealthy", "prosperous", "comfortable"], "Affluent means wealthy."),
    ("reticent", "talkative", ["reserved", "quiet", "shy"], "Reticent means unwilling to speak about one’s thoughts."),
    ("lenient", "strict", ["gentle", "tolerant", "merciful"], "Lenient means not strict in punishing or controlling."),
    ("conceal", "reveal", ["hide", "cover", "bury"], "To conceal is to hide; to reveal is to show."),
    ("hostile", "friendly", ["unfriendly", "aggressive", "angry"], "Hostile means unfriendly or aggressive."),
    ("meagre", "plentiful", ["scanty", "small", "poor"], "Meagre means very small in amount."),
]:
    add(ENG, "Antonyms", "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (30) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 40 students, Karma is 15th from the left. What is his position from the right?", ["26th", "25th", "24th", "27th"], 0,
    "40 − 15 + 1 = 26th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "Sonam is taller than Pema but shorter than Dawa. Dawa is shorter than Tshering. Who is the tallest?", ["Tshering", "Dawa", "Sonam", "Pema"], 0,
    "Tshering > Dawa > Sonam > Pema.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Ordering and ranking", "advanced", "Five friends A, B, C, D and E sit in a row facing north. C is in the middle. A is immediately to the left of C. E is at the right end. B does not sit next to A. Who sits at the left end?", ["D", "B", "A", "E"], 0,
    "Seats 1–5 from the left: C = 3, A = 2, E = 5. B cannot be in seat 1 (next to A), so B = 4 and D = 1.", parent=(2010, "Four defenders, A, B, C and D"))
add(A, "Odd one out", "foundation", "Which is the odd one out?\n\n27, 64, 125, 150", ["150", "27", "64", "125"], 0,
    "27, 64 and 125 are cubes (3³, 4³, 5³); 150 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Odd one out", "foundation", "Which of these is the odd one out?", ["Dochula", "Wangchhu", "Mangdechhu", "Punatsangchhu"], 0,
    "Wangchhu, Mangdechhu and Punatsangchhu are rivers; Dochula is a mountain pass.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Percentages", "foundation", "A farmer sold 60% of his potatoes and had 480 kg left. How many kilograms did he have at first?", ["1,200 kg", "800 kg", "768 kg", "1,080 kg"], 0,
    "480 kg is the remaining 40%, so the total is 480 ÷ 0.4 = 1,200 kg.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "standard", "A salary of Nu. 30,000 rises by 10% and then by another 10%. What is the new salary?", ["Nu. 36,300", "Nu. 36,000", "Nu. 33,000", "Nu. 36,600"], 0,
    "30,000 × 1.1 = 33,000; 33,000 × 1.1 = Nu. 36,300.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "standard", "A shopkeeper sells a phone for Nu. 9,000 at a profit of 20%. What was the cost price?", ["Nu. 7,500", "Nu. 7,200", "Nu. 10,800", "Nu. 8,000"], 0,
    "Selling price = 120% of cost, so cost = 9,000 ÷ 1.2 = Nu. 7,500.")
add(A, "Rates and cost", "foundation", "Find the simple interest on Nu. 15,000 at 6% per year for 4 years.", ["Nu. 3,600", "Nu. 900", "Nu. 2,400", "Nu. 4,000"], 0,
    "15,000 × 6 × 4 ÷ 100 = Nu. 3,600.")
add(A, "Rates and cost", "standard", "Nu. 20,000 is invested at 5% per year, compounded yearly. What is the amount after 2 years?", ["Nu. 22,050", "Nu. 22,000", "Nu. 21,000", "Nu. 22,100"], 0,
    "20,000 × 1.05 = 21,000; 21,000 × 1.05 = Nu. 22,050.")
add(A, "Averages", "standard", "The average of five numbers is 18. If one of the numbers is 26, what is the average of the other four?", ["16", "18", "17", "15"], 0,
    "Total = 90; 90 − 26 = 64; 64 ÷ 4 = 16.", parent=(2011, "The average age of a group of 5 students"))
add(A, "Averages", "standard", "A batsman scores 45, 60, 30 and 65 runs in four matches. How many runs must he score in the fifth match to average 50?", ["50", "45", "55", "60"], 0,
    "He needs 5 × 50 = 250 in all; 45 + 60 + 30 + 65 = 200; 250 − 200 = 50.", parent=(2011, "The average age of a group of 5 students"))
add(A, "Ratio and proportion", "foundation", "The ratio of boys to girls in a school is 5 : 4. If there are 360 students, how many girls are there?", ["160", "200", "144", "180"], 0,
    "360 ÷ 9 = 40 per part; girls = 4 × 40 = 160.", parent=(2011, "There are 24 students in a class"))
add(A, "Ratio and proportion", "standard", "Two numbers are in the ratio 3 : 5 and their difference is 24. What is the larger number?", ["60", "40", "36", "45"], 0,
    "The difference is 2 parts = 24, so one part = 12; the larger number is 5 × 12 = 60.")
add(A, "Fractions", "foundation", "What is 3/8 of 2/3 of 960?", ["240", "320", "360", "180"], 0, "2/3 of 960 = 640; 3/8 of 640 = 240.", parent=(2010, "What is 1/4 of half of 1/5 of 200?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n7, 10, 16, 25, 37, ?", ["52", "49", "50", "55"], 0,
    "The differences are 3, 6, 9, 12, so the next is 15: 37 + 15 = 52.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 2 = 7\n4, 1 = 15\n5, 3 = 22\nthen 6, 2 = ?", ["34", "38", "32", "36"], 0,
    "Rule: square the first number and subtract the second. 9 − 2 = 7, 16 − 1 = 15, 25 − 3 = 22, so 36 − 2 = 34.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Letter series", "standard", "Which letter comes next in this series?\n\na  c  f  h  k  ?", ["m", "n", "l", "o"], 0,
    "The gaps alternate +2, +3: a→c (+2), c→f (+3), f→h (+2), h→k (+3), so k + 2 = m.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "foundation", "Which pair comes next in this series?\n\nAZ  BY  CX  DW  ?", ["EV", "EU", "FV", "EW"], 0,
    "The first letters go forward (A, B, C, D, E) and the second letters go back (Z, Y, X, W, V).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Coding", "standard", "If GASA is written as FZRZ, how is DAGANA written?", ["CZFZMZ", "EBHBOB", "CZFZNZ", "CYFZMZ"], 0,
    "Each letter moves one place back in the alphabet: D→C, A→Z, G→F, A→Z, N→M, A→Z.")
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nCalf is to cow as foal is to:", ["Horse", "Sheep", "Goat", "Yak"], 0,
    "A calf is a young cow; a foal is a young horse.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nThermometer is to temperature as weighing scale is to:", ["Weight", "Height", "Distance", "Time"], 0,
    "A thermometer measures temperature; a weighing scale measures weight.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters TOCRAR, you get the name of a:", ["Vegetable", "Country", "Bird", "Tool"], 0, "TOCRAR unscrambles to CARROT.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters NAPAJ, you get the name of a:", ["Country", "Fruit", "River", "Animal"], 0, "NAPAJ unscrambles to JAPAN.", parent=(2011, "If you unscramble the letters ITNKA"))
add(A, "Counting", "standard", "A committee of 2 is to be chosen from 6 officers. How many different committees are possible?", ["15", "30", "12", "36"], 0,
    "6 × 5 ÷ 2 = 15 (the order of choosing does not matter).", parent=(2010, "Five teams from Thimphu"))
add(A, "Directions", "foundation", "Pema faces east. She turns 90° anticlockwise and then turns 180°. Which direction is she facing now?", ["South", "North", "West", "East"], 0,
    "East, turned 90° anticlockwise, is north; turning 180° from north gives south.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "advanced", "What is the angle between the hour hand and the minute hand of a clock at 2:20?", ["50°", "40°", "60°", "70°"], 0,
    "Minute hand: 20 × 6° = 120°. Hour hand: 2 × 30° + 20 × 0.5° = 70°. 120° − 70° = 50°.", parent=(2010, "I am a time of the day"))
add(A, "Time and calendars", "standard", "If 5 March is a Tuesday, what day of the week is 31 March of the same year?", ["Sunday", "Saturday", "Monday", "Friday"], 0,
    "31 March is 26 days later; 26 = 3 weeks + 5 days; Tuesday + 5 days = Sunday.", parent=(2010, "I am a time of the day"))
add(A, "Logical reasoning", "standard", "Statements: Some officers are engineers. All engineers are graduates.\n\nConclusions:\nI. Some officers are graduates.\nII. All graduates are officers.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The officers who are engineers must be graduates, so I follows. Nothing says every graduate is an officer, so II does not.")
add(A, "Quantitative comparison", "advanced", "Compare Column A and Column B.\n\nColumn A: 2¹⁰\nColumn B: 10³", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "2¹⁰ = 1,024 and 10³ = 1,000, so Column A is greater.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))

# ======================= DATA INTERPRETATION (30) =======================
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b6-hydropower.png"
add(DI, "Bar charts", "foundation", B + "Which power plant generated less electricity in 2024 than in 2023?", ["Kurichhu", "Chhukha", "Tala", "Basochhu"], 0, "Kurichhu fell from 5 to 4 hundred GWh; the others rose.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How much electricity did the four plants generate altogether in 2024?", ["7,300 GWh", "6,700 GWh", "73 GWh", "7,000 GWh"], 0, "20 + 44 + 4 + 5 = 73 hundred GWh = 7,300 GWh.", image=IMG)
add(DI, "Bar charts", "standard", B + "By what percentage did Tala’s generation rise from 2023 to 2024?", ["10%", "4%", "9%", "11%"], 0, "(44 − 40) ÷ 40 × 100 = 10%.", image=IMG)
add(DI, "Bar charts", "standard", B + "About what percentage of the 2024 total came from Tala?", ["60%", "44%", "50%", "70%"], 0, "44 ÷ 73 × 100 ≈ 60%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "In 2024, what was the ratio of Chhukha’s generation to Basochhu’s?", ["4 : 1", "5 : 1", "1 : 4", "9 : 2"], 0, "20 : 5 = 4 : 1.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b6-rainfall.png"
add(DI, "Line charts", "foundation", L + "How much rain did Paro receive in the six months altogether?", ["550 mm", "530 mm", "500 mm", "600 mm"], 0, "40 + 90 + 170 + 140 + 80 + 30 = 550 mm.", image=IMG)
add(DI, "Line charts", "foundation", L + "In July, Gelephu’s rainfall was how many times Paro’s?", ["5 times", "4 times", "6 times", "8.5 times"], 0, "850 ÷ 170 = 5.", image=IMG)
add(DI, "Line charts", "foundation", L + "How much more rain fell in Gelephu than in Paro in August?", ["660 mm", "940 mm", "600 mm", "560 mm"], 0, "800 − 140 = 660 mm.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did Gelephu’s rainfall fall from September to October?", ["70%", "350%", "30%", "75%"], 0, "(500 − 150) ÷ 500 × 100 = 70%.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many of the six months did Paro receive more than 100 mm of rain?", ["2", "3", "1", "4"], 0, "Only July (170) and August (140).", image=IMG)
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b6-budget.png"
add(DI, "Pie charts", "foundation", P + "How much money is given to education?", ["Nu. 30 million", "Nu. 25 million", "Nu. 36 million", "Nu. 24 million"], 0, "25% of 120 million = Nu. 30 million.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the Health slice make?", ["72°", "20°", "60°", "90°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How much more is spent on roads than on agriculture?", ["Nu. 18 million", "Nu. 15 million", "Nu. 36 million", "Nu. 12 million"], 0, "30% − 15% = 15% of 120 million = Nu. 18 million.", image=IMG)
add(DI, "Pie charts", "standard", P + "If the budget rises to Nu. 150 million and the shares stay the same, how much will health get?", ["Nu. 30 million", "Nu. 24 million", "Nu. 20 million", "Nu. 35 million"], 0, "20% of 150 million = Nu. 30 million.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What is the ratio of spending on roads to spending on “Others”?", ["3 : 1", "1 : 3", "2 : 1", "4 : 1"], 0, "30% : 10% = 3 : 1.", image=IMG)
IMG = "/papers/soma/b6-saplings.png"
add(DI, "Bar charts", "foundation", B + "What percentage of all the saplings were planted by School C?", ["30%", "60%", "25%", "20%"], 0, "Total = 2,000; 600 ÷ 2,000 × 100 = 30%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the average number of saplings planted per school?", ["400", "450", "500", "350"], 0, "(450 + 300 + 600 + 250 + 400) ÷ 5 = 2,000 ÷ 5 = 400.", image=IMG)
add(DI, "Bar charts", "standard", B + "How many schools planted more saplings than the average?", ["2", "3", "1", "4"], 0, "The average is 400. Only A (450) and C (600) are above it; E is equal to it.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of saplings planted by School A to School D?", ["9 : 5", "5 : 9", "2 : 1", "9 : 4"], 0, "450 : 250 = 9 : 5.", image=IMG)
add(DI, "Bar charts", "standard", B + "If 20% of School B’s saplings died, how many survived?", ["240", "60", "280", "250"], 0, "20% of 300 = 60; 300 − 60 = 240.", image=IMG)
IMG = "/papers/soma/b6-cooperative.png"
add(DI, "Line charts", "foundation", L + "What was the cooperative’s profit (income minus expenditure) in 2022?", ["Nu. 4 lakh", "Nu. 32 lakh", "Nu. 2 lakh", "Nu. 6 lakh"], 0, "18 − 14 = Nu. 4 lakh.", image=IMG)
add(DI, "Line charts", "standard", L + "In which year was the profit the largest?", ["2023", "2024", "2022", "2020"], 0, "Profits: 2, 4, 1, 4, 6, 4. The largest is 6 in 2023.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the total profit over the six years?", ["Nu. 21 lakh", "Nu. 105 lakh", "Nu. 84 lakh", "Nu. 24 lakh"], 0, "2 + 4 + 1 + 4 + 6 + 4 = Nu. 21 lakh.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average yearly expenditure?", ["Nu. 14 lakh", "Nu. 15 lakh", "Nu. 17.5 lakh", "Nu. 13 lakh"], 0, "(10 + 11 + 13 + 14 + 16 + 20) ÷ 6 = 84 ÷ 6 = Nu. 14 lakh.", image=IMG)
add(DI, "Line charts", "foundation", L + "By what percentage did income rise from 2019 to 2024?", ["100%", "50%", "12%", "200%"], 0, "(24 − 12) ÷ 12 × 100 = 100%.", image=IMG)
TB = ("The table shows how many students sat and passed an examination in four schools (illustrative figures).\n\n"
      "| School | Sat | Passed |\n|---|---|---|\n| School A | 240 | 204 |\n| School B | 320 | 288 |\n| School C | 280 | 245 |\n| School D | 200 | 160 |\n\n")
add(DI, "Tables", "standard", TB + "Which school had the highest pass rate?", ["School B", "School A", "School C", "School D"], 0, "Pass rates: A 85%, B 90%, C 87.5%, D 80%.")
add(DI, "Tables", "foundation", TB + "How many students failed in the four schools altogether?", ["143", "133", "153", "897"], 0, "36 + 32 + 35 + 40 = 143.")
add(DI, "Tables", "advanced", TB + "What was the overall pass rate of the four schools (to two decimal places)?", ["86.25%", "85.63%", "87.50%", "88.00%"], 0, "Passed 897 out of 1,040 sat: 897 ÷ 1,040 × 100 = 86.25%.")
add(DI, "Tables", "foundation", TB + "How many more students passed in School B than in School D?", ["128", "120", "88", "40"], 0, "288 − 160 = 128.")
add(DI, "Tables", "standard", TB + "If School D’s pass rate had been 90%, how many more of its students would have passed?", ["20", "18", "40", "10"], 0, "90% of 200 = 180; 180 − 160 = 20.")

# ======================= DZONGKHA (30) — a Dzongkha speaker must check before publishing =======================
DZP = ("བརྡ་བསྐུལ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the notice and answer the question.)\n\n"
       "བརྡ་བསྐུལ།\n"
       "སློབ་གྲྭ་གི་ ལོ་བསྟར་རྩེད་འགྲན་འདི་ ཟླ་བ་བཅུ་གཅིག་པའི་ཚེས་ ༡༥ ལུ་ འགོ་བཙུགས་འོང་། "
       "སློབ་ཕྲུག་ཆ་མཉམ་ ནངས་པར་ ཆུ་ཚོད་ ༨ པ་ལུ་ རྩེད་ཐང་ཁར་ འཛོམས་དགོ། "
       "ཕ་མ་ཚུ་ཡང་ བལྟ་བར་ འབྱོན་ནི་ལུ་ གདན་འདྲེན་ཞུ་ནི་ཨིན། "
       "ཆར་པ་རྐྱབ་པ་ཅིན་ རྩེད་འགྲན་འདི་ ཉིནམ་གཅིག་ འགྱངས་འོང་།\n"
       "སློབ་དཔོན་ཆེན་པོ།\n\n")
for i, (s, en, o, a, exp) in enumerate([
    ("བརྡ་བསྐུལ་འདི་ ག་གིས་ བཏོན་ཡི་ག?", "Who issued this notice?", ["སློབ་དཔོན་ཆེན་པོ", "ཕ་མ", "སློབ་ཕྲུག", "རྫོང་བདག"], 0, "The notice is signed by the principal (སློབ་དཔོན་ཆེན་པོ)."),
    ("རྩེད་འགྲན་འདི་ ཚེས་ག་དེམ་ཅིག་ལུ་ འགོ་བཙུགས་འོང་ག?", "On which date will the sports meet start?", ["ཚེས་ ༡༥", "ཚེས་ ༡༠", "ཚེས་ ༡༡", "ཚེས་ ༢༥"], 0, "It starts on the 15th (ཚེས་ ༡༥) of the eleventh month."),
    ("སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ག་དེམ་ཅིག་ལུ་ འཛོམས་དགོཔ་སྨོ?", "At what time must the students gather?", ["ཆུ་ཚོད་ ༨ པ", "ཆུ་ཚོད་ ༧ པ", "ཆུ་ཚོད་ ༩ པ", "ཆུ་ཚོད་ ༡༠ པ"], 0, "Students must gather at 8 o’clock in the morning."),
    ("ཆར་པ་རྐྱབ་པ་ཅིན་ ག་ཅི་འབདཝ་སྨོ?", "What will happen if it rains?", ["རྩེད་འགྲན་ ཉིནམ་གཅིག་ འགྱངས་འོང", "རྩེད་འགྲན་ ཆ་མེད་གཏང་འོང", "རྩེད་འགྲན་ ཁྱིམ་ནང་ འབད་འོང", "ཕ་མ་ཚུ་ འོང་མི་ཆོག"], 0, "If it rains, the sports meet will be put off by one day."),
    ("བརྡ་བསྐུལ་འདི་གི་ དམིགས་དོན་ ག་ཅི་སྨོ?", "What is the main purpose of this notice?", ["རྩེད་འགྲན་གྱི་སྐོར་ བརྡ་སྤྲོད་ནི", "གུང་སེང་གི་སྐོར་ བརྡ་སྤྲོད་ནི", "སློབ་ཡོན་ ཞུ་ནི", "ཆོས་ཚན་གྱི་གྲུབ་འབྲས་ སྤེལ་ནི"], 0, "The whole notice gives the date, time and arrangements of the sports meet."),
], 1):
    add(DZ, "Comprehension", "foundation" if i < 5 else "standard", DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b6-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, h, wrong, en in [
    ("ལག་པ", "ཕྱག", ["ཞབས", "སྤྱན", "དབུ"], "hand"),
    ("མིག", "སྤྱན", ["སྙན", "ཞལ", "ཕྱག"], "eye"),
    ("རྣ་བ", "སྙན", ["སྤྱན", "ཤངས", "ཞབས"], "ear"),
    ("ཁ", "ཞལ", ["ཕྱག", "དབུ", "སྐུ"], "mouth, face"),
    ("སེམས", "ཐུགས", ["སྐུ", "གསུང", "ཞལ"], "mind"),
    ("ལུས", "སྐུ", ["ཐུགས", "ཕྱག", "སྤྱན"], "body"),
    ("མིང", "མཚན", ["གསུང", "སྐུ", "ཞལ"], "name"),
    ("ཞྭ་མོ", "དབུ་ཞྭ", ["ཕྱག་ཞྭ", "ཞབས་ཞྭ", "སྤྱན་ཞྭ"], "hat"),
]:
    add(DZ, "Honorific words (ཞེ་ས)", "foundation", f"“{w}” ཟེར་བའི་ཚིག་འདི་གི་ ཞེ་ས་ ག་ཅི་སྨོ?\n\n(Which is the honorific form of “{w}”?)", [h] + wrong, 0,
        f"“{w}” means {en}; its honorific (ཞེ་ས) is “{h}”.")
for w, o, wrong, en in [
    ("མཐོ", "དམའ", ["ཆེ", "རིང", "སྦོམ"], "high / low"),
    ("རིངམ", "ཐུང་ཀུ", ["སྦོམ", "ཆེཝ", "མཐོ"], "long / short"),
    ("གསརཔ", "རྙིངམ", ["ལེགས", "ཆུང་ཀུ", "དཀརཔོ"], "new / old"),
    ("དཀརཔོ", "ནགཔོ", ["དམརཔོ", "སེརཔོ", "སྔོནམ"], "white / black"),
    ("འོང", "འགྱོ", ["སྡོད", "ལོག", "བཞག"], "come / go"),
    ("སྐྱིད", "སྡུག", ["དགའ", "བདེ", "ལེགས"], "happiness / suffering"),
    ("ཕྱུགཔོ", "སྤྱང་ཀ", ["ཚོང་པ", "ཞིང་པ", "དཔོན"], "rich / poor"),
    ("ལྕི་བ", "ཡང་བ", ["སྦོམ་བ", "ཆེ་བ", "མཐུག་པ"], "heavy / light"),
]:
    add(DZ, "Opposites (འགལ་མིང)", "foundation", f"“{w}” ཟེར་བའི་ཚིག་འདི་གི་ འགལ་མིང་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
# Particles (ཚིག་ཕྲད) in the real-paper style (Dzongkha answers), replacing 9 easy word-meaning items (founder, 30 Nov).
RULE_G = {"གྱི": "after ན, ར, ལ and མ", "གི": "after ག and ང", "ཀྱི": "after བ, ད and ས"}
for a, b, ans, en in [
    ("སྨན་ཁང་", "སྨན་པ།", "གི", "the doctor of the hospital"),
    ("ཁྲིམས་", "དོན་ཚན།", "ཀྱི", "the articles of the law"),
    ("གནམ་", "གནས་སྟངས།", "གྱི", "the state of the weather"),
    ("རྫོང་ཁག་", "འགོ་དཔོན།", "གི", "the officials of the dzongkhag"),
    ("ཡུལ་ཁམས་", "དཔལ་འབྱོར།", "ཀྱི", "the economy of the country"),
]:
    opts, last = ["གི", "གྱི", "ཀྱི", "འི"], a.rstrip("་")[-1]
    add(DZ, "Particles (ཚིག་ཕྲད)", "standard",
        f"ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\n{a}______་{b}\n\n(Choose the correct genitive particle: “{en}”.)",
        opts, opts.index(ans),
        f"The genitive particle is written {ans} {RULE_G[ans]}. “{a.rstrip('་')}” ends in {last}, so: {a}{ans}་{b} "
        "(rule from The Grammar of Dzongkha, Tshering & van Driem 2019, ch. 4).")
RULE_E = {"གྱིས": "after ན, ར, ལ and མ", "གིས": "after ག and ང", "ཀྱིས": "after བ, ད and ས"}
for a, b, ans, en in [
    ("རྫོང་བདག་", "ཚོགས་འདུ་ འགོ་འདྲེན་འབད་ཡི།", "གིས", "The Dzongdag chaired the meeting."),
    ("ཁྲིམས་འདུན་", "ཐག་བཅད་ཡི།", "གྱིས", "The court gave its decision."),
    ("ཡབ་", "ལམ་སྟོན་ གནང་ཡི།", "ཀྱིས", "Father gave guidance."),
    ("ཨམ་", "ཇ་ བཙོས་ཡི།", "གྱིས", "Mother made tea."),
]:
    opts, last = ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], a.rstrip("་")[-1]
    add(DZ, "Particles (ཚིག་ཕྲད)", "standard",
        f"ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\n{a}______་{b}\n\n(Choose the correct ergative particle: “{en}”)",
        opts, opts.index(ans),
        f"The ergative particle follows the same spelling rule as the genitive: {ans} {RULE_E[ans]}. "
        f"“{a.rstrip('་')}” ends in {last}, so: {a}{ans}་{b} (The Grammar of Dzongkha, ch. 5).")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch6():
    from fractions import Fraction as F
    a, b = [18, 40, 5, 4], [20, 44, 4, 5]
    assert sum(b) == 73 and [y < x for x, y in zip(a, b)] == [False, False, True, False] and (44 - 40) / 40 == .1 and round(44 / 73 * 100) == 60 and 20 / 5 == 4
    p, g = [40, 90, 170, 140, 80, 30], [300, 600, 850, 800, 500, 150]
    assert sum(p) == 550 and 850 / 170 == 5 and 800 - 140 == 660 and (500 - 150) / 500 == .7 and sum(v > 100 for v in p) == 2
    assert 120 * .25 == 30 and 360 * .2 == 72 and round(120 * .15) == 18 and 150 * .2 == 30 and 30 / 10 == 3
    s = [450, 300, 600, 250, 400]
    assert sum(s) == 2000 and 600 / 2000 == .3 and sum(s) / 5 == 400 and sum(v > 400 for v in s) == 2 and F(450, 250) == F(9, 5) and 300 * .8 == 240
    inc, ex = [12, 15, 14, 18, 22, 24], [10, 11, 13, 14, 16, 20]
    pr = [x - y for x, y in zip(inc, ex)]
    assert pr == [2, 4, 1, 4, 6, 4] and pr[3] == 4 and pr.index(max(pr)) == 4 and sum(pr) == 21 and sum(ex) / 6 == 14 and (24 - 12) / 12 == 1
    t = {"A": (240, 204), "B": (320, 288), "C": (280, 245), "D": (200, 160)}
    assert max(t, key=lambda k: t[k][1] / t[k][0]) == "B" and sum(x - y for x, y in t.values()) == 143
    assert round(sum(y for _, y in t.values()) / sum(x for x, _ in t.values()) * 100, 2) == 86.25 and 288 - 160 == 128 and 200 * .9 - 160 == 20
    assert 40 - 15 + 1 == 26 and round(480 / .4) == 1200 and round(30000 * 1.1 * 1.1) == 36300 and round(9000 / 1.2) == 7500
    assert 15000 * 6 * 4 / 100 == 3600 and round(20000 * 1.05 ** 2) == 22050 and (90 - 26) / 4 == 16 and 250 - (45 + 60 + 30 + 65) == 50
    assert 360 // 9 * 4 == 160 and 24 // 2 * 5 == 60 and 960 * F(2, 3) * F(3, 8) == 240 and 37 + 15 == 52
    assert [x * x - y for x, y in [(3, 2), (4, 1), (5, 3), (6, 2)]] == [7, 15, 22, 34] and chr(ord("k") + 2) == "m"
    assert "".join(chr((ord(c) - 66) % 26 + 65) for c in "GASA") == "FZRZ" and "".join(chr((ord(c) - 66) % 26 + 65) for c in "DAGANA") == "CZFZMZ"
    assert sorted("TOCRAR") == sorted("CARROT") and sorted("NAPAJ") == sorted("JAPAN") and 6 * 5 // 2 == 15
    assert abs(20 * 6 - (2 * 30 + 20 * .5)) == 50 and (26 % 7) == 5 and 2 ** 10 > 10 ** 3
    days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
    assert days[(1 + 26) % 7] == "Sun"
    assert len(Q) == 120 and all(len(set(x["opts"])) == 4 for x in Q)
    from collections import Counter
    assert Counter(x["sec"] for x in Q) == {ENG: 30, APT: 30, DI: 30, DZ: 30}, Counter(x["sec"] for x in Q)
    assert len({x["stem"] for x in Q}) == 120


check_batch6()

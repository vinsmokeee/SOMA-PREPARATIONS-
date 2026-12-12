# PE batch 7 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a LETTER,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-7"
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
           "Ask people to listen to a list of twenty words and then write down as many as they can remember, and a curious "
           "pattern appears. Most people recall the first few words and the last few words well, but forget many of those in "
           "the middle. Psychologists call this the serial position effect.\n\n"
           "The first words are remembered because the listener has had time to repeat them silently, fixing them in long-term "
           "memory before the list grows crowded. The last words, by contrast, are still fresh: they sit in short-term memory, "
           "which holds only a handful of items for a few seconds. The middle words get neither advantage. They arrive too late "
           "to be rehearsed and too early to remain fresh.\n\n"
           "The effect has practical lessons. A student revising for an examination may do better with several short sessions "
           "than with one long one, because each session has its own beginning and end. A speaker who wants an audience to "
           "remember a point would be wise to make it at the start or the close of a talk, not bury it in the middle.\n\n")
PQ = [
    ("According to the passage, which words do most people forget?", ["Many of the words in the middle of the list", "The first few words", "The last few words", "Words they repeated silently"], 0,
     "People “recall the first few words and the last few words well, but forget many of those in the middle”."),
    ("Why are the first words of the list remembered?", ["The listener has time to repeat them, fixing them in long-term memory", "They are always the shortest words", "They stay in short-term memory", "They are heard twice"], 0,
     "“The listener has had time to repeat them silently, fixing them in long-term memory.”"),
    ("The word “rehearsed” in the second paragraph most nearly means", ["practised by repeating", "forgotten", "written down", "performed on a stage"], 0,
     "The middle words arrive too late to be repeated (rehearsed) silently."),
    ("Why does the author suggest several short revision sessions instead of one long one?", ["Each session has its own beginning and end, which are remembered best", "Short sessions are less tiring for the eyes", "Long sessions fill short-term memory with fresh words", "Examiners prefer students who study briefly"], 0,
     "“…because each session has its own beginning and end.” Beginnings and ends are where memory is strongest."),
    ("Which of the following is the best title for the passage?", ["Why the Middle Is Forgotten", "How to Write a Good Speech", "The History of Psychology", "Long-Term Memory and Old Age"], 0,
     "The whole passage explains the serial position effect: beginnings and ends are remembered, the middle is lost."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b7-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "If I ______ the answer, I would tell you.", ["knew", "know", "will know", "had been knowing"], 0,
    "A second conditional (an unreal present) uses the past tense in the if-clause: “If I knew…, I would…”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "She has not visited Paro ______ she was a child.", ["since", "for", "from", "until"], 0,
    "“Since” marks the point in time when a period began: since she was a child.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The football match was called ______ because of the heavy rain.", ["off", "out", "up", "in"], 0,
    "To call off means to cancel.")
add(ENG, "Grammar", "standard", FILL + "Karma is the ______ of the two brothers.", ["elder", "eldest", "most elder", "more eldest"], 0,
    "When only two people are compared, the comparative form is used: “the elder of the two”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", "Which of these sentences is grammatically correct?", ["Between you and me, the plan will not work.", "Between you and I, the plan will not work.", "Between I and you, the plan will not work.", "Between yourself and I, the plan will not work."], 0,
    "“Between” is a preposition, so it takes the object pronoun “me”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “eminent” and “imminent”?",
    ["Eminent means famous and respected; imminent means about to happen.", "Imminent means famous and respected; eminent means about to happen.", "Both mean about to happen.", "Both mean famous and respected."], 0,
    "An eminent scholar is well known; an imminent storm is about to arrive.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "advanced", "Which of the following usages of the word “sanguine” is correct?",
    ["Despite the long list of candidates, she remained sanguine about her chances.", "The sanguine road was full of potholes.", "He sanguined the documents before the meeting.", "The soup was too sanguine to eat."], 0,
    "Sanguine means hopeful and optimistic.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “misanthrope” mean?", ["A person who dislikes other people", "A person who loves animals", "A person who collects old books", "A person who cannot sleep"], 0,
    "A misanthrope dislikes and avoids humankind.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The old bridge is ______ and must be repaired before the monsoon.", ["dilapidated", "robust", "elegant", "spacious"], 0,
    "Dilapidated means in a state of disrepair because of age or neglect.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a place where bees are kept”.", ["Apiary", "Aviary", "Aquarium", "Granary"], 0,
    "An apiary keeps bees; an aviary keeps birds; an aquarium keeps fish; a granary stores grain.")

for sent, right, wrong, exp in [
    ("The minister gave a TERSE reply.", "brief", ["lengthy", "polite", "confusing"], "Terse means using few words."),
    ("The villagers proved RESILIENT after the flood.", "quick to recover", ["weak", "angry", "careless"], "Resilient people recover quickly from difficulty."),
    ("The officer’s claim was later REFUTED.", "proved wrong", ["confirmed", "repeated", "ignored"], "To refute is to prove a statement false."),
    ("Pema has a VORACIOUS appetite for books.", "eager and never satisfied", ["small", "strange", "careless"], "Voracious means wanting a great deal of something."),
    ("The engineers said the plan was FEASIBLE.", "workable", ["costly", "foolish", "secret"], "Feasible means possible to do."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("arrogant", "humble", ["proud", "haughty", "boastful"], "Arrogant means having too high an opinion of oneself."),
    ("conspicuous", "hidden", ["obvious", "striking", "visible"], "Conspicuous means easy to notice."),
    ("vague", "precise", ["unclear", "hazy", "uncertain"], "Vague means not clear or exact."),
    ("rigid", "flexible", ["stiff", "firm", "strict"], "Rigid means unable to bend or change."),
    ("expand", "contract", ["grow", "spread", "enlarge"], "To expand is to become larger; to contract is to become smaller."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("expand", "rigid") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a class of 35 students, Dechen is 9th from the top. What is her position from the bottom?", ["27th", "26th", "28th", "25th"], 0,
    "35 − 9 + 1 = 27th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Tashi is older than Pema but younger than Dorji. Kinley is older than Dorji. Sonam is the youngest of the five. Who is the oldest?", ["Kinley", "Dorji", "Tashi", "Sonam"], 0,
    "Kinley > Dorji > Tashi > Pema > Sonam.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "In an election, a candidate won 55% of the 4,800 votes cast. How many votes did she win?", ["2,640", "2,400", "2,160", "2,880"], 0,
    "55% of 4,800 = 0.55 × 4,800 = 2,640.", parent=(2010, "In a class of 125 students"))
add(A, "Percentages", "standard", "A number is increased by 20% and the result is then decreased by 25%. What is the overall change?", ["A decrease of 10%", "A decrease of 5%", "No change", "An increase of 5%"], 0,
    "1.20 × 0.75 = 0.90, so the number falls by 10%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "If 40% of a number is 64, what is 25% of the same number?", ["40", "16", "25.6", "48"], 0,
    "The number is 64 ÷ 0.4 = 160; 25% of 160 = 40.", parent=(2011, "3 is 80% of what number?"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nAB  DE  GH  JK  ?", ["MN", "LM", "NO", "KL"], 0,
    "Each pair starts three letters after the last pair started: A, D, G, J, M.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nY  W  T  P  ?", ["K", "L", "J", "M"], 0,
    "The letters go back by 2, 3, 4, then 5: P (16) − 5 = K (11).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n64, 32, 48, 24, 36, ?", ["18", "12", "54", "27"], 0,
    "The steps alternate: halve, then multiply by 1.5. 36 ÷ 2 = 18.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n1, 8, 27, 64, ?", ["125", "100", "81", "128"], 0,
    "These are cubes: 1³, 2³, 3³, 4³, so next is 5³ = 125.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n4, 3 = 19\n5, 2 = 27\n6, 4 = 40\nthen 7, 3 = ?", ["52", "46", "24", "58"], 0,
    "Rule: square the first number and add the second. 16 + 3 = 19, 25 + 2 = 27, 36 + 4 = 40, so 49 + 3 = 52.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nAuthor is to book as composer is to:", ["Music", "Paint", "Building", "Film"], 0,
    "An author creates a book; a composer creates music.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\n3 is to 27 as 5 is to:", ["125", "25", "15", "75"], 0,
    "27 = 3³, so the answer is 5³ = 125.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters OEHSR, you get the name of an:", ["Animal", "Fruit", "Country", "River"], 0,
    "OEHSR unscrambles to HORSE.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Logical puzzles", "standard", "A wall clock shows 3:15. What time does its reflection in a mirror appear to show?", ["8:45", "9:15", "3:45", "9:45"], 0,
    "For a mirror image, subtract the time from 12:00: 12:00 − 3:15 = 8:45.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Logical puzzles", "foundation", "A farmer had 15 cows. All but 7 of them died. How many cows are left?", ["7", "8", "15", "0"], 0,
    "“All but 7 died” means 7 did not die.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many squares of all sizes are there in a 3 × 3 grid of small squares?", ["14", "9", "10", "13"], 0,
    "Nine 1 × 1 squares, four 2 × 2 squares and one 3 × 3 square: 9 + 4 + 1 = 14.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A water tank is 2/3 full. After 40 litres are used, it is 1/6 full. How many litres does the full tank hold?", ["80", "60", "120", "240"], 0,
    "2/3 − 1/6 = 1/2 of the tank is 40 litres, so the full tank holds 80 litres.", parent=(2010, "What is 1/4 of half of 1/5 of 200?"))
add(A, "Ages", "advanced", "The ages of a father and his son are in the ratio 7 : 2. The father is 35. After how many years will the father be twice as old as his son?", ["15", "10", "5", "20"], 0,
    "The son is 10. 35 + x = 2(10 + x) gives x = 15.", parent=(2010, "Pema is sixteen years old"))
add(A, "Ratio and proportion", "foundation", "Pema, Dorji and Tashi share Nu. 6,000 in the ratio 1 : 2 : 3. How much more does Tashi get than Pema?", ["Nu. 2,000", "Nu. 3,000", "Nu. 1,000", "Nu. 4,000"], 0,
    "One part = 6,000 ÷ 6 = 1,000. Tashi gets 3,000 and Pema 1,000: a difference of Nu. 2,000.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: √144 + √25\nColumn B: √169", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "Column A = 12 + 5 = 17; Column B = 13. Column A is greater.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Early in the morning, Karma stands facing the rising sun. In which direction does his shadow point?", ["West", "East", "North", "South"], 0,
    "The sun rises in the east, so the shadow falls the other way: west.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "A night bus leaves at 9:50 PM and arrives at 5:25 AM the next morning. How long is the journey?", ["7 hours 35 minutes", "8 hours 25 minutes", "7 hours 25 minutes", "4 hours 25 minutes"], 0,
    "9:50 PM to 4:50 AM is 7 hours; 4:50 to 5:25 is 35 minutes.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following best describes the difference between a budget deficit and a budget surplus?",
    ["A deficit is when spending is more than income; a surplus is when income is more than spending.", "A deficit is when income is more than spending; a surplus is when spending is more than income.", "Both mean the budget is balanced.", "A deficit is a tax; a surplus is a loan."], 0,
    "A government runs a deficit when it spends more than it earns, and a surplus when it earns more than it spends.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "Which of the following best describes the difference between weather and climate?",
    ["Weather is the condition of the air over hours or days; climate is the average pattern over many years.", "Climate changes every hour; weather stays the same for years.", "Weather is only about rain; climate is only about temperature.", "They mean exactly the same thing."], 0,
    "Weather is short-term (today’s rain); climate is the long-term average of a place.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nThe arrow turns in the same way from one figure to the next. Which way will it point in Figure 5?",
    ["Straight down", "Down and to the left", "Straight up", "To the left"], 0,
    "The arrow turns 45° clockwise each time: up, up-right, right, down-right, so next is straight down.", image="/papers/soma/b7-arrows.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b7-hotel.png"
add(DI, "Bar charts", "foundation", B + "How many guests stayed at the hotel from January to June altogether?", ["1,140", "1,040", "1,200", "940"], 0, "120 + 100 + 210 + 300 + 260 + 150 = 1,140.", image=IMG)
add(DI, "Bar charts", "standard", B + "By what percentage did the number of guests rise from February to March?", ["110%", "210%", "52%", "11%"], 0, "(210 − 100) ÷ 100 × 100 = 110%.", image=IMG)
add(DI, "Bar charts", "standard", B + "In how many months was the number of guests above the six-month average?", ["3", "2", "4", "1"], 0, "Average = 1,140 ÷ 6 = 190. March (210), April (300) and May (260) are above it.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of guests in April to guests in February?", ["3 : 1", "1 : 3", "2 : 1", "3 : 2"], 0, "300 : 100 = 3 : 1.", image=IMG)
add(DI, "Bar charts", "standard", B + "About what percentage of all six months’ guests came in April?", ["26%", "30%", "21%", "33%"], 0, "300 ÷ 1,140 × 100 ≈ 26%.", image=IMG)
DT = "Study the distance–time graph of a taxi journey (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b7-taxi.png"
add(DI, "Distance–time graphs", "foundation", DT + "What was the taxi’s speed during the first hour?", ["40 km/h", "72 km/h", "32 km/h", "20 km/h"], 0, "40 km in 1 hour = 40 km/h.", image=IMG, parent=(2010, "A student walks to a bus stop"))
add(DI, "Distance–time graphs", "foundation", DT + "For how long did the taxi stop?", ["30 minutes", "1 hour", "15 minutes", "1½ hours"], 0, "The line is flat from 1 h to 1.5 h: 30 minutes.", image=IMG, parent=(2010, "A student walks to a bus stop"))
add(DI, "Distance–time graphs", "standard", DT + "What was the taxi’s speed after the stop?", ["32 km/h", "40 km/h", "36 km/h", "72 km/h"], 0, "It covered 72 − 40 = 32 km in 1 hour (1.5 h to 2.5 h).", image=IMG)
add(DI, "Distance–time graphs", "standard", DT + "What was the average speed for the whole journey, including the stop?", ["28.8 km/h", "36 km/h", "32 km/h", "24 km/h"], 0, "72 km ÷ 2.5 h = 28.8 km/h.", image=IMG)
add(DI, "Distance–time graphs", "advanced", DT + "How far from Thimphu was the taxi after 2 hours?", ["56 km", "48 km", "60 km", "64 km"], 0, "After the stop it travels at 32 km/h; by 2 h it has gone 0.5 h more: 40 + 16 = 56 km.", image=IMG)
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b7-travel.png"
add(DI, "Pie charts", "foundation", P + "How many students travel to school by bus?", ["180", "300", "90", "150"], 0, "30% of 600 = 180.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the Walk slice make?", ["162°", "45°", "135°", "180°"], 0, "45% of 360° = 162°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many more students walk than come by car?", ["180", "270", "90", "30"], 0, "45% − 15% = 30% of 600 = 180.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What is the ratio of students who walk to students who cycle?", ["9 : 2", "2 : 9", "4 : 1", "9 : 1"], 0, "45% : 10% = 9 : 2.", image=IMG)
TB = ("The table shows a household’s electricity use (illustrative figures). The charge is Nu. 2 per unit for the first "
      "100 units in a month and Nu. 3 per unit for every unit above 100.\n\n"
      "| Month | Jan | Feb | Mar | Apr |\n|---|---|---|---|---|\n| Units used | 220 | 250 | 180 | 150 |\n\n")
add(DI, "Tables", "standard", TB + "What was the electricity charge for January?", ["Nu. 560", "Nu. 440", "Nu. 660", "Nu. 520"], 0, "100 × 2 + 120 × 3 = 200 + 360 = Nu. 560.")
add(DI, "Tables", "foundation", TB + "How many units were used in the four months altogether?", ["800", "750", "850", "700"], 0, "220 + 250 + 180 + 150 = 800.")
add(DI, "Tables", "foundation", TB + "Between which two months did use fall the most?", ["February to March", "January to February", "March to April", "January to April"], 0, "Feb → Mar fell by 70; Mar → Apr by 30; Jan → Feb rose.")
add(DI, "Tables", "standard", TB + "What was the average monthly use?", ["200 units", "180 units", "215 units", "250 units"], 0, "800 ÷ 4 = 200 units.")
add(DI, "Tables", "standard", TB + "By about what percentage did use fall from January to April?", ["32%", "70%", "47%", "25%"], 0, "(220 − 150) ÷ 220 × 100 ≈ 31.8% ≈ 32%.")
add(DI, "Statistics basics", "foundation", "The marks of seven students are 12, 15, 11, 18, 15, 20 and 14. What is the median mark?", ["15", "14", "15.5", "12"], 0,
    "In order: 11, 12, 14, 15, 15, 18, 20. The middle (4th) value is 15.", parent=(2011, "Five friends played darts"))
add(DI, "Averages", "standard", "The mean of six numbers is 10. When one number, 20, is removed, what is the mean of the other five?", ["8", "10", "9", "6"], 0,
    "Total = 60; 60 − 20 = 40; 40 ÷ 5 = 8.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "advanced", "A student scores 70 in a test that counts for 40% of the final mark and 80 in a test that counts for 60%. What is her final mark?", ["76", "75", "74", "78"], 0,
    "0.4 × 70 + 0.6 × 80 = 28 + 48 = 76.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a town’s population changed every year from 2000 to 2020?", ["Line graph", "Pie chart", "Pictogram", "Venn diagram"], 0,
    "A line graph shows change over time most clearly.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a budget goes to each sector?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "A pie chart shows parts of a whole.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nHow many dots will Figure 5 have?", ["15", "14", "16", "12"], 0,
    "Each figure adds a new row with one more dot: 1, 3, 6, 10, so Figure 5 has 10 + 5 = 15.", image="/papers/soma/b7-dots.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension, 5 synonyms (མིང་གཞན), 5 antonyms (འགལ་ཟླ), 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("ཡི་གུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the letter and answer the question.)\n\n"
       "གུས་ཞབས་ཨ་པ་ལུ།\n"
       "ང་ བཀྲ་ཤིས་སྒང་ལུ་ བདེ་ཏོག་ཏོ་སྦེ་ སྡོད་དེ་ཡོདཔ་ཨིན། ཨ་པ་གི་ སྐུ་ཁམས་ཡང་ བཟང་པོ་ཨིན་པའི་ རེ་བ་ཡོད།\n"
       "ཟླ་བ་འདི་ནང་ ང་བཅས་རའི་ སློབ་གྲྭ་ནང་ ཤིང་འཛུགས་ཀྱི་ ལས་རིམ་ཅིག་ འགོ་འདྲེན་འབད་ཡི། སློབ་ཕྲུག་རེ་རེ་གིས་ ཤིང་ལྔ་རེ་ བཙུགས་ཡི།\n"
       "ད་ལོ་གི་ ཆོས་ཚན་ཡང་ ལེགས་ཤོམ་སྦེ་ ཐོབ་ཅི། ཨིན་རུང་ རྩིས་རིག་ནང་ ད་རུང་ ལཱ་ཤུགས་བསྐྱེད་དགོཔ་འདུག\n"
       "ཟླ་བ་བཅུ་གཉིས་པའི་ གུང་སེང་ནང་ ང་ ཁྱིམ་ལུ་ ལོག་འོང་། ཨ་ཞང་ལུ་ཡང་ ང་གི་ཁ་ལས་ བཀྲ་ཤིས་བདེ་ལེགས་ ཞུ་གནང་།\n"
       "བུ་ བསོད་ནམས།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཡི་གུ་འདི་ ག་གིས་ ག་ལུ་ བྲིས་ཡི་ག?", "Who wrote this letter, and to whom?", ["བསོད་ནམས་ཀྱིས་ ཨ་པ་ལུ", "ཨ་པ་གིས་ བསོད་ནམས་ལུ", "བསོད་ནམས་ཀྱིས་ ཨ་ཞང་ལུ", "སློབ་དཔོན་གྱིས་ བསོད་ནམས་ལུ"], 0, "Sonam (the son) wrote to his father (གུས་ཞབས་ཨ་པ་ལུ … བུ་ བསོད་ནམས).", "foundation"),
    ("སློབ་ཕྲུག་རེ་རེ་གིས་ ཤིང་ ག་དེམ་ཅིག་ བཙུགས་ཡི་ག?", "How many trees did each student plant?", ["ལྔ", "གསུམ", "བཅུ", "གཉིས"], 0, "Each student planted five trees (ཤིང་ལྔ་རེ).", "foundation"),
    ("བསོད་ནམས་ ག་ཅི་ནང་ ད་རུང་ ལཱ་ཤུགས་བསྐྱེད་དགོཔ་སྨོ?", "In what does Sonam still need to work harder?", ["རྩིས་རིག", "རྫོང་ཁ", "ཨིང་ལིཤ", "ཚན་རིག"], 0, "He says he still needs to work harder in mathematics (རྩིས་རིག).", "foundation"),
    ("བསོད་ནམས་ ནམ་ ཁྱིམ་ལུ་ ལོག་འོང་ག?", "When will Sonam come home?", ["ཟླ་བ་བཅུ་གཉིས་པའི་ གུང་སེང་ནང", "ཟླ་བ་དང་པའི་ནང", "ལོ་གསར་ནང", "ཚེས་བཅུ་ནང"], 0, "He will come home during the twelfth-month holidays.", "standard"),
    ("ཡི་གུ་འདི་ བྲི་མིའི་ དམིགས་དོན་ ག་ཅི་སྨོ?", "What is the main purpose of the letter?", ["སློབ་གྲྭའི་ གནས་ཚུལ་དང་ ཁྱིམ་ལུ་ ལོག་འོང་ནིའི་ གནས་ཚུལ་ སླབ་ནི", "ཨ་པ་ལུ་ དངུལ་ ཞུ་ནི", "སློབ་གྲྭ་ སོར་ནི་གི་ ཞུ་བ་ ཕུལ་ནི", "ཨ་ཞང་ལུ་ ཕྱག་ཞུ་ ཕུལ་ནི"], 0, "The letter gives school news and says when he will return home.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b7-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཉི་མ", "ཉིན་བྱེད", ["ཟླ་ཟེར", "སྐར་མ", "སྤྲིན་པ"], "sun"),
    ("ཤིང", "ལྗོན་ཤིང", ["རྩྭ", "རྡོ", "ཆུ་བོ"], "tree"),
    ("རྒྱལ་པོ", "མི་དབང", ["བློན་པོ", "དམངས", "དམག་མི"], "king"),
    ("གྲོགས་པོ", "ཆ་རོགས", ["དགྲ་བོ", "འགྲུལ་པ", "ཚོང་པ"], "friend"),
    ("ནད", "ན་ཚ", ["སྨན", "སྐྱིད་པོ", "ལུས་སྟོབས"], "illness"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཉི་མ་ ཤར་ཕྱོགས་ལས་ ཤར་ཏེ་ ______ ཕྱོགས་ལུ་ ནུབ་ཨིན།\n\n(Fill the blank with the opposite: “The sun rises in the east and sets in the ___.”)",
    ["ནུབ", "ལྷོ", "བྱང", "དབུས"], 0, "The opposite of ཤར (east) is ནུབ (west).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ རི་ཁར་ ཡར་ འཛེགས་ཏེ་ ______ ཆུ་ཁ་ལུ་ བབས་ཡི།\n\n(Fill the blank with the opposite: “He climbed UP the hill and came ___ to the river.”)",
    ["མར", "ཡར", "ཕར", "ནང"], 0, "The opposite of ཡར (up) is མར (down).")
for w, o, wrong, en in [
    ("བཟང་པོ", "ངན་པ", ["ལེགས་ཤོམ", "དྲང་པོ", "ཆེན་པོ"], "good / bad"),
    ("མང", "ཉུང", ["ཆེ", "སྦོམ", "རིང"], "many / few"),
    ("བྱིན", "ལེན", ["སྟེར", "བཞག", "སྤྲོད"], "give / take"),
]:
    add(DZ, "Antonyms", "foundation", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("སློབ་དཔོན་གྱིས་ སློབ་ཕྲུག་ཚུ་ལུ་ ལམ་སྟོན་ ______ ཡི།", "The teacher ___ guidance to the students.", ["གནང", "ཞུ", "ཕུལ", "བྱིན"],
     "A respected person giving something takes the honorific verb གནང. ཞུ and ཕུལ are humble verbs for oneself; བྱིན is plain."),
    ("ང་གིས་ བླམ་ལུ་ ཞུ་བ་ ______ ཡི།", "I ___ a request to the lama.", ["ཕུལ", "གནང", "བྱིན", "བཏང"],
     "Giving to a higher person takes the humble verb ཕུལ."),
    ("དཔོན་པོ་ ད་ལྟོ་ ཞལ་ལག་ ______ དོ།", "The officer is ___ (eating) a meal now.", ["བཞེས", "ཟ", "འཐུང", "ཞུ"],
     "With the honorific noun ཞལ་ལག the honorific verb བཞེས is used; ཟ is the plain verb."),
    ("ཨ་ཞང་ ཁ་ཙ་ ཐིམ་ཕུ་ལས་ ______ ཡི།", "Uncle ___ (came) from Thimphu yesterday.", ["བྱོན", "འོང", "ལྷོད", "ཡོང"],
     "For an elder the honorific verb བྱོན (came) is used."),
    ("ང་ ནངས་པ་ ལཱ་ཁང་ལུ་ ______ ནི་ཨིན།", "Tomorrow I will ___ (go) to the office.", ["འགྱོ", "བྱོན", "ཕེབས", "གཤེགས"],
     "Honorific verbs are never used for oneself, so the plain verb འགྱོ is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nས་གནས་______་གཞུང་།\n\n(Choose the correct genitive particle: “local government”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after བ, ད and ས. “ས་གནས” ends in ས, so: ས་གནས་ཀྱི་གཞུང་། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་ཞང་______་ང་ལུ་ དེབ་ཅིག་ བྱིན་ཡི།\n\n(Choose the correct ergative particle: “Uncle gave me a book.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “ཨ་ཞང” ends in ང, so: ཨ་ཞང་གིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཕྲད་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་ ཐིམ་ཕུ་ ______ འོང་ཡི།\n\n(Choose the correct particle: “I came FROM Thimphu.”)",
    ["ལས", "ལུ", "གི", "དང"], 0, "“From” is shown by the ablative particle ལས: ཐིམ་ཕུ་ལས་ འོང་ཡི།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “auspicious” is correct?)", ["བཀྲ་ཤིས", "བཀྲ་ཤེས", "བཀྲ་ཤིགས", "བཀྲཱ་ཤིས"], 0,
    "The correct spelling is བཀྲ་ཤིས (auspicious; also a name).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “student” is correct?)", ["སློབ་ཕྲུག", "སློབ་ཕྱུག", "སློབ་ཕྲུགས", "སློབ་འཕྲུག"], 0,
    "The correct spelling is སློབ་ཕྲུག (student).")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch7():
    from fractions import Fraction as F
    from collections import Counter
    h = [120, 100, 210, 300, 260, 150]
    assert sum(h) == 1140 and (210 - 100) / 100 == 1.1 and sum(v > sum(h) / 6 for v in h) == 3 and 300 / 100 == 3 and round(300 / 1140 * 100) == 26
    assert 40 / 1 == 40 and 1.5 - 1 == .5 and (72 - 40) / 1 == 32 and 72 / 2.5 == 28.8 and 40 + 32 * .5 == 56
    assert 600 * .3 == 180 and 360 * .45 == 162 and round(600 * .3) == 180 and F(45, 10) == F(9, 2)
    u = [220, 250, 180, 150]
    assert 100 * 2 + (220 - 100) * 3 == 560 and sum(u) == 800 and sum(u) / 4 == 200 and round((220 - 150) / 220 * 100) == 32
    falls = {"Jan-Feb": u[0] - u[1], "Feb-Mar": u[1] - u[2], "Mar-Apr": u[2] - u[3]}
    assert max(falls, key=falls.get) == "Feb-Mar"
    m = sorted([12, 15, 11, 18, 15, 20, 14]); assert m[3] == 15 and (60 - 20) / 5 == 8 and .4 * 70 + .6 * 80 == 76
    assert sum(range(1, 6)) == 15
    assert 35 - 9 + 1 == 27 and .55 * 4800 == 2640 and round(1.2 * .75, 2) == .9 and 64 / .4 * .25 == 40
    assert chr(ord("J") + 3) + chr(ord("K") + 3) == "MN" and chr(ord("P") - 5) == "K" and 36 / 2 == 18 and 5 ** 3 == 125
    assert [a * a + b for a, b in [(4, 3), (5, 2), (6, 4), (7, 3)]] == [19, 27, 40, 52] and sorted("OEHSR") == sorted("HORSE")
    assert (12 * 60) - (3 * 60 + 15) == 8 * 60 + 45 and 9 + 4 + 1 == 14 and 40 / (F(2, 3) - F(1, 6)) == 80
    assert 35 * 2 // 7 == 10 and 35 + 15 == 2 * (10 + 15) and 6000 // 6 * (3 - 1) == 2000 and 12 + 5 > 13
    assert (24 * 60 + 5 * 60 + 25) - (21 * 60 + 50) == 7 * 60 + 35
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en


check_batch7()

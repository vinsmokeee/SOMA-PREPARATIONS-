# PE batch 27 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on MEETING MINUTES,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the 2020 road-network pie (RGoB national report to the UN, 2022) and the 2023 paddy/potato bar chart (NSB IALC 2023; Business Bhutan) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-27"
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
           "We spend about a third of our lives asleep, yet for a long time scientists were not sure why. Sleep is not "
           "simply a rest for tired muscles; the brain stays busy all night. During deep sleep it sorts the day’s "
           "experiences, keeping what is useful and storing it as long-term memory. This is why a student who sleeps well "
           "after studying usually remembers more than one who stays up all night.\n\n"
           "Sleep also helps the body repair itself, and in children it is the time when much of the hormone that controls "
           "growth is released. Most adults need about seven to nine hours a night.\n\n"
           "People who regularly sleep too little find it harder to concentrate, make more mistakes and react more slowly. "
           "A tired driver, for example, can be as dangerous as one who has been drinking.\n\n")
PQ = [
    ("About how much of our lives do we spend asleep?", ["About a third", "About a half", "About a quarter", "About a tenth"], 0,
     "“We spend about a third of our lives asleep.”"),
    ("What does the brain do during deep sleep, according to the passage?", ["Sorts the day’s experiences and stores useful ones as memory", "Stops working completely", "Grows new muscles", "Forgets everything"], 0,
     "“During deep sleep it sorts the day’s experiences, keeping what is useful and storing it as long-term memory.”"),
    ("Why does a student who sleeps well after studying usually remember more?", ["Sleep helps store what was learnt as long-term memory", "Sleeping students study for longer", "Dreams repeat the lesson", "The body rests its muscles"], 0,
     "Deep sleep stores useful experiences “as long-term memory”."),
    ("How many hours of sleep do most adults need?", ["About seven to nine", "About four to five", "About ten to twelve", "Exactly six"], 0,
     "“Most adults need about seven to nine hours a night.”"),
    ("The word “concentrate” in the last paragraph most nearly means", ["focus their attention", "wake up", "drive fast", "make mistakes"], 0,
     "To concentrate is to focus one’s attention."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b27-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "advanced", FILL + "The committee ______ divided in their opinions about the new rule.", ["are", "is", "was", "has"], 0,
    "When the members act as individuals (“their opinions”), a collective noun takes a plural verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "It is high time we ______ home.", ["went", "go", "will go", "had gone"], 0,
    "“It is high time” is followed by the past simple.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "I would like ______ you a question.", ["to ask", "asking", "ask", "asked"], 0,
    "“Would like” is followed by the to-infinitive.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "He ran fast ______ he could catch the bus.", ["so that", "such that", "in case", "unless"], 0,
    "“So that” introduces a purpose.")
add(ENG, "Grammar", "foundation", FILL + "This is the ______ book I have ever read.", ["most interesting", "more interesting", "interestingest", "most interested"], 0,
    "“Ever” with a comparison of all books needs the superlative.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “persecute” and “prosecute”?",
    ["To persecute is to treat someone cruelly; to prosecute is to take legal action against someone.", "To prosecute is to treat cruelly; to persecute is to take legal action.", "Both mean to treat cruelly.", "Both mean to take legal action."], 0,
    "Minorities were persecuted; the thief was prosecuted in court.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “audible” is correct?",
    ["His voice was barely audible over the noise of the river.", "The audible mountain was covered in snow.", "She audibled the letter.", "The tea was audible and hot."], 0,
    "Audible means loud enough to be heard.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “omniscient” mean?", ["Knowing everything", "Present everywhere", "All-powerful", "Living forever"], 0,
    "Omni- means all; -scient relates to knowing.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The ______ of the new hospital is planned for next spring.", ["opening", "opinion", "option", "operation"], 0,
    "The opening of a building is when it starts to be used.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a book or document written by hand”.", ["Manuscript", "Manual", "Magazine", "Memorandum"], 0,
    "Old manuscripts are kept in many lhakhangs.")

for sent, right, wrong, exp in [
    ("Some mushrooms are LETHAL if eaten.", "deadly", ["tasty", "rare", "costly"], "Lethal means able to cause death."),
    ("She is PROFICIENT in three languages.", "skilled", ["poor", "interested", "new"], "Proficient means competent and skilled."),
    ("The people REVERE the memory of the Zhabdrung.", "deeply respect", ["forget", "doubt", "fear"], "To revere is to feel deep respect for."),
    ("There was AMPLE time to finish the paper.", "plenty of", ["too little", "no", "exact"], "Ample means more than enough."),
    ("The family lived on MEAGRE wages.", "very small", ["generous", "regular", "monthly"], "Meagre means lacking in quantity."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("famous", "unknown", ["well-known", "popular", "celebrated"], "A famous person is widely known; an unknown one is not."),
    ("strong", "weak", ["powerful", "sturdy", "tough"], "Strong and weak are opposites."),
    ("heavy", "light", ["weighty", "bulky", "solid"], "Heavy means of great weight; light means of little weight."),
    ("begin", "end", ["start", "open", "launch"], "To begin is to start; to end is to finish."),
    ("above", "below", ["over", "on top of", "higher than"], "Above means higher than; below means lower than."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("begin", "above") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Karma is 8th from the top and 19th from the bottom of his class. How many students are in the class?", ["26", "27", "25", "28"], 0,
    "8 + 19 − 1 = 26.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Five cars finished a race. The red car was ahead of the blue car. The green car was behind the blue car. The white car was ahead of the red car. The black car was last. Which car came second?", ["Red", "White", "Blue", "Green"], 0,
    "White, red, blue, green, black.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What percentage of 180 is 45?", ["25%", "45%", "20%", "40%"], 0,
    "45 ÷ 180 × 100 = 25%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "The price of rice rose from Nu. 50 to Nu. 60 a kilogram. What is the percentage increase?", ["20%", "10%", "16.7%", "60%"], 0,
    "10 ÷ 50 × 100 = 20%.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A machine fills 300 bottles in 15 minutes. How many bottles will it fill in one hour?", ["1,200", "900", "1,500", "4,500"], 0,
    "One hour is 4 × 15 minutes, so 4 × 300 = 1,200.")
add(A, "Rates and cost", "standard", "A shop offers “buy 3, get 1 free” on an item costing Nu. 120. How much do 8 items cost?", ["Nu. 720", "Nu. 960", "Nu. 840", "Nu. 600"], 0,
    "For every 4 items you pay for 3, so for 8 items you pay for 6: 6 × 120 = Nu. 720.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nC  G  K  O  ?", ["S", "R", "T", "Q"], 0,
    "Each letter is four places after the one before: O (15) + 4 = S (19).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nXA  WB  VC  ?", ["UD", "UC", "TD", "WD"], 0,
    "The first letter goes back (X, W, V, U) and the second goes forward (A, B, C, D).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 4, 8, 14, 22, ?", ["32", "30", "34", "28"], 0,
    "The differences are 2, 4, 6, 8, so the next is 10: 22 + 10 = 32.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n5, 10, 30, 120, ?", ["600", "480", "240", "720"], 0,
    "Multiply by 2, 3, 4, then 5: 120 × 5 = 600.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "standard", "If:\n3, 2 = 8\n4, 5 = 25\n6, 1 = 7\nthen 2, 7 = ?", ["21", "16", "14", "9"], 0,
    "Rule: multiply the numbers and add the second. 6 + 2 = 8, 20 + 5 = 25, 6 + 1 = 7, so 14 + 7 = 21.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nPen is to ink as car is to:", ["Fuel", "Road", "Driver", "Wheel"], 0,
    "A pen needs ink to work; a car needs fuel to run.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nTen is to decade as hundred is to:", ["Century", "Millennium", "Score", "Dozen"], 0,
    "A decade is ten years; a century is a hundred years.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters OMNAG, you get the name of a:", ["Fruit", "Bird", "River", "Tool"], 0,
    "OMNAG unscrambles to MANGO.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which is the odd one out: Monday, April, Friday, Sunday?", ["April", "Monday", "Friday", "Sunday"], 0,
    "April is a month; the others are days of the week.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All pens are pencils. All pencils are erasers.\n\nConclusions:\nI. All pens are erasers.\nII. Some erasers are pens.",
    ["Both follow", "Only conclusion I follows", "Only conclusion II follows", "Neither follows"], 0,
    "Pens are pencils and pencils are erasers, so all pens are erasers; so some erasers are pens.")
add(A, "Logical puzzles", "standard", "A family has four brothers, and each brother has one sister. How many children are in the family?", ["5", "8", "4", "6"], 0,
    "The four brothers share the same one sister: 4 + 1 = 5.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many vertices (corners) does a triangular prism have?", ["6", "5", "9", "3"], 0,
    "3 corners on each triangular end: 6.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "Which is greater: 5/7 or 7/10?", ["5/7", "7/10", "They are equal", "It cannot be told"], 0,
    "5/7 ≈ 0.714 and 7/10 = 0.7.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "60 litres of a drink are made from juice and water in the ratio 2 : 1. How much water is in it?", ["20 litres", "30 litres", "40 litres", "15 litres"], 0,
    "60 ÷ 3 = 20 litres per part; water is 1 part = 20 litres.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: the number of minutes in a week\nColumn B: 10,000", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "7 × 24 × 60 = 10,080 minutes.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Tshering faces west and turns 270° clockwise. Which direction is he facing now?", ["South", "North", "East", "West"], 0,
    "270° clockwise is the same as 90° anticlockwise; from west that is south.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "If 26 January is a Sunday, what day of the week is 2 February of the same year?", ["Sunday", "Saturday", "Monday", "Tuesday"], 0,
    "2 February is exactly 7 days after 26 January.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "What is the chemical formula of water?", ["H₂O", "CO₂", "O₂", "NaCl"], 0,
    "Water is two hydrogen atoms and one oxygen atom: H₂O.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nThe number of dots doubles each time. How many dots will Figure 5 have?",
    ["16", "10", "12", "32"], 0,
    "1, 2, 4, 8, so Figure 5 has 16.", image="/papers/soma/b27-doubling.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
R = "Study the pie chart (real figures; source: Royal Government of Bhutan, national report to the UN, 2022) and answer the question.\n\n"
IMG = "/papers/soma/b27-roads.png"
SRC = " Source: Royal Government of Bhutan, national report to the UN (2022), 2020 figures."
add(DI, "Pie charts", "standard", R + "About how many kilometres of farm roads were there?", ["About 11,200 km", "About 6,100 km", "About 2,750 km", "About 18,400 km"], 0, "61% of 18,355.62 ≈ 11,197 km." + SRC, image=IMG)
add(DI, "Pie charts", "standard", R + "About how many kilometres of national highway were there?", ["About 2,750 km", "About 1,500 km", "About 2,020 km", "About 11,200 km"], 0, "15% of 18,355.62 ≈ 2,753 km." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", R + "Farm roads were about how many times as long as national highways?", ["About 4 times", "About 2 times", "About 6 times", "About 10 times"], 0, "61 ÷ 15 ≈ 4.1." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", R + "What angle at the centre does the National highways slice make?", ["54°", "15°", "45°", "60°"], 0, "15% of 360° = 54°." + SRC, image=IMG)
C = "Study the bar chart (real figures; source: National Statistics Bureau, Agriculture and Livestock Census 2023) and answer the question.\n\n"
IMG = "/papers/soma/b27-crops.png"
SRC = " Sources: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023; Business Bhutan."
add(DI, "Bar charts", "foundation", C + "How many more tonnes of paddy than potato were produced?", ["3,055 t", "2,055 t", "3,155 t", "78,553 t"], 0, "40,804 − 37,749 = 3,055 t." + SRC, image=IMG)
add(DI, "Bar charts", "standard", C + "Potato production rose by 21% compared with the year before. About how much potato was produced the year before?", ["About 31,200 t", "About 29,800 t", "About 45,700 t", "About 37,700 t"], 0, "37,749 ÷ 1.21 ≈ 31,198 t." + SRC, image=IMG)
add(DI, "Bar charts", "standard", C + "Of the two crops together, about what percentage was paddy?", ["52%", "48%", "54%", "60%"], 0, "40,804 ÷ 78,553 × 100 ≈ 52%." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", C + "Paddy production fell by 0.6% compared with the year before. About how much paddy was produced the year before?", ["About 41,050 t", "About 40,560 t", "About 43,250 t", "About 38,350 t"], 0, "40,804 ÷ 0.994 ≈ 41,050 t." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b27-library.png"
add(DI, "Line charts", "foundation", L + "In which week were the fewest books borrowed?", ["Week 3", "Week 1", "Week 5", "Week 2"], 0, "40 books in Week 3.", image=IMG)
add(DI, "Line charts", "foundation", L + "How many books were borrowed in the six weeks altogether?", ["390", "380", "400", "370"], 0, "50 + 65 + 40 + 80 + 70 + 85 = 390.", image=IMG)
add(DI, "Line charts", "foundation", L + "What was the average number of books borrowed per week?", ["65", "70", "60", "75"], 0, "390 ÷ 6 = 65.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many weeks was the number borrowed above the average?", ["3", "2", "4", "1"], 0, "Average 65: Weeks 4 (80), 5 (70) and 6 (85). Week 2 equals it.", image=IMG)
add(DI, "Line charts", "foundation", L + "Between which two weeks was the largest rise?", ["Week 3 and Week 4", "Week 5 and Week 6", "Week 1 and Week 2", "Week 4 and Week 5"], 0, "Rises: +15, +40, +15. The largest is from 40 to 80.", image=IMG)
add(DI, "Line charts", "foundation", L + "What is the difference between the highest and the lowest weekly figures?", ["45", "40", "35", "50"], 0, "85 − 40 = 45.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Monthly water bill\n\n| Units used | Charge per unit |\n|---|---|\n| First 10 units | Nu. 5 |\n| Next 10 units (11–20) | Nu. 8 |\n| Every unit above 20 | Nu. 12 |\n\n")
add(DI, "Tables", "foundation", T + "What is the bill for 8 units?", ["Nu. 40", "Nu. 64", "Nu. 96", "Nu. 50"], 0, "8 × 5 = Nu. 40.")
add(DI, "Tables", "standard", T + "What is the bill for 15 units?", ["Nu. 90", "Nu. 75", "Nu. 120", "Nu. 110"], 0, "10 × 5 + 5 × 8 = 50 + 40 = Nu. 90.")
add(DI, "Tables", "standard", T + "What is the bill for 25 units?", ["Nu. 190", "Nu. 300", "Nu. 200", "Nu. 170"], 0, "50 + 80 + 5 × 12 = Nu. 190.")
add(DI, "Tables", "standard", T + "A family paid Nu. 130. How many units did it use?", ["20", "18", "22", "26"], 0, "First 10 units cost 50; the next 10 cost 80; 50 + 80 = 130, so 20 units.")
add(DI, "Statistics basics", "foundation", "What is the mode of 6, 2, 6, 3, 2 and 6?", ["6", "2", "3", "4"], 0,
    "6 appears three times.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "The mean of five numbers is 10. When the number 30 is removed, what is the mean of the other four?", ["5", "10", "8", "7.5"], 0,
    "Total 50 − 30 = 20; 20 ÷ 4 = 5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average temperature from Monday to Friday was 20 °C. From Monday to Thursday it was 19 °C. What was Friday’s temperature?", ["24 °C", "21 °C", "20 °C", "19 °C"], 0,
    "5 × 20 − 4 × 19 = 100 − 76 = 24 °C.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "A driver goes 90 km at 45 km/h and returns the same 90 km at 90 km/h. What is the average speed for the whole trip?", ["60 km/h", "67.5 km/h", "65 km/h", "55 km/h"], 0,
    "Time = 2 h + 1 h = 3 h for 180 km; 180 ÷ 3 = 60 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the temperature of a cup of tea falls as it cools over 30 minutes?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the heights of five mountains?", ["Bar chart", "Pie chart", "Scatter graph", "Distance–time graph"], 0,
    "Separate items are compared in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figure and answer the question.\n\nNumbers opposite each other in the circle follow the same rule. What is the missing number?", ["8", "6", "4", "10"], 0,
    "Opposite numbers add up to 10: 3 + 7, 4 + 6, so 2 + 8.", image="/papers/soma/b27-wheel.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (MEETING MINUTES), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ཚོགས་འདུའི་ གྲོས་ཆོད།\n"
       "ཟླ་ ༡༠ པའི་ ཚེས་ ༥ ལུ་ རྒེད་འོག་ ཚོགས་འདུ་ཅིག་ ཚོགས་ཡི། ཚོགས་འདུ་ནང་ མི་ ༤༥ ཞུགས་ཡི། ཚོགས་འདུ་གིས་ "
       "གྲོས་ཆོད་ གཉིས་ བཏོན་ཡི། དང་པ་ ཆུ་ཡུར་ གསརཔ་ཅིག་ བརྐོ་ནི། གཉིས་པ་ ལྷ་ཁང་ ཉམས་གསོ་ འབད་ནི། ལཱ་འདི་ཚུ་ "
       "ཟླ་ ༡༢ པ་ ཚུན་ཚོད་ མཇུག་བསྡུ་དགོ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཚོགས་འདུ་འདི་ ནམ་ ཚོགས་ཡི་ག?", "When was the meeting held?", ["ཟླ་ ༡༠ པའི་ ཚེས་ ༥", "ཟླ་ ༥ པའི་ ཚེས་ ༡༠", "ཟླ་ ༡༢ པའི་ ཚེས་ ༥", "ཟླ་ ༡༠ པའི་ ཚེས་ ༤༥"], 0, "On the 5th day of the 10th month.", "foundation"),
    ("ཚོགས་འདུ་ནང་ མི་ ག་དེམ་ཅིག་ ཞུགས་ཡི་ག?", "How many people attended?", ["༤༥", "༥", "༡༠", "༡༢"], 0, "45 people.", "foundation"),
    ("ཚོགས་འདུ་གིས་ གྲོས་ཆོད་ ག་དེམ་ཅིག་ བཏོན་ཡི་ག?", "How many decisions did the meeting make?", ["གཉིས", "ཅིག", "གསུམ", "ལྔ"], 0, "Two decisions.", "foundation"),
    ("གྲོས་ཆོད་ དང་པ་འདི་ ག་ཅི་སྨོ?", "What was the first decision?", ["ཆུ་ཡུར་ གསརཔ་ཅིག་ བརྐོ་ནི", "ལྷ་ཁང་ ཉམས་གསོ་ འབད་ནི", "ལམ་ གསརཔ་ བཟོ་ནི", "སློབ་གྲྭ་ བརྩིགས་ནི"], 0, "To dig a new irrigation channel.", "standard"),
    ("ལཱ་འདི་ཚུ་ ནམ་ཚུན་ མཇུག་བསྡུ་དགོཔ་སྨོ?", "By when must the work be finished?", ["ཟླ་ ༡༢ པ་ ཚུན་ཚོད", "ཟླ་ ༡༠ པ་ ཚུན་ཚོད", "ཟླ་ ༥ པ་ ཚུན་ཚོད", "ལོ་ ཅིག་ ཚུན་ཚོད"], 0, "By the 12th month.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b27-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཆུ་ཡུར", "ཡུར་བ", ["ཆུ་མིག", "ཟམ་པ", "ཞིང་ཁ"], "irrigation channel"),
    ("ཉམས་གསོ", "བཟོ་བཅོས", ["བཤིག་བཤོལ", "སྤྲོ་སྟོན", "ཕྱིར་འཐེན"], "repair, renovation"),
    ("ཡིད་ཚིམ", "བློ་ཚིམ", ["བློ་ཕམ", "ཁོང་ཁྲོ", "དོགས་པ"], "satisfaction"),
    ("དྲན་ཐོ", "ཟིན་ཐོ", ["གླུ་གཞས", "ལམ་ཡིག", "དཔེ་རིས"], "record, note"),
    ("ལས་འཆར", "འཆར་གཞི", ["ལས་རྟགས", "ལས་ཁུངས", "གླ་ཆ"], "plan, programme"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nམི་ ལ་ལུ་གིས་ གྲོས་ཆོད་ལུ་ མོས་མཐུན་ འབད་ཡི། ལ་ལུ་གིས་ ______ འབད་ཡི།\n\n(Fill the blank with the opposite: “Some people AGREED with the decision. Some ___ it.”)",
    ["ངོ་རྒོལ", "མོས་མཐུན", "རྒྱབ་སྐྱོར", "ཞབས་ཏོག"], 0, "The opposite of མོས་མཐུན (agree) is ངོ་རྒོལ (oppose).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསློབ་དཔོན་གྱིས་ ཀརྨ་ལུ་ བསྟོད་བསྔགས་ འབད་ཡི། པདྨ་ལུ་ ______ འབད་ཡི།\n\n(Fill the blank with the opposite: “The teacher PRAISED Karma. He ___ Pema.”)",
    ["སྨད་འཛུགས", "བསྟོད་བསྔགས", "གཟེངས་བསྟོད", "ཕན་ཐོགས"], 0, "The opposite of བསྟོད་བསྔགས (praise) is སྨད་འཛུགས (criticism, blame).")
for w, o, wrong, en in [
    ("ཕྱི་རོལ", "ནང་རོལ", ["ཕྱི་ཁ", "མཐའ་མ", "རྒྱབ་ཁ"], "external / internal"),
    ("ཆེ་ཤོས", "ཆུང་ཤོས", ["མཐོ་ཤོས", "ལེགས་ཤོས", "མང་ཤོས"], "largest / smallest"),
    ("ཡོངས་རྫོགས", "ཆ་ཤས", ["ག་ར", "ཧྲིལ་བུམ", "ཡོངས་ཁྱབ"], "whole / part"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ང་བཅས་ ཁ་ཙ་ རྒྱལ་པོ་ ______ ཡི།", "Yesterday we ___ (met) His Majesty.", ["མཇལ", "ཕྲད", "ཐུག", "བལྟ"],
     "Meeting a superior uses the humble verb མཇལ."),
    ("བླམ་གྱིས་ ______ གནང་ཡི།", "The lama gave a ___ (Dharma teaching).", ["གསུང་ཆོས", "ཆོས་བཤད", "སླབ", "ལབ"],
     "A lama's teaching is called གསུང་ཆོས (honorific)."),
    ("སློབ་དཔོན་ ______ ཁར་ བཞུགས་ཡི།", "The teacher sat on the ___ (seat).", ["བཞུགས་ཁྲི", "ཁྲི་གུ", "ས", "གདན་ཆ"],
     "A respected person's seat is called བཞུགས་ཁྲི (honorific)."),
    ("སློབ་དཔོན་གྱིས་ ______ ལེགས་ཤོམ་ གནང་ཡི།", "The teacher did the ___ (work) well.", ["ཕྱག་ལཱ", "ལཱ", "ལས་ཀ", "བྱ་བ"],
     "Work done by a respected person is called ཕྱག་ལཱ (honorific)."),
    ("ང་གིས་ ______ ལེགས་ཤོམ་ འབད་ཡི།", "I did the ___ (work) well.", ["ལཱ", "ཕྱག་ལཱ", "ཕྱག་ཞབས", "མཛད་པ"],
     "Honorific words are never used for oneself, so the plain word ལཱ is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆུ་ཡུར་______་ལཱ།\n\n(Choose the correct genitive particle: “the work on the irrigation channel”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “ཆུ་ཡུར” ends in ར, so: ཆུ་ཡུར་གྱི་ལཱ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདབང་ཕྱུག་______་ཆུ་ཡུར་ བརྐོས་ཡི།\n\n(Choose the correct ergative particle: “Wangchuk dug the channel.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “དབང་ཕྱུག” ends in ག, so: དབང་ཕྱུག་གིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་ ཁྱིམ་ལུ་ ལྷོད་ ______ ཆརཔ་ ཕབ་ཡི།\n\n(Choose the correct word: “WHEN I reached home, it rained.”)",
    ["པའི་སྐབས", "ནི་ཧེ་མ", "པ་ཅིན", "བཅིན"], 0, "“When (at the time that)” is shown by པའི་སྐབས: ལྷོད་པའི་སྐབས།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “gewog” (block) is correct?)", ["རྒེད་འོག", "རྒེད་ཨོག", "གེད་འོག", "རྒེད་འོགས"], 0,
    "Gewog is spelt རྒེད་འོག.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “meeting, assembly” is correct?)", ["ཚོགས་འདུ", "ཚོག་འདུ", "ཚོགས་འདུས", "ཚོགས་དུ"], 0,
    "Meeting is spelt ཚོགས་འདུ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch27():
    from collections import Counter
    from fractions import Fraction as F
    tot = 18355.62; sh = {"farm": 61, "nh": 15, "dz": 11, "other": 13}  # REAL (RGoB report to UN, 2020)
    assert sum(sh.values()) == 100 and round(tot * .61, -2) == 11200 and round(tot * .15) == 2753 and round(61 / 15, 1) == 4.1 and 360 * .15 == 54
    pd, pt = 40804, 37749  # REAL (NSB IALC 2023; Business Bhutan)
    assert pd - pt == 3055 and round(pt / 1.21, -2) == 31200 and round(pd / (pd + pt) * 100) == 52 and round(pd / .994, -1) == 41050
    w = [50, 65, 40, 80, 70, 85]; rises = [b - a for a, b in zip(w, w[1:])]
    assert w.index(min(w)) == 2 and sum(w) == 390 and sum(w) / 6 == 65 and sum(x > 65 for x in w) == 3 and rises.index(max(rises)) == 2 and rises.count(max(rises)) == 1 and 85 - 40 == 45
    def bill(u): return 5 * min(u, 10) + 8 * max(0, min(u, 20) - 10) + 12 * max(0, u - 20)
    assert bill(8) == 40 and bill(15) == 90 and bill(25) == 190 and bill(20) == 130 and bill(25) - bill(20) == 60
    assert Counter([6, 2, 6, 3, 2, 6]).most_common(1)[0][0] == 6 and (50 - 30) / 4 == 5 and 100 - 76 == 24 and 180 / 3 == 60 and 2 + 8 == 3 + 7 == 4 + 6 == 10 and 2 ** 4 == 16
    assert 8 + 19 - 1 == 26 and 45 / 180 == .25 and 10 / 50 == .2 and 4 * 300 == 1200 and 6 * 120 == 720
    assert chr(ord("O") + 4) == "S" and 22 + 10 == 32 and 120 * 5 == 600 and [a * b + b for a, b in [(3, 2), (4, 5), (6, 1), (2, 7)]] == [8, 25, 7, 21]
    assert sorted("OMNAG") == sorted("MANGO") and F(5, 7) > F(7, 10) and 60 // 3 == 20 and 7 * 24 * 60 == 10080 and (270 + 270) % 360 == 180
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 8


check_batch27()

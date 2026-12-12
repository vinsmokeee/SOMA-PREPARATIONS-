# PE batch 14 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on an INVITATION,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the 2024 election seats pie chart, the tourism 2019/2024/2025 table and their questions use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-14"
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
           "A popular claim says that the Great Wall of China is the only human-made structure that can be seen from the Moon. "
           "It is a striking idea, and it has appeared in textbooks and quiz books for decades. It is also wrong.\n\n"
           "The Moon is about 384,000 kilometres away. From that distance, astronauts reported that even whole continents "
           "looked small, and no single structure on Earth could be seen. Even from a low orbit of about 400 kilometres, the "
           "wall is very hard to pick out: it is long, but mostly only a few metres wide, and its stone and earth are much the "
           "same colour as the land around it. China’s first astronaut, Yang Liwei, said after his flight in 2003 that he had "
           "not been able to see it.\n\n"
           "Why, then, did the myth last so long? Partly because it was repeated by people who had never been to space, and "
           "partly because it flattered our sense of human achievement. A claim that is repeated often enough can begin to "
           "feel true.\n\n")
PQ = [
    ("What is the popular claim described in the passage?", ["The Great Wall is the only human-made structure visible from the Moon", "The Great Wall is the longest wall in the world", "Astronauts built part of the Great Wall", "The Moon can be seen from the Great Wall"], 0,
     "“A popular claim says that the Great Wall of China is the only human-made structure that can be seen from the Moon.”"),
    ("Why is the wall hard to see even from a low orbit?", ["It is narrow and much the same colour as the land around it", "It is hidden by clouds all year", "It is too short", "It has been pulled down"], 0,
     "“It is long, but mostly only a few metres wide, and its stone and earth are much the same colour as the land around it.”"),
    ("Who said that he had not been able to see the wall from space?", ["Yang Liwei", "A textbook writer", "An Apollo astronaut on the Moon", "A Chinese emperor"], 0,
     "“China’s first astronaut, Yang Liwei, said after his flight in 2003 that he had not been able to see it.”"),
    ("In the last paragraph, the myth “flattered our sense of human achievement”. This means it", ["made people feel proud of what humans have built", "made people feel ashamed", "proved that humans are weak", "made space travel seem easy"], 0,
     "To flatter is to please someone by making them feel important; the myth made human work seem grand."),
    ("What lesson does the last paragraph draw?", ["A false claim repeated often enough can start to feel true", "Astronauts always tell the truth", "Textbooks are never wrong", "The Moon is closer than people think"], 0,
     "“A claim that is repeated often enough can begin to feel true.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b14-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "Mathematics ______ my favourite subject.", ["is", "are", "were", "have been"], 0,
    "Names of subjects ending in -s (mathematics, physics, economics) take a singular verb.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "I prefer walking ______ driving.", ["to", "than", "from", "over"], 0,
    "“Prefer A to B”: I prefer walking to driving.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "Yesterday Dorji told me that he ______ busy.", ["was", "is", "will be", "has"], 0,
    "In reported speech after a past reporting verb, the present “am” becomes the past “was”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "Neither Pema ______ Dorji came to the party.", ["nor", "or", "and", "but"], 0,
    "“Neither” is paired with “nor”.")
add(ENG, "Grammar", "foundation", FILL + "The meeting has been postponed ______ next week.", ["until", "by", "since", "at"], 0,
    "Postponed until a later time.")

add(ENG, "Vocabulary", "foundation", "Which of the following makes a correct distinction between “weather” and “whether”?",
    ["“Weather” is the state of the air (rain, sun, wind); “whether” means “if”.", "“Whether” is the state of the air; “weather” means “if”.", "Both mean “if”.", "Both mean the state of the air."], 0,
    "I do not know whether the weather will be fine.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “redundant” is correct?",
    ["When the new machine arrived, the old typewriters became redundant.", "The redundant mountain was covered in snow.", "He redundanted the report twice.", "She was redundant with joy at the news."], 0,
    "Redundant means no longer needed or useful.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “insomnia” mean?", ["Being unable to sleep", "Sleeping too much", "Walking in one’s sleep", "Fear of the dark"], 0,
    "Insomnia is the inability to fall or stay asleep.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The rescue team worked ______ through the night to find the survivors.", ["tirelessly", "lazily", "rarely", "carelessly"], 0,
    "Tirelessly means with great effort and without stopping.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person who does not eat meat”.", ["Vegetarian", "Carnivore", "Herbivore", "Cannibal"], 0,
    "A vegetarian chooses not to eat meat; “herbivore” is used for animals.")

for sent, right, wrong, exp in [
    ("The committee’s decision was UNANIMOUS.", "agreed by everyone", ["agreed by most", "rejected", "delayed"], "Unanimous means with the agreement of all."),
    ("These documents are CONFIDENTIAL.", "secret", ["public", "old", "useless"], "Confidential means meant to be kept private."),
    ("The child was INQUISITIVE about everything in the dzong.", "curious", ["bored", "frightened", "careless"], "Inquisitive means eager to know and asking many questions."),
    ("The patient made a SWIFT recovery.", "quick", ["slow", "partial", "painful"], "Swift means happening quickly."),
    ("The team won a DECISIVE victory.", "clear and final", ["narrow", "lucky", "unfair"], "A decisive victory settles the result beyond doubt."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("accept", "reject", ["receive", "take", "approve"], "To accept is to agree to take; to reject is to refuse."),
    ("shallow", "deep", ["low", "thin", "flat"], "Shallow water is not deep."),
    ("freedom", "captivity", ["liberty", "independence", "release"], "Freedom is being free; captivity is being held."),
    ("praise", "criticise", ["admire", "honour", "applaud"], "To praise is to speak well of someone; to criticise is to find fault."),
    ("horizontal", "vertical", ["flat", "level", "straight"], "A horizontal line is level; a vertical line goes straight up."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("shallow", "horizontal") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "standard", "In a row of 50 students, Sonam is 20th from the left. Pema stands 3 places to his right. What is Pema’s position from the right?", ["28th", "27th", "30th", "23rd"], 0,
    "Pema is 23rd from the left, so 50 − 23 + 1 = 28th from the right.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "advanced", "Five houses stand in a row. The red house is at one end, and the blue house is next to it. The green house is in the middle. The yellow house is at the other end, and the white house is next to it. Counting from the red house, which house is fourth?", ["White", "Yellow", "Green", "Blue"], 0,
    "Order: red, blue, green, white, yellow. The fourth is white.", parent=(2010, "Four defenders, A, B, C and D"))
add(A, "Percentages", "foundation", "Last year a school had 400 students; this year it has 460. What is the percentage increase?", ["15%", "60%", "13%", "46%"], 0,
    "Increase = 60; 60 ÷ 400 × 100 = 15%.", parent=(2011, "The value of a company share drops"))
add(A, "Percentages", "standard", "A cricket team won 40% of its matches and drew 25%. It lost 14 matches. How many matches did it play?", ["40", "35", "56", "28"], 0,
    "It lost 100 − 40 − 25 = 35% of its matches; 14 ÷ 0.35 = 40.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "Three pens and two notebooks cost Nu. 130 altogether. One pen costs Nu. 10. What does one notebook cost?", ["Nu. 50", "Nu. 40", "Nu. 60", "Nu. 100"], 0,
    "3 × 10 = 30; 130 − 30 = 100 for two notebooks, so Nu. 50 each.")
add(A, "Rates and cost", "standard", "Nu. 6,000 is lent at 5% compound interest per year. How much interest is earned in 2 years?", ["Nu. 615", "Nu. 600", "Nu. 630", "Nu. 6,615"], 0,
    "6,000 × 1.05² = 6,615; interest = 6,615 − 6,000 = Nu. 615.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nE  H  K  N  ?", ["Q", "P", "R", "O"], 0,
    "Each letter is three places after the one before: N (14) + 3 = Q (17).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nBCD  FGH  JKL  ?", ["NOP", "MNO", "OPQ", "LMN"], 0,
    "Each group starts four letters after the last: B, F, J, N.", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n1, 5, 14, 30, 55, ?", ["91", "80", "86", "89"], 0,
    "The differences are 4, 9, 16, 25 (square numbers), so the next is 36: 55 + 36 = 91.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n50, 47, 41, 32, 20, ?", ["5", "8", "2", "10"], 0,
    "The differences are −3, −6, −9, −12, so the next is −15: 20 − 15 = 5.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n5, 2 = 3\n4, 3 = 5\n6, 2 = 4\nthen 7, 3 = ?", ["11", "10", "21", "14"], 0,
    "Rule: multiply the numbers and take away their sum. 10 − 7 = 3, 12 − 7 = 5, 12 − 8 = 4, so 21 − 10 = 11.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nLibrary is to books as orchard is to:", ["Fruit trees", "Farmers", "Baskets", "Seeds"], 0,
    "A library is a collection of books; an orchard is a collection of fruit trees.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nCaterpillar is to butterfly as tadpole is to:", ["Frog", "Fish", "Snake", "Lizard"], 0,
    "A caterpillar grows into a butterfly; a tadpole grows into a frog.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters NOHEY, you get the name of a:", ["Food", "Country", "Animal", "Colour"], 0,
    "NOHEY unscrambles to HONEY.", parent=(2011, "If you unscramble the letters ITNKA"))
add(A, "Odd one out", "foundation", "Which of these names is the odd one out?", ["Wangdue Phodrang", "Dochula", "Pelela", "Chelela"], 0,
    "Dochula, Pelela and Chelela are mountain passes; Wangdue Phodrang is a dzongkhag.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: No birds are mammals. All bats are mammals.\n\nConclusions:\nI. No bats are birds.\nII. Some birds are bats.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "Every bat is a mammal and no mammal is a bird, so no bat is a bird (I). II contradicts this.")
add(A, "Logical puzzles", "standard", "In a code, “blue” means “red”, “red” means “green” and “green” means “yellow”. In this code, what is the colour of fresh grass called?", ["Yellow", "Green", "Red", "Blue"], 0,
    "Grass is green, and in this code green is called “yellow”.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many times is the digit 7 written when all the numbers from 1 to 100 are written down?", ["20", "19", "10", "11"], 0,
    "As a units digit: 7, 17, …, 97 (10 times). As a tens digit: 70–79 (10 times). 77 counts twice. Total 20.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A tank is 1/4 full. After 30 litres are added, it is 5/8 full. How many litres does the full tank hold?", ["80", "120", "48", "60"], 0,
    "5/8 − 1/4 = 3/8 of the tank is 30 litres, so the full tank holds 80 litres.", parent=(2010, "What is 1/4 of half of 1/5 of 200?"))
add(A, "Ratio and proportion", "advanced", "Sonam’s and Pema’s salaries are in the ratio 4 : 5. If each gets a rise of Nu. 1,000, the ratio becomes 5 : 6. What is Sonam’s salary now (before the rise)?", ["Nu. 4,000", "Nu. 5,000", "Nu. 8,000", "Nu. 3,000"], 0,
    "(4k + 1,000) ÷ (5k + 1,000) = 5 ÷ 6 gives k = 1,000, so Sonam earns Nu. 4,000.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 1/2 + 1/3\nColumn B: 2/5", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "1/2 + 1/3 = 5/6 ≈ 0.83, while 2/5 = 0.4. (Adding the tops and bottoms, 2/5, is a common mistake.)", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Four friends stand at the four corners of a square field, each facing the centre. Dorji faces north. In which direction does the friend at the opposite corner face?", ["South", "North", "East", "West"], 0,
    "The friend opposite Dorji looks back across the centre towards him, so faces the opposite way: south.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A bus leaves at 10:40 AM and the journey takes 5 hours 45 minutes. When does it arrive?", ["4:25 PM", "3:25 PM", "4:15 PM", "5:25 PM"], 0,
    "10:40 + 5 h = 3:40 PM; + 45 min = 4:25 PM.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following best describes the difference between a constitutional monarchy and an absolute monarchy?",
    ["In a constitutional monarchy the monarch’s powers are set and limited by a constitution; in an absolute monarchy they are not.", "In an absolute monarchy there is always an elected parliament; in a constitutional monarchy there is none.", "They are the same.", "A constitutional monarchy has no monarch."], 0,
    "Bhutan became a democratic constitutional monarchy when its Constitution was adopted in 2008.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nWhat time will the clock in Figure 5 show?",
    ["7:00", "6:30", "7:30", "6:00"], 0,
    "The clocks show 1:00, 2:30, 4:00 and 5:30 — 1½ hours later each time — so Figure 5 shows 7:00.", image="/papers/soma/b14-clocks.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
PR = ("Study the pie chart (real figures; source: Election Commission of Bhutan) and answer the question.\n\n"
      "In the same general round, PDP won 54.98% of the votes and BTP won 45.02%. 326,775 of the 498,135 registered voters voted.\n\n")
IMG = "/papers/soma/b14-election.png"
SRC = " Source: Election Commission of Bhutan (general election results, January 2024); Al Jazeera; International IDEA."
add(DI, "Pie charts", "foundation", PR + "About what percentage of the 47 seats did PDP win?", ["64%", "55%", "47%", "70%"], 0, "30 ÷ 47 × 100 ≈ 63.8%." + SRC, image=IMG)
add(DI, "Pie charts", "standard", PR + "A party needs more than half of the 47 seats for a majority. How many more seats than this minimum did PDP win?", ["6", "7", "13", "4"], 0, "More than half of 47 means at least 24 seats; 30 − 24 = 6." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", PR + "By how many percentage points was PDP’s share of the votes greater than BTP’s?", ["9.96", "10.96", "13", "9.06"], 0, "54.98 − 45.02 = 9.96 percentage points." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", PR + "How many registered voters did not vote?", ["171,360", "161,360", "326,775", "181,360"], 0, "498,135 − 326,775 = 171,360." + SRC, image=IMG)
add(DI, "Pie charts", "standard", PR + "About what percentage of registered voters voted?", ["66%", "55%", "34%", "75%"], 0, "326,775 ÷ 498,135 × 100 ≈ 65.6%." + SRC, image=IMG)
TT = ("Study the table (real figures; sources: National Statistics Bureau; Department of Tourism) and answer the question.\n\n"
      "| Year | Tourist arrivals | Share from India |\n|---|---|---|\n| 2019 | 315,599 | about 73% |\n| 2024 | 145,065 | about 65% |\n| 2025 | 209,376 | about 62% |\n\n")
SRC = " Sources: NSB (2019 total); Department of Tourism, Tashel Melong 2025 (2025 total and the 2019 and 2025 shares); The Bhutanese (2024)."
add(DI, "Tables", "foundation", TT + "How many fewer tourists came in 2025 than in 2019?", ["106,223", "170,534", "64,311", "116,223"], 0, "315,599 − 209,376 = 106,223." + SRC)
add(DI, "Tables", "standard", TT + "Arrivals in 2025 were about what percentage of the 2019 level?", ["66%", "50%", "75%", "34%"], 0, "209,376 ÷ 315,599 × 100 ≈ 66%." + SRC)
add(DI, "Tables", "standard", TT + "About how many tourists came from India in 2019?", ["230,000", "315,000", "85,000", "200,000"], 0, "73% of 315,599 ≈ 230,400 ≈ 230,000." + SRC)
add(DI, "Tables", "advanced", TT + "Using the shares in the table, about how many fewer tourists came from India in 2025 than in 2019?", ["About 100,000", "About 50,000", "About 150,000", "About 10,000"], 0, "2019: 73% of 315,599 ≈ 230,400. 2025: 62% of 209,376 ≈ 129,800. Difference ≈ 100,600." + SRC)
add(DI, "Tables", "foundation", TT + "About what share of 2025 tourists came from countries other than India?", ["38%", "62%", "27%", "35%"], 0, "100% − 62% = 38%." + SRC)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b14-museum.png"
add(DI, "Bar charts", "foundation", B + "How many people visited the museum during the six days?", ["900", "840", "960", "800"], 0, "120 + 90 + 140 + 110 + 180 + 260 = 900.", image=IMG)
add(DI, "Bar charts", "foundation", B + "On how many days were there fewer visitors than the daily average?", ["4", "3", "2", "5"], 0, "Average = 900 ÷ 6 = 150. Monday, Tuesday, Wednesday and Thursday are below it.", image=IMG)
add(DI, "Bar charts", "standard", B + "By about what percentage did visitors rise from Friday to Saturday?", ["44%", "80%", "31%", "56%"], 0, "(260 − 180) ÷ 180 × 100 ≈ 44%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many more visitors came on Saturday than on Monday?", ["140", "120", "160", "260"], 0, "260 − 120 = 140.", image=IMG)
add(DI, "Bar charts", "standard", B + "What fraction of the week’s visitors came on Friday and Saturday together?", ["About half (49%)", "About a quarter", "About a third", "About three-quarters"], 0, "(180 + 260) ÷ 900 = 440 ÷ 900 ≈ 49%.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b14-temps.png"
add(DI, "Line charts", "foundation", L + "At what time was the temperature highest?", ["3 PM", "12 noon", "6 PM", "9 AM"], 0, "The highest point is 13 °C at 3 PM.", image=IMG)
add(DI, "Line charts", "foundation", L + "What was the difference between the highest and lowest temperatures?", ["11 °C", "13 °C", "9 °C", "10 °C"], 0, "13 − 2 = 11 °C.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two readings did the temperature rise the most?", ["9 AM and 12 noon", "6 AM and 9 AM", "12 noon and 3 PM", "3 PM and 6 PM"], 0, "Changes: +4, +6, +1, −5, −4. The largest rise (+6) is from 9 AM to 12 noon.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average of the six readings?", ["7.5 °C", "7 °C", "8 °C", "6.5 °C"], 0, "(2 + 6 + 12 + 13 + 8 + 4) ÷ 6 = 45 ÷ 6 = 7.5 °C.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the mode of 2, 4, 4, 5, 5, 5 and 6?", ["5", "4", "4.4", "6"], 0,
    "5 appears three times, more than any other number.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "The lowest temperatures on five winter nights were −3, 5, 8, −1 and 2 °C. What is the range?", ["11 °C", "5 °C", "8 °C", "13 °C"], 0,
    "Range = highest − lowest = 8 − (−3) = 11 °C.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of three numbers is 15, and the average of two other numbers is 20. What is the average of all five numbers?", ["17", "17.5", "18", "16"], 0,
    "Total = 3 × 15 + 2 × 20 = 45 + 40 = 85; 85 ÷ 5 = 17.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares Bhutan’s population in the 2005 and 2017 censuses?", ["Bar chart", "Scatter graph", "Pie chart", "Distance–time graph"], 0,
    "Two separate totals are compared side by side with bars.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows whether older cars sell for lower prices, using the age and price of 25 cars?", ["Scatter graph", "Pie chart", "Pictogram", "Bar chart of one car"], 0,
    "A scatter graph shows how two measurements are related.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nEach middle number is worked out from the four corner numbers in the same way. What is the middle number of Figure 4?", ["14", "28", "12", "16"], 0,
    "The middle number is half the sum of the four corners: (2+4+6+8) ÷ 2 = 10, (1+3+5+7) ÷ 2 = 8, (3+5+7+9) ÷ 2 = 12, so (4+6+8+10) ÷ 2 = 14.", image="/papers/soma/b14-corners.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (an INVITATION card), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("གདན་ཞུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the invitation and answer the question.)\n\n"
       "གདན་ཞུ།\n"
       "བཀྲ་ཤིས་བདེ་ལེགས།\n"
       "ང་བཅས་ཀྱི་ ཁྱིམ་གསར་ ཞུགས་སྟོན་གྱི་ རིམ་གྲོ་ ཟླ་བ་བཅུ་གཉིས་པའི་ཚེས་ ༡༥ ཉིནམ་ ཆུ་ཚོད་ ༡༠ པ་ལུ་ སྤ་རོ་ལུ་ འབད་ནི་ཨིན། "
       "ཁྱེད་ ཁྱིམ་ཚང་ ཆ་མཉམ་ ཕེབས་གནང་ ཟེར་ གདན་ཞུ་ ཕུལ་ནི་ཨིན། ཁྱེད་ཀྱི་ ཕེབས་ནི་ལུ་ རེ་བ་ བསྐྱེད་དེ་ཡོད།\n"
       "ཁྱིམ་བདག་ ཀརྨ་ཚེ་རིང་།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("གདན་ཞུ་འདི་ ག་ཅི་གི་ དོན་ལུ་ཨིན་ན?", "What is the invitation for?", ["ཁྱིམ་གསར་ ཞུགས་སྟོན", "གཉེན་སྟོན", "ཚེས་བཅུ", "ལོ་གསར"], 0, "It is for a housewarming (ཁྱིམ་གསར་ ཞུགས་སྟོན).", "foundation"),
    ("རིམ་གྲོ་ ཚེས་ ག་དེམ་ཅིག་ལུ་ཨིན་ན?", "On which date is the ceremony?", ["༡༥", "༡༢", "༡༠", "༥"], 0, "It is on the 15th (ཚེས་ ༡༥) of the twelfth month.", "foundation"),
    ("རིམ་གྲོ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ལུ་ འགོ་བཙུགས་ནི་ཨིན?", "At what time does the ceremony begin?", ["༡༠", "༡༥", "༡༢", "༨"], 0, "It begins at 10 o'clock (ཆུ་ཚོད་ ༡༠ པ).", "foundation"),
    ("རིམ་གྲོ་ ག་ཏེ་ འབད་ནི་ཨིན་ན?", "Where will the ceremony be held?", ["སྤ་རོ", "ཐིམ་ཕུ", "སྤུ་ན་ཁ", "ཧཱ"], 0, "It will be held in Paro (སྤ་རོ).", "foundation"),
    ("གདན་ཞུ་འདི་ ག་གིས་ ཕུལ་ཡི་ག?", "Who sent the invitation?", ["ཀརྨ་ཚེ་རིང", "སློབ་དཔོན་ཆེན་པོ", "རྫོང་བདག", "བླམ"], 0, "It is signed by the host, Karma Tshering (ཁྱིམ་བདག་ ཀརྨ་ཚེ་རིང).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b14-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("སློབ་ཕྲུག", "སློབ་མ", ["སློབ་དཔོན", "དྲུང་ཡིག", "ཞིང་པ"], "student"),
    ("སློབ་དཔོན", "དགེ་རྒན", ["སློབ་མ", "ཚོང་པ", "སྨན་པ"], "teacher"),
    ("སྨན་པ", "ཨེམ་ཆི", ["ཞིང་པ", "བཟོ་བ", "ཚོང་པ"], "doctor"),
    ("ཕན་ཐོགས", "ཁེ་ཕན", ["གནོད་པ", "ཉེན་ཁ", "སྐྱོན"], "benefit"),
    ("ཞི་བདེ", "ཞི་བ", ["འཁྲུག་ཆ", "དྲག་པོ", "ཁོང་ཁྲོ"], "peace"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཉིནམ་ འོད་ ཡོདཔ་ཨིན། ཉི་མ་ ནུབ་ཞིནམ་ལས་ ______ ཨིན།\n\n(Fill the blank with the opposite: “In the day there is LIGHT. After the sun sets it is ___.”)",
    ["མུན་ནག", "འོད", "ཉིམ་གུང", "གསལ་ཏོག་ཏོ"], 0, "The opposite of འོད (light) is མུན་ནག (darkness).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་གིས་ སྒོ་ ______ ཞིནམ་ལས་ ནང་ན་ ཛུལ་ཡི། ཤུལ་ལས་ སྒོ་ བསྡམས་ཡི།\n\n(Fill the blank with the opposite: “He ___ the door and went in. Then he CLOSED the door.”)",
    ["ཕྱེ", "བསྡམས", "བཙུགས", "བཏོན"], 0, "The opposite of བསྡམས (closed) is ཕྱེ (opened).")
for w, o, wrong, en in [
    ("ཨ་ནཱ", "ཨ་ཕི", ["ནཱ་ལུ", "ཨ་ཙི", "ཨ་ནཱ་ར"], "here / there"),
    ("ཡར་རྒྱས", "མར་ཉམས", ["གོང་འཕེལ", "ལེགས་ཤོམ", "ཡར་འཕེལ"], "progress / decline"),
    ("ཆེ་མཐོང", "ཁྱད་གསོད", ["གུས་ཞབས", "བརྩི་མཐོང", "ཞེ་ས"], "respect / contempt"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ང་བཅས་ཀྱིས་ བླམ་ ______ ཞུ་ཡི།", "We ___ (invited) the lama.", ["གདན་འདྲེན", "འབོད", "སྐད་བཏང", "ཁྲིད"],
     "Inviting a lama or other respected person takes the honorific གདན་འདྲེན་ཞུ."),
    ("ང་གིས་ རྫོང་བདག་ལུ་ ______ ཕུལ་ཡི།", "I offered a ___ (gift) to the Dzongdag.", ["ཕྱག་རྟེན", "བྱིན་རྒྱུ", "རྟགས་མ", "བཟའ་བཏུང"],
     "A gift offered to a respected person is called ཕྱག་རྟེན."),
    ("རྫོང་བདག་ ______ ཁར་ བཞུགས་ཡི།", "The Dzongdag sat on the ___ (seat).", ["བཞུགས་གདན", "སྡོད་གདན", "ཅོག་ཙེ", "ཁྲི་ཀུ"],
     "A respected person's seat is called བཞུགས་གདན (honorific)."),
    ("ང་གི་ ______ ཉི་ཤུ་ ཨིན།", "My ___ (age) is twenty.", ["ལོ", "དགུང་ལོ", "ཞབས་ལོ", "སྐུ་ལོ"],
     "Honorific words are never used for oneself, so the plain word ལོ is correct; དགུང་ལོ is used for elders."),
    ("ང་གིས་ བླམ་ལས་ དབང་ ______ ཡི།", "I ___ (received) an empowerment from the lama.", ["ཞུ", "གནང", "བཞེས", "ལེན"],
     "Receiving from a lama takes the humble verb ཞུ (དབང་ཞུ)."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆོས་འཁོར་______་དུས་ཆེན།\n\n(Choose the correct genitive particle: “the festival of the Dharma Wheel”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, ར, ལ and མ. “ཆོས་འཁོར” ends in ར, so: ཆོས་འཁོར་གྱི་དུས་ཆེན། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདབང་ཆེན་______་ཞིང་ཁ་ རྐོ་ཡི།\n\n(Choose the correct ergative particle: “Wangchen dug the field.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, ར, ལ and མ. “དབང་ཆེན” ends in ན, so: དབང་ཆེན་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཐིམ་ཕུ་དང་ སྤ་རོ་གི་ ______ ཆུ་ཟམ་ ཡོད།\n\n(Choose the correct word: “There is a bridge BETWEEN Thimphu and Paro.”)",
    ["བར་ན", "ནང་ན", "ཁར", "ལས"], 0, "“Between” is shown by བར་ན.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the greeting “Kuzuzangpo” is correct?)", ["སྐུ་གཟུགས་བཟང་པོ", "སྐུ་གཟུག་བཟང་པོ", "སྐུ་གཟུགས་བཟངས་པོ", "སྐུ་ཟུགས་བཟང་པོ"], 0,
    "The correct spelling is སྐུ་གཟུགས་བཟང་པོ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “school” is correct?)", ["སློབ་གྲྭ", "སློབ་གྲ", "སློབ་གྱྭ", "སློབས་གྲྭ"], 0,
    "The correct spelling is སློབ་གྲྭ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch14():
    from collections import Counter
    from fractions import Fraction as F
    assert 30 + 17 == 47 and round(30 / 47 * 100) == 64 and 30 - (47 // 2 + 1) == 6 and round(54.98 - 45.02, 2) == 9.96  # REAL (ECB)
    assert 498135 - 326775 == 171360 and round(326775 / 498135 * 100) == 66 and round(326775 / 498135 * 100, 1) == 65.6
    t19, t24, t25 = 315599, 145065, 209376  # REAL (NSB; Department of Tourism; The Bhutanese)
    assert t19 - t25 == 106223 and round(t25 / t19 * 100) == 66 and round(.73 * t19, -4) == 230000 and round((.73 * t19 - .62 * t25), -5) == 100000 and 100 - 62 == 38
    m = [120, 90, 140, 110, 180, 260]
    assert sum(m) == 900 and sum(v < 150 for v in m) == 4 and round((260 - 180) / 180 * 100) == 44 and 260 - 120 == 140 and round((180 + 260) / 900 * 100) == 49
    tp = [2, 6, 12, 13, 8, 4]; ch = [tp[i + 1] - tp[i] for i in range(5)]
    assert tp.index(max(tp)) == 3 and max(tp) - min(tp) == 11 and ch.index(max(ch)) == 1 and ch.count(max(ch)) == 1 and sum(tp) / 6 == 7.5
    assert Counter([2, 4, 4, 5, 5, 5, 6]).most_common(1)[0][0] == 5 and 8 - (-3) == 11 and (45 + 40) / 5 == 17 and (4 + 6 + 8 + 10) // 2 == 14
    assert 50 - 23 + 1 == 28 and 60 / 400 == .15 and round(14 / .35) == 40 and (130 - 30) / 2 == 50 and round(6000 * 1.05 ** 2) - 6000 == 615
    assert chr(ord("N") + 3) == "Q" and 55 + 36 == 91 and 20 - 15 == 5 and [a * b - (a + b) for a, b in [(5, 2), (4, 3), (6, 2), (7, 3)]] == [3, 5, 4, 11]
    assert sorted("NOHEY") == sorted("HONEY") and sum(str(n).count("7") for n in range(1, 101)) == 20 and 30 / (F(5, 8) - F(1, 4)) == 80
    k = 1000; assert F(4 * k + 1000, 5 * k + 1000) == F(5, 6) and F(1, 2) + F(1, 3) > F(2, 5)
    assert (10 * 60 + 40 + 5 * 60 + 45) == 16 * 60 + 25 and [(1 + 1.5 * i) for i in range(5)][-1] == 7
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 10


check_batch14()

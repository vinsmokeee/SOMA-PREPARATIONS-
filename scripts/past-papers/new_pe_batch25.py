# PE batch 25 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a THANK-YOU LETTER,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the population line (Census 2017; NSB projections 2025, 2047) and the 2025 males/females chart (NSB Socio-Economic Indicators Q2 2025) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-25"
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
           "On 29 May 1953, Edmund Hillary of New Zealand and Tenzing Norgay, a Sherpa climber, became the first people "
           "known to stand on the summit of Mount Everest. They were members of a large British expedition, and their "
           "success depended on hundreds of others who carried food, tents and oxygen bottles up the mountain in stages.\n\n"
           "The two men spent only about fifteen minutes at the top. Hillary took photographs, and Tenzing left small "
           "offerings of food in the snow. When they returned, both were honoured around the world, but for many years "
           "each refused to say which of them had stepped onto the summit first, insisting that they had reached it as a "
           "team.\n\n"
           "The height of Everest has been measured many times. The most recent official figure, announced jointly by "
           "China and Nepal in 2020, is 8,848.86 metres.\n\n")
PQ = [
    ("When did Hillary and Tenzing reach the summit of Everest?", ["29 May 1953", "29 May 1935", "1920", "2020"], 0,
     "“On 29 May 1953, Edmund Hillary … and Tenzing Norgay … became the first people known to stand on the summit.”"),
    ("According to the passage, why did their success depend on many others?", ["Hundreds of people carried supplies up the mountain in stages", "Others showed them a secret route", "Others had already reached the top", "Helicopters flew them most of the way"], 0,
     "“Their success depended on hundreds of others who carried food, tents and oxygen bottles.”"),
    ("How long did the two men stay at the summit?", ["About fifteen minutes", "About two hours", "A whole night", "About five minutes"], 0,
     "“The two men spent only about fifteen minutes at the top.”"),
    ("Why would neither man say who stepped onto the summit first?", ["They insisted they had reached it as a team", "They had forgotten", "The photographs were lost", "They were not allowed to tell"], 0,
     "“Each refused to say which of them had stepped onto the summit first, insisting that they had reached it as a team.”"),
    ("What is the most recent official height of Everest given in the passage?", ["8,848.86 metres", "8,848 metres", "8,488.86 metres", "8,886 metres"], 0,
     "“The most recent official figure … is 8,848.86 metres.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b25-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Either of the two roads ______ to the dzong.", ["leads", "lead", "are leading", "have led"], 0,
    "“Either” is singular, so the verb is “leads”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "My little brother is afraid ______ the dark.", ["of", "from", "with", "about"], 0,
    "The fixed phrase is “afraid of”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "She speaks English as fluently ______ her teacher.", ["as", "than", "like", "so"], 0,
    "Equal comparison uses “as … as”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The more you practise, ______ you become.", ["the better", "better", "the best", "more better"], 0,
    "The pattern is “the more …, the better …”.")
add(ENG, "Grammar", "foundation", FILL + "Let’s go for a walk, ______?", ["shall we", "will we", "don’t we", "do we"], 0,
    "After “Let’s …”, the question tag is “shall we?”.")

add(ENG, "Vocabulary", "advanced", "Which of the following makes a correct distinction between “canvas” and “canvass”?",
    ["Canvas is a strong cloth; to canvass is to ask people for votes or opinions.", "Canvass is a strong cloth; canvas means to ask for votes.", "Both mean a strong cloth.", "Both mean to ask for votes."], 0,
    "A painting on canvas; candidates canvass voters.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “cynical” is correct?",
    ["After many broken promises, the villagers were cynical about the new plan.", "The cynical river was calm.", "She cynicalled the letter.", "The cake was cynical and sweet."], 0,
    "Cynical means distrustful of people’s motives.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “altruism” mean?", ["Unselfish concern for others", "Love of high places", "Fear of strangers", "Pride in oneself"], 0,
    "An altruistic person helps others without thinking of reward.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The ______ was so thick that all flights from Paro were cancelled.", ["fog", "frog", "fig", "fork"], 0,
    "Thick fog makes it unsafe to fly.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "advanced", "Choose one word for: “a person whose bad habits cannot be corrected”.", ["Incorrigible", "Invincible", "Infallible", "Inevitable"], 0,
    "An incorrigible liar keeps lying despite every warning.")

for sent, right, wrong, exp in [
    ("The house had been VACANT for years.", "empty", ["crowded", "rented", "repaired"], "Vacant means not occupied."),
    ("The army recruits go through RIGOROUS training.", "strict and demanding", ["easy", "short", "boring"], "Rigorous means extremely thorough and strict."),
    ("A FEROCIOUS dog guarded the gate.", "fierce", ["sleepy", "small", "friendly"], "Ferocious means savagely fierce."),
    ("The road is NOTORIOUS for landslides.", "well known (for something bad)", ["safe", "new", "praised"], "Notorious means famous for something bad."),
    ("The dancers wore SPLENDID costumes.", "magnificent", ["torn", "plain", "borrowed"], "Splendid means very impressive."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("cruel", "kind", ["harsh", "brutal", "savage"], "Cruel means causing pain; kind means caring."),
    ("dangerous", "safe", ["risky", "unsafe", "harmful"], "Dangerous means likely to cause harm; safe means free from danger."),
    ("ugly", "beautiful", ["plain", "unpleasant", "hideous"], "Ugly and beautiful are opposites."),
    ("thick", "thin", ["wide", "heavy", "dense"], "A thick book has many pages; a thin one has few."),
    ("wise", "foolish", ["clever", "sensible", "learned"], "Wise means having good judgement; foolish means lacking it."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("ugly", "thick") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Among 48 students, Tenzin ranks 13th. How many students rank below him?", ["35", "36", "34", "13"], 0,
    "48 − 13 = 35.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "In a race, Kinley finished before Pema but after Tashi. Dorji finished after Pema. Who finished last?", ["Dorji", "Pema", "Kinley", "Tashi"], 0,
    "Tashi, Kinley, Pema, Dorji.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "A number is increased by 50% and the result is then decreased by 50%. What is the overall change?", ["25% decrease", "No change", "25% increase", "50% decrease"], 0,
    "1.5 × 0.5 = 0.75, so the number falls by 25%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "Of 800 voters in a gewog, 65% voted. How many did not vote?", ["280", "520", "350", "65"], 0,
    "35% of 800 = 280.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A printer prints 40 pages a minute. How long will it take to print 1,000 pages?", ["25 minutes", "40 minutes", "20 minutes", "4 minutes"], 0,
    "1,000 ÷ 40 = 25 minutes.")
add(A, "Rates and cost", "foundation", "If 8 m of cloth costs Nu. 960, how much do 5 m cost?", ["Nu. 600", "Nu. 480", "Nu. 640", "Nu. 120"], 0,
    "960 ÷ 8 = Nu. 120 per metre; 5 × 120 = Nu. 600.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nZ  W  S  N  ?", ["H", "I", "G", "J"], 0,
    "The letters go back by 3, 4, 5, then 6: N (14) − 6 = H (8).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nRTV  SUW  TVX  ?", ["UWY", "UVW", "VXZ", "UWX"], 0,
    "Each group moves one letter forward, keeping one-letter gaps: U _ W _ Y.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 5, 11, 23, 47, ?", ["95", "94", "71", "93"], 0,
    "Each term is doubled and 1 is added: 47 × 2 + 1 = 95.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n1, 3, 6, 10, 15, ?", ["21", "20", "18", "25"], 0,
    "The differences are 2, 3, 4, 5, so the next is 6: 15 + 6 = 21.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n9, 1 = 80\n7, 3 = 40\n6, 5 = 11\nthen 10, 4 = ?", ["84", "56", "60", "24"], 0,
    "Rule: (sum) × (difference). (9 + 1)(9 − 1) = 80, (7 + 3)(7 − 3) = 40, (6 + 5)(6 − 5) = 11, so (10 + 4)(10 − 4) = 84.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nHive is to bee as kennel is to:", ["Dog", "Horse", "Bird", "Cow"], 0,
    "A bee lives in a hive; a dog lives in a kennel.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nLungs are to breathing as stomach is to:", ["Digestion", "Hunger", "Food", "Eating utensils"], 0,
    "The lungs are used for breathing; the stomach is used for digestion.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters TIBRAB, you get the name of an:", ["Animal", "Fruit", "Instrument", "Ocean"], 0,
    "TIBRAB unscrambles to RABBIT.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which is the odd one out: triangle, circle, square, rectangle?", ["Circle", "Triangle", "Square", "Rectangle"], 0,
    "A circle has no straight sides; the others are polygons.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All rivers flow. Some rivers are long.\n\nConclusions:\nI. Some long things flow.\nII. All long things are rivers.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The long rivers flow, so some long things flow; nothing says all long things are rivers.")
add(A, "Logical puzzles", "advanced", "If 3 cats catch 3 mice in 3 minutes, how many cats are needed to catch 100 mice in 100 minutes?", ["3", "100", "33", "300"], 0,
    "Together the 3 cats catch 1 mouse a minute (3 mice in 3 minutes), so in 100 minutes the same 3 cats catch 100 mice.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "All the diagonals are drawn from one corner of a hexagon. How many triangles does this make inside the hexagon?", ["4", "6", "3", "5"], 0,
    "From one corner of an n-sided shape, the diagonals make n − 2 triangles: 6 − 2 = 4.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "What is 2¼ × 1⅓?", ["3", "2 1/12", "3 1/4", "2 1/3"], 0,
    "9/4 × 4/3 = 36/12 = 3.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "Two cars travel the same distance at 60 km/h and 80 km/h. What is the ratio of their times?", ["4 : 3", "3 : 4", "6 : 8", "1 : 2"], 0,
    "Time is inversely proportional to speed: 80 : 60 = 4 : 3.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: √81 + √16\nColumn B: √97", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "√81 + √16 = 9 + 4 = 13, while √97 is just under 10.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Early in the morning, Pema stands facing her own shadow. Which direction is behind her?", ["East", "West", "North", "South"], 0,
    "The morning Sun is in the east, so her shadow falls to the west. Facing west, the east is behind her.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "In a year that is not a leap year, what is the date 90 days after 1 January?", ["1 April", "31 March", "2 April", "30 March"], 0,
    "January 31 + February 28 + March 31 = 90 days, which brings us to 1 April.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "What is the smallest prime number?", ["2", "1", "3", "0"], 0,
    "2 is the smallest prime (and the only even prime); 1 is not prime.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nEach clock shows a time 1 hour 30 minutes after the one before. What time will the clock in Figure 5 show?",
    ["6:00", "5:30", "6:30", "7:00"], 0,
    "12:00, 1:30, 3:00, 4:30, so the next is 6:00.", image="/papers/soma/b25-clocks.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the line graph (real figures; source: National Statistics Bureau) and answer the question.\n\n"
IMG = "/papers/soma/b25-pop.png"
SRC = " Source: National Statistics Bureau (Census 2017; National Population Projection 2017-2047)."
add(DI, "Line charts", "foundation", G + "By how much did the population grow from the 2017 census to the 2025 projection?", ["56,898", "99,823", "66,898", "156,721"], 0, "784,043 − 727,145 = 56,898." + SRC, image=IMG)
add(DI, "Line charts", "foundation", G + "By how much is the population projected to grow from 2025 to 2047?", ["99,823", "56,898", "156,721", "89,823"], 0, "883,866 − 784,043 = 99,823." + SRC, image=IMG)
add(DI, "Line charts", "standard", G + "On average, by about how many people a year is the population projected to grow from 2025 to 2047?", ["About 4,500", "About 7,100", "About 10,000", "About 2,200"], 0, "99,823 ÷ 22 years ≈ 4,537." + SRC, image=IMG)
add(DI, "Line charts", "foundation", G + "The NSB also projects that the share of people aged 0–14 will fall from 26% to 17% over the projection period. By how many percentage points is it expected to fall?", ["9", "43", "17", "26"], 0, "26 − 17 = 9 percentage points." + SRC, image=IMG)
S = "Study the bar chart (real figures; source: National Statistics Bureau) and answer the question.\n\n"
IMG = "/papers/soma/b25-pop2025.png"
SRC = " Source: National Statistics Bureau, Socio-Economic Indicators Q2 2025 (National Population Projection 2017-2047)."
add(DI, "Bar charts", "foundation", S + "By how many are males projected to outnumber females in 2025?", ["31,283", "41,283", "30,283", "784,043"], 0, "407,663 − 376,380 = 31,283." + SRC, image=IMG)
add(DI, "Bar charts", "standard", S + "About what percentage of the projected 2025 population is male?", ["52%", "48%", "55%", "50%"], 0, "407,663 ÷ 784,043 × 100 ≈ 52%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", S + "About what percentage of the projected 2025 population is female?", ["48%", "52%", "45%", "50%"], 0, "376,380 ÷ 784,043 × 100 ≈ 48%." + SRC, image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b25-votes.png"
add(DI, "Pie charts", "foundation", P + "How many votes did Candidate A receive?", ["240", "200", "180", "400"], 0, "40% of 600 = 240.", image=IMG)
add(DI, "Pie charts", "foundation", P + "By how many votes did Candidate A beat Candidate B?", ["60", "10", "100", "40"], 0, "40% − 30% = 10% of 600 = 60.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does Candidate C’s slice make?", ["72°", "20°", "90°", "60°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many of the votes were valid?", ["540", "600", "60", "500"], 0, "90% of 600 = 540.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many votes did Candidates B and C receive together?", ["300", "250", "180", "120"], 0, "50% of 600 = 300.", image=IMG)
add(DI, "Pie charts", "standard", P + "What percentage of the valid votes did Candidate A receive?", ["About 44%", "40%", "36%", "About 48%"], 0, "240 ÷ 540 × 100 ≈ 44.4%.", image=IMG)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Temperatures on one day (°C)\n\n| Town | Highest | Lowest |\n|---|---|---|\n| P | 25 | 12 |\n| Q | 30 | 18 |\n| R | 18 | 4 |\n| S | 22 | 10 |\n\n")
add(DI, "Tables", "foundation", T + "Which town had the largest difference between its highest and lowest temperature?", ["R", "P", "Q", "S"], 0, "Differences: P 13, Q 12, R 14, S 12.")
add(DI, "Tables", "standard", T + "What was the average of the four highest temperatures?", ["23.75 °C", "24 °C", "23 °C", "25 °C"], 0, "(25 + 30 + 18 + 22) ÷ 4 = 95 ÷ 4 = 23.75 °C.")
add(DI, "Tables", "foundation", T + "Which town had the warmest lowest temperature?", ["Q", "P", "S", "R"], 0, "Q’s lowest was 18 °C.")
add(DI, "Tables", "foundation", T + "In how many towns was the lowest temperature above 10 °C?", ["2", "1", "3", "4"], 0, "P (12) and Q (18); S is exactly 10.")
add(DI, "Tables", "foundation", T + "What is the difference between the highest temperature in the table and the lowest temperature in the table?", ["26 °C", "14 °C", "12 °C", "20 °C"], 0, "30 − 4 = 26 °C.")
add(DI, "Statistics basics", "foundation", "What is the mode of 4, 9, 9, 1, 5, 9 and 1?", ["9", "1", "5", "4"], 0,
    "9 appears three times.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of the first five odd numbers (1, 3, 5, 7, 9)?", ["5", "25", "4.5", "6"], 0,
    "25 ÷ 5 = 5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "A batsman averages 40 runs after 10 tests. He scores 62 in the 11th test. What is his new average?", ["42", "51", "41", "44"], 0,
    "(400 + 62) ÷ 11 = 462 ÷ 11 = 42.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "standard", "The average of a, b and c is 10, and the average of a and b is 8. What is c?", ["14", "10", "12", "18"], 0,
    "a + b + c = 30 and a + b = 16, so c = 14.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "standard", "Which type of graph best shows whether fields with more rainfall give a higher rice yield (data from 20 fields)?", ["Scatter graph", "Pie chart", "Pictogram", "Single line graph"], 0,
    "A scatter graph shows the relationship between two measurements for each field.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares one student’s marks in five subjects?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Separate categories (subjects) are compared in a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figure and answer the question.\n\nEach pair of numbers follows the same rule. What is the missing number?", ["25", "10", "20", "15"], 0,
    "The second number is the square of the first: 3 → 9, 4 → 16, so 5 → 25.", image="/papers/soma/b25-pairs.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a THANK-YOU LETTER), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "བཀའ་དྲིན་ ཞུ་ཡིག།\n"
       "གུས་ཞབས་ སློབ་དཔོན་ལགས། ང་ སློབ་ཕྲུག་ ཚེ་རིང་ ཨིན། ལོ་ ༢༠༢༥ ལུ་ ང་ སློབ་རིམ་ ༡༢ པའི་ རྒྱུགས་ནང་ ཨང་ དང་པ་ "
       "ཐོབ་ཡི། འདི་ སློབ་དཔོན་གྱིས་ ཉིན་ལྟར་ ཕྱི་རུ་ ཆུ་ཚོད་ གཉིས་ཀྱི་རིང་ ང་ལུ་ སློབ་སྟོན་ གནང་མི་ལས་ བརྟེན་ཏེ་ "
       "ཐོབ་མི་ཨིན། ང་ ད་རིས་ ཤེར་གྲུབ་རྩེ་ མཐོ་རིམ་སློབ་གྲྭ་ལུ་ སློབ་སྦྱོང་ འབད་ནི་ལུ་ འགྱོཝ་ཨིན། སློབ་དཔོན་ལུ་ "
       "བཀའ་དྲིན་ཆེ། ཚེ་རིང་།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཡི་གུ་འདི་ ག་གིས་ བྲིས་ཡི་ག?", "Who wrote this letter?", ["ཚེ་རིང", "སློབ་དཔོན", "ཤེར་གྲུབ་རྩེ", "ཨ་ཞང"], 0, "Tshering wrote it.", "foundation"),
    ("ཡི་གུ་འདི་ ག་ལུ་ བྲིས་ཡི་ག?", "To whom is the letter written?", ["སློབ་དཔོན", "ཨ་པ", "ཆ་རོགས", "སློབ་ཕྲུག"], 0, "To the teacher (སློབ་དཔོན).", "foundation"),
    ("ཚེ་རིང་གིས་ ག་ཅི་ ཐོབ་ཡི་ག?", "What did Tshering achieve?", ["སློབ་རིམ་ ༡༢ པའི་ རྒྱུགས་ནང་ ཨང་ དང་པ", "ཞབས་ཏོག་ གཟེངས་རྟགས", "སློབ་དཔོན་གྱི་ ལཱ", "རྩེད་རིགས་ནང་ རྒྱལ་ཁ"], 0, "He came first in the Class 12 examination.", "standard"),
    ("སློབ་དཔོན་གྱིས་ ཉིན་ལྟར་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ སློབ་སྟོན་ གནང་ཡི་ག?", "For how many hours did the teacher teach him each day?", ["གཉིས", "ཅིག", "གསུམ", "བཅུ་གཉིས"], 0, "Two hours (ཆུ་ཚོད་ གཉིས) every evening.", "foundation"),
    ("ཚེ་རིང་ ད་རིས་ ག་ཏེ་ འགྱོཝ་ཨིན་ན?", "Where is Tshering going now?", ["ཤེར་གྲུབ་རྩེ་ མཐོ་རིམ་སློབ་གྲྭ", "ཐིམ་ཕུ་ སྨན་ཁང", "ཕྱི་རྒྱལ", "ཁྱིམ་ལུ"], 0, "To Sherubtse College to study.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b25-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("རྒྱུགས", "བརྟག་དཔྱད", ["སློབ་ཚན", "ངལ་གསོ", "གསོལ་སྟོན"], "examination, test"),
    ("དཔའ་བོ", "དཔའ་བཅན", ["སྡར་མ", "བླུན་པོ", "ཞན་པ"], "hero, brave person"),
    ("གཏམ་རྒྱུད", "སྒྲུང", ["གླུ", "ཡི་གུ", "བརྡ་ཁྱབ"], "story, tale"),
    ("སྐྱེད་ཚལ", "ལྡུམ་ར", ["ཞིང་ཁ", "ནགས་ཚལ", "ཐང"], "garden"),
    ("བསྟོད་བསྔགས", "གཟེངས་བསྟོད", ["སྨད་འཛུགས", "ཁ་ཉེས", "བརྙས་བཅོས"], "praise"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་གིས་ ཕྱི་ཁར་ ཞྭ་མོ་ གྱོན་ཡི། ཁྱིམ་ནང་ལུ་ ______ ཡི།\n\n(Fill the blank with the opposite: “He PUT ON a hat outside. Inside the house he ___ it.”)",
    ["ཕུད", "གྱོན", "བཀལ", "ཉོ"], 0, "The opposite of གྱོན (put on, wear) is ཕུད (take off).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀརྨ་ རྒྱུགས་ནང་ ཨང་ དང་པ་ ཐོབ་ཡི། པདྨ་ ཨང་ ______ ཐོབ་ཡི།\n\n(Fill the blank with the opposite: “Karma came FIRST in the exam. Pema came ___.”)",
    ["མཇུག་མ", "དང་པ", "གཉིས་པ", "བར་མ"], 0, "The opposite of དང་པ (first) is མཇུག་མ (last).")
for w, o, wrong, en in [
    ("མཐའ", "དབུས", ["ཟུར", "མཚམས", "ཕྱི"], "edge / centre"),
    ("བཟུང", "གཏང", ["འཛིན", "ལེན", "ཉར"], "hold / release"),
    ("ངོ་མ", "རྫུན་མ", ["དངོས་མ", "བདེན་པ", "ཡང་དག"], "real, genuine / fake"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་གྱིས་ ལེགས་ཤོམ་སྦེ་ ______ ཡི།", "The lama ___ (thought) carefully.", ["དགོངས", "མནོ", "བསམ", "ཤེས"],
     "For a lama, the honorific of མནོ/བསམ (think) is དགོངས."),
    ("སློབ་དཔོན་གྱིས་ ལན་ ______ ཡི།", "The teacher ___ (knew) the answer.", ["མཁྱེན", "ཤེས", "གོ", "ཐོབ"],
     "For a teacher, the honorific of ཤེས (know) is མཁྱེན."),
    ("ཨ་ཞང་གི་ ______ དཀརཔོ་ ཨིན།", "Uncle's ___ (hair) is white.", ["དབུ་སྐྲ", "སྐྲ", "མགོ", "སྤུ"],
     "For an elder, the honorific of སྐྲ (hair) is དབུ་སྐྲ."),
    ("སློབ་དཔོན་ ཆུ་ཚོད་ ༩ ལུ་ ______ ཡི།", "The teacher ___ (came) at 9 o'clock.", ["ཕེབས", "འོང", "ལྷོད", "ཐོན"],
     "For a teacher, the honorific of འོང (come) is ཕེབས."),
    ("ང་གིས་ ལན་ ______ ཡི།", "I ___ (knew) the answer.", ["ཤེས", "མཁྱེན", "དགོངས", "གསན"],
     "Honorific words are never used for oneself, so the plain word ཤེས is correct."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nགྲོང་ཁྱེར་______་ལམ།\n\n(Choose the correct genitive particle: “the city’s roads”.)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “གྲོང་ཁྱེར” ends in ར, so: གྲོང་ཁྱེར་གྱི་ལམ། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབསོད་ནམས་______་ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Sonam wrote a letter.”)",
    ["ཀྱིས", "གིས", "གྱིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after ད, བ and ས. “བསོད་ནམས” ends in ས, so: བསོད་ནམས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་ ཁ་ལག་ ཟ་ ______ རྒྱང་མཐོང་ བལྟ་ཡི།\n\n(Choose the correct word: “I watched TV WHILE eating.”)",
    ["བའི་བསྒང", "ཞིནམ་ལས", "ནི་ཧེ་མ", "པ་ཅིན"], 0, "“While doing” is shown by བའི་བསྒང: ཟ་བའི་བསྒང་།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the town name Gelephu is correct?)", ["དགེ་ལེགས་ཕུ", "དགེ་ལེག་ཕུ", "གེ་ལེགས་ཕུ", "དགེ་ལེགས་ཕུག"], 0,
    "Gelephu is spelt དགེ་ལེགས་ཕུ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the name of the national language, Dzongkha, is correct?)", ["རྫོང་ཁ", "རྫོང་ཁག", "ཛོང་ཁ", "རྫོངས་ཁ"], 0,
    "Dzongkha is spelt རྫོང་ཁ.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch25():
    from collections import Counter
    from fractions import Fraction as F
    p17, p25, p47 = 727145, 784043, 883866  # REAL (NSB)
    assert p25 - p17 == 56898 and p47 - p25 == 99823 and round((p47 - p25) / 22) == 4537 and 26 - 17 == 9
    m, f = 407663, 376380  # REAL (NSB 2025 projection)
    assert m + f == p25 and m - f == 31283 and round(m / p25 * 100) == 52 and round(f / p25 * 100) == 48
    assert 600 * .4 == 240 and 600 * .1 == 60 and 360 * .2 == 72 and 600 * .9 == 540 and 600 * .5 == 300 and round(240 / 540 * 100) == 44
    hi, lo = [25, 30, 18, 22], [12, 18, 4, 10]; d = [a - b for a, b in zip(hi, lo)]
    assert d.index(max(d)) == 2 and d.count(max(d)) == 1 and sum(hi) / 4 == 23.75 and lo.index(max(lo)) == 1 and sum(x > 10 for x in lo) == 2 and max(hi) - min(lo) == 26
    assert Counter([4, 9, 9, 1, 5, 9, 1]).most_common(1)[0][0] == 9 and sum([1, 3, 5, 7, 9]) / 5 == 5 and 462 / 11 == 42 and 30 - 16 == 14 and 5 ** 2 == 25
    assert 48 - 13 == 35 and 1.5 * .5 == .75 and 800 * .35 == 280 and 1000 / 40 == 25 and 960 / 8 * 5 == 600
    assert chr(ord("N") - 6) == "H" and 47 * 2 + 1 == 95 and 15 + 6 == 21 and [(a + b) * (a - b) for a, b in [(9, 1), (7, 3), (6, 5), (10, 4)]] == [80, 40, 11, 84]
    assert sorted("TIBRAB") == sorted("RABBIT") and 6 - 2 == 4 and F(9, 4) * F(4, 3) == 3 and F(80, 60) == F(4, 3) and 9 + 4 > 97 ** .5 and 31 + 28 + 31 == 90
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 7


check_batch25()

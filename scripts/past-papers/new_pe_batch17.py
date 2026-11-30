# PE batch 17 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a BIOGRAPHY,
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the election turnout line graph, the registered-voters table and their questions (plus one Aptitude item on Gelephu Mindfulness City) use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-17"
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
           "In 1796 the English doctor Edward Jenner took material from a cowpox sore on the hand of a milkmaid and scratched "
           "it into the arm of a young boy. Weeks later he exposed the boy to smallpox, and the boy did not fall ill. Jenner "
           "had shown that a mild infection could protect a person against a deadly one.\n\n"
           "Today we know why. When germs enter the body, the immune system makes antibodies and special white blood cells "
           "that recognise them. After the infection is defeated, some of these cells remain as “memory cells”. If the same "
           "germ returns, they recognise it at once and destroy it before it can cause serious illness. A vaccine trains the "
           "immune system in the same way, using a weakened or killed germ, or only a harmless part of it, so that the body "
           "builds this memory without suffering the disease.\n\n"
           "When enough people in a community are protected, a germ finds too few people to infect and cannot spread easily. "
           "This “herd immunity” also shields those who cannot be vaccinated, such as newborn babies.\n\n")
PQ = [
    ("What did Edward Jenner show?", ["A mild infection could protect a person against a deadly one", "Cowpox was more dangerous than smallpox", "Milkmaids could not catch any disease", "Smallpox could be cured with medicine"], 0,
     "“Jenner had shown that a mild infection could protect a person against a deadly one.”"),
    ("According to the passage, what do memory cells do?", ["Recognise a returning germ at once and destroy it", "Make the body feel tired", "Carry oxygen around the body", "Cause the disease to return"], 0,
     "“If the same germ returns, they recognise it at once and destroy it before it can cause serious illness.”"),
    ("The word “shields” in the last paragraph most nearly means", ["protects", "infects", "examines", "weakens"], 0,
     "Herd immunity protects those who cannot be vaccinated."),
    ("How does a vaccine train the immune system without causing the disease?", ["It uses a weakened or killed germ, or a harmless part of it", "It removes all germs from the body", "It gives the full disease in a small room", "It stops the body making antibodies"], 0,
     "A vaccine uses “a weakened or killed germ, or only a harmless part of it”."),
    ("What is “herd immunity”, as described in the passage?", ["Protection of a whole community when enough people are immune, so a germ cannot spread easily", "Immunity found only in cattle", "A vaccine for newborn babies", "The first vaccine made by Jenner"], 0,
     "When enough people are protected, “a germ finds too few people to infect and cannot spread easily”."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b17-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "Somebody ______ left the gate open again.", ["has", "have", "are", "were"], 0,
    "“Somebody” is singular, so it takes “has”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "advanced", FILL + "She would have won the race if she ______ not fallen.", ["had", "has", "have", "would"], 0,
    "An unreal past condition uses the past perfect: “if she had not fallen”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The film was so boring that we left ______ the interval.", ["during", "while", "since", "until"], 0,
    "“During” is followed by a noun (the interval); “while” is followed by a clause.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "Karma is one of the ______ students in the class.", ["brightest", "brighter", "bright", "most bright"], 0,
    "“One of the …” is followed by a superlative: the brightest.")
add(ENG, "Grammar", "foundation", FILL + "My father, ______ is a farmer, grows chillies in Punakha.", ["who", "which", "whom", "whose"], 0,
    "“Who” is the subject pronoun for a person.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “allusion” and “illusion”?",
    ["An allusion is an indirect reference to something; an illusion is a false idea or appearance.", "An illusion is an indirect reference; an allusion is a false appearance.", "Both mean a false appearance.", "Both mean a reference."], 0,
    "The speech made an allusion to an old story; the mirage was an illusion.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “versatile” is correct?",
    ["She is a versatile player who can play in any position.", "The versatile river was frozen.", "He versatiled the plan quickly.", "The tea was too versatile to drink."], 0,
    "Versatile means able to do many different things well.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “insectivore” mean?", ["An animal or plant that eats insects", "An animal that eats only grass", "A person who studies insects", "An insect that eats plants"], 0,
    "Many birds and bats are insectivores.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The official gave an ______ answer that avoided the question completely.", ["evasive", "direct", "honest", "accurate"], 0,
    "Evasive means avoiding giving a clear answer.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “the study of ancient remains such as old tools and buildings”.", ["Archaeology", "Anthropology", "Geology", "Astrology"], 0,
    "Archaeology studies the past through objects people left behind.")

for sent, right, wrong, exp in [
    ("The witness gave a PLAUSIBLE explanation.", "believable", ["strange", "angry", "long"], "Plausible means seeming reasonable or likely."),
    ("The flood RAVAGED the valley.", "badly damaged", ["watered", "cleaned", "crossed"], "To ravage is to cause severe damage."),
    ("The trader was SHREWD in his dealings.", "clever and sharp", ["foolish", "dishonest", "slow"], "Shrewd means having sharp practical judgement."),
    ("After the festival, the crowd DISPERSED quickly.", "scattered", ["gathered", "cheered", "waited"], "To disperse is to go off in different directions."),
    ("The new officer was AMIABLE to everyone.", "friendly", ["rude", "strict", "silent"], "Amiable means pleasant and friendly."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("export", "import", ["send", "ship", "sell"], "Exports leave a country; imports come into it."),
    ("multiply", "divide", ["increase", "double", "add"], "Multiplying and dividing are opposite operations."),
    ("punish", "reward", ["penalise", "fine", "discipline"], "To punish is to make someone suffer for wrongdoing; to reward is to give something for good conduct."),
    ("timid", "bold", ["shy", "nervous", "fearful"], "Timid means lacking courage."),
    ("attack", "defend", ["strike", "raid", "charge"], "To attack is to act against; to defend is to protect against an attack."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("export", "multiply") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 45 children, Pema is 18th from the right. What is her position from the left?", ["28th", "27th", "29th", "26th"], 0,
    "45 − 18 + 1 = 28th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Karma is the oldest of Dawa, Karma, Sonam and Tashi. Tashi is older than Sonam but younger than Dawa. Who is the youngest?", ["Sonam", "Tashi", "Dawa", "Karma"], 0,
    "Karma > Dawa > Tashi > Sonam.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "A shop gives 25% off a price, and then a further 10% off the reduced price. What is the total discount?", ["32.5%", "35%", "30%", "27.5%"], 0,
    "0.75 × 0.90 = 0.675 of the price is paid, so the discount is 32.5%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "advanced", "The planned Gelephu Mindfulness City covers about 1,000 km², which news reports describe as about 2.5% of Bhutan. By these figures, roughly how large is Bhutan?", ["About 40,000 km²", "About 25,000 km²", "About 4,000 km²", "About 400,000 km²"], 0,
    "1,000 ÷ 0.025 = 40,000 km² (Bhutan's actual area is a little under this). Sources: CNBC; The Diplomat.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A tap fills a 600-litre tank in 40 minutes. How long will it take to fill a 900-litre tank at the same rate?", ["60 minutes", "50 minutes", "80 minutes", "45 minutes"], 0,
    "600 ÷ 40 = 15 litres a minute; 900 ÷ 15 = 60 minutes.")
add(A, "Rates and cost", "standard", "Find the simple interest on Nu. 12,000 at 5% per year for 18 months.", ["Nu. 900", "Nu. 600", "Nu. 1,080", "Nu. 1,800"], 0,
    "12,000 × 5 × 1.5 ÷ 100 = Nu. 900.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nZ  U  P  K  ?", ["F", "G", "E", "H"], 0,
    "Each letter is five places before the one before: K (11) − 5 = F (6).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which group of letters comes next in the series?\n\nABD  CDF  EFH  ?", ["GHJ", "GHI", "FGI", "HIK"], 0,
    "Each group starts two letters later (A, C, E, G) and follows the same gaps: +1, +2. G H J.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n6, 12, 20, 30, 42, ?", ["56", "54", "52", "60"], 0,
    "The differences are 6, 8, 10, 12, so the next is 14: 42 + 14 = 56.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n1, 2, 5, 14, 41, ?", ["122", "123", "82", "121"], 0,
    "Each term is multiplied by 3 and 1 is taken away: 41 × 3 − 1 = 122.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n6, 2 = 16\n9, 4 = 25\n10, 7 = 9\nthen 12, 5 = ?", ["49", "17", "60", "36"], 0,
    "Rule: subtract the numbers and square the result. (6 − 2)² = 16, (9 − 4)² = 25, (10 − 7)² = 9, so (12 − 5)² = 49.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nCarpenter is to wood as tailor is to:", ["Cloth", "Needle", "Shop", "Shirt button"], 0,
    "A carpenter works with wood; a tailor works with cloth.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nMonday is to Wednesday as March is to:", ["May", "April", "June", "February"], 0,
    "Wednesday is two days after Monday; May is two months after March.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters EKOMNY, you get the name of an:", ["Animal", "Fruit", "Country", "Instrument"], 0,
    "EKOMNY unscrambles to MONKEY.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which of these heavenly bodies is the odd one out?", ["Moon", "Mercury", "Venus", "Mars"], 0,
    "Mercury, Venus and Mars are planets; the Moon is Earth’s natural satellite.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All engineers are graduates. No graduate is illiterate.\n\nConclusions:\nI. No engineer is illiterate.\nII. Some graduates are engineers.",
    ["Both follow", "Only conclusion I follows", "Only conclusion II follows", "Neither follows"], 0,
    "Every engineer is a graduate and no graduate is illiterate, so I follows; engineers are graduates, so some graduates are engineers (II).")
add(A, "Logical puzzles", "standard", "A brick weighs 1 kg plus half a brick. How much does one whole brick weigh?", ["2 kg", "1.5 kg", "1 kg", "3 kg"], 0,
    "If the brick weighs b, then b = 1 + b/2, so b/2 = 1 and b = 2 kg.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many faces does a triangular prism have?", ["5", "6", "4", "9"], 0,
    "2 triangular ends and 3 rectangular sides: 5 faces.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 5/6 − 2/3?", ["1/6", "3/3", "1/3", "3/6"], 0,
    "2/3 = 4/6; 5/6 − 4/6 = 1/6.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "A 30 m rope is cut into two pieces in the ratio 2 : 3. How long is the longer piece?", ["18 m", "12 m", "15 m", "20 m"], 0,
    "30 ÷ 5 = 6 m per part; 3 × 6 = 18 m.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 3⁴\nColumn B: 4³", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "3⁴ = 81 and 4³ = 64.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Sonam faces west and turns 90° anticlockwise. Which direction is he facing now?", ["South", "North", "East", "West"], 0,
    "Anticlockwise from west is south.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "In a year that is not a leap year, 1 January is a Tuesday. On which day does 31 December fall?", ["Tuesday", "Wednesday", "Monday", "Sunday"], 0,
    "From 1 January to 31 December is 364 days = exactly 52 weeks later, so it is also a Tuesday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following best describes the difference between a vaccine and an antibiotic?",
    ["A vaccine helps prevent a disease by training the immune system; an antibiotic treats infections caused by bacteria.", "A vaccine kills bacteria already in the body; an antibiotic prevents viruses.", "Both are used only for animals.", "They are the same thing."], 0,
    "Vaccines prevent (for example measles); antibiotics treat bacterial infections and do not work against viruses.", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nWhat fraction of the circle will be shaded in Figure 5?",
    ["5/8", "1/2", "3/4", "5/6"], 0,
    "One more eighth is shaded each time: 1/8, 2/8, 3/8, 4/8, so Figure 5 shows 5/8.", image="/papers/soma/b17-sectors.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
TR = "Study the line graph (real figures; source: Election Commission of Bhutan) and answer the question.\n\n"
IMG = "/papers/soma/b17-turnout.png"
SRC = " Sources: Election Commission of Bhutan; BBS (2013, 2018); Business Bhutan (2024)."
add(DI, "Line charts", "foundation", TR + "In which election was voter turnout the highest?", ["2018", "2013", "2024", "All were equal"], 0, "71.46% in 2018 is the highest." + SRC, image=IMG)
add(DI, "Line charts", "foundation", TR + "By how many percentage points did turnout rise from 2013 to 2018?", ["5.33", "5.86", "0.53", "4.33"], 0, "71.46 − 66.13 = 5.33 percentage points." + SRC, image=IMG)
add(DI, "Line charts", "foundation", TR + "By how many percentage points did turnout fall from 2018 to 2024?", ["5.86", "5.33", "6.86", "0.53"], 0, "71.46 − 65.6 = 5.86 percentage points." + SRC, image=IMG)
add(DI, "Line charts", "standard", TR + "What was the average turnout of the three elections, to one decimal place?", ["67.7%", "68.5%", "66.9%", "71.5%"], 0, "(66.13 + 71.46 + 65.6) ÷ 3 = 203.19 ÷ 3 ≈ 67.7%." + SRC, image=IMG)
add(DI, "Line charts", "standard", TR + "In how many of these elections did more than two-thirds of registered voters vote?", ["1", "2", "3", "0"], 0, "Two-thirds ≈ 66.67%. Only 2018 (71.46%) is above it; 2013 (66.13%) and 2024 (65.6%) are below." + SRC, image=IMG)
TV = ("Study the table (real figures; source: Election Commission of Bhutan) and answer the question.\n\n"
      "| General round | Registered voters | Votes cast |\n|---|---|---|\n| 2018 | 438,663 | 313,473 |\n| 2024 | 498,135 | 326,775 |\n\n")
SRC = " Sources: Election Commission of Bhutan; BBS (2018); Business Bhutan (2024)."
add(DI, "Tables", "foundation", TV + "By how many did the number of registered voters grow from 2018 to 2024?", ["59,472", "13,302", "49,472", "69,472"], 0, "498,135 − 438,663 = 59,472." + SRC)
add(DI, "Tables", "standard", TV + "By about what percentage did the number of registered voters grow from 2018 to 2024?", ["14%", "4%", "10%", "24%"], 0, "59,472 ÷ 438,663 × 100 ≈ 13.6%." + SRC)
add(DI, "Tables", "foundation", TV + "By how many did the number of votes cast grow from 2018 to 2024?", ["13,302", "59,472", "3,302", "23,302"], 0, "326,775 − 313,473 = 13,302." + SRC)
add(DI, "Tables", "foundation", TV + "How many registered voters did not vote in 2018?", ["125,190", "171,360", "115,190", "135,190"], 0, "438,663 − 313,473 = 125,190." + SRC)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b17-apples.png"
add(DI, "Bar charts", "foundation", B + "How many crates did the five farms harvest altogether?", ["500", "480", "520", "450"], 0, "120 + 80 + 150 + 100 + 50 = 500.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What percentage of all the crates came from Farm C?", ["30%", "15%", "25%", "35%"], 0, "150 ÷ 500 × 100 = 30%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the average harvest per farm?", ["100 crates", "120 crates", "90 crates", "110 crates"], 0, "500 ÷ 5 = 100 crates.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many farms harvested more than the average?", ["2", "3", "1", "4"], 0, "Average 100: Farm A (120) and Farm C (150). Farm D equals it.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What is the ratio of Farm C’s harvest to Farm E’s?", ["3 : 1", "1 : 3", "5 : 2", "2 : 1"], 0, "150 : 50 = 3 : 1.", image=IMG)
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b17-grant.png"
add(DI, "Pie charts", "foundation", P + "How much of the grant goes to water supply?", ["Nu. 5 lakh", "Nu. 2.5 lakh", "Nu. 4 lakh", "Nu. 7 lakh"], 0, "25% of Nu. 20 lakh = Nu. 5 lakh.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the Schools slice make?", ["72°", "20°", "90°", "54°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How much more is spent on roads than on irrigation?", ["Nu. 4 lakh", "Nu. 2 lakh", "Nu. 7 lakh", "Nu. 3 lakh"], 0, "35% − 15% = 20% of Nu. 20 lakh = Nu. 4 lakh.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How much is spent on “Other”?", ["Nu. 1 lakh", "Nu. 5 lakh", "Nu. 50,000", "Nu. 2 lakh"], 0, "5% of Nu. 20 lakh = Nu. 1 lakh.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 31, 25, 47, 12, 38 and 20?", ["28", "31", "25", "29"], 0,
    "In order: 12, 20, 25, 31, 38, 47. The median is (25 + 31) ÷ 2 = 28.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 4.5, 2.1, 7.8 and 3.3?", ["5.7", "4.5", "7.8", "3.3"], 0,
    "Range = 7.8 − 2.1 = 5.7.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of 8 numbers is 12. One of the numbers, 26, is replaced by 10. What is the new average?", ["10", "11", "12", "14"], 0,
    "The total falls from 96 by 16 to 80; 80 ÷ 8 = 10.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "Pema walks 3 km at 6 km/h and then another 3 km at 3 km/h. What is her average speed for the whole 6 km?", ["4 km/h", "4.5 km/h", "5 km/h", "3.5 km/h"], 0,
    "Time = 0.5 h + 1 h = 1.5 h; 6 ÷ 1.5 = 4 km/h.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a country’s electricity comes from each power plant?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Shares of one total are best shown in a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the number of students in a school changed over ten years?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram of one year"], 0,
    "Change over time is shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nIn this square, every row and every column adds up to the same total. What is the missing number?", ["8", "6", "9", "5"], 0,
    "Each row and column adds up to 15: 4 + 3 + 8 = 15 and 6 + 1 + 8 = 15.", image="/papers/soma/b17-magic.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a BIOGRAPHY of the Third King), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "རྒྱལ་པོ་ གསུམ་པ་ མི་དབང་ འཇིགས་མེད་རྡོ་རྗེ་ དབང་ཕྱུག་མཆོག།\n"
       "རྒྱལ་པོ་ གསུམ་པ་ མི་དབང་ འཇིགས་མེད་རྡོ་རྗེ་ དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ ༡༩༢༨ ལུ་ འཁྲུངས། སྤྱི་ལོ་ ༡༩༥༢ ལུ་ རྒྱལ་སར་ ཕེབས། "
       "མི་དབང་མཆོག་གིས་ སྤྱི་ལོ་ ༡༩༥༣ ལུ་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ གཞི་བཙུགས་ གནང་ཡི། སྤྱི་ལོ་ ༡༩༧༡ ལུ་ འབྲུག་ རྒྱལ་སྤྱི་མཐུན་ཚོགས་ནང་ "
       "འཛུལ་ཞུགས་ གནང་ཡི། ཁོང་ལུ་ “འབྲུག་གི་ དེང་རབས་ ཡར་རྒྱས་ཀྱི་ ཡབ་” ཟེར་ ཞུཝ་ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("རྒྱལ་པོ་ གསུམ་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ལུ་ འཁྲུངས་ཡི་ག?", "In which year was the Third King born?", ["༡༩༢༨", "༡༩༥༢", "༡༩༥༣", "༡༩༧༡"], 0, "He was born in 1928 (སྤྱི་ལོ་ ༡༩༢༨).", "foundation"),
    ("རྒྱལ་པོ་ གསུམ་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ལུ་ རྒྱལ་སར་ ཕེབས་ཡི་ག?", "In which year did he ascend the throne?", ["༡༩༥༢", "༡༩༢༨", "༡༩༥༣", "༡༩༧༡"], 0, "He ascended the throne in 1952.", "foundation"),
    ("སྤྱི་ལོ་ ༡༩༥༣ ལུ་ ག་ཅི་ གཞི་བཙུགས་ གནང་ཡི་ག?", "What was established in 1953?", ["རྒྱལ་ཡོངས་ཚོགས་འདུ", "རྒྱལ་ཡོངས་ཚོགས་སྡེ", "སློབ་གྲྭ་ དང་པ", "སྨན་ཁང་ ཆེན་མོ"], 0, "The National Assembly (རྒྱལ་ཡོངས་ཚོགས་འདུ) was established in 1953.", "foundation"),
    ("འབྲུག་ རྒྱལ་སྤྱི་མཐུན་ཚོགས་ནང་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ལུ་ འཛུལ་ཞུགས་ གནང་ཡི་ག?", "In which year did Bhutan join the United Nations?", ["༡༩༧༡", "༡༩༥༣", "༡༩༥༢", "༡༩༢༨"], 0, "Bhutan joined the United Nations in 1971.", "standard"),
    ("རྒྱལ་པོ་ གསུམ་པ་ལུ་ ག་ཅི་ ཟེར་ ཞུཝ་སྨོ?", "What is the Third King called?", ["འབྲུག་གི་ དེང་རབས་ ཡར་རྒྱས་ཀྱི་ ཡབ", "འབྲུག་གི་ རྒྱལ་པོ་ དང་པ", "ཞབས་དྲུང་ རིན་པོ་ཆེ", "རྗེ་མཁན་པོ"], 0, "He is called the Father of Modern Bhutan.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b17-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ཀློག་ཁང", "དཔེ་མཛོད", ["ཟ་ཁང", "ཉལ་ཁང", "སྨན་ཁང"], "library"),
    ("ཡིད་ཆེས", "བློ་གཏད", ["དོགས་པ", "ཁོང་ཁྲོ", "བརྗེད་ངས"], "trust"),
    ("བརྩེ་བ", "བྱམས་པ", ["ཞེ་སྡང", "ཕྲག་དོག", "ང་རྒྱལ"], "love, affection"),
    ("རི་དྭགས", "གཅན་གཟན", ["ཕྱུགས", "བྱ", "ཉ"], "wild animals"),
    ("དུས་ཚོད", "དུས", ["ས་ཆ", "ལམ", "གནས"], "time"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ ཕྱི་དྲོ་ ཁྱིམ་ལས་ ཐོན་ཡི། ཕྱི་རུ་ ཁྱིམ་ནང་ ______ ཡི།\n\n(Fill the blank with the opposite: “He went OUT of the house in the afternoon. In the evening he ___ the house.”)",
    ["ཛུལ", "ཐོན", "ཉལ", "ལོང"], 0, "The opposite of ཐོན (go out) is ཛུལ (go in).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཨ་པ་ མཐོ་ཏོག་ཏོ་ཨིན། ཨ་ལོ་ ______ ཨིན།\n\n(Fill the blank with the opposite: “Father is TALL. The child is ___.”)",
    ["དམའ་ཏོག་ཏོ", "མཐོ་ཏོག་ཏོ", "སྦོམ་ཏོག་ཏོ", "རིང་ཏོག་ཏོ"], 0, "The opposite of མཐོ (tall, high) is དམའ (short, low).")
for w, o, wrong, en in [
    ("དྲང་པོ", "གཡོ་ཅན", ["བདེན་པ", "ལེགས་ཤོམ", "བཟང་པོ"], "honest / deceitful"),
    ("མཁས་པ", "བླུན་པོ", ["ཤེས་ཡོན་ཅན", "བློ་གྲོས་ཅན", "མཁས་མཆོག"], "wise, learned / foolish"),
    ("དགྲ", "གཉེན", ["དམག", "འཐབ", "རྒོལ"], "enemy / friend"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("ཨ་ཞང་གི་ ______ ལས་ ཁྲག་ ཐོན་ཡི།", "Blood came from uncle's ___ (nose).", ["ཤངས", "སྣ", "སྙན", "ཞལ"],
     "For an elder, the honorific of སྣ (nose) is ཤངས."),
    ("རྒྱལ་པོ་གི་ ______ རྗེ་ལུ་ བཀའ་དྲིན་ཆེ།", "We are grateful for His Majesty's ___ (kindness).", ["ཐུགས", "སེམས", "བློ", "ཡིད"],
     "His Majesty's kindness is ཐུགས་རྗེ (honorific)."),
    ("བླམ་གྱི་ ______ སེར་པོ་ཨིན།", "The lama's ___ (robes) are yellow.", ["ན་བཟའ", "གོ་ལ", "གོ", "ཕྱུ་པ"],
     "A lama's clothes are called ན་བཟའ (honorific); གོ་ལ is the plain word."),
    ("རྒྱལ་པོ་གི་ ______ ལྟར་ ལཱ་ འབད་ཡི།", "(We) worked according to His Majesty's ___ (command).", ["བཀའ", "སླབ་ཆ", "གཏམ", "ཁ"],
     "His Majesty's command is called བཀའ (honorific)."),
    ("ང་གི་ ______ རྙིངམ་ཨིན།", "My ___ (clothes) are old.", ["གོ་ལ", "ན་བཟའ", "སྐུ་ཆས", "ཕྱག་ཆས"],
     "Honorific words are never used for oneself, so the plain word གོ་ལ is correct."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདཀོན་མཆོག་______་བྱིན་རླབས།\n\n(Choose the correct genitive particle: “the blessing of the Triple Gem”.)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “དཀོན་མཆོག” ends in ག, so: དཀོན་མཆོག་གི་བྱིན་རླབས། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆོས་དར་______་ཤིང་ བཙུགས་ཡི།\n\n(Choose the correct ergative particle: “Chhoedar planted a tree.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, ར, ལ and མ. “ཆོས་དར” ends in ར, so: ཆོས་དར་གྱིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁ་ལག་ ཟ་ ______ ལཱ་ འབད་ཡི།\n\n(Choose the correct word: “AFTER eating, (he) worked.”)",
    ["ཞིནམ་ལས", "ཧེ་མ", "བར་ན", "ཁར"], 0, "“After doing something” is shown by ཞིནམ་ལས: ཟ་ཞིནམ་ལས།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Punakha is correct?)", ["སྤུ་ན་ཁ", "སྤུ་ན་ག", "པུ་ན་ཁ", "སྤུ་ནཱ་ཁ"], 0,
    "Punakha is spelt སྤུ་ན་ཁ.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the dzongkhag name Bumthang is correct?)", ["བུམ་ཐང", "བུམ་ཐངས", "བུམས་ཐང", "བུམ་ཏང"], 0,
    "Bumthang is spelt བུམ་ཐང.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch17():
    from collections import Counter
    from fractions import Fraction as F
    t = {2013: 66.13, 2018: 71.46, 2024: 65.6}  # REAL (ECB; BBS; Business Bhutan)
    assert max(t, key=t.get) == 2018 and round(t[2018] - t[2013], 2) == 5.33 and round(t[2018] - t[2024], 2) == 5.86
    assert round(sum(t.values()) / 3, 1) == 67.7 and sum(v > 200 / 3 for v in t.values()) == 1
    r18, v18, r24, v24 = 438663, 313473, 498135, 326775  # REAL (ECB)
    assert round(v18 / r18 * 100, 2) == 71.46 and round(v24 / r24 * 100, 1) == 65.6
    assert r24 - r18 == 59472 and round((r24 - r18) / r18 * 100) == 14 and v24 - v18 == 13302 and r18 - v18 == 125190
    assert round(1000 / .025) == 40000
    a = [120, 80, 150, 100, 50]; assert sum(a) == 500 and 150 / 500 == .3 and sum(a) / 5 == 100 and sum(x > 100 for x in a) == 2 and 150 / 50 == 3
    assert 20 * .25 == 5 and 360 * .2 == 72 and round(20 * .2, 1) == 4 and 20 * .05 == 1
    m = sorted([31, 25, 47, 12, 38, 20]); assert (m[2] + m[3]) / 2 == 28 and round(7.8 - 2.1, 1) == 5.7 and (96 - 16) / 8 == 10 and 6 / (3 / 6 + 3 / 3) == 4
    sq = [[2, 7, 6], [9, 5, 1], [4, 3, 8]]; assert all(sum(r) == 15 for r in sq) and all(sum(c) == 15 for c in zip(*sq))
    assert 45 - 18 + 1 == 28 and round(1 - .75 * .9, 3) == .325 and 900 / (600 / 40) == 60 and 12000 * 5 * 1.5 / 100 == 900
    assert chr(ord("K") - 5) == "F" and 42 + 14 == 56 and 41 * 3 - 1 == 122 and [(a - b) ** 2 for a, b in [(6, 2), (9, 4), (10, 7), (12, 5)]] == [16, 25, 9, 49]
    assert sorted("EKOMNY") == sorted("MONKEY") and F(5, 6) - F(2, 3) == F(1, 6) and 30 // 5 * 3 == 18 and 3 ** 4 > 4 ** 3 and 364 % 7 == 0
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 9


check_batch17()

# PE batch 39 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a short piece built
# around Bhutanese SAYINGS / PROVERBS (གཏམ་དཔེ), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a
# Dzongkha speaker's check).
# DI (BUDGET and PRICES): the FY 2026-27 budget appropriation bar chart (Ministry of Finance, as adopted by Parliament;
# The Bhutanese), the ngultrum-US dollar line graph 2021-2024 (IMF International Financial Statistics period-average rate
# via World Bank PA.NUS.FCRF and FRED) and the 2025 CPI table (NSB, Consumer Price Index December 2025) use REAL published
# figures (founder rule 30 Nov 2026), each with its source named; all other charts are illustrative.
# English passage facts (school feeding), checked 10 Dec 2026:
#   - WFP school feeding in Bhutan began in 1974; the government fully took over the programme at the start of 2019
#     (WFP, "Bhutan: how school meals are nourishing futures", https://www.wfp.org/stories/bhutan-how-school-meals-are-nourishing-futures;
#     GCNF Bhutan country report 2020, https://gcnf.org/wp-content/uploads/2021/03/CR_Bhutan_09_2020.pdf).
#   - Boarder stipend raised from Nu 1,500 to Nu 3,100 per child per month in 2025 (Kuensel via Asia News Network,
#     "Bhutanese government increases school meal stipend to tackle child malnutrition",
#     https://asianews.network/bhutanese-government-increases-school-meal-stipend-to-tackle-child-malnutrition).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); proverbs from Grammar ch. 8 §6, pp. 408-413.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-39"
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
           "In many parts of rural Bhutan, children walk a long way to school, and some arrive having eaten very little. "
           "To help them, meals began to be served in schools in 1974 with support from the World Food Programme (WFP). "
           "The programme grew steadily, and at the start of 2019 the Royal Government took it over completely; WFP now "
           "gives advice and training instead of food.\n\n"
           "Under the National School Feeding and Nutrition Programme, boarders receive three meals a day, while many day "
           "students receive one. In 2025 the government raised the monthly stipend for each boarder from Nu 1,500 to "
           "Nu 3,100 so that schools could serve more nourishing food such as eggs, vegetables and fruit.\n\n"
           "Many schools also keep gardens in which students grow vegetables. In this way they learn farming skills while "
           "adding fresh produce to their own meals. School meals are meant to help children concentrate in class and to "
           "encourage them to come to school regularly.\n\n")
PQ = [
    ("In which year did schools in Bhutan begin serving meals with WFP support?", ["1974", "1947", "2019", "2025"], 0,
     "“Meals began to be served in schools in 1974 with support from the World Food Programme.”"),
    ("What happened at the start of 2019?", ["The Royal Government took over the programme completely", "WFP began giving food for the first time", "The boarder stipend was raised to Nu 3,100", "Schools stopped serving meals"], 0,
     "“At the start of 2019 the Royal Government took it over completely.”"),
    ("What is the monthly stipend for each boarder after the 2025 increase?", ["Nu 3,100", "Nu 1,500", "Nu 1,600", "Nu 4,600"], 0,
     "“Raised the monthly stipend for each boarder from Nu 1,500 to Nu 3,100.”"),
    ("The word “stipend” in the second paragraph most nearly means", ["a regular fixed sum of money for a purpose", "a kind of school garden", "a meal served at noon", "a fine paid by a school"], 0,
     "A stipend is a fixed, regular allowance of money; here it pays for each boarder’s food."),
    ("According to the passage, what do students gain from school gardens?", ["Farming skills and fresh produce for their meals", "Money to pay their school fees", "Exemption from classes", "Free uniforms"], 0,
     "“They learn farming skills while adding fresh produce to their own meals.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (2, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b39-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "Each of the boarders ______ a plate and a cup of his or her own.", ["has", "have", "are having", "were having"], 0,
    "“Each” is singular, so it takes the singular verb “has”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "By the time the bell rang, the cooks ______ lunch for three hundred students.", ["had prepared", "have prepared", "prepare", "will prepare"], 0,
    "An action finished before another past action takes the past perfect: “had prepared”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The headmaster insisted ______ washing hands before every meal.", ["on", "for", "at", "to"], 0,
    "The verb “insist” is followed by “on” + -ing.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The vegetables for the meal were grown ______ the students themselves.", ["by", "with", "from", "of"], 0,
    "In the passive voice the doer is introduced by “by”.")
add(ENG, "Grammar", "standard", FILL + "Neither the cook nor his helpers ______ late for work yesterday.", ["were", "was", "is", "has been"], 0,
    "With “neither … nor”, the verb agrees with the nearer subject, “helpers” (plural), and “yesterday” needs the past tense: “were”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “censor” and “censure”?",
    ["To censor is to remove unacceptable parts of a book, film or letter; to censure is to criticise someone strongly and formally.", "To censure is to remove parts of a film; to censor is to praise.", "Both mean to count people.", "Both mean to praise someone in public."], 0,
    "The board censored two scenes of the film; the minister was censured by Parliament.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “voracious” is correct?",
    ["After the long walk, the hungry boys ate with a voracious appetite.", "The voracious river was calm and still.", "She voraciously the rice.", "The voracious table had four legs."], 0,
    "Voracious means wanting or eating great amounts.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “malnutrition” mean?", ["Poor health caused by not eating enough of the right food", "A disease spread by mosquitoes", "Eating only at night", "A shop that sells food"], 0,
    "Mal- means bad; malnutrition is bad (poor or unbalanced) nourishment.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The cook ______ the leftover rice to make fried rice the next day.", ["reused", "refused", "reduced", "reviewed"], 0,
    "To reuse is to use something again.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a fixed amount of food allowed to each person”.", ["Ration", "Recipe", "Menu", "Feast"], 0,
    "A ration is a fixed share of food; a recipe is cooking instructions; a menu is a list of dishes.")

for sent, right, wrong, exp in [
    ("The school kitchen was IMMACULATE after the inspection.", "spotless", ["crowded", "noisy", "dark"], "Immaculate means perfectly clean."),
    ("The boarders ate a HEARTY breakfast before the race.", "large and filling", ["late", "cold", "light"], "A hearty meal is large and satisfying."),
    ("Water was SCANTY during the long dry spell.", "barely enough", ["plentiful", "dirty", "free"], "Scanty means small in amount; barely sufficient."),
    ("Fresh fruit is PLENTIFUL in the summer months.", "abundant", ["costly", "rotten", "rare"], "Plentiful means existing in large amounts."),
    ("The minister COMMENDED the cooks for their hard work.", "praised", ["blamed", "paid", "warned"], "To commend is to praise formally."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("nourish", "starve", ["feed", "nurture", "sustain"], "To nourish is to give food; to starve is to deprive of food."),
    ("seldom", "often", ["rarely", "hardly", "never"], "Seldom means rarely; its opposite is often."),
    ("lavish", "thrifty", ["generous", "wasteful", "rich"], "Lavish means spending freely; thrifty means careful with money."),
    ("raw", "cooked", ["fresh", "uncooked", "natural"], "Raw food is not cooked."),
    ("deplete", "replenish", ["exhaust", "reduce", "consume"], "To deplete is to use up; to replenish is to fill up again."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("raw", "seldom") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a lunch queue of 41 students, Tashi is 17th from the front. What is his position from the back?", ["25th", "24th", "26th", "23rd"], 0,
    "41 − 17 + 1 = 25th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Of five cooks, Sangay is older than Pema, Deki is younger than Pema, Ugyen is older than Sangay and Jigme is younger than Deki. Who is the third oldest?", ["Pema", "Sangay", "Deki", "Ugyen"], 0,
    "Oldest to youngest: Ugyen, Sangay, Pema, Deki, Jigme. The third oldest is Pema.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 45% of 260?", ["117", "104", "130", "126"], 0,
    "0.45 × 260 = 117.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "The price of a packet of tea rises from Nu. 120 to Nu. 150. What is the percentage increase?", ["25%", "30%", "20%", "15%"], 0,
    "Increase 30; 30 ÷ 120 × 100 = 25%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "A school kitchen uses 24 kg of rice a day. For how many days will 600 kg of rice last?", ["25 days", "24 days", "30 days", "20 days"], 0,
    "600 ÷ 24 = 25 days.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nC  E  I  O  ?", ["W", "V", "U", "X"], 0,
    "The gaps are +2, +4, +6, +8. O (15) + 8 = W (23).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nZA  YC  XE  ?", ["WG", "WF", "VG", "XG"], 0,
    "The first letter moves back one (Z, Y, X, W) and the second moves forward two (A, C, E, G): WG.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n6, 13, 27, 55, ?", ["111", "110", "83", "112"], 0,
    "Each term is doubled and 1 is added: 55 × 2 + 1 = 111.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 10, 18, 28, 40, ?", ["54", "52", "56", "50"], 0,
    "The differences are 6, 8, 10, 12, so the next difference is 14: 40 + 14 = 54.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n6, 4 = 32\n5, 7 = 18\n8, 3 = 61\nthen 9, 11 = ?", ["70", "92", "81", "20"], 0,
    "Rule: square the first number and subtract the second. 36 − 4 = 32, 25 − 7 = 18, 64 − 3 = 61, so 81 − 11 = 70.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nBread is to baker as furniture is to:", ["Carpenter", "Tailor", "Wood", "Chair"], 0,
    "A baker makes bread; a carpenter makes furniture.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nHunger is to food as thirst is to:", ["Water", "Drink", "Thirsty", "Mouth"], 0,
    "Food satisfies hunger; water satisfies thirst. (“Drink” is less exact: it names the action or any beverage; water is the thing itself, as food is.)", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters TNLELI, you get the name of a:", ["Food", "River", "Bird", "Tool"], 0,
    "TNLELI unscrambles to LENTIL, a pulse eaten as food (dal).", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which number is the odd one out: 49, 64, 81, 98?", ["98", "49", "64", "81"], 0,
    "49, 64 and 81 are squares (7², 8², 9²); 98 is not a square.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some cooks are farmers. All farmers are hardworking.\n\nConclusions:\nI. Some cooks are hardworking.\nII. All cooks are farmers.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The cooks who are farmers are hardworking, so I follows; only some cooks are farmers, so II does not.")
add(A, "Logical puzzles", "standard", "If two days after tomorrow is Sunday, what day was yesterday?", ["Wednesday", "Thursday", "Tuesday", "Friday"], 0,
    "Two days after tomorrow is three days from today, so today is Thursday and yesterday was Wednesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "In how many different orders can 3 different books be arranged in a row on a shelf?", ["6", "3", "9", "8"], 0,
    "3 × 2 × 1 = 6 orders.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 4/7 of 7/9 of 630?", ["280", "360", "490", "245"], 0,
    "7/9 of 630 = 490; 4/7 of 490 = 280.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 2,700 is shared between Dawa and Karma in the ratio 4 : 5. How much does Karma get?", ["Nu. 1,500", "Nu. 1,200", "Nu. 1,350", "Nu. 2,160"], 0,
    "9 parts = 2,700, so 1 part = 300; Karma gets 5 × 300 = Nu. 1,500.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 3/8\nColumn B: 0.4", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "3/8 = 0.375, which is less than 0.4.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Yeshi walks 7 km east and then 24 km north. How far is she from her starting point in a straight line?", ["25 km", "31 km", "17 km", "27 km"], 0,
    "√(7² + 24²) = √625 = 25 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "How many minutes are there from 10:35 a.m. to 2:10 p.m. on the same day?", ["215", "195", "225", "235"], 0,
    "10:35 to 2:35 is 240 minutes; 2:10 is 25 minutes earlier: 240 − 25 = 215.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which index is used to measure the change in the prices of goods and services that households buy?", ["Consumer Price Index", "Gross Domestic Product", "Human Development Index", "Gini index"], 0,
    "The Consumer Price Index (CPI), compiled in Bhutan by the National Statistics Bureau, tracks household prices; its yearly change is the inflation rate.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "What is a government’s annual “budget”?", ["A plan of the income it expects and the money it will spend in a year", "A list of all the people in the country", "The money a bank lends to students", "A tax paid only by companies"], 0,
    "A national budget sets out expected revenue and planned spending for the financial year.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a staircase made of squares. How many squares will Figure 5 have?",
    ["15", "14", "16", "21"], 0,
    "1, 3, 6, 10: each new figure adds a column one square taller (+2, +3, +4), so Figure 5 has 10 + 5 = 15.", image="/papers/soma/b39-steps.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: Ministry of Finance, Budget FY 2026–27) and answer the question.\n\n"
IMG = "/papers/soma/b39-budget.png"
SRC = " Source: Ministry of Finance, Budget FY 2026–27 as adopted by Parliament (reported by The Bhutanese)."
add(DI, "Bar charts", "foundation", G + "How much more was set aside for capital spending than for recurrent spending?", ["Nu. 9.51 billion", "Nu. 10.51 billion", "Nu. 8.51 billion", "Nu. 55.86 billion"], 0, "72.54 − 63.03 = Nu. 9.51 billion." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About what percentage of the total appropriation of Nu. 153.3 billion is for capital spending?", ["About 47%", "About 41%", "About 53%", "About 73%"], 0, "72.54 ÷ 153.3 × 100 ≈ 47.3%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What is the total of recurrent and capital spending together?", ["Nu. 135.57 billion", "Nu. 125.57 billion", "Nu. 136.62 billion", "Nu. 153.30 billion"], 0, "63.03 + 72.54 = Nu. 135.57 billion." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About how many times the on-lending amount is the loan-repayment amount?", ["About 16 times", "About 6 times", "About 10 times", "About 25 times"], 0, "16.68 ÷ 1.05 ≈ 15.9, about 16 times." + SRC, image=IMG)
R = "Study the line graph (real figures; source: IMF International Financial Statistics, via World Bank) and answer the question.\n\n"
IMG = "/papers/soma/b39-rate.png"
SRC = " Source: IMF International Financial Statistics (official exchange rate, period average), via World Bank; the ngultrum is pegged to the Indian rupee."
add(DI, "Line charts", "foundation", R + "Between which two years did the number of ngultrum per US dollar rise the most?", ["2021 and 2022", "2022 and 2023", "2023 and 2024", "It rose equally each year"], 0, "Rises: 4.7 (2021–22), 4.0 (2022–23), 1.1 (2023–24). The largest is 2021–22." + SRC, image=IMG)
add(DI, "Line charts", "foundation", R + "At the 2023 average rate, how many ngultrum did 50 US dollars cost?", ["Nu. 4,130", "Nu. 3,930", "Nu. 4,185", "Nu. 4,260"], 0, "50 × 82.6 = Nu. 4,130." + SRC, image=IMG)
add(DI, "Line charts", "foundation", R + "By how many ngultrum per dollar did the rate rise from 2021 to 2024?", ["9.8", "8.8", "10.8", "5.1"], 0, "83.7 − 73.9 = 9.8." + SRC, image=IMG)
add(DI, "Line charts", "advanced", R + "By about what percentage did the rate rise from 2021 to 2022?", ["About 6.4%", "About 4.7%", "About 5.6%", "About 7.8%"], 0, "4.7 ÷ 73.9 × 100 ≈ 6.4%." + SRC, image=IMG)
add(DI, "Line charts", "standard", R + "What was the average rate over the four years shown?", ["79.7", "80.6", "78.6", "81.2"], 0, "(73.9 + 78.6 + 82.6 + 83.7) ÷ 4 = 318.8 ÷ 4 = 79.7." + SRC, image=IMG)
C = ("Study the table (real figures; source: National Statistics Bureau, Consumer Price Index December 2025) and answer the question.\n\n"
     "Average change in prices in Bhutan in 2025 compared with 2024\n\n| Group | Change in 2025 (%) |\n|---|---|\n| All items (headline inflation) | +3.50 |\n"
     "| Non-food items | +2.53 |\n| Clothing and footwear | +8.76 |\n| Furnishings | +6.30 |\n| Communication | −0.56 |\n| Transport | −2.93 |\n\n")
SRC = " Source: National Statistics Bureau, Consumer Price Index December 2025 (annual average 2025)."
add(DI, "Tables", "foundation", C + "In which group did prices fall the most in 2025?", ["Transport", "Communication", "Non-food items", "Furnishings"], 0, "Transport (−2.93%) is the largest fall." + SRC)
add(DI, "Tables", "standard", C + "What is the difference, in percentage points, between the change for clothing and footwear and the change for transport?", ["11.69", "5.83", "6.23", "12.69"], 0, "8.76 − (−2.93) = 8.76 + 2.93 = 11.69 percentage points." + SRC)
add(DI, "Tables", "standard", C + "A pair of shoes cost Nu. 2,000 in 2024. If its price rose exactly at the clothing and footwear rate, what did it cost in 2025?", ["Nu. 2,175.20", "Nu. 2,070.00", "Nu. 2,087.60", "Nu. 2,876.00"], 0, "8.76% of 2,000 = 175.20; 2,000 + 175.20 = Nu. 2,175.20." + SRC)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Price of 1 kg of rice at a shop\n\n| Month | Price (Nu.) |\n|---|---|\n| January | 60 |\n| April | 63 |\n| July | 66 |\n| October | 72 |\n\n")
add(DI, "Tables", "foundation", T + "By what percentage did the price rise from January to October?", ["20%", "12%", "16.7%", "10%"], 0, "Rise 12; 12 ÷ 60 × 100 = 20%.")
add(DI, "Tables", "foundation", T + "How much did 25 kg of rice cost in July?", ["Nu. 1,650", "Nu. 1,575", "Nu. 1,800", "Nu. 1,500"], 0, "25 × 66 = Nu. 1,650.")
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b39-stipend.png"
add(DI, "Pie charts", "foundation", P + "How much of the Nu. 3,100 is spent on vegetables and fruit?", ["Nu. 775", "Nu. 620", "Nu. 1,085", "Nu. 310"], 0, "25% of 3,100 = Nu. 775.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the “Eggs, meat and dairy” slice make?", ["72°", "20°", "90°", "36°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "standard", P + "What fraction of the money goes on rice and cereals?", ["7/20", "1/3", "7/10", "3/10"], 0, "35% = 35/100 = 7/20.", image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b39-meals.png"
add(DI, "Bar charts", "foundation", B + "On which day were the most lunches served?", ["Wednesday", "Monday", "Thursday", "Tuesday"], 0, "Wednesday has the tallest bar (450).", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the average number of lunches served per day?", ["400", "380", "420", "2,000"], 0, "420 + 380 + 450 + 400 + 350 = 2,000; 2,000 ÷ 5 = 400.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 21, 16, 30, 11, 25 and 18?", ["19.5", "18", "21", "20.2"], 0,
    "In order: 11, 16, 18, 21, 25, 30. The two middle values are 18 and 21, so the median is (18 + 21) ÷ 2 = 19.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of 14, 18, 22 and 26?", ["20", "18", "22", "80"], 0,
    "80 ÷ 4 = 20.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 35, 12, 48, 27 and 19?", ["36", "27", "48", "23"], 0,
    "Largest − smallest = 48 − 12 = 36.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of five numbers is 24. When one number is removed, the average of the other four is 22. Which number was removed?", ["32", "24", "2", "30"], 0,
    "5 × 24 = 120; 4 × 22 = 88; 120 − 88 = 32.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a country’s budget is divided among four kinds of spending?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are best shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nIn each row of the grid, one rule turns the first two numbers into the third. Which number replaces the question mark?", ["17", "18", "9", "19"], 0,
    "Multiply the first two numbers and subtract 1: 2 × 3 − 1 = 5, 4 × 5 − 1 = 19, so 6 × 3 − 1 = 17.", image="/papers/soma/b39-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a short piece built around three proverbs from The Grammar of Dzongkha ch. 8 §6,
# pp. 409-412: (92) མ་རྐྱབན་མི་ཕོག ..., (93) ཆུ་དགུན་ཆུ་ ..., (99) ཕ་གཡུས་ལུ་ ...), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "གཏམ་དཔེ།\n"
       "ཕྱི་རུ་ཅིག་ ཨ་རྒས་ཚེ་དབང་གིས་ ཚ་བོ་ཚ་མོ་ཚུ་ལུ་ གཏམ་དཔེ་ གསུམ་ སླབ་ཡི།\n"
       "དང་པ་འདི་ “མ་རྐྱབན་མི་ཕོག། མ་སླབན་མི་གོ།” ཨིན། འདི་གི་དོན་དག་ ལཱ་ མ་འབད་བ་ཅིན་ དམིགས་ཡུལ་ མི་འགྲུབ་ ཟེར་བ་ཨིན།\n"
       "གཉིས་པ་འདི་ “ཆུ་དགུན་ཆུ་ལས་དྭངསཔ་མེད།” ཨིན། དགུན་གྱི་ཆུ་ ཆུ་གཞན་ག་ར་བ་ དྭངསཔ་ཨིན།\n"
       "གསུམ་པ་འདི་ “ཕ་གཡུས་ལུ་རྟ་བརྒྱ་ཐམ་པ་ཡོད། རང་འགྱོཝ་དང་རྐང་ཐང་མས།” ཨིན། འདི་གི་དོན་དག་ ཅ་ཆས་ དགོ་པའི་སྐབས་ ལག་ཁར་ མེདཔ་ ཟེར་བ་ཨིན།\n"
       "མཇུག་ལུ་ ཚེ་དབང་གིས་ “གཏམ་དཔེ་ཚུ་ མ་བརྗེད་པར་ ལག་ལེན་ འཐབ།” ཟེར་ སླབ་ཡི།\n\n")
GR8 = " (Proverbs from The Grammar of Dzongkha, ch. 8 §6, pp. 409–412.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("གཏམ་དཔེ་ཚུ་ ག་གིས་ སླབ་ཡི་ག?", "Who told the proverbs?", ["ཨ་རྒས་ཚེ་དབང", "ཚ་བོ་ཚ་མོ་ཚུ", "སློབ་དཔོན", "ཕ"], 0, "Grandfather Tshewang (ཨ་རྒས་ 'grandfather', DDC Dictionary p. 1081).", "foundation"),
    ("ཚེ་དབང་གིས་ གཏམ་དཔེ་ ག་དེམ་ཅིག་ སླབ་ཡི་ག?", "How many proverbs did Tshewang tell?", ["གསུམ", "གཉིས", "བཞི", "ལྔ"], 0, "Three (གསུམ).", "foundation"),
    ("ཚིག་ཚན་ནང་ལྟར་ ཆུ་ ག་ཅི་ དྭངསཔ་ཨིན་ན?", "According to the passage, which water is the clearest?", ["དགུན་གྱི་ཆུ", "དབྱར་གྱི་ཆུ", "དཔྱིད་ཀྱི་ཆུ", "སྟོན་ཀའི་ཆུ"], 0, "Winter water (དགུན་གྱི་ཆུ).", "standard"),
    ("གཏམ་དཔེ་ གསུམ་པ་ནང་ ཕ་གཡུས་ལུ་ རྟ་ ག་དེམ་ཅིག་ ཡོད་ག?", "In the third proverb, how many horses are there in the father's village?", ["བརྒྱ", "བཅུ", "སྟོང", "ཉི་ཤུ"], 0, "One hundred (རྟ་བརྒྱ་ཐམ་པ).", "foundation"),
    ("གཏམ་དཔེ་ དང་པ་གི་ དོན་དག་ ག་ཅི་སྨོ?", "What does the first proverb mean?", ["ལཱ་ མ་འབད་བ་ཅིན་ དམིགས་ཡུལ་ མི་འགྲུབ", "དགུན་གྱི་ཆུ་ དྭངསཔ་ཨིན", "ཕ་གཡུས་ལུ་ རྟ་ མང་པས", "ཚ་བོ་ཚ་མོ་ཚུ་ རྐང་ཐང་ འགྱོ་དགོ"], 0,
     "If one does not act, one's goal will not be achieved (the passage; the Grammar explains the proverb the same way).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + GR8, passage="soma-b39-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ལུང་དྲང་བ", "ལུང་འདྲེན", ["ལུང་པ", "ལམ་སྟོན", "དྲི་བ"], "cite, quote", 960),
    ("འགྲེལ་པ", "འགྲེལ་བཤད", ["ལན", "ཟམ", "གྲིབ་མ"], "explanation, commentary", 164),
    ("ཞེ་ཁྲེལ", "སེམས་ཁྲེལ", ["དགའ་ཚོར", "འཇིགས་པ", "ལན"], "angry, annoyed, resentful", 815),
    ("བྱ་ཐབས", "འབད་ཐབས", ["སློབ་གྲྭ", "ཟམ", "གཞུང་ལམ"], "means of doing, method", "608 and 637"),
    ("རྩོད་བསྡུར", "རྩོད་འགྲན", ["ཟླ་འོད", "སྐར་མ", "ནུབ་མོ"], "debate, dispute", 742),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nགཏམ་ངན་ མ་སླབ། ______ སླབ།\n\n(Fill the blank with the opposite: “Do not speak BAD WORDS. Speak ___.”)",
    ["གཏམ་བཟང", "གཏམ་ངན", "ཁ་ངན", "རྫུན"], 0, "The opposite of གཏམ་ངན (bad talk, ill fame) is གཏམ་བཟང (good talk, good news). Source: DDC Dzongkha-English Dictionary, p. 322 (marked OPP).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་གི་ གཏམ་འདི་ དོན་མེད་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “His talk is not MEANINGLESS. It is ___.”)",
    ["དོན་ཡོད", "དོན་མེད", "སྟོང་པ", "རྫུན"], 0, "The opposite of དོན་མེད (meaningless) is དོན་ཡོད (meaningful). Source: DDC Dzongkha-English Dictionary, pp. 407–408 (marked OPP).")
for w, o, wrong, en, pg in [
    ("ནང་འདྲེན", "ཕྱིར་ཚོང", ["དྲི་བ", "ལན", "ཟམ"], "import / export", "483 and 580"),
    ("སྐོར་ལམ", "ཕྲང་ལམ", ["གཞུང་ལམ", "ཟམ", "ལམ་སྟོན"], "detour, long way / short cut", "38 and 586"),
    ("ཁ་ཕྱད", "ཁ་བྱལ", ["ནུབ་མོ", "གྲིབ་མ", "སྐར་མ"], "meet / separate, part", "60–61"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ ལེགས་ཤོམ་ཨིན།", "The lama's ___ (handwriting) is beautiful.", ["ཕྱག་བྲིས", "ལག་བྲིས", "ཕྱག་ལཱ", "ཞབས་རྗེས"],
     "For a lama the honorific of ལག་བྲིས (handwriting) is ཕྱག་བྲིས. Source: DDC Dzongkha-English Dictionary, pp. 944 and 573."),
    ("ང་གི་ ______ ལེགས་ཤོམ་ མེན།", "My ___ (handwriting) is not good.", ["ལག་བྲིས", "ཕྱག་བྲིས", "ཕྱག་རྟགས", "གསུང་རྩོམ"],
     "Honorific words are not used for oneself, so the plain word ལག་བྲིས is correct. Source: DDC Dzongkha-English Dictionary, p. 944."),
    ("བླམ་གྱིས་ ______ ཅིག་ གཟིགས་ཡི།", "The lama had (saw) a ___ (dream).", ["མནལ་ལམ", "གཉིད་ལམ", "གཟིམ་ས", "སྤྱན་ཆབ"],
     "A lama's dream is called མནལ་ལམ (honorific form of གཉིད་ལམ). Source: DDC Dzongkha-English Dictionary, pp. 510 and 302."),
    ("བླམ་གྱི་ ______ རིངམོ་ཨིན།", "The lama's ___ (walking stick) is long.", ["ཕྱག་འཁར", "འཁརཝ", "ཕྱག་མཛོད", "ཞབས་རྗེས"],
     "For a lama the honorific of འཁརཝ (walking stick) is ཕྱག་འཁར. Source: DDC Dzongkha-English Dictionary, pp. 95 and 572."),
    ("ང་གི་ ______ རིངམོ་ མེན།", "My ___ (walking stick) is not long.", ["འཁརཝ", "ཕྱག་འཁར", "ཕྱག་རྟགས", "སྤྱན་ཆབ"],
     "Honorific words are never used for oneself, so the plain word འཁརཝ is correct. Source: DDC Dzongkha-English Dictionary, p. 95."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདཔེ་དེབ་______་ནང་ གཏམ་དཔེ་ མང་རབ་ཅིག་ ཡོད།\n\n(Choose the correct genitive particle: “There are many proverbs in the book.”)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “དཔེ་དེབ” ends in བ, so: དཔེ་དེབ་ཀྱི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་ཞང་ཆོས་གྲགས་______་ གཏམ་དཔེ་ སླབ་ཡི།\n\n(Choose the correct ergative particle: “Uncle Chödrak told a proverb.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: ཀྱིས after ད, བ and ས. “ཆོས་གྲགས” ends in ས, so: ཆོས་གྲགས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "advanced", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་རྒས་ཚེ་དབང་ ཁོ་གི་ཚ་བོ་______ རྒས།\n\n(Choose the correct word: “Grandfather Tshewang is older THAN his grandson.”)",
    ["བ", "ཤོས", "ལུ", "གིས"], 0, "The comparative ‘than’ is shown by བ after the noun compared, e.g. ངའི་ཕོ་རྒནམ་དེ་ཁྱོད་ཀྱི་ཕོ་རྒནམ་བ་རྒས། (The Grammar of Dzongkha, ch. 4 §5, pp. 125–126). ཤོས is the superlative ‘most’.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “proverb, saying” is correct?)", ["གཏམ་དཔེ", "གཏམ་དབེ", "ཏམ་དཔེ", "གཏམ་སྤེ"], 0,
    "Proverb is spelt གཏམ་དཔེ. Source: DDC Dzongkha-English Dictionary, p. 322.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “aim, goal” is correct?)", ["དམིགས་ཡུལ", "དམིག་ཡུལ", "མིགས་ཡུལ", "དམིགས་ཡོལ"], 0,
    "Aim, goal is spelt དམིགས་ཡུལ. Source: DDC Dzongkha-English Dictionary, p. 710.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch39():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose, sqrt, factorial
    rec, cap, loan, onl = 63.03, 72.54, 16.68, 1.05  # REAL (MoF FY 2026-27 appropriation)
    assert isclose(rec + cap + loan + onl, 153.3) and isclose(cap - rec, 9.51) and round(cap / 153.3 * 100) == 47
    assert isclose(rec + cap, 135.57) and round(loan / onl) == 16
    xr = {2021: 73.9, 2022: 78.6, 2023: 82.6, 2024: 83.7}  # REAL (IMF IFS via World Bank)
    rises = {y: round(xr[y] - xr[y - 1], 1) for y in (2022, 2023, 2024)}
    assert rises == {2022: 4.7, 2023: 4.0, 2024: 1.1} and max(rises, key=rises.get) == 2022
    assert isclose(50 * xr[2023], 4130) and round(xr[2024] - xr[2021], 1) == 9.8 and round((xr[2022] - xr[2021]) / xr[2021] * 100, 1) == 6.4
    assert round(sum(xr.values()) / 4, 1) == 79.7
    cpi = {"All items": 3.50, "Non-food": 2.53, "Clothing": 8.76, "Furnishings": 6.30, "Communication": -0.56, "Transport": -2.93}  # REAL (NSB CPI Dec 2025)
    assert min(cpi, key=cpi.get) == "Transport" and isclose(cpi["Clothing"] - cpi["Transport"], 11.69) and isclose(2000 * (1 + cpi["Clothing"] / 100), 2175.2)
    assert (72 - 60) / 60 * 100 == 20 and 25 * 66 == 1650
    assert 3100 * .25 == 775 and 360 * .2 == 72 and F(35, 100) == F(7, 20)
    m = {"Mon": 420, "Tue": 380, "Wed": 450, "Thu": 400, "Fri": 350}
    assert max(m, key=m.get) == "Wed" and sum(m.values()) / 5 == 400
    s = sorted([21, 16, 30, 11, 25, 18]); assert (s[2] + s[3]) / 2 == 19.5 and round(sum(s) / 6, 1) == 20.2 and sum([14, 18, 22, 26]) / 4 == 20 and 48 - 12 == 36 and 5 * 24 - 4 * 22 == 32
    assert [a * b - 1 for a, b in [(2, 3), (4, 5), (6, 3)]] == [5, 19, 17] and [k * (k + 1) // 2 for k in range(1, 6)] == [1, 3, 6, 10, 15]
    assert 41 - 17 + 1 == 25 and isclose(.45 * 260, 117) and (150 - 120) / 120 * 100 == 25 and 600 / 24 == 25
    assert chr(ord("O") + 8) == "W" and [ord(c) - 64 for c in "CEIO"] == [3, 5, 9, 15] and [chr(ord("Z") - 3), chr(ord("A") + 6)] == ["W", "G"] and 55 * 2 + 1 == 111 and [6, 13, 27, 55] == [6, 6 * 2 + 1, 13 * 2 + 1, 27 * 2 + 1]
    assert 40 + 14 == 54 and [10 - 4, 18 - 10, 28 - 18, 40 - 28] == [6, 8, 10, 12]
    assert [a * a - b for a, b in [(6, 4), (5, 7), (8, 3), (9, 11)]] == [32, 18, 61, 70]
    assert sorted("TNLELI") == sorted("LENTIL") and factorial(3) == 6 and F(4, 7) * F(7, 9) * 630 == 280 and F(7, 9) * 630 == 490 and 2700 // 9 * 5 == 1500
    assert F(3, 8) < F(2, 5) and sqrt(7 ** 2 + 24 ** 2) == 25 and (14 * 60 + 10) - (10 * 60 + 35) == 215
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 6 and di_t["Line charts"] == 5 and di_t["Tables"] == 5, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 12


check_batch39()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

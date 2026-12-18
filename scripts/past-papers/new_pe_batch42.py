# PE batch 42 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on an INVITATION LETTER
# (མགྲོན་འབོད) from a school principal to parents for the school's anniversary celebration, 5 synonyms, 5 antonyms,
# 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI (TRADE): three items use REAL published figures (founder rule 30 Nov 2026), each with its source named:
#   - 2024 trade table (Nu bn): total exports 43.3, total imports 115.2, exports to India 31.3 (72.3% of exports), imports from
#     India 95.3 (Bhutan Trade Statistics 2024, Ministry of Finance, as reported by The Bhutanese, "The country's exports see a
#     19% increase in 2024", https://thebhutanese.bt/the-countrys-exports-see-a-19-increase-in-2024/). Cross-check: the
#     non-India figures below give 43.3 - 31.3 = 12.0 (12,051 m) and 115.2 - 95.3 = 19.9 (19,861 m).
#   - 2024 trade with countries other than India (Nu m): exports 12,051, imports 19,861, balance -7,810 (Bhutan Trade
#     Statistics 2024 as used by the Agricultural Marketing division; Kuensel via Asia News Network, "Thailand leads Bhutan's
#     agro-export markets beyond India and Bangladesh", https://asianews.network/?p=199513).
#   - Exports to Thailand Nu 11.25 m (2023) and Nu 84 m (2024) (Department of Revenue and Customs; The Nation, "Bhutan trade
#     with Thailand hits record high", https://www.nationthailand.com/news/general/40049161).
#   The official sites could not be opened from the session (network block); figures come from web-search extracts of these
#   reports. Note: a BBS report gave different 2024 totals (Nu 62 bn exports, Nu 121 bn imports), apparently with a different
#   coverage; the 2023 goods totals of batch 20 (52.9 / 108.4) are from another series, so no 2023 total is used here.
#   All other charts are illustrative.
# English passage facts (GNH Index), checked 18 Dec 2026:
#   - 33 indicators in nine equally weighted domains; a person counts as happy with sufficiency in at least 66% of the weighted
#     indicators; 2022 survey: 11,052 respondents aged 15+ from randomly sampled households across all 20 dzongkhags
#     (OPHI, "Bhutan GNH 2022 press release", https://ophi.org.uk/sites/default/files/2023-07/Bhutan_GNH_2022_press_release.pdf;
#     OPHI, "Gross National Happiness", https://ophi.org.uk/node/3258; Centre for Bhutan & GNH Studies, GNH 2022 report).
#   - Index values 0.743 (2010), 0.756 (2015), 0.781 (2022) — the same values as batch 18 (Centre for Bhutan & GNH Studies).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); pages cited in each explanation.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-42"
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
           "Bhutan judges its progress not only by income but also by how well its people live. To measure this, the Centre "
           "for Bhutan & GNH Studies compiles the Gross National Happiness (GNH) Index. The index is built from 33 indicators "
           "grouped into nine domains: psychological well-being, health, education, time use, cultural diversity and "
           "resilience, good governance, community vitality, ecological diversity and resilience, and living standards. "
           "All nine domains carry equal weight, because each is regarded as equally important to a good life.\n\n"
           "The information comes from a nationwide survey. Trained interviewers visit households chosen at random in every "
           "dzongkhag and question members aged 15 and above face to face. In the 2022 round, 11,052 people took part.\n\n"
           "A person is counted as happy when he or she has enough, or “sufficiency”, in at least 66 per cent of the weighted "
           "indicators. The index rose from 0.743 in 2010 to 0.756 in 2015 and to 0.781 in 2022. Its findings help the "
           "government decide where policies and resources are needed most.\n\n")
PQ = [
    ("How many indicators make up the GNH Index?", ["33", "9", "66", "15"], 0,
     "“The index is built from 33 indicators grouped into nine domains.”"),
    ("Who is interviewed in the GNH survey?", ["Members aged 15 and above of households chosen at random", "Only government officials in Thimphu", "Every person in Bhutan, including small children", "Only people who volunteer by letter"], 0,
     "“Trained interviewers visit households chosen at random in every dzongkhag and question members aged 15 and above.”"),
    ("Why do all nine domains carry equal weight?", ["Each is regarded as equally important to a good life", "The survey has nine interviewers", "The government has nine ministries", "Each domain has the same number of indicators"], 0,
     "“All nine domains carry equal weight, because each is regarded as equally important to a good life.”"),
    ("The word “sufficiency” in the third paragraph most nearly means", ["having enough of something", "having far too much of something", "having nothing at all", "sharing with others"], 0,
     "The passage itself glosses it: a person “has enough, or ‘sufficiency’”."),
    ("Which of the following is NOT one of the nine domains named in the passage?", ["Foreign trade", "Time use", "Community vitality", "Living standards"], 0,
     "Time use, community vitality and living standards are all in the list of domains; foreign trade is not."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (2, 3, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b42-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "If the price of the cloth ______ lower, more customers would buy it.", ["were", "is", "will be", "has been"], 0,
    "An imagined (unreal) present condition with “would” in the main clause takes the past subjunctive: “If the price were lower …”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "She has been running her grocery shop ______ 2015.", ["since", "for", "at", "during"], 0,
    "A starting point in time with the present perfect continuous takes “since”; “for” is used with a length of time (for ten years).",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The customer asked the shopkeeper how much the rice ______.", ["cost", "did it cost", "does it cost", "is it costing"], 0,
    "In a reported question the word order is that of a statement and the tense moves back: “asked … how much the rice cost”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Bhutan depends heavily ______ India for its imports.", ["on", "from", "with", "at"], 0,
    "The verb “depend” is followed by “on”.")
add(ENG, "Grammar", "foundation", FILL + "The goods will be delivered ______ Friday at the latest.", ["by", "until", "since", "during"], 0,
    "“By” means “not later than” a time; “at the latest” confirms a deadline. “Until” is for an action that continues up to a time.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “credible” and “creditable”?",
    ["Credible means believable; creditable means deserving praise.", "Credible means deserving praise; creditable means believable.", "Both mean able to borrow money.", "Both mean easy to forget."], 0,
    "A credible witness is believed; a creditable result earns praise.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “haggle” is correct?",
    ["At the weekend market, buyers often haggle over the price of chillies.", "The haggle of the river was very loud.", "She wore a haggle to the party.", "He haggled the door shut quietly."], 0,
    "To haggle is to argue about a price before agreeing on it.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “consignment” mean?", ["A batch of goods sent to a buyer", "A signature on a letter", "A shop that sells second-hand clothes only", "A tax on income"], 0,
    "A consignment is a quantity of goods delivered or sent at one time.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The new trade agreement is expected to ______ exports.", ["boost", "boast", "beset", "berate"], 0,
    "To boost is to increase or raise; to boast is to brag; to beset is to trouble; to berate is to scold.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person or company that legally brings goods into a country from abroad to sell them”.", ["Importer", "Exporter", "Hawker", "Auditor"], 0,
    "An importer brings goods in; an exporter sends goods out; a hawker sells goods in the street; an auditor checks accounts.")

for sent, right, wrong, exp in [
    ("Business was BRISK at the weekend market.", "lively", ["slow", "costly", "quiet"], "Brisk means active and busy."),
    ("The trader was WARY of buying goods from an unknown supplier.", "cautious", ["careless", "eager", "angry"], "Wary means careful about possible danger or problems."),
    ("Survey interviewers must stay IMPARTIAL when they ask questions.", "unbiased", ["unfair", "unkind", "uncertain"], "Impartial means not favouring one side."),
    ("The village grew PROSPEROUS after the new road was built.", "wealthy", ["crowded", "poor", "peaceful"], "Prosperous means successful and rich."),
    ("A THRIVING handicraft business employs ten weavers.", "flourishing", ["failing", "ancient", "empty"], "Thriving means growing strongly and successfully."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("surplus", "deficit", ["excess", "profit", "plenty"], "A surplus is an amount left over (more than needed); a deficit is a shortfall."),
    ("creditor", "debtor", ["lender", "banker", "owner"], "A creditor is owed money; a debtor owes money."),
    ("vibrant", "dull", ["lively", "bright", "colourful"], "Vibrant means full of energy and life; dull means lacking interest or brightness."),
    ("durable", "flimsy", ["sturdy", "lasting", "strong"], "Durable means long-lasting; flimsy means weak and easily damaged."),
    ("inflate", "deflate", ["expand", "swell", "raise"], "To inflate is to fill with air or increase; to deflate is to let air out or reduce."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("inflate", "durable") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a line of 52 taxis at a taxi stand, Dorji’s taxi is 19th from the front. What is its position from the back?", ["34th", "33rd", "35th", "32nd"], 0,
    "52 − 19 + 1 = 34th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Among five shopkeepers, Kinley sold more than Dema, Wangmo sold less than Pasang but more than Kinley, and Yeshi sold less than Dema. Who sold the second most?", ["Wangmo", "Kinley", "Pasang", "Dema"], 0,
    "From most to least: Pasang, Wangmo, Kinley, Dema, Yeshi. The second is Wangmo.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A trader buys a carpet for Nu. 1,500 and sells it for Nu. 1,800. What is his profit percentage?", ["20%", "25%", "30%", "16%"], 0,
    "Profit = 300; 300 ÷ 1,500 × 100 = 20% (profit is worked out on the cost price).", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "A pair of boots marked Nu. 1,240 is sold at a discount of 25%. What is the selling price?", ["Nu. 930", "Nu. 990", "Nu. 310", "Nu. 1,215"], 0,
    "25% of 1,240 = 310; 1,240 − 310 = Nu. 930.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "What is 65% of 420?", ["273", "263", "283", "252"], 0,
    "0.65 × 420 = 273.", parent=(2011, "3 is 80% of what number?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n5, 12, 26, 54, 110, ?", ["222", "220", "224", "166"], 0,
    "Each term is doubled and 2 is added: 110 × 2 + 2 = 222.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n6, 8, 12, 18, 26, ?", ["36", "34", "38", "32"], 0,
    "The differences are 2, 4, 6, 8, so the next difference is 10: 26 + 10 = 36.", parent=(2010, "Which number comes next in the series?"))
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nA  C  F  H  K  ?", ["M", "N", "L", "O"], 0,
    "The gaps alternate +2, +3, +2, +3, so the next gap is +2: K (11) + 2 = M (13).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nKB  LD  MF  ?", ["NH", "NG", "OH", "MH"], 0,
    "The first letter moves forward one (K, L, M, N) and the second moves forward two (B, D, F, H): NH.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number patterns", "advanced", "If:\n1, 7 = 50\n3, 4 = 25\n6, 2 = 40\nthen 5, 5 = ?", ["50", "25", "10", "55"], 0,
    "Rule: add the squares of the two numbers. 1 + 49 = 50, 9 + 16 = 25, 36 + 4 = 40, so 25 + 25 = 50.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nShopkeeper is to shop as farmer is to:", ["Field", "Crop", "Plough", "Market"], 0,
    "A shopkeeper works in a shop; a farmer works in a field (the place of work).", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nSeller is to buyer as lender is to:", ["Borrower", "Banker", "Money", "Loan"], 0,
    "A seller and a buyer are the two sides of a sale; a lender and a borrower are the two sides of a loan.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters TAPOOT, you get the name of a:", ["Vegetable", "Bird", "River", "Tool"], 0,
    "TAPOOT unscrambles to POTATO, a vegetable.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which number is the odd one out: 196, 256, 290, 324?", ["290", "196", "256", "324"], 0,
    "196, 256 and 324 are perfect squares (14², 16², 18²); 290 is not a square.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All shopkeepers are traders. Some traders are farmers.\n\nConclusions:\nI. Some shopkeepers are farmers.\nII. All farmers are traders.",
    ["Neither follows", "Only conclusion I follows", "Only conclusion II follows", "Both follow"], 0,
    "The traders who are farmers may not be shopkeepers, so I does not follow; only some farmers are known to be traders, so II does not follow.")
add(A, "Logical puzzles", "standard", "If three days after today is Saturday, what day was two days before yesterday?", ["Sunday", "Monday", "Saturday", "Tuesday"], 0,
    "Three days after today is Saturday, so today is Wednesday; yesterday was Tuesday, and two days before Tuesday is Sunday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "A tea shop offers 4 kinds of tea and 3 kinds of biscuits. How many different tea-and-biscuit pairs can a customer choose?", ["12", "7", "16", "9"], 0,
    "4 × 3 = 12 pairs.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A fruit seller sold 2/5 of his apples in the morning and 1/3 of the remaining apples in the afternoon. What fraction of the apples is left?", ["2/5", "4/15", "1/3", "3/5"], 0,
    "After the morning 3/5 is left; 1/3 of 3/5 = 1/5 is sold; 3/5 − 1/5 = 2/5 is left.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "Two partners invest Nu. 40,000 and Nu. 50,000 in a shop and share a profit of Nu. 36,000 in the ratio of their investments. How much is the larger share?", ["Nu. 20,000", "Nu. 16,000", "Nu. 18,000", "Nu. 22,500"], 0,
    "40,000 : 50,000 = 4 : 5. 9 parts = 36,000, so 1 part = 4,000; the larger share is 5 × 4,000 = Nu. 20,000.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "foundation", "Compare Column A and Column B.\n\nColumn A: 3/5 of 45\nColumn B: 0.65 × 40", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "3/5 of 45 = 27 and 0.65 × 40 = 26, so Column A is greater.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "From her shop, Choki walks 4 km north, turns right and walks 6 km, then turns right again and walks 9 km. In which direction is she now from her shop?", ["South-east", "North-east", "South-west", "North-west"], 0,
    "Facing north, a right turn faces east (6 km east); another right turn faces south, and 9 km south takes her 5 km south of the start. She is 5 km south and 6 km east: south-east.",
    parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A shop opens at 8:45 a.m. and closes at 7:15 p.m. For how long is it open?", ["10 h 30 min", "9 h 30 min", "10 h 15 min", "11 h 30 min"], 0,
    "8:45 a.m. to 6:45 p.m. is 10 hours; to 7:15 p.m. is 30 minutes more: 10 h 30 min.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "What is the term for the difference between the value of a country’s exports and the value of its imports?", ["Balance of trade", "Inflation", "Gross Domestic Product", "Exchange rate"], 0,
    "The balance of trade is exports minus imports; when imports are larger it is a trade deficit.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "A document that a seller sends to a buyer, listing the goods supplied and the amount to be paid, is called a(n):", ["Invoice", "Ledger", "Licence", "Cheque"], 0,
    "An invoice lists goods or services and the amount due; a ledger is an account book; a cheque is an order to a bank to pay.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a cross made of squares. How many squares will Figure 5 have?",
    ["17", "16", "21", "25"], 0,
    "1, 5, 9, 13: each new figure adds one square to each of the four arms (+4), so Figure 5 has 13 + 4 = 17.", image="/papers/soma/b42-cross.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
T = ("Study the table (real figures; source: Bhutan Trade Statistics 2024, Ministry of Finance) and answer the question.\n\n"
     "Bhutan’s trade in 2024 (Nu. billion)\n\n| | Exports | Imports |\n|---|---|---|\n| With India | 31.3 | 95.3 |\n| With all countries | 43.3 | 115.2 |\n\n")
SRC = " Source: Ministry of Finance, Bhutan Trade Statistics 2024 (reported by The Bhutanese)."
add(DI, "Tables", "foundation", T + "What was Bhutan’s overall trade deficit in 2024 (imports minus exports)?", ["Nu. 71.9 billion", "Nu. 64.0 billion", "Nu. 81.9 billion", "Nu. 158.5 billion"], 0, "115.2 − 43.3 = Nu. 71.9 billion." + SRC)
add(DI, "Tables", "foundation", T + "What was the value of Bhutan’s exports to countries other than India?", ["Nu. 12.0 billion", "Nu. 19.9 billion", "Nu. 31.3 billion", "Nu. 74.6 billion"], 0, "43.3 − 31.3 = Nu. 12.0 billion." + SRC)
add(DI, "Tables", "standard", T + "About what percentage of Bhutan’s exports went to India?", ["About 72%", "About 83%", "About 28%", "About 64%"], 0, "31.3 ÷ 43.3 × 100 ≈ 72.3%." + SRC)
add(DI, "Tables", "standard", T + "About what percentage of Bhutan’s imports came from India?", ["About 83%", "About 72%", "About 17%", "About 95%"], 0, "95.3 ÷ 115.2 × 100 ≈ 82.7%." + SRC)
add(DI, "Tables", "foundation", T + "What was Bhutan’s trade deficit with India?", ["Nu. 64.0 billion", "Nu. 71.9 billion", "Nu. 126.6 billion", "Nu. 54.0 billion"], 0, "95.3 − 31.3 = Nu. 64.0 billion." + SRC)
B = "Study the bar chart (real figures; source: Bhutan Trade Statistics 2024) and answer the question.\n\n"
IMG = "/papers/soma/b42-nonindia.png"
SRC = " Source: Bhutan Trade Statistics 2024, as used by the Agricultural Marketing division (reported by Kuensel via Asia News Network)."
add(DI, "Bar charts", "foundation", B + "What was Bhutan’s trade deficit with countries other than India in 2024?", ["Nu. 7,810 million", "Nu. 8,810 million", "Nu. 6,810 million", "Nu. 31,912 million"], 0, "19,861 − 12,051 = Nu. 7,810 million." + SRC, image=IMG)
add(DI, "Bar charts", "standard", B + "Imports from these countries were about how many times the exports to them?", ["About 1.6 times", "About 2.6 times", "About 1.2 times", "About 2.0 times"], 0, "19,861 ÷ 12,051 ≈ 1.648, about 1.6 times." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the total value of this trade (exports plus imports)?", ["Nu. 31,912 million", "Nu. 30,912 million", "Nu. 32,912 million", "Nu. 7,810 million"], 0, "12,051 + 19,861 = Nu. 31,912 million." + SRC, image=IMG)
H = "Study the bar chart (real figures; source: Department of Revenue and Customs) and answer the question.\n\n"
IMG = "/papers/soma/b42-thailand.png"
SRC = " Source: Department of Revenue and Customs, Bhutan (reported by The Nation, Thailand, April 2025)."
add(DI, "Bar charts", "foundation", H + "By how much did Bhutan’s exports to Thailand rise from 2023 to 2024?", ["Nu. 72.75 million", "Nu. 73.25 million", "Nu. 95.25 million", "Nu. 62.75 million"], 0, "84 − 11.25 = Nu. 72.75 million." + SRC, image=IMG)
add(DI, "Bar charts", "standard", H + "The 2024 exports were about how many times the 2023 exports?", ["About 7.5 times", "About 8.4 times", "About 6.5 times", "About 11 times"], 0, "84 ÷ 11.25 ≈ 7.47, about 7.5 times." + SRC, image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b42-sales.png"
add(DI, "Line charts", "foundation", L + "Between which two months did sales rise the most?", ["May and June", "April and May", "January and February", "February and March"], 0, "Rises: Jan–Feb 25, Feb–Mar 15, Apr–May 35, May–Jun 45 (Mar–Apr fell 10). The largest is May–June.", image=IMG)
add(DI, "Line charts", "foundation", L + "In which month were sales lower than in the month before?", ["April", "March", "May", "February"], 0, "Sales fell from 150 in March to 140 in April.", image=IMG)
add(DI, "Line charts", "standard", L + "What were the average monthly sales from January to June?", ["Nu. 155 thousand", "Nu. 150 thousand", "Nu. 160 thousand", "Nu. 165 thousand"], 0, "110 + 135 + 150 + 140 + 175 + 220 = 930; 930 ÷ 6 = 155.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did sales grow from January to June?", ["100%", "50%", "110%", "220%"], 0, "Rise 220 − 110 = 110; 110 ÷ 110 × 100 = 100%.", image=IMG)
add(DI, "Line charts", "foundation", L + "What were the total sales from April to June?", ["Nu. 535 thousand", "Nu. 395 thousand", "Nu. 545 thousand", "Nu. 525 thousand"], 0, "140 + 175 + 220 = 535.", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b42-expenses.png"
add(DI, "Pie charts", "foundation", P + "How much does the shop spend on rent each month?", ["Nu. 12,000", "Nu. 9,000", "Nu. 20,000", "Nu. 30,000"], 0, "20% of 60,000 = Nu. 12,000.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the “Wages” slice make?", ["54°", "15°", "45°", "60°"], 0, "15% of 360° = 54°.", image=IMG)
add(DI, "Pie charts", "standard", P + "What fraction of the expenses goes on transport and electricity together?", ["3/20", "1/10", "1/5", "3/10"], 0, "10% + 5% = 15% = 15/100 = 3/20.", image=IMG)
V = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b42-van.png"
add(DI, "Distance-time graphs", "foundation", V + "For how many minutes did the van stand still?", ["30", "60", "20", "90"], 0, "The line is flat (distance stays 60 km) from 2 h to 2.5 h: half an hour = 30 minutes.", image=IMG)
add(DI, "Distance-time graphs", "standard", V + "Including the halt, what was the van’s average speed over the 4 hours?", ["30 km/h", "34 km/h", "40 km/h", "35 km/h"], 0, "120 km ÷ 4 h = 30 km/h.", image=IMG)
add(DI, "Statistics basics", "foundation", "A shop counted its customers on seven days: 42, 38, 51, 38, 45, 60 and 38. What is the median?", ["42", "38", "45", "44.6"], 0,
    "In order: 38, 38, 38, 42, 45, 51, 60. The middle (4th) value is 42.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "The price of 1 kg of cheese at eight shops was Nu. 380, 400, 420, 400, 450, 400, 380 and 420. What is the mode?", ["Nu. 400", "Nu. 380", "Nu. 420", "Nu. 406.25"], 0,
    "Nu. 400 appears three times, more often than any other price.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "A trader’s average daily sales for 6 days were Nu. 4,500. On the 7th day he sold goods worth Nu. 6,600. What is his new average for the 7 days?", ["Nu. 4,800", "Nu. 5,550", "Nu. 4,650", "Nu. 5,000"], 0,
    "6 × 4,500 = 27,000; 27,000 + 6,600 = 33,600; 33,600 ÷ 7 = Nu. 4,800.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the value of Bhutan’s exports changed from year to year between 2015 and 2024?", ["Line graph", "Pie chart", "Scatter graph", "Distance–time graph"], 0,
    "A change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nThe three numbers in every row of the grid follow the same rule. Which number should take the place of the question mark?", ["39", "45", "33", "21"], 0,
    "Square the first number and add the second: 3² + 4 = 13, 5² + 2 = 27, so 6² + 3 = 39.", image="/papers/soma/b42-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (an INVITATION LETTER, མགྲོན་འབོད), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and
# spelling. Words of the letter checked in the DDC dictionary: མགྲོན་འབོད p. 152, ཨཔ་དང་ཨའི p. 1087, སློབ་གྲྭ p. 1037,
# གཞི་འཛུགས p. 823, ཉི་ཤུ་རྩ་ལྔ p. 288, ལོ་འཁོར་དུས་སྟོན p. 966, ཚེས p. 767, ཆུ་ཚོད p. 253, འགོ་བཙུགས / མཇུག་བསྡུ (OPP), ཕྱི་རུ p. 578,
# རྫོང་བདག p. 800, སྐུ་མགྲོན་གཙོ་བོ p. 32, སློབ་ཕྲུག p. 1038, གླུ་གར p. 130, སྟོན (verb), ག་ར p. 104, གུང་ཚིགས p. 108, ཕེབས, དབུ་འཛིན p. 631.
# A Dzongkha speaker must check every item before publishing.
DZP = ("ཡི་གུ་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the letter and answer the question.)\n\n"
       "མགྲོན་འབོད།\n"
       "ཨཔ་དང་ཨའི་ཚུ་ལུ།\n"
       "སྤུ་ན་ཁ་ སློབ་གྲྭ་འདི་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ཉི་ཤུ་རྩ་ལྔ་ ཡོདཔ་ལས་ ལོ་འཁོར་དུས་སྟོན་ ཟླ་བ་ ༣ པའི་ ཚེས་ ༡༢ ལུ་ འབད་ནི་ཨིན།\n"
       "དུས་སྟོན་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་ཞིནམ་ལས་ ཕྱི་རུ་ ཆུ་ཚོད་ ༤ ལུ་ མཇུག་བསྡུ་འོང་།\n"
       "རྫོང་བདག་ སྐུ་མགྲོན་གཙོ་བོ་ སྦེ་ ཕེབས་འོང་། སློབ་ཕྲུག་ཚུ་གིས་ གླུ་གར་ སྟོན་འོང་། ག་ར་ལུ་ གུང་ཚིགས་ ཡོདཔ་ཨིན།\n"
       "ཁྱེད་ཚུ་ ཕེབས་གནང་ ཟེར་ ཞུ་ནི་ཨིན།\n"
       "དབུ་འཛིན།\n\n")
DICT = " (DDC Dzongkha-English Dictionary, {}.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("མགྲོན་འབོད་འདི་ ག་ཅི་གི་དོན་ལུ་ཨིན་ན?", "What is the invitation for?", ["ལོ་འཁོར་དུས་སྟོན", "གཉེན་སྟོན", "ཚེས་བཅུ", "རྩེད་འགྲན"], 0,
     "It is for the school's anniversary celebration (ལོ་འཁོར་དུས་སྟོན, anniversary" + DICT.format("p. 966") + ")", "foundation"),
    ("སློབ་གྲྭ་ གཞི་འཛུགས་འབད་དེ་ ལོ་ ག་དེམ་ཅིག་ ཡོད་ག?", "How many years ago was the school established?", ["ཉི་ཤུ་རྩ་ལྔ", "ཉི་ཤུ", "སུམ་ཅུ", "ཉི་ཤུ་རྩ་གཅིག"], 0,
     "Twenty-five years (ཉི་ཤུ་རྩ་ལྔ" + DICT.format("p. 288") + ")", "foundation"),
    ("སྐུ་མགྲོན་གཙོ་བོ་ ག་སྨོ?", "Who is the chief guest?", ["རྫོང་བདག", "དབུ་འཛིན", "སློབ་དཔོན", "ཨཔ་དང་ཨའི"], 0,
     "The Dzongdag comes as chief guest (སྐུ་མགྲོན་གཙོ་བོ 'chief guest'" + DICT.format("p. 32") + ")", "standard"),
    ("དུས་སྟོན་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ལུ་ མཇུག་བསྡུ་འོང་ག?", "At what time will the celebration end?", ["༤", "༩", "༡༢", "༣"], 0,
     "It ends at 4 o'clock in the evening (ཕྱི་རུ་ ཆུ་ཚོད་ ༤; མཇུག་བསྡུ 'end' is the opposite of འགོ་བཙུགས 'begin'" + DICT.format("p. 578") + ")", "standard"),
    ("མགྲོན་འབོད་འདི་ ག་གིས་ ག་ལུ་ བཏང་ཡི་ག?", "Who sent the invitation, and to whom?", ["དབུ་འཛིན་གྱིས་ ཨཔ་དང་ཨའི་ཚུ་ལུ", "རྫོང་བདག་གིས་ དབུ་འཛིན་ལུ", "ཨཔ་དང་ཨའི་ཚུ་གིས་ སློབ་ཕྲུག་ཚུ་ལུ", "སློབ་ཕྲུག་ཚུ་གིས་ རྫོང་བདག་ལུ"], 0,
     "The letter is addressed to the parents (ཨཔ་དང་ཨའི 'parents'" + DICT.format("p. 1087") + ") and signed by the principal (དབུ་འཛིན 'principal', p. 631)", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b42-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཐིག་ཁྲམ", "ཐིག་རིས", ["ཞུ་ཡིག", "ཆུ་ཚོད", "བྱ་དགའ"], "diagram, graph, table", "358"),
    ("ངལ་རངས", "ཡི་རངས", ["རྩེད་འགྲན", "ཕྱི་རུ", "གུང་ཚིགས"], "appreciation, satisfaction", "205 and 877"),
    ("པད་ཚོད", "ཧོན་ཚོད", ["ཀ་ཀུ་རུ", "བླམ་བན་ད", "ཨ་རུ་ར"], "spinach", "524 and 1072"),
    ("གཞུང་ལམ", "རྒྱ་ལམ", ["མགྲོན་པོ", "ཟླ་བ", "ཚེས"], "main road, highway", "827 and 170"),
    ("དཀྲོག་ཁ", "དཀྲོག་གཏམ", ["བྱ་དགའ", "སློབ་གྲྭ", "གཉེན་སྟོན"], "rumour", "12"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if ' ' in pg else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "standard", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ གཡོ་གཡོཝ་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “He is not CROOKED. He is ___.”)",
    ["ཕྲང་ཏང་ཏ", "གཡོ་གཡོཝ", "བྱ་དགའ", "ཡི་རངས"], 0,
    "The opposite of གཡོ་གཡོཝ (crooked, bent) is ཕྲང་ཏང་ཏ (straight, honest, upright). Source: DDC Dzongkha-English Dictionary, pp. 898 and 586 (marked OPP).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཚོང་པ་ཁོ་ལུ་ ད་ལོ་ གྱོང་རྒུད་ མེད། ______ ཡོད།\n\n(Fill the blank with the opposite: “The trader had no LOSS this year. He had ___.”)",
    ["ཁེབ་ས", "གྱོང་རྒུད", "ཞུ་ཡིག", "ཕྱི་རུ"], 0,
    "The opposite of གྱོང་རྒུད (loss, cost) is ཁེབ་ས (profit, gain, earnings). Source: DDC Dzongkha-English Dictionary, pp. 118 and 73 (marked OPP); ཚོང་པ 'businessman, trader' p. 770, ད་ལོ 'this year' p. 386.")
for w, o, wrong, en, pg in [
    ("དགའ་བ", "སྐྱོ་བ", ["ཕྱི་རུ", "ཆུ་ཚོད", "ཞུ་ཡིག"], "gladness, joy / sadness", "140 and 46"),
    ("དམའ་བ", "མཐོ་བ", ["གུང་ཚིགས", "མགྲོན་པོ", "ཚེས"], "low / high", "708 and 376"),
    ("འཕེལ་བ", "འགྲིབ", ["ཕུལ", "སྟོན", "ཕེབས"], "grow, increase / diminish, dwindle", "589 and 161"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'pp.' if ' ' in pg else 'p.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("ང་བཅས་ཀྱིས་ རྫོང་བདག་ལུ་ ______ ཅིག་ ཕུལ་ཡི།", "We offered a ___ (knife) to the Dzongdag.", ["ཕྱག་གྲི", "གྱི་ཅུ", "ངོ་པར", "ཕོགས"],
     "A knife offered to a respected person takes the honorific ཕྱག་གྲི (honorific of གྱི་ཅུ, knife). Source: DDC Dzongkha-English Dictionary, pp. 118 and 572."),
    ("ང་གི་ ______ ཚུ་ ཐིམ་ཕུག་ལུ་ སྡོདཔ་ཨིན།", "My ___ (relatives) live in Thimphu.", ["ཉེཝ", "སྐུ་ཉེ", "སྐུ་པར", "ཕྱག་གྲི"],
     "Honorific words are not used for oneself, so the plain word ཉེཝ (cousin, relative) is correct; སྐུ་ཉེ is its honorific. Source: DDC Dzongkha-English Dictionary, pp. 296 and 33; སྡོད 'stay, live' p. 469."),
    ("རྫོང་བདག་གི་ ______ འདི་ ལེགས་ཤོམ་ཨིན།", "The Dzongdag's ___ (photograph) is fine.", ["སྐུ་པར", "ངོ་པར", "གྱི་ཅུ", "ཕ་ཡུལ"],
     "For a respected person the honorific of ངོ་པར (photograph) is སྐུ་པར. Source: DDC Dzongkha-English Dictionary, pp. 208 and 34."),
    ("རྫོང་བདག་གི་ ______ སྤུ་ན་ཁ་ ཨིན།", "The Dzongdag's ___ (native place) is Punakha.", ["འཁྲུངས་ཡུལ", "ཕ་ཡུལ", "གྱི་ཅུ", "ངོ་པར"],
     "For a respected person the honorific of ཕ་ཡུལ (native land, home) is འཁྲུངས་ཡུལ (birthplace). Source: DDC Dzongkha-English Dictionary, pp. 558 and 100."),
    ("ང་གི་ ______ ཉུང་།", "My ___ (salary) is small.", ["ཕོགས", "གསོལ་ཕོགས", "སྐུ་པར", "ཕྱག་གྲི"],
     "Honorific words are not used for oneself, so the plain word ཕོགས (salary) is correct; གསོལ་ཕོགས is its honorific. Source: DDC Dzongkha-English Dictionary, p. 571."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཚོང་ཁང་______་ནང་ ཅ་ཆས་ མང་རབས་ཅིག་ ཡོད།\n\n(Choose the correct genitive particle: “There are many goods in the shop.”)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ཚོང་ཁང” (shop, DDC Dictionary p. 769) ends in ང, so: ཚོང་ཁང་གི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདབུ་འཛིན་______་ མགྲོན་འབོད་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “The principal wrote the invitation.”)",
    ["གྱིས", "གིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: གྱིས after ན, མ, ར and ལ. “དབུ་འཛིན” ends in ན, so: དབུ་འཛིན་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབཀྲ་ཤིས་______་ ཚོང་ཁང་ ཐིམ་ཕུག་ལུ་ ཡོད།\n\n(Choose the correct genitive particle: “Tashi's shop is in Thimphu.”)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “བཀྲ་ཤིས” ends in ས, so: བཀྲ་ཤིས་ཀྱི་ཚོང་ཁང་ (The Grammar of Dzongkha, ch. 4, p. 103; Thimphu is spelt ཐིམ་ཕུག as in the Grammar).")
add(DZ, "Grammar and spelling", "advanced", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཚོང་ཁང་འདི་ནང་ གོང་མཐོ་______ འདི་ གཟི་ཨིན།\n\n(Choose the correct word: “In this shop the MOST expensive thing is the zi.”)",
    ["ཤོས", "བ", "ཀྱིས", "ལུ"], 0, "The superlative ‘most’ is shown by ཤོས, e.g. གོང་མཐོ་ཤོས་གཟི་ཨིན། ‘Cat’s eye onyx (zi) is the most expensive thing’ (The Grammar of Dzongkha, ch. 4 §5, pp. 125–127). བ is the comparative ‘than’.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “invitation” is correct?)", ["མགྲོན་འབོད", "མགྲོན་བོད", "མགྲོན་འབོར", "འགྲོན་འབོད"], 0,
    "Invitation is spelt མགྲོན་འབོད. Source: DDC Dzongkha-English Dictionary, p. 152.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch42():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose
    ex, im, exi, imi = 43.3, 115.2, 31.3, 95.3  # REAL (Bhutan Trade Statistics 2024 via The Bhutanese)
    assert isclose(im - ex, 71.9) and isclose(ex - exi, 12.0) and round(exi / ex * 100) == 72 and round(imi / im * 100) == 83 and isclose(imi - exi, 64.0)
    nx, nm = 12051, 19861  # REAL (BTS 2024, trade with countries other than India)
    assert nm - nx == 7810 and round(nm / nx, 1) == 1.6 and nx + nm == 31912
    assert abs((ex - exi) - nx / 1000) < .1 and abs((im - imi) - nm / 1000) < .1  # the two sources agree (to rounding)
    t23, t24 = 11.25, 84  # REAL (DRC via The Nation)
    assert isclose(t24 - t23, 72.75) and round(t24 / t23, 1) == 7.5
    s = {"Jan": 110, "Feb": 135, "Mar": 150, "Apr": 140, "May": 175, "Jun": 220}
    v = list(s.values()); rises = [b - a for a, b in zip(v, v[1:])]
    assert rises == [25, 15, -10, 35, 45] and rises.index(max(rises)) == 4 and sum(v) / 6 == 155 and (220 - 110) / 110 * 100 == 100 and 140 + 175 + 220 == 535
    assert 60000 * .2 == 12000 and 360 * .15 == 54 and F(15, 100) == F(3, 20)
    assert (2.5 - 2) * 60 == 30 and 120 / 4 == 30
    c = sorted([42, 38, 51, 38, 45, 60, 38]); assert c[3] == 42 and round(sum(c) / 7, 1) == 44.6
    p = [380, 400, 420, 400, 450, 400, 380, 420]; assert Counter(p).most_common(1)[0] == (400, 3) and sum(p) / 8 == 406.25
    assert (6 * 4500 + 6600) / 7 == 4800 and (4500 + 6600) / 2 == 5550
    assert [a * a + b for a, b in [(3, 4), (5, 2), (6, 3)]] == [13, 27, 39] and [4 * (n - 1) + 1 for n in range(1, 6)] == [1, 5, 9, 13, 17]
    assert 52 - 19 + 1 == 34 and (1800 - 1500) / 1500 * 100 == 20 and 1240 * .75 == 930 and isclose(.65 * 420, 273)
    t = [5]
    for _ in range(5): t.append(t[-1] * 2 + 2)
    assert t == [5, 12, 26, 54, 110, 222] and [6, 8, 12, 18, 26, 36] == [6 + k * (k + 1) for k in range(6)]
    assert [ord(ch) - 64 for ch in "ACFHK"] == [1, 3, 6, 8, 11] and chr(64 + 11 + 2) == "M" and chr(ord("M") + 1) + chr(ord("F") + 2) == "NH"
    assert [a * a + b * b for a, b in [(1, 7), (3, 4), (6, 2), (5, 5)]] == [50, 25, 40, 50]
    assert sorted("TAPOOT") == sorted("POTATO") and 4 * 3 == 12 and [14 ** 2, 16 ** 2, 18 ** 2] == [196, 256, 324] and int(290 ** .5) ** 2 != 290
    assert 1 - F(2, 5) - F(1, 3) * F(3, 5) == F(2, 5) and 36000 // 9 * 5 == 20000 and F(3, 5) * 45 == 27 and isclose(.65 * 40, 26)
    pos = [0, 0]; pos[1] += 4; pos[0] += 6; pos[1] -= 9; assert pos == [6, -5]  # 6 km east, 5 km south: south-east
    assert (19 * 60 + 15) - (8 * 60 + 45) == 630  # 10 h 30 min
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 5 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 10
    assert all(x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert all("all of the above" not in o.lower() and "none of the above" not in o.lower() for x in Q for o in x["opts"])


check_batch42()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

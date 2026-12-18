# PE batch 46 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a COMPLAINT LETTER
# (households to the municipal office about a broken water supply, ཞུ་ཡིག), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI (WASTE AND ENVIRONMENT): six items use REAL published figures (founder rule 30 Nov 2026), each with its source named;
# all other charts are illustrative. The official sites (nsb.gov.bt, undp.org, unescap.org) could not be opened from the
# session, so the figures were taken from web-search extracts of the reports below (18 Dec 2026):
#   - National Waste Inventory Survey 2019 (National Statistics Bureau with the National Environment Commission, urban
#     areas, Nov-Dec 2019): 172.16 tonnes of solid waste a day; food waste 45.9%, plastics 17.1%, paper and cardboard 15.8%
#     ("all other types" = 21.2% is the remainder). CTC-N document, https://www.ctc-n.org/file-download/download/public/30085 ;
#     NSB, https://nsb.gov.bt/download/5089 ; UNESCAP-hosted "Waste Inventory Report - baseline data for SDGs and NKRAs, Bhutan",
#     https://unescap.org/sites/default/files/APS2020/59_Waste_Inventory_Report-baseline_data_for_SDGs_and_NKRAs_Bhutan.pdf
#   - National Waste Inventory Survey 2025 (launched 4 June 2026): 240,940 kg of waste a day, about 40% more than in 2019;
#     waste per person per day in government offices fell from 0.19 kg (2019) to 0.127 kg (2025). UNDP Bhutan, "Bhutan's latest
#     national waste survey provides critical data needed for strengthening waste management" (June 2026),
#     https://www.undp.org/bhutan/news/bhutans-latest-national-waste-survey-provides-critical-data-needed-strengthening-waste-management ;
#     BBS report on the survey, https://www.bbs.bt/242924/
#     (The 2025 wet/dry/plastic split and the 2025 per-person national figure could not be confirmed, so NO item uses them.)
# English passage facts (Centenary Farmers' Market, Thimphu), checked 18 Dec 2026 from web-search extracts:
#   - beside the Wang Chhu, north of Changlimithang Stadium; the largest vegetable market in the country; about 400 stalls;
#     farmers from across the country and vendors sell there; fresh and dried chillies and other produce; busiest at the
#     weekend; it gives self-employment to farmers and vendors (Druk Asia, https://www.drukasia.com/bhutan/thimphu/centenary-farmers-market/ ;
#     Little Bhutan, https://littlebhutan.com/attractions/thimphu/centenary-farmers-market/ ; Tour My India,
#     https://www.tourmyindia.com/international/bhutan/centenary-farmers-market-thimphu/).
#   - many vendors are women (The Diplomat, "The hope and struggles of Bhutan's women vegetable vendors", July 2020,
#     https://thediplomat.com/2020/07/the-hope-and-struggles-of-bhutans-women-vegetable-vendors).
#   - management moved from the Thimphu City Corporation to the Ministry of Agriculture in 2009 (FAOLEX, https://faolex.fao.org/docs/pdf/bhu98839.pdf).
#   - during COVID-19 Thimphu Thromde opened smaller vegetable markets in different zones, and vendors there now serve many
#     shoppers who used to go to the main market (BBS, "CFM vendors losing customers to zone markets", https://www.bbs.bt/cfm-vendors-losing-customers-to-zone-markets).
#   - the renovated upper part reopened to the public in September 2023 (Daily Bhutan, "Thimphu's Centenary Farmers Market back in
#     business after year-long revamp", https://www.dailybhutan.com/article/thimphus-centenary-farmers-market-back-in-business-after-year-long-revamp).
#   Opening days/hours differ between sources, so the passage says only that it is busiest at the weekend.
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); printed pages cited in each explanation.
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batches 39 and 45).
BATCH = "pe-batch-46"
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
           "The Centenary Farmers’ Market stands beside the Wang Chhu in Thimphu, a short way north of Changlimithang "
           "Stadium. It is the largest vegetable market in the country and has around 400 stalls. Shoppers come for fresh and "
           "dried chillies, vegetables, fruit and other local produce, and the market is at its busiest at the weekend.\n\n"
           "Two kinds of sellers run the stalls. Some are farmers who bring their own harvest from different parts of the "
           "country; others are vendors who buy produce and resell it. Many of the vendors are women, and for them the market "
           "is a source of self-employment. For farmers, it is a place to sell directly to buyers in the capital.\n\n"
           "In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture. "
           "During the COVID-19 pandemic, Thimphu Thromde opened smaller vegetable markets in different zones of the city, "
           "and many shoppers who once came to the main market now buy closer to home. The renovated upper part of the market "
           "was reopened to the public in September 2023.\n\n")
PQ = [
    ("According to the passage, who took over the management of the market in 2009?",
     ["The Ministry of Agriculture", "The Thimphu City Corporation", "Thimphu Thromde", "The farmers who sell there"], 0,
     "“In 2009 the management of the market passed from the Thimphu City Corporation to the Ministry of Agriculture.”"),
    ("Why, according to the passage, do many shoppers no longer come to the main market?",
     ["Smaller vegetable markets opened in different zones, so they buy closer to home", "The market was closed after 2009",
      "Prices at the main market became too high", "The market now opens only on weekdays"], 0,
     "During the pandemic Thimphu Thromde opened smaller zone markets, “and many shoppers who once came to the main market now buy closer to home.”"),
    ("What is the difference between the two kinds of sellers described in the passage?",
     ["Farmers sell their own harvest, while vendors buy produce and resell it", "Farmers sell only chillies, while vendors sell only fruit",
      "Farmers sell on weekdays, while vendors sell at the weekend", "Farmers work for the ministry, while vendors work for the thromde"], 0,
     "“Some are farmers who bring their own harvest …; others are vendors who buy produce and resell it.”"),
    ("The word “renovated” in the last paragraph most nearly means",
     ["repaired and improved", "newly discovered", "pulled down", "closed for good"], 0,
     "To renovate a building is to repair and improve it; the upper part was reopened after the work."),
    ("Which of the following is NOT stated in the passage?",
     ["The market is open every day of the week.", "It is the largest vegetable market in the country.",
      "It has around 400 stalls.", "Its renovated upper part reopened in September 2023."], 0,
     "The passage says only that the market is busiest at the weekend; it says nothing about it opening every day. The other three are stated."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (2, 3, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b46-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Neither the farmer nor his two sons ______ at the stall this morning.", ["are", "is", "was", "has"], 0,
    "With “neither … nor”, the verb agrees with the nearer subject: “his two sons” is plural, so “are”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Of all the stalls in the market, Pema’s sells the ______ potatoes.", ["cheapest", "cheaper", "most cheap", "more cheaper"], 0,
    "Comparing more than two things takes the superlative; “cheap” is a short adjective, so it is “cheapest”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "Every Friday, fresh vegetables ______ to the market by farmers from nearby villages.", ["are brought", "bring", "are bringing", "have brought"], 0,
    "The vegetables do not bring themselves; they receive the action, so the present simple passive is needed: “are brought … by farmers”.")
add(ENG, "Grammar", "standard", FILL + "After ten years at the market, the vendor is used to ______ up before dawn.", ["getting", "get", "got", "be getting"], 0,
    "“Be used to” (= be accustomed to) is followed by a noun or an -ing form: “is used to getting up”.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "Each of the vendors ______ a numbered stall.", ["has", "have", "are having", "were having"], 0,
    "“Each of …” is singular, so it takes the singular verb “has”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “pour” and “pore”?",
    ["To pour is to make a liquid flow from a container; to pore over something is to study it closely.", "To pore is to make a liquid flow; to pour is to study closely.",
     "Both mean to rain heavily.", "Both are kinds of container."], 0,
    "She poured the tea into the cups; the farmer pored over the price list. (A pore is also a tiny opening in the skin.)",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “perishable” is correct?",
    ["Tomatoes are perishable, so the vendor tries to sell them on the day they arrive.", "The steel bridge is perishable and will last a hundred years.",
     "He spoke in a perishable voice.", "She perishabled the beans in a sack."], 0,
    "Perishable goods, such as fresh vegetables, go bad quickly.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “barter” mean?", ["To exchange goods for other goods without using money", "To sell goods at a very high price",
    "To borrow money from a bank", "To throw away goods that are spoiled"], 0,
    "In a barter, for example, a farmer gives rice and receives cheese in return; no money is used.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "Vegetable peels are ______, so they can be turned into compost.", ["biodegradable", "waterproof", "flammable", "transparent"], 0,
    "Biodegradable materials can be broken down naturally by bacteria and other living things, which is what happens in a compost heap.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “food grown without chemical fertilisers or pesticides”.", ["Organic", "Synthetic", "Imported", "Processed"], 0,
    "Organic food is grown without artificial chemicals; synthetic means man-made, and processed food has been changed in a factory.")

for sent, right, wrong, exp in [
    ("The PUNGENT smell of dried chillies filled the hall.", "sharp and strong", ["faint", "sweet", "pleasant and mild"], "Pungent means having a sharp, strong smell or taste."),
    ("By noon the spinach had WILTED in the hot sun.", "drooped", ["grown", "ripened", "frozen"], "Wilted means (of a plant) became limp and drooped."),
    ("Good rain gave the farmers a BOUNTIFUL harvest of potatoes.", "plentiful", ["poor", "late", "small"], "Bountiful means large in quantity; plentiful."),
    ("A VERSATILE vegetable such as the potato can be cooked in many ways.", "adaptable", ["expensive", "rare", "tasteless"], "Versatile means able to be used in many different ways."),
    ("The farmer made a MODEST profit from his first harvest.", "small", ["huge", "secret", "sudden"], "Modest (of an amount) means not large."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("fragrant", "foul-smelling", ["sweet-smelling", "perfumed", "aromatic"], "Fragrant means having a pleasant smell; foul-smelling means having a very unpleasant smell."),
    ("wholesale", "retail", ["bulk", "large-scale", "mass"], "Wholesale is selling goods in large amounts to traders; retail is selling in small amounts to the public."),
    ("tender", "tough", ["soft", "delicate", "gentle"], "Tender (of food) means soft and easy to cut or chew; tough means hard to cut or chew."),
    ("profit", "loss", ["gain", "earnings", "return"], "A profit is money gained; a loss is money lost."),
    ("spoil", "preserve", ["rot", "decay", "go bad"], "Food that spoils goes bad; to preserve food is to keep it from going bad (by drying, salting or cooling it)."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("profit", "spoil") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a list of 46 vendors arranged by their sales, Pem is 19th from the top. What is her position from the bottom?", ["28th", "27th", "29th", "26th"], 0,
    "Position from the bottom = 46 − 19 + 1 = 28.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "At a market, a sack of potatoes is heavier than a sack of onions but lighter than a sack of rice. A sack of maize is heavier than the sack of rice. Which sack is the lightest?", ["Onions", "Potatoes", "Rice", "Maize"], 0,
    "Order from lightest: onions, potatoes, rice, maize. The lightest is the sack of onions.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "A vendor buys a cabbage for Nu. 40 and sells it for Nu. 34. What is his loss percentage?", ["15%", "6%", "17.6%", "12%"], 0,
    "Loss = 40 − 34 = 6; 6 ÷ 40 × 100 = 15%. (17.6% is the loss wrongly taken on the selling price.)", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "A vendor’s Saturday sales rose from Nu. 2,400 last week to Nu. 3,000 this week. By what percentage did they rise?", ["25%", "20%", "60%", "30%"], 0,
    "Rise = 3,000 − 2,400 = 600; 600 ÷ 2,400 × 100 = 25%. (20% is the rise wrongly divided by the new value, 3,000.)",
    parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "If 3 kg of tomatoes cost Nu. 135, how much will 7 kg cost?", ["Nu. 315", "Nu. 305", "Nu. 945", "Nu. 280"], 0,
    "1 kg costs 135 ÷ 3 = Nu. 45; 7 kg cost 7 × 45 = Nu. 315.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nX  V  S  O  J  ?", ["D", "E", "C", "F"], 0,
    "The letters go back 2, 3, 4, 5 places, so the next step is 6: J (10) − 6 = D (4).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nCY  EW  GU  ?", ["IS", "HT", "IT", "JS"], 0,
    "The first letter moves forward two places (C, E, G, I) and the second moves back two places (Y, W, U, S), giving IS.",
    parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 5, 14, 41, ?", ["122", "123", "121", "82"], 0,
    "Each number is three times the one before minus 1: 2 × 3 − 1 = 5, 5 × 3 − 1 = 14, 14 × 3 − 1 = 41, 41 × 3 − 1 = 122.",
    parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n120, 116, 108, 96, 80, ?", ["60", "64", "56", "62"], 0,
    "The numbers fall by 4, 8, 12, 16, so the next fall is 20: 80 − 20 = 60.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n6, 4 = 14\n7, 3 = 11\n5, 5 = 15\nthen 8, 5 = ?", ["27", "40", "13", "35"], 0,
    "Rule: multiply the two numbers and subtract their sum. 24 − 10 = 14, 21 − 10 = 11, 25 − 10 = 15, so 40 − 13 = 27.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nBasket is to vegetables as quiver is to:", ["Arrows", "Bow", "Archer", "Target"], 0,
    "A basket holds vegetables; a quiver holds arrows.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nKilogram is to mass as litre is to:", ["Volume", "Water", "Length", "Milk"], 0,
    "A kilogram is a unit of mass; a litre is a unit of volume. (Water and milk are things measured, not quantities.)",
    parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters BAGEBAC, you get the name of a(n):", ["Vegetable", "Bird", "Tree", "River"], 0,
    "BAGEBAC unscrambles to CABBAGE, a vegetable.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which vegetable is the odd one out: spinach, lettuce, cabbage, carrot?", ["Carrot", "Spinach", "Lettuce", "Cabbage"], 0,
    "We eat the leaves of spinach, lettuce and cabbage; we eat the root of a carrot.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some farmers are vendors. All vendors are early risers.\n\nConclusions:\nI. Some farmers are early risers.\nII. All early risers are farmers.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither conclusion follows"], 0,
    "The farmers who are vendors are early risers, so I follows. Nothing says every early riser is a farmer, so II does not follow.")
add(A, "Logical puzzles", "standard", "Karma, Lhamo, Nima and Sangay each sell a different vegetable: beans, chillies, peas or spinach. Lhamo sells peas. Sangay sells beans. Karma does not sell chillies. What does Nima sell?",
    ["Chillies", "Spinach", "Peas", "Beans"], 0,
    "Peas (Lhamo) and beans (Sangay) are taken. Karma does not sell chillies, so Karma sells spinach, which leaves chillies for Nima.",
    parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "A cook makes a salad by choosing 3 of 5 different vegetables. How many different salads can she make?", ["10", "15", "60", "8"], 0,
    "The order does not matter: 5 × 4 × 3 ÷ (3 × 2 × 1) = 60 ÷ 6 = 10. (60 counts each choice once for every order.)", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "Sonam spent 1/4 of her money on rice and 2/5 of it on vegetables. She had Nu. 280 left. How much money did she have at first?", ["Nu. 800", "Nu. 700", "Nu. 1,120", "Nu. 640"], 0,
    "She spent 1/4 + 2/5 = 13/20, so 7/20 of her money is left. 7/20 = Nu. 280, so 1/20 = 40 and the whole is 20 × 40 = Nu. 800.",
    parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Beans and peas are mixed in the ratio 3 : 5 in a 64 kg sack. How many kilograms of peas are in the sack?", ["40 kg", "24 kg", "38 kg", "32 kg"], 0,
    "There are 3 + 5 = 8 parts; one part is 64 ÷ 8 = 8 kg, so peas = 5 × 8 = 40 kg.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 0.3 × 0.3\nColumn B: 0.3 ÷ 3", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "Column A = 0.09; Column B = 0.1. Column B is greater.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "From his house, Karma walks 3 km north, 4 km east, 3 km south and then 1 km west. Where is he now from his house?", ["3 km east", "5 km east", "3 km west", "11 km north"], 0,
    "North 3 and south 3 cancel out. East 4 and west 1 leave 4 − 1 = 3 km east of the house.",
    parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A farmer’s truck leaves the village at 4:50 a.m. and reaches the market at 7:35 a.m. How long is the journey?", ["2 hours 45 minutes", "3 hours 15 minutes", "2 hours 15 minutes", "3 hours 45 minutes"], 0,
    "From 4:50 to 7:50 is 3 hours; 7:35 is 15 minutes earlier, so the journey takes 2 hours 45 minutes.",
    parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "In waste management, what do the “3 Rs” stand for?", ["Reduce, Reuse, Recycle", "Remove, Replace, Repair", "Read, Record, Report", "Rest, Repeat, Return"], 0,
    "The 3 Rs are Reduce (make less waste), Reuse (use things again) and Recycle (turn waste into new products).",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "standard", "In which year did Bhutan’s Parliament pass the Waste Prevention and Management Act?", ["2009", "1999", "2015", "2020"], 0,
    "The Waste Prevention and Management Act of Bhutan was passed in 2009 (rules under it followed later). Source: Waste Prevention and Management Act of Bhutan 2009.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nThe clocks follow a pattern. What time will the clock in Figure 5 show?",
    ["7:00", "6:30", "7:30", "6:00"], 0,
    "The clocks show 1:00, 2:30, 4:00 and 5:30: each is 1 hour 30 minutes later than the one before. 5:30 + 1:30 = 7:00.", image="/papers/soma/b46-clocks.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = ("Study the bar chart (real figures; source: National Waste Inventory Survey 2019, National Statistics Bureau and National Environment "
     "Commission) and answer the question. The survey found 172.16 tonnes of solid waste generated a day.\n\n")
IMG = "/papers/soma/b46-composition.png"
SRC = " Source: National Waste Inventory Survey 2019 (National Statistics Bureau with the National Environment Commission)."
add(DI, "Bar charts", "standard", G + "About how many tonnes of plastics were generated each day?", ["About 29.4 tonnes", "About 27.2 tonnes", "About 17.1 tonnes", "About 36.5 tonnes"], 0,
    "17.1% of 172.16 = 0.171 × 172.16 ≈ 29.4 tonnes. (27.2 is paper and cardboard, 36.5 is all other types.)" + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "The share of food waste is about how many times the share of paper and cardboard?", ["About 2.9 times", "About 2.7 times", "About 2.2 times", "About 3.9 times"], 0,
    "45.9 ÷ 15.8 ≈ 2.9. (45.9 ÷ 17.1 ≈ 2.7 compares with plastics; 45.9 ÷ 21.2 ≈ 2.2 compares with all other types.)" + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What percentage of the waste was plastics and paper and cardboard together?", ["32.9%", "30.9%", "38.3%", "33.9%"], 0,
    "17.1% + 15.8% = 32.9%." + SRC, image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b46-schools.png"
add(DI, "Bar charts", "foundation", B + "Which school collected the most waste in total?", ["School C", "School A", "School B", "School D"], 0,
    "Totals: A 120 + 60 = 180 kg, B 95 + 85 = 180 kg, C 140 + 45 = 185 kg, D 80 + 70 = 150 kg. School C collected the most.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many kilograms of paper did the four schools collect altogether?", ["435 kg", "260 kg", "695 kg", "425 kg"], 0,
    "120 + 95 + 140 + 80 = 435 kg. (260 kg is the plastic total.)", image=IMG)
add(DI, "Bar charts", "standard", B + "At which school was the ratio of paper to plastic exactly 2 : 1?", ["School A", "School B", "School C", "School D"], 0,
    "A: 120 : 60 = 2 : 1. B: 95 : 85, C: 140 : 45 (about 3.1 : 1), D: 80 : 70. Only School A.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b46-compost.png"
add(DI, "Line charts", "standard", L + "In which month was the gap between compost produced and compost sold the largest?", ["March", "January", "May", "June"], 0,
    "Unsold compost: Jan 40 − 32 = 8, Feb 4, Mar 50 − 41 = 9, Apr 1, May 7, Jun 3 tonnes. March has the largest gap.", image=IMG)
add(DI, "Line charts", "foundation", L + "How many tonnes of compost did the plant produce from January to June altogether?", ["295 tonnes", "263 tonnes", "285 tonnes", "305 tonnes"], 0,
    "40 + 44 + 50 + 46 + 55 + 60 = 295 tonnes. (263 tonnes is the total sold.)", image=IMG)
add(DI, "Line charts", "foundation", L + "By what percentage did the compost produced increase from January to June?", ["50%", "20%", "33%", "78%"], 0,
    "From 40 to 60 tonnes: increase 20; 20 ÷ 40 × 100 = 50%.", image=IMG)
L2 = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b46-stall.png"
add(DI, "Line charts", "standard", L2 + "Between which two consecutive hours did the number of customers served rise the most?", ["From 7–8 to 8–9", "From 8–9 to 9–10", "From 9–10 to 10–11", "From 11–12 to 12–1"], 0,
    "Rises: 12 → 30 is +18; 30 → 45 is +15. After 9–10 the numbers fall. The biggest rise is from 7–8 to 8–9.", image=IMG)
add(DI, "Line charts", "standard", L2 + "About what percentage of all the customers served from 7 a.m. to 1 p.m. were served in the busiest hour?", ["About 27%", "About 45%", "About 23%", "About 30%"], 0,
    "Total = 12 + 30 + 45 + 38 + 25 + 18 = 168. Busiest hour (9–10): 45 ÷ 168 × 100 ≈ 26.8%, about 27%.", image=IMG)
T = ("Study the table (real figures; source: National Waste Inventory Surveys 2019 and 2025, National Statistics Bureau) and answer the question.\n\n"
     "Waste in Bhutan\n\n| Item | 2019 | 2025 |\n|---|---|---|\n| Waste generated per day (kg) | 172,160 | 240,940 |\n"
     "| Waste per person per day in government offices (kg) | 0.19 | 0.127 |\n\n")
SRC = (" Source: National Waste Inventory Survey 2019 (172.16 tonnes a day) and National Waste Inventory Survey 2025 (launched June 2026), "
       "as reported by UNDP Bhutan and BBS.")
add(DI, "Tables", "foundation", T + "By how many kilograms did the waste generated per day increase from 2019 to 2025?", ["68,780 kg", "69,780 kg", "67,780 kg", "68,870 kg"], 0,
    "240,940 − 172,160 = 68,780 kg." + SRC)
add(DI, "Tables", "standard", T + "By about what percentage did the waste generated per day increase from 2019 to 2025?", ["About 40%", "About 29%", "About 69%", "About 14%"], 0,
    "68,780 ÷ 172,160 × 100 ≈ 40.0%. (About 29% is the increase wrongly divided by the 2025 figure.)" + SRC)
add(DI, "Tables", "advanced", T + "By about what percentage did the waste per person per day in government offices fall from 2019 to 2025?", ["About 33%", "About 50%", "About 63%", "About 6%"], 0,
    "Fall = 0.19 − 0.127 = 0.063 kg; 0.063 ÷ 0.19 × 100 ≈ 33.2%. (About 50% is the fall wrongly divided by the 2025 value.)" + SRC)
T2 = ("Study the table (illustrative figures) and answer the question.\n\n"
      "Prices paid by a scrap dealer\n\n| Item | Price (Nu. per kg) |\n|---|---|\n| Plastic (PET) bottles | 12 |\n| Cardboard | 5 |\n"
      "| Aluminium cans | 60 |\n| Glass bottles | 2 |\n\n")
add(DI, "Tables", "standard", T2 + "A school sells 25 kg of PET bottles, 40 kg of cardboard and 3 kg of aluminium cans. How much money does it receive?", ["Nu. 680", "Nu. 500", "Nu. 740", "Nu. 620"], 0,
    "25 × 12 = 300; 40 × 5 = 200; 3 × 60 = 180. Total = 300 + 200 + 180 = Nu. 680.")
add(DI, "Tables", "foundation", T2 + "How many kilograms of cardboard bring the same money as 5 kg of aluminium cans?", ["60 kg", "12 kg", "25 kg", "300 kg"], 0,
    "5 kg of cans = 5 × 60 = Nu. 300; 300 ÷ 5 = 60 kg of cardboard.")
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b46-stalls.png"
add(DI, "Pie charts", "foundation", P + "How many of the 400 stalls mainly sell chillies?", ["80", "60", "20", "100"], 0, "20% of 400 = 80.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the “Fruit” slice make?", ["54°", "15°", "60°", "45°"], 0, "15% of 360° = 54°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How many more stalls sell vegetables than fruit and dairy together?", ["88", "120", "92", "180"], 0,
    "Vegetables 45%; fruit and dairy 15% + 8% = 23%. Difference 22% of 400 = 88.", image=IMG)
add(DI, "Statistics basics", "foundation", "Five sacks of rice weigh 12 kg, 15 kg, 9 kg, 18 kg and 21 kg. What is their mean weight?", ["15 kg", "18 kg", "12 kg", "75 kg"], 0,
    "12 + 15 + 9 + 18 + 21 = 75; 75 ÷ 5 = 15 kg.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "What is the median of 14, 8, 20, 11, 17 and 25?", ["15.5", "14", "17", "15.8"], 0,
    "In order: 8, 11, 14, 17, 20, 25. With six values the median is the mean of the 3rd and 4th: (14 + 17) ÷ 2 = 15.5. (15.8 is the mean.)",
    parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 34, 19, 47, 28 and 41?", ["28", "47", "19", "34"], 0,
    "Range = largest − smallest = 47 − 19 = 28.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "A vendor sells 20 kg of beans at Nu. 60 per kg and 30 kg at Nu. 80 per kg. What is the average price per kilogram for all 50 kg?", ["Nu. 72", "Nu. 70", "Nu. 75", "Nu. 68"], 0,
    "Money = 20 × 60 + 30 × 80 = 1,200 + 2,400 = 3,600; 3,600 ÷ 50 = Nu. 72 (not the simple average 70, because more was sold at Nu. 80).",
    parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a town’s total waste each type of waste (food, plastic, paper and so on) makes up?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are best shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nEach row follows the same rule. Which number replaces the question mark?", ["18", "14", "16", "9"], 0,
    "In each row the third number is twice the sum of the first two: (3 + 5) × 2 = 16, (4 + 6) × 2 = 20, so (7 + 2) × 2 = 18.", image="/papers/soma/b46-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension on a COMPLAINT LETTER (households to the municipal office about the water supply),
# 5 synonyms, 5 antonyms, 5 word usage (honorifics), 5 grammar and spelling. A Dzongkha speaker must check every item.
# Passage words in the DDC Dictionary: ཞུ་ཡིག application p. 814; གུས་ཞབས civility p. 109; ཁྲོམ་སྡེ་ལས་འཛིན municipal
# corporation p. 90; འགོ་དཔོན officer p. 155; ཞུ་དོན subject p. 814; སྐོར concerning p. 37; སྡོད live, stay p. 469; ཁྱིམ house
# p. 79; ཚེས date p. 767; ལམ road p. 950; བཟོ་བ make, build p. 856; སྐབས occasion, time p. 29; དུང་ལམ pipeline p. 390;
# སྐྱོན་ཆགས damage p. 47; ཉིནམ day p. 290; རིང during p. 920; ཆུ water p. 249; འཐུང་ཆུ drinking water p. 380; ཆུ་མིག spring
# p. 252; འབག carry p. 636; ཨ་ལུ child p. 1084; རྒསཔ old person p. 166; དཀའ་ངལ difficulty p. 8; མགྱོགས་པ quickly p. 150;
# ཉམས་བཅོས repair p. 284; ཕུལ submit p. 567; བསོད་ནམས (name) p. 1059.
DZP = ("ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the letter and answer the question.)\n\n"
       "ཞུ་ཡིག\n"
       "གུས་ཞབས་ ཐིམ་ཕུག་ ཁྲོམ་སྡེ་ལས་འཛིན་གྱི་ འགོ་དཔོན་ལུ།\n"
       "ཞུ་དོན། ཆུ་ མ་འོང་བའི་སྐོར།\n"
       "ང་བཅས་ སྡོད་སའི་ས་ཁོངས་ནང་ ཁྱིམ་ ༣༠ ཡོད། ཟླ་ ༡༡ པའི་ ཚེས་ ༥ ལུ་ ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས་སྟེ་ "
       "ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང་། ང་བཅས་ཀྱིས་ འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག་དོ་ཡོདཔ་ཨིན། ཨ་ལུ་དང་ རྒསཔ་ཚུ་ལུ་ དཀའ་ངལ་ "
       "ཡོདཔ་ལས་ དུང་ལམ་ མགྱོགས་པ་ར་ ཉམས་བཅོས་ འབད་གནང་ ཞུ།\n"
       "ཞུ་ཡིག་ཕུལ་མི། བསོད་ནམས།\n\n")
DK = " (Letter: word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes; ས་ཁོངས area p. 1002.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཞུ་ཡིག་འདི་ ག་ཅི་གི་ སྐོར་ལས་ཨིན་ན?", "What is this letter about?", ["ཆུ་ མ་འོང་བ", "ལམ་ གསརཔ་ བཟོ་ནི", "སློབ་གྲྭ་ གསརཔ", "ཚོད་བསྲེ་ ཉོ་ནི"], 0,
     "The subject line (ཞུ་དོན) says: ཆུ་ མ་འོང་བའི་སྐོར (about the water not coming). གསརཔ new p. 1045; ཚོད་བསྲེ vegetable p. 773.", "foundation"),
    ("ས་ཁོངས་ནང་ ཁྱིམ་ ག་དེམ་ཅིག་ ཡོད་ག?", "How many houses are there in the area?", ["༣༠", "༦", "༥", "༡༡"], 0,
     "ཁྱིམ་ ༣༠ ཡོད (there are 30 houses). ༦ is the number of days, ༥ the date and ༡༡ the month.", "foundation"),
    ("དུང་ལམ་ལུ་ སྐྱོན་ ནམ་ ཆགས་ཅི་ག?", "When was the pipeline damaged?", ["ལམ་ བཟོ་བའི་སྐབས", "ཆརཔ་ རྐྱབ་པའི་སྐབས", "ཁྱིམ་ བཟོ་བའི་སྐབས", "ཕྱི་རུ"], 0,
     "ལམ་ བཟོ་བའི་སྐབས་ དུང་ལམ་ལུ་ སྐྱོན་ཆགས (the pipeline was damaged while the road was being built). ཆརཔ rain p. 249; ཕྱི་རུ evening p. 578.", "standard"),
    ("ཉིནམ་ ག་དེམ་ཅིག་གི་རིང་ ཆུ་ མ་འོང་ག?", "For how many days has the water not come?", ["༦", "༥", "༣༠", "༡༡"], 0,
     "ཉིནམ་ ༦ གི་རིང་ ཆུ་ མ་འོང (no water for six days). ༥ is the date on which the pipeline was damaged.", "standard"),
    ("འཐུང་ཆུ་ ག་ཏེ་ལས་ འབག་དོ་ཡོདཔ་སྨོ?", "From where are the households carrying drinking water?", ["ཆུ་མིག", "སློབ་གྲྭ", "ཁྲོམ་སྡེ་ལས་འཛིན", "ལམ"], 0,
     "འཐུང་ཆུ་ ཆུ་མིག་ལས་ འབག (they carry drinking water from a spring; ཆུ་མིག spring, DDC Dictionary p. 252).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + DK, passage="soma-b46-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཞིབ་ཆ", "ཞིབ་ཞིབ", ["ཆུ་མིག", "ཚེས", "ཟླཝ"], "detail, careful (wrong options: spring, date, moon/month, pp. 252, 767, 844)", "812 and 813"),
    ("ཆ་རྐྱེན", "མཐུན་རྐྱེན", ["ཉིནམ", "ཆརཔ", "ཁྱིམ"], "facility, provision (wrong options: day, rain, house, pp. 290, 249, 79)", "241 and 374"),
    ("ད་ལན", "ད་ལམ", ["སློབ་གྲྭ", "ཉིམ", "ལམ"], "now, this time; DDC gloss: hereby (wrong options: school, sun, road, pp. 1037, 290, 950)", 386),
    ("ཕྱག་འཚལ་བ", "ཕྱག་ཕུལ་བ", ["ཚོད་བསྲེ", "བླམ", "ཆུ"], "prostrate, bow (wrong options: vegetable, lama, water, pp. 773, 619, 249)", "573 and 574"),
    ("ཕངས", "སྡི་ཆེ", ["ཨ་ལུ", "དུང་ལམ", "ཚེས"], "affection, attachment (wrong options: child, pipeline, date, pp. 1084, 390, 767)", "559 and 465"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་གིས་ སླབ་མི་འདི་ བདེན་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “What he said is not TRUE. It is a ___.”)",
    ["ཤོབ", "བདེན", "ཞུ་དོན", "ཆུ་མིག"], 0,
    "The opposite of བདེན (true) is ཤོབ (lie). Source: DDC Dzongkha-English Dictionary, pp. 439 and 993 (marked OPP); ཁོ he p. 73.")
for w, o, wrong, en, pg in [
    ("ཐོག་ཁ", "འོག་ལུ", ["ཉིནམ", "བླམ", "ཁྱིམ"], "on top of, above / under, below", "364 and 861"),
    ("དམངས", "སྒེར", ["ཚེས", "ལམ", "ཆུ"], "the public, popular / private, personal", "706 and 185"),
    ("བླངས", "སྤང", ["ཕྱི་རུ", "ཉིམ", "ཚོད་བསྲེ"], "accept, take up / give up, reject", 619),
    ("བརྐྱངས", "བསྐུམ", ["ཆརཔ", "སློབ་གྲྭ", "དུང་ལམ"], "stretch out, straighten / draw in, contract", 50),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("ང་གིས་ བླམ་ལུ་ ______ ཕུལ་ཡི།", "I offered the lama ___ (water to drink).", ["གསོལ་ཆུ", "འཐུང་ཆུ", "ཆུ་མིག", "ཆརཔ"],
     "For a lama the honorific of འཐུང་ཆུ (drinking water) is གསོལ་ཆུ. Source: DDC Dzongkha-English Dictionary, pp. 380 and 1052 (ཕུལ 'offer', honorific form, p. 567)."),
    ("ང་གིས་ ཆུ་མིག་ལས་ ______ འབག་ཡི།", "I carried ___ (drinking water) from the spring.", ["འཐུང་ཆུ", "གསོལ་ཆུ", "ཞལ་འདྲིས", "ཁྱལ"],
     "Honorific words are not used for oneself, so the plain word འཐུང་ཆུ is correct. Source: DDC Dzongkha-English Dictionary, p. 380 (འབག 'carry', p. 636); honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399."),
    ("ང་གི་ ཨ་པ་ བླམ་དང་ ______ ཡོད།", "My father is ___ (acquainted) with the lama.", ["ཞལ་འདྲིས", "ངོ་ཤེས", "གསོལ་ཆུ", "ཁེ་འབབ"],
     "Speaking of acquaintance with a lama, the honorific of ངོ་ཤེས (acquaintance) is ཞལ་འདྲིས. Source: DDC Dzongkha-English Dictionary, pp. 210 and 808 (ཨ་པ father p. 1082)."),
    ("ང་ བསོད་ནམས་དང་ ______ ཡོད།", "I am ___ (acquainted) with Sonam.", ["ངོ་ཤེས", "ཞལ་འདྲིས", "གསོལ་ཆུ", "ཁྲལ"],
     "Between ordinary people, and for oneself, the plain word ངོ་ཤེས is used. Source: DDC Dzongkha-English Dictionary, p. 210; honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399."),
    ("ཁྲོམ་ནང་ ཚོད་བསྲེ་གི་ ______ མཐོ་དྲགས་པས།", "In town the ___ (price) of vegetables is too high.", ["གོང་ཚད", "ཚེས", "ཞུ་དོན", "སྐབས་སྐབས"],
     "གོང་ཚད means price, rate. Source: DDC Dzongkha-English Dictionary, p. 114 (ཚོད་བསྲེ vegetable p. 773; མཐོ་དྲགས 'too high' p. 376; ཁྲོམ town p. 90)."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nདུང་ལམ་______་ ཉམས་བཅོས་ འབད་ཡི།\n\n(Choose the correct genitive particle: “The repair of the pipeline was done.”)",
    ["གྱི", "ཀྱི", "གི", "འི"], 0, "The genitive particle is written གྱི after མ, ན, ར and ལ. “དུང་ལམ” ends in མ, so: དུང་ལམ་གྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབསོད་ནམས་______་ ཞུ་ཡིག་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Sonam wrote the letter.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: ཀྱིས after ད, བ and ས. “བསོད་ནམས” ends in ས, so: བསོད་ནམས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆུ་མིག་______་ ཆུ་ བསིལ་ཏོང་ཏོ་ཨིན།\n\n(Choose the correct genitive particle: “The water of the spring is cold.”)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ཆུ་མིག” ends in ག, so: ཆུ་མིག་གི་ (The Grammar of Dzongkha, ch. 4, p. 103; བསིལ་ཏོང་ཏོ cold, DDC Dictionary p. 1057).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “pipeline” is correct?)", ["དུང་ལམ", "དུངས་ལམ", "གདུང་ལམ", "དུང་ལཾ"], 0,
    "Pipeline is spelt དུང་ལམ. Source: DDC Dzongkha-English Dictionary, p. 390.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “repair, maintenance” is correct?)", ["ཉམས་བཅོས", "ཉམ་བཅོས", "ཉམས་བཅོད", "ཉམས་གཅོས"], 0,
    "Repair, maintenance is spelt ཉམས་བཅོས. Source: DDC Dzongkha-English Dictionary, p. 284.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch46():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose
    comp = {"food": 45.9, "plastics": 17.1, "paper": 15.8}  # REAL (NWIS 2019)
    comp["other"] = round(100 - sum(comp.values()), 1); assert comp["other"] == 21.2
    tot = 172.16
    assert round(comp["plastics"] / 100 * tot, 1) == 29.4 and round(comp["paper"] / 100 * tot, 1) == 27.2 and round(comp["other"] / 100 * tot, 1) == 36.5
    assert round(comp["food"] / comp["paper"], 1) == 2.9 and round(comp["food"] / comp["plastics"], 1) == 2.7 and round(comp["food"] / comp["other"], 1) == 2.2
    assert round(comp["plastics"] + comp["paper"], 1) == 32.9
    w19, w25 = 172160, 240940  # REAL kg/day (NWIS 2019, 2025)
    assert w25 - w19 == 68780 and round((w25 - w19) / w19 * 100) == 40 and round((w25 - w19) / w25 * 100) == 29
    g19, g25 = 0.19, 0.127  # REAL kg/person/day in government offices
    assert isclose(g19 - g25, 0.063) and round((g19 - g25) / g19 * 100) == 33 and round((g19 - g25) / g25 * 100) == 50
    paper, plastic = [120, 95, 140, 80], [60, 85, 45, 70]
    totals = [a + b for a, b in zip(paper, plastic)]; assert totals == [180, 180, 185, 150] and max(totals) == totals[2] and totals.count(185) == 1
    assert sum(paper) == 435 and sum(plastic) == 260 and [F(a, b) for a, b in zip(paper, plastic)].count(2) == 1 and F(paper[0], plastic[0]) == 2
    made, sold = [40, 44, 50, 46, 55, 60], [32, 40, 41, 45, 48, 57]
    gap = [a - b for a, b in zip(made, sold)]; assert gap == [8, 4, 9, 1, 7, 3] and gap.index(max(gap)) == 2
    assert sum(made) == 295 and sum(sold) == 263 and (60 - 40) / 40 * 100 == 50
    cust = [12, 30, 45, 38, 25, 18]; rises = [b - a for a, b in zip(cust, cust[1:])]
    assert rises.index(max(rises)) == 0 and sorted(rises)[-2] < rises[0] and sum(cust) == 168 and round(45 / 168 * 100) == 27 and round(38 / 168 * 100) == 23
    assert 25 * 12 + 40 * 5 + 3 * 60 == 680 and 5 * 60 / 5 == 60
    assert .20 * 400 == 80 and isclose(.15 * 360, 54) and round((45 - 15 - 8) / 100 * 400) == 88
    assert sum([12, 15, 9, 18, 21]) / 5 == 15
    s = sorted([14, 8, 20, 11, 17, 25]); assert (s[2] + s[3]) / 2 == 15.5 and round(sum(s) / 6, 1) == 15.8
    assert max([34, 19, 47, 28, 41]) - min([34, 19, 47, 28, 41]) == 28
    assert (20 * 60 + 30 * 80) / 50 == 72
    assert [(a + b) * 2 for a, b in [(3, 5), (4, 6), (7, 2)]] == [16, 20, 18]
    # aptitude
    assert 46 - 19 + 1 == 28 and (40 - 34) / 40 * 100 == 15 and round(6 / 34 * 100, 1) == 17.6
    assert (3000 - 2400) / 2400 * 100 == 25 and (3000 - 2400) / 3000 * 100 == 20 and 135 / 3 * 7 == 315
    xs = [ord(c) - 64 for c in "XVSOJ"]; assert [a - b for a, b in zip(xs, xs[1:])] == [2, 3, 4, 5] and chr(64 + xs[-1] - 6) == "D"
    assert [chr(ord(c) + 2) for c in "CEG"] == list("EGI") and [chr(ord(c) - 2) for c in "YWU"] == list("WUS")
    sr = [2]; [sr.append(sr[-1] * 3 - 1) for _ in range(4)]; assert sr == [2, 5, 14, 41, 122]
    sq = [120, 116, 108, 96, 80]; assert [a - b for a, b in zip(sq, sq[1:])] == [4, 8, 12, 16] and 80 - 20 == 60
    assert [a * b - (a + b) for a, b in [(6, 4), (7, 3), (5, 5), (8, 5)]] == [14, 11, 15, 27]
    assert sorted("BAGEBAC") == sorted("CABBAGE") and 5 * 4 * 3 // 6 == 10
    left = 1 - F(1, 4) - F(2, 5); assert left == F(7, 20) and 280 / left == 800
    assert 64 // 8 * 5 == 40 and isclose(.3 * .3, .09) and isclose(.3 / 3, .1) and .3 * .3 < .3 / 3
    assert (3 - 3, 4 - 1) == (0, 3)  # north/south cancel, 3 km east
    assert (7 * 60 + 35) - (4 * 60 + 50) == 2 * 60 + 45
    t = [60, 150, 240, 330]; assert [b - a for a, b in zip(t, t[1:])] == [90, 90, 90] and t[-1] + 90 == 7 * 60
    # layout
    assert len(Q) == 100 and all(len(x["opts"]) == 4 and len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 6 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 6
    assert all(x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert sum(("all of the above" in o.lower() or "none of the above" in o.lower()) for x in Q for o in x["opts"]) <= 2
    assert all(x["exp"] for x in Q)


check_batch46()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

# PE batch 47 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a DESCRIPTION OF A
# PLACE (a village in a small valley, ང་གི་གཡུས), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a
# Dzongkha speaker's check). Follows the PE audit lessons of 17 Dec 2026 (docs/PE_AUDIT_2026-12-17.md).
# DI (INDUSTRY AND BUSINESS): ten items use REAL published figures (founder rule 30 Nov 2026), each with its source named;
# all other charts are illustrative. The official sites (nsb.gov.bt, moice.gov.bt, bbs.bt) could not be opened from the
# session, so the figures were taken from web-search extracts of the reports below (checked 18 Dec 2026):
#   - Share of GDP by sector, 2024: services 54.18% (GVA Nu 151,706.98 million), secondary 31.67% (GVA Nu 88,682.47
#     million; 29.40% in 2023), primary (agriculture, livestock and forestry) 14.15%; GDP about Nu 280 billion.
#     National Statistics Bureau, National Accounts Statistics 2025
#     (https://www.nsb.gov.bt/wp-content/uploads/dlm_uploads/2025/08/NAS-2025-Latest-WEB.pdf), as reported by Bhutan Today
#     ("Economy grows 7.5 percent", https://www.bhutantoday.bt/) and BBS (https://www.bbs.bt/232036/).
#     Cross-check: 151.71 + 88.68 = 240.39; 280 - 240.39 = 39.61 = 14.15% of 280; 54.18 + 31.67 + 14.15 = 100.
#   - Active industrial licences (Department of Industry, Ministry of Industry, Commerce and Employment, Annual Industry
#     Report 2024-2025, as reported by BBS, https://www.bbs.bt/238963/): all active licences 29,819 (2024) and 30,666
#     (2025); cottage 9,738 (2023), 10,478 (2024), 11,154 (2025); medium 911 (2023), 777 (2024), 821 (2025); services
#     sector 23,954 (2024) and 24,463 (2025) ("nearly 80 percent" of all licences in 2025).
# English passage facts (red panda in Bhutan), checked 18 Dec 2026 from web-search extracts:
#   - first nationwide survey (National Red Panda Survey Report 2023, published 2024): at least 302 individuals identified
#     from droppings (faecal DNA) in an area of about 6% of the country; many live outside protected areas
#     (WWF, "Bhutan shares results from its first red panda population survey",
#     https://www.worldwildlife.org/news/stories/bhutan-shares-results-from-its-first-red-panda-population-survey/).
#   - most common at 2,400-3,700 m in fir forest with a bamboo understorey; threats: road building, harvesting of timber
#     and bamboo, livestock grazing, domestic dogs; Schedule I of the Forest and Nature Conservation Act of Bhutan 1995
#     (Dorji, Rajaratnam & Vernes, "The Vulnerable red panda Ailurus fulgens in Bhutan", Oryx 46(4), 2012,
#     https://dx.doi.org/10.1017/s0030605311000780); bamboo is its main food and climate change a threat (WWF and BBS
#     reports on the 2023 survey).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); printed pages cited in each explanation.
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batches 39 and 45).
BATCH = "pe-batch-47"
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
           "The red panda is a small, reddish-brown mammal with a long, ringed tail. In Bhutan it is found mostly in cool "
           "mountain forests of fir between about 2,400 and 3,700 metres above sea level, where bamboo grows thickly beneath "
           "the trees. In spite of its name, it is not a close cousin of the giant panda, but like the giant panda it lives "
           "mainly on bamboo leaves and shoots.\n\n"
           "Bhutan’s first nationwide survey of the animal, published in 2024, did not depend on catching or even seeing "
           "it. Instead, researchers collected droppings in the forest and studied them in the laboratory. In this way they "
           "identified at least 302 different red pandas, although they had searched only about six percent of the "
           "country. Many of the animals were living outside protected areas.\n\n"
           "The red panda still faces serious threats. New roads and the cutting of timber and bamboo break up its forest "
           "home, while grazing cattle and village dogs disturb it, and a warmer climate may change the forests it needs. "
           "The animal is protected under Schedule I of Bhutan’s Forest and Nature Conservation Act of 1995.\n\n")
PQ = [
    ("According to the passage, at about what height above sea level is the red panda mostly found in Bhutan?",
     ["Between about 2,400 and 3,700 metres", "Below 1,000 metres", "Between about 4,000 and 5,000 metres", "Only near the snowline"], 0,
     "“found mostly in cool mountain forests of fir between about 2,400 and 3,700 metres above sea level”."),
    ("How did the researchers identify the red pandas in the survey?",
     ["By studying droppings collected in the forest", "By catching and tagging the animals", "By counting them from aircraft", "By asking villagers how many they had seen"], 0,
     "“researchers collected droppings in the forest and studied them in the laboratory”; the survey “did not depend on catching or even seeing it”."),
    ("Why may the real number of red pandas in Bhutan be higher than 302?",
     ["Only about six percent of the country was searched", "The droppings were lost before they could be studied", "Red pandas are larger than giant pandas", "The survey counted only young animals"], 0,
     "“at least 302 … although they had searched only about six percent of the country”: most of the country was not searched, so more animals may live there."),
    ("The phrase “break up” in the third paragraph most nearly means",
     ["divide into separate pieces", "repair and join", "burn down", "make warmer"], 0,
     "Roads and the cutting of trees break up the forest, that is, they divide it into separate patches."),
    ("Which of the following is NOT mentioned in the passage as a threat to the red panda?",
     ["Forest fires", "New roads", "Village dogs", "A warmer climate"], 0,
     "The passage names roads, timber and bamboo cutting, grazing cattle, village dogs and a warmer climate; forest fires are not mentioned."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (3, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b47-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "By the end of this year, the new factory ______ more than 10,000 bags of cement.", ["will have produced", "has produced", "produced", "is producing"], 0,
    "“By the end of this year” looks back from a point in the future at a finished action, so it takes the future perfect: “will have produced”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "The supervisor insisted ______ checking every machine himself.", ["on", "in", "at", "for"], 0,
    "The verb “insist” is followed by the preposition “on” (insist on doing something).")
add(ENG, "Grammar", "foundation", FILL + "The manager, together with his two assistants, ______ visiting the plant today.", ["is", "are", "were", "have been"], 0,
    "The subject is “the manager” (singular); a phrase beginning “together with” does not change the number of the subject, so the verb is “is”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "The worker ______ machine broke down was given a new one.", ["whose", "who", "whom", "which"], 0,
    "The blank shows possession (the worker’s machine), so the relative pronoun is “whose”.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The weaving centre has been running ______ 2015.", ["since", "for", "at", "during"], 0,
    "A point in time (2015) after the present perfect continuous takes “since”; “for” is used with a length of time (for ten years).")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “raise” and “rise”?",
    ["To raise is to lift or increase something; to rise is to go up by itself.", "To rise is to lift something; to raise is to go up by itself.", "Both mean to fall down.", "Both mean to sell goods."], 0,
    "The company will raise wages (raise takes an object); prices rise every year (rise takes no object).",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “canopy” is correct?",
    ["The red panda rested high in the forest canopy, hidden by the leaves.", "He drank a canopy of tea.", "She canopied the answer quickly.", "The canopy of the river was very deep."], 0,
    "A canopy is a covering overhead; the forest canopy is the layer formed by the tops of the trees.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “apprentice” mean?", ["A person who learns a trade by working under a skilled worker", "A person who owns a factory", "A machine that cuts wood", "A tax paid on goods"], 0,
    "An apprentice learns a craft or trade, such as carpentry, from an experienced worker.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "Lower taxes were offered as an ______ to firms that set up factories in the south.", ["incentive", "incident", "insistence", "ingredient"], 0,
    "An incentive is something that encourages a person or firm to do something; an incident is an event, insistence is a firm demand, and an ingredient is part of a mixture.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person who starts and runs a business, taking on the financial risk in the hope of profit”.", ["Entrepreneur", "Employee", "Consumer", "Auditor"], 0,
    "An entrepreneur sets up and runs a business and takes the risk; an employee works for someone else, a consumer buys goods, and an auditor checks accounts.")

for sent, right, wrong, exp in [
    ("The red panda is an ELUSIVE animal that few visitors ever see.", "hard to find or catch", ["noisy", "dangerous", "common"], "Elusive means difficult to find, see or catch."),
    ("The family lives in a SECLUDED valley far from the main road.", "quiet and hidden away", ["crowded", "flat", "dry"], "Secluded means quiet, private and away from other people."),
    ("At dusk the animals come down from the trees to FORAGE.", "search for food", ["sleep", "fight", "play"], "To forage is to search widely for food."),
    ("Good roads are CRUCIAL for small industries in the east.", "very important", ["harmful", "costly", "useless"], "Crucial means extremely important; deciding success or failure."),
    ("New orders helped the AILING factory to recover.", "in poor condition", ["successful", "newly built", "very large"], "Ailing means unwell or in difficulty; an ailing firm is doing badly."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("bold", "timid", ["brave", "daring", "fearless"], "Bold means brave and confident; timid means shy and easily frightened."),
    ("diligent", "lazy", ["hardworking", "industrious", "conscientious"], "Diligent means hardworking and careful; lazy means unwilling to work."),
    ("robust", "frail", ["strong", "sturdy", "vigorous"], "Robust means strong and healthy; frail means weak and easily hurt."),
    ("obscure", "well known", ["unknown", "hidden", "little known"], "Obscure means not well known or hard to see; its opposite is well known."),
    ("feeble", "powerful", ["weak", "faint", "flimsy"], "Feeble means weak; powerful means having great strength."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("bold", "diligent") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "At a morning assembly the workers stand in one row. Karma is 11th from the left and 17th from the right. How many workers are in the row?", ["27", "28", "26", "29"], 0,
    "11 + 17 − 1 = 27 (Karma is counted twice).", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "In one day, machine P makes more bottles than machine Q but fewer than machine R. Machine S makes fewer than Q, and machine T makes the most. Which machine makes the fewest bottles?", ["S", "Q", "P", "R"], 0,
    "Order from most to fewest: T, R, P, Q, S. Machine S makes the fewest.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 45% of 380?", ["171", "161", "181", "190"], 0,
    "0.45 × 380 = 171 (50% = 190 and 5% = 19; 190 − 19 = 171).", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "A cement plant produced 2,800 tonnes in March and 3,136 tonnes in April. By what percentage did production rise?", ["12%", "10.7%", "33.6%", "15%"], 0,
    "Rise = 3,136 − 2,800 = 336; 336 ÷ 2,800 × 100 = 12%. (10.7% is 336 ÷ 3,136, the wrong base.)", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "A workshop sells a table for Nu. 4,680 after giving a 10% discount on the marked price. What is the marked price?", ["Nu. 5,200", "Nu. 5,148", "Nu. 4,212", "Nu. 5,000"], 0,
    "Selling price = 90% of the marked price, so the marked price = 4,680 ÷ 0.9 = Nu. 5,200. (Adding 10% of 4,680 gives 5,148, which is wrong.)")
add(A, "Time and work", "standard", "A machine fills 450 bottles in 30 minutes. Working at the same rate, how many bottles does it fill in 2 hours 10 minutes?", ["1,950", "1,800", "2,100", "1,650"], 0,
    "450 ÷ 30 = 15 bottles a minute; 2 hours 10 minutes = 130 minutes; 15 × 130 = 1,950.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nY  U  P  J  ?", ["C", "D", "B", "E"], 0,
    "The letters move back 4, 5, 6 places, so next they move back 7: J (10) − 7 = C (3).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nCY  FV  IS  ?", ["LP", "KP", "LQ", "MP"], 0,
    "The first letter moves forward three places (C, F, I, L) and the second moves back three places (Y, V, S, P), giving LP.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 5, 9, 18, 34, ?", ["59", "50", "52", "61"], 0,
    "The differences are 1, 4, 9, 16 (the square numbers), so the next difference is 25: 34 + 25 = 59.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 4 = 25\n5, 12 = 169\n6, 8 = 100\nthen 8, 15 = ?", ["289", "23", "120", "17"], 0,
    "Rule: add the squares of the two numbers. 9 + 16 = 25, 25 + 144 = 169, 36 + 64 = 100, so 64 + 225 = 289.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nAnvil is to blacksmith as easel is to:", ["Painter", "Carpenter", "Tailor", "Potter"], 0,
    "A blacksmith shapes metal on an anvil; a painter rests the canvas on an easel while working.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nFactory is to manufacture as farm is to:", ["Cultivate", "Repair", "Teach", "Borrow"], 0,
    "Goods are manufactured in a factory; crops are cultivated on a farm.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters GENNIE, you get the name of a(n):", ["Machine", "Fruit", "River", "Bird"], 0,
    "GENNIE unscrambles to ENGINE, a machine.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out: hammer, chisel, saw, timber?", ["Timber", "Hammer", "Chisel", "Saw"], 0,
    "A hammer, a chisel and a saw are tools; timber is the material that is worked on.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All machines in the hall are electric. Some electric machines are noisy.\n\nConclusions:\nI. Some machines in the hall are noisy.\nII. Some noisy things are electric.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither conclusion follows"], 0,
    "The noisy electric machines need not be in the hall, so I does not follow. “Some electric machines are noisy” means some noisy things are electric, so II follows.")
add(A, "Time and calendars", "standard", "If today is Thursday, what day of the week will it be 45 days from today?", ["Sunday", "Saturday", "Monday", "Friday"], 0,
    "45 = 6 × 7 + 3, so 45 days on is the same as 3 days on: Thursday + 3 = Sunday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "A factory labels its crates with one letter from A, B and C followed by one digit from 1 to 5 (for example B4). How many different labels are possible?", ["15", "8", "30", "10"], 0,
    "Each of the 3 letters can go with each of the 5 digits: 3 × 5 = 15.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "In a factory, 2/5 of the workers pack goods and 1/4 work on the machines. The remaining 84 workers drive and load trucks. How many workers are there in all?", ["240", "210", "280", "336"], 0,
    "2/5 + 1/4 = 13/20, so the remaining 7/20 of the workers = 84; 1/20 = 12, and the total is 20 × 12 = 240.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Two partners share a profit of Nu. 72,000 in the ratio 5 : 3. How much is the larger share?", ["Nu. 45,000", "Nu. 27,000", "Nu. 40,000", "Nu. 48,000"], 0,
    "5 + 3 = 8 parts; one part = 72,000 ÷ 8 = 9,000; the larger share is 5 × 9,000 = Nu. 45,000.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: the number of seconds in 2 hours\nColumn B: the number of minutes in 5 days",
    ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "Column A: 2 × 60 × 60 = 7,200. Column B: 5 × 24 × 60 = 7,200. They are equal.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A delivery van leaves the factory, drives 5 km north and then 12 km west. How far is it from the factory in a straight line?", ["13 km", "17 km", "7 km", "15 km"], 0,
    "The two legs are at right angles: √(5² + 12²) = √(25 + 144) = √169 = 13 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A night shift starts at 9:40 p.m. and lasts 8 hours 35 minutes. At what time does it end?", ["6:15 a.m.", "6:05 a.m.", "5:15 a.m.", "6:25 a.m."], 0,
    "9:40 p.m. + 8 hours = 5:40 a.m.; 5:40 + 35 minutes = 6:15 a.m.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following is the main raw material used to make cement?", ["Limestone", "Granite", "Copper ore", "Coal"], 0,
    "Cement is made mainly by heating limestone (with a smaller amount of clay); coal is burnt as the fuel, not used as the raw material.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "Which gas, linked to global warming, is mainly released into the air when coal is burnt in a factory boiler?", ["Carbon dioxide", "Oxygen", "Helium", "Neon"], 0,
    "Burning coal (mostly carbon) produces carbon dioxide, the main greenhouse gas from burning fuels; oxygen is used up, not released, and helium and neon are not produced.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nOn each clock face the hand moves on by a rule. To which number will the hand point in Figure 5?",
    ["2", "1", "3", "12"], 0,
    "The hand points to 12, 2, 5 and 9: it moves on 2, 3, 4 hours, so next it moves 5 hours: 9 + 5 = 14, which is 2 on a clock face.", image="/papers/soma/b47-clocks.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
P = "Study the pie chart (real figures; source: National Statistics Bureau, National Accounts Statistics 2025) and answer the question.\n\n"
IMG = "/papers/soma/b47-sectors.png"
SRC = " Source: National Statistics Bureau, National Accounts Statistics 2025 (shares of GDP by sector, 2024), as reported by Bhutan Today and BBS."
add(DI, "Pie charts", "standard", P + "What angle at the centre does the “Secondary sector” slice make?", ["About 114°", "About 104°", "About 120°", "About 51°"], 0,
    "31.67% of 360° = 0.3167 × 360 ≈ 114.0°." + SRC, image=IMG)
add(DI, "Pie charts", "standard", P + "About how many times the share of the primary sector is the share of the services sector?", ["About 3.8 times", "About 2.8 times", "About 4.8 times", "About 1.7 times"], 0,
    "54.18 ÷ 14.15 ≈ 3.83, about 3.8 times. (1.7 times is services compared with the secondary sector: 54.18 ÷ 31.67 ≈ 1.71.)" + SRC, image=IMG)
add(DI, "Pie charts", "standard", P + "Bhutan’s GDP in 2024 was about Nu. 280 billion. About how much of it came from the secondary sector?", ["About Nu. 88.7 billion", "About Nu. 39.6 billion", "About Nu. 151.7 billion", "About Nu. 31.7 billion"], 0,
    "31.67% of 280 = 0.3167 × 280 ≈ Nu. 88.7 billion (the NSB gives Nu. 88,682.47 million)." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", P + "In 2023 the secondary sector’s share of GDP was 29.40%. By how many percentage points did its share rise in 2024?", ["2.27", "2.37", "1.27", "7.72"], 0,
    "31.67 − 29.40 = 2.27 percentage points." + SRC, image=IMG)
B = "Study the bar chart (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.\n\n"
IMG = "/papers/soma/b47-licences.png"
SRC = " Source: Department of Industry (Ministry of Industry, Commerce and Employment), Annual Industry Report 2024–2025, as reported by BBS."
add(DI, "Bar charts", "foundation", B + "By how many did the number of active cottage industry licences increase from 2023 to 2025?", ["1,416", "1,316", "676", "740"], 0,
    "11,154 − 9,738 = 1,416. (676 is the rise from 2024 to 2025 and 740 the rise from 2023 to 2024.)" + SRC, image=IMG)
add(DI, "Bar charts", "standard", B + "By about what percentage did the number of active cottage licences grow from 2024 to 2025?", ["About 6.5%", "About 6.1%", "About 14.5%", "About 7.6%"], 0,
    "Rise = 11,154 − 10,478 = 676; 676 ÷ 10,478 × 100 ≈ 6.45%, about 6.5%. (6.1% uses 2025 as the base; 7.6% is the 2023–2024 growth; 14.5% is 2023–2025.)" + SRC, image=IMG)
add(DI, "Bar charts", "advanced", B + "By about what percentage did the number of active medium industry licences fall from 2023 to 2024?", ["About 14.7%", "About 17.2%", "About 9.9%", "About 5.7%"], 0,
    "Fall = 911 − 777 = 134; 134 ÷ 911 × 100 ≈ 14.7%. (17.2% divides by 777 instead of 911.)" + SRC, image=IMG)
T = ("Study the table (real figures; source: Department of Industry, Annual Industry Report 2024–2025) and answer the question.\n\n"
     "Active industrial licences in Bhutan\n\n| Year | All active licences | Licences in the services sector |\n|---|---|---|\n| 2024 | 29,819 | 23,954 |\n| 2025 | 30,666 | 24,463 |\n\n")
add(DI, "Tables", "standard", T + "By about what percentage did the number of all active licences grow from 2024 to 2025?", ["About 2.8%", "About 2.1%", "About 4.2%", "About 8.5%"], 0,
    "Rise = 30,666 − 29,819 = 847; 847 ÷ 29,819 × 100 ≈ 2.84%, about 2.8% (the report says “nearly three per cent”). 2.1% is the growth of services licences (509 ÷ 23,954)." + SRC)
add(DI, "Tables", "foundation", T + "In 2025, about what percentage of all active licences were in the services sector?", ["About 80%", "About 70%", "About 60%", "About 90%"], 0,
    "24,463 ÷ 30,666 × 100 ≈ 79.8%, about 80% (“nearly 80 percent” in the report)." + SRC)
add(DI, "Tables", "foundation", T + "How many active licences in 2025 were NOT in the services sector?", ["6,203", "5,865", "6,103", "7,203"], 0,
    "30,666 − 24,463 = 6,203. (5,865 is the 2024 figure: 29,819 − 23,954.)" + SRC)
W = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Output of four workshops in one day\n\n| Workshop | Workers | Items made |\n|---|---|---|\n| W | 12 | 300 |\n| X | 15 | 345 |\n| Y | 8 | 216 |\n| Z | 10 | 240 |\n\n")
add(DI, "Tables", "standard", W + "Which workshop made the most items per worker?", ["Y", "W", "X", "Z"], 0,
    "Items per worker: W 300 ÷ 12 = 25, X 345 ÷ 15 = 23, Y 216 ÷ 8 = 27, Z 240 ÷ 10 = 24. Workshop Y is the highest.")
add(DI, "Tables", "foundation", W + "How many items did the four workshops make altogether?", ["1,101", "1,011", "1,110", "1,201"], 0, "300 + 345 + 216 + 240 = 1,101.")
O = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b47-output.png"
add(DI, "Bar charts", "foundation", O + "What was the average (mean) number of mats woven by the five workers?", ["39", "38", "40", "42"], 0,
    "42 + 36 + 48 + 30 + 39 = 195; 195 ÷ 5 = 39.", image=IMG)
add(DI, "Bar charts", "standard", O + "How many of the five workers wove MORE than the average number of mats?", ["2", "3", "1", "4"], 0,
    "The average is 39. Only Dorji (42) and Sonam (48) are above it; Kinga (39) is equal to it, not above.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b47-power.png"
add(DI, "Line charts", "foundation", L + "Between which two months did the factory’s electricity use increase the most?", ["March and April", "April and May", "January and February", "May and June"], 0,
    "Changes: Jan–Feb +150, Feb–Mar −250, Mar–Apr +400, Apr–May +150, May–Jun −250. The biggest rise is March to April (+400 units).", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average monthly electricity use over the six months?", ["About 1,367 units", "About 1,375 units", "About 1,333 units", "About 1,410 units"], 0,
    "1,200 + 1,350 + 1,100 + 1,500 + 1,650 + 1,400 = 8,200; 8,200 ÷ 6 ≈ 1,366.7, about 1,367 units.", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many of the six months did the factory use more than 1,300 units?", ["4", "3", "5", "2"], 0,
    "February (1,350), April (1,500), May (1,650) and June (1,400): 4 months.", image=IMG)
D = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b47-truck.png"
add(DI, "Line charts", "foundation", D + "For how long did the truck stand still?", ["45 minutes", "30 minutes", "1 hour 15 minutes", "1 hour 30 minutes"], 0,
    "The line is flat at 60 km from 8:30 to 9:15, a stop of 45 minutes.", image=IMG)
add(DI, "Line charts", "standard", D + "What was the truck’s speed after the stop?", ["60 km/h", "40 km/h", "45 km/h", "90 km/h"], 0,
    "From 9:15 to 10:45 (1.5 hours) it went from 60 km to 150 km, i.e. 90 km: 90 ÷ 1.5 = 60 km/h. (40 km/h is the speed before the stop.)", image=IMG)
add(DI, "Statistics basics", "foundation", "The weekly wages (Nu.) of seven workers are 3,200; 2,800; 3,500; 2,900; 3,100; 4,000 and 2,800. What is the median wage?", ["Nu. 3,100", "Nu. 2,900", "Nu. 3,200", "Nu. 2,800"], 0,
    "In order: 2,800; 2,800; 2,900; 3,100; 3,200; 3,500; 4,000. The middle (4th) value is Nu. 3,100.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "The weekly wages (Nu.) of seven workers are 3,200; 2,800; 3,500; 2,900; 3,100; 4,000 and 2,800. What is the range of the wages?", ["Nu. 1,200", "Nu. 700", "Nu. 1,100", "Nu. 4,000"], 0,
    "Range = highest − lowest = 4,000 − 2,800 = Nu. 1,200.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average daily output of five workers is 46 items. A sixth worker who makes 58 items a day joins them. What is the new average?", ["48", "52", "47", "50"], 0,
    "Total for five = 5 × 46 = 230; with the sixth worker 230 + 58 = 288; 288 ÷ 6 = 48.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "advanced", "A factory pays 20 workers Nu. 500 a day and 30 workers Nu. 600 a day. What is the average daily wage of all 50 workers?", ["Nu. 560", "Nu. 550", "Nu. 580", "Nu. 540"], 0,
    "Total = 20 × 500 + 30 × 600 = 10,000 + 18,000 = 28,000; 28,000 ÷ 50 = Nu. 560 (not the simple average 550, because there are more workers on Nu. 600).",
    parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how a company’s total spending in one year was divided between wages, raw materials, electricity and transport?", ["Pie chart", "Line graph", "Scatter graph", "Pictogram"], 0,
    "Parts of one whole are best shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nIn each circle the number in the lower half comes from the two numbers in the upper half by the same rule. Which number replaces the question mark?", ["13", "24", "11", "21"], 0,
    "Rule: multiply the two upper numbers and subtract their sum. 4 × 6 − (4 + 6) = 14; 5 × 7 − (5 + 7) = 23; so 8 × 3 − (8 + 3) = 24 − 11 = 13.", image="/papers/soma/b47-circles.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension on a DESCRIPTION OF A PLACE (my village), 5 synonyms, 5 antonyms, 5 word usage
# (honorifics), 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
# Passage words in the DDC Dictionary: གཡུས village p. 895; ལུང་པ valley p. 960; ཆུང་བ small p. 255; བྱང་ཕྱོགས north
# p. 610; ལྷོ་ཕྱོགས south p. 1079; རི mountain p. 915; མཐོ་བ high p. 376; གུ on p. 107; ནགས་ཚལ forest p. 480; སྟུག་པོ
# thick p. 340; གཙང་ཆུ river p. 721; ཟམ་པ bridge p. 836; ཁྱིམ house p. 79; ཉི་ཤུ twenty p. 288; ཙམ about p. 719; ལྷ་ཁང
# temple p. 1073; རྙིངམ old p. 309; ལྟག above p. 334 (གཡུས་ཀྱི་ལྟག་ལུ, The Grammar of Dzongkha, ch. 4, p. 125, ex. 61);
# གཡུས་མི villager p. 896; མང་ཤོས most p. 702; སོ་ནམ་པ farmer p. 1023; ཞིང field p. 811; འབྲུ grain p. 647; ཨེ་མ chilli
# p. 1091; སྐྱེ grow p. 42; སྟོན་ཀ autumn p. 342; སེརཔོ yellow p. 1022; ཡོད p. 890; ཨིན p. 1090.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ང་གི་གཡུས།\n"
       "ང་གི་གཡུས་འདི་ ལུང་པ་ ཆུང་བ་ཅིག་ནང་ ཡོད། གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ རི་ མཐོ་བ་ཅིག་ ཡོད། རི་གུ་ ནགས་ཚལ་ སྟུག་པོ་ ཡོད། "
       "གཡུས་ཀྱི་ ལྷོ་ཕྱོགས་ལུ་ གཙང་ཆུ་ཅིག་ ཡོད། གཙང་ཆུ་གུ་ ཟམ་པ་ཅིག་ ཡོད།\n"
       "གཡུས་ནང་ ཁྱིམ་ ཉི་ཤུ་ཙམ་ ཡོད། ལྷ་ཁང་ རྙིངམ་ཅིག་ གཡུས་ཀྱི་ ལྟག་ལུ་ ཡོད། གཡུས་མི་ མང་ཤོས་ཅིག་ སོ་ནམ་པ་ ཨིན། "
       "ཞིང་ནང་ འབྲུ་དང་ ཨེ་མ་ སྐྱེ། སྟོན་ཀ་ ཞིང་ཚུ་ སེརཔོ་ ཨིན།\n\n")
GRP = " (Description of a place; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("གཡུས་ཀྱི་ བྱང་ཕྱོགས་ལུ་ ག་ཅི་ ཡོདཔ་སྨོ?", "What is to the north of the village?", ["རི་ མཐོ་བ་ཅིག", "གཙང་ཆུ་ཅིག", "ཟམ་པ་ཅིག", "ཚོང་ཁང་ཅིག"], 0,
     "The passage says a high mountain (རི་ མཐོ་བ) is to the north; the river and the bridge are to the south, and no shop is mentioned (ཚོང་ཁང shop, DDC Dictionary p. 769).", "foundation"),
    ("གཙང་ཆུ་ ཕྱོགས་ ག་ཏེ་ལུ་ ཡོདཔ་སྨོ?", "On which side of the village is the river?", ["ལྷོ་ཕྱོགས", "བྱང་ཕྱོགས", "ཤར་ཕྱོགས", "ནུབ་ཕྱོགས"], 0,
     "The river (གཙང་ཆུ) is to the south (ལྷོ་ཕྱོགས, p. 1079). East ཤར་ཕྱོགས p. 979, west ནུབ་ཕྱོགས p. 489; ག་ཏེ 'where' p. 103.", "foundation"),
    ("གཡུས་ནང་ ཁྱིམ་ ག་དེམ་ཅིག་ ཡོདཔ་སྨོ?", "About how many houses are there in the village?", ["ཉི་ཤུ་ཙམ", "བཅུ་ཙམ", "སུམ་ཅུ་ཙམ", "ལྔ་བཅུ་ཙམ"], 0,
     "The passage says about twenty houses (ཁྱིམ་ ཉི་ཤུ་ཙམ). Ten བཅུ p. 233, thirty སུམ་ཅུ p. 1011, fifty ལྔ་བཅུ p. 221.", "foundation"),
    ("གཡུས་མི་ མང་ཤོས་ཅིག་ ག་ཅི་ ཨིནམ་སྨོ?", "What are most of the villagers?", ["སོ་ནམ་པ", "ཚོང་པ", "སློབ་དཔོན", "ནགས་སྲུངཔ"], 0,
     "Most villagers are farmers (སོ་ནམ་པ, p. 1023). Merchant ཚོང་པ p. 770, teacher སློབ་དཔོན p. 1037, forest guard ནགས་སྲུངཔ p. 481.", "standard"),
    ("ཞིང་ཚུ་ ནམ་ སེརཔོ་ ཨིནམ་སྨོ?", "When are the fields yellow?", ["སྟོན་ཀ", "དགུན", "དབྱར", "སོ་ཁ"], 0,
     "The fields are yellow in autumn (སྟོན་ཀ, p. 342). Winter དགུན p. 142, summer དབྱར p. 634, spring སོ་ཁ p. 1022; ནམ 'when' p. 488.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + GRP, passage="soma-b47-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཐབས་བྱུས", "སྲིད་བྱུས", ["ཟམ་པ", "མེ་ཏོག", "ཁ་བ"], "strategy, policy", "355 and 1029"),
    ("ཆུ་ཚ་ཏོམ", "ཆུ་ཚན", ["ཤིང་ཏོག", "ཨེ་མ", "ཟམ་པ"], "hot water", 253),
    ("ཆུ་གཏེར", "རྒྱ་མཚོ", ["ནགས་ཚལ", "ཁ་བ", "ཤིང"], "ocean", "251 and 169"),
    ("ཟུར་གསུམ་མ", "གྲུ་གསུམ", ["ལྷ་ཁང", "རྟ", "ཨེ་མ"], "triangle", "842 and 123"),
    ("སྦྲང་རྩི", "སྦྱང", ["ཚྭ", "ཤིང", "ཁྱི"], "honey", "657 and 654"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁྱི་འདི་ གཏུམ་པོ་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “This dog is not FIERCE. It is ___.”)",
    ["ཞི་བ", "གཏུམ་པོ", "སེརཔོ", "སྟུག་པོ"], 0,
    "The opposite of གཏུམ་པོ (fierce) is ཞི་བ (calm, peaceful). Source: DDC Dzongkha-English Dictionary, pp. 323 and 810 (marked OPP); ཁྱི dog p. 78.")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཤིང་འདི་ ཕྲ་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “This tree is not SMALL. It is ___.”)",
    ["སྦོམ", "ཕྲ", "རྙིངམ", "སེརཔོ"], 0,
    "The opposite of ཕྲ (small, thin) is སྦོམ (big). Source: DDC Dzongkha-English Dictionary, pp. 585 and 653 (marked OPP); ཤིང tree p. 980.")
for w, o, wrong, en, pg in [
    ("ཡར་ངོ", "མར་ངོ", ["སྟོན་ཀ", "ཉི་ཤུ", "ཟམ་པ"], "waxing (bright) half of the month / waning (dark) half of the month", "874 and 671"),
    ("རྗེས་མ", "སྔོན་མ", ["རྙིངམ", "མང་ཤོས", "ཆུང་བ"], "later, following / former, earlier", "275 and 225"),
    ("དད་པ", "ལོག་ལྟ", ["ཟམ་པ", "ཁ་བ", "ཨེ་མ"], "faith, belief / wrong view", "386 and 969"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ ལྷ་ཁང་ནང་ ཡོད།", "The lama's ___ (hat) is in the temple.", ["དབུ་ཞྭ", "ཞྭམོ", "བཞུགས་ཁྲི", "ཕྱག་སྒམ"],
     "For a lama the honorific of ཞྭམོ (hat) is དབུ་ཞྭ. Source: DDC Dzongkha-English Dictionary, pp. 817 and 631."),
    ("ང་གི་ ______ ཁྱིམ་ནང་ ཡོད།", "My ___ (hat) is in the house.", ["ཞྭམོ", "དབུ་ཞྭ", "ཕྱག་ཤུབས", "བཞུགས་ཁྲི"],
     "Honorific words are not used for oneself, so the plain word ཞྭམོ is correct. Source: DDC Dzongkha-English Dictionary, p. 817; honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399."),
    ("བླམ་ ______ གུ་ བཞུགས།", "The lama sits on the ___ (chair).", ["བཞུགས་ཁྲི", "རྐང་ཁྲི", "དབུ་ཞྭ", "ཕྱག་ཤུབས"],
     "For a lama the honorific of རྐང་ཁྲི (chair) is བཞུགས་ཁྲི, which goes with the honorific verb བཞུགས (sit). Source: DDC Dzongkha-English Dictionary, pp. 20 and 830."),
    ("བླམ་གྱི་ ______ མཛེས་ཏོག་ཏོ་ ཨིན།", "The lama's ___ (gloves) are beautiful.", ["ཕྱག་ཤུབས", "ལག་ཤུབས", "ཞྭམོ", "ཕྱག་སྒམ"],
     "For a lama the honorific of ལག་ཤུབས (gloves) is ཕྱག་ཤུབས. Source: DDC Dzongkha-English Dictionary, pp. 947 and 574 (མཛེས་ཏོག་ཏོ 'beautiful', p. 789)."),
    ("ང་གིས་ བླམ་གྱི་ ______ ནང་ དཔེ་ཆ་ བཙུགས་ཡི།", "I put the books into the lama's ___ (box).", ["ཕྱག་སྒམ", "སྒམ", "དབུ་ཞྭ", "བཞུགས་ཁྲི"],
     "For a lama the honorific of སྒམ (box) is ཕྱག་སྒམ. Source: DDC Dzongkha-English Dictionary, pp. 185 and 573 (དཔེ་ཆ 'book', p. 532)."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལྷ་ཁང་______་ནང་ མཆོད་མེ་ ཡོད།\n\n(Choose the correct genitive particle: “There are butter lamps inside the temple.”)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ལྷ་ཁང” ends in ང, so: ལྷ་ཁང་གི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103; མཆོད་མེ butter lamp, DDC Dictionary p. 264).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nནགས་ཚལ་______་ནང་ ཀ་ཤ་ ཡོད།\n\n(Choose the correct genitive particle: “There are barking deer in the forest.”)",
    ["གྱི", "ཀྱི", "གི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “ནགས་ཚལ” ends in ལ, so: ནགས་ཚལ་གྱི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103; ཀ་ཤ barking deer, DDC Dictionary p. 2).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཕུན་ཚོགས་______་ ཟམ་པ་ བཟོ་ཡི།\n\n(Choose the correct ergative particle: “Phuntsho built the bridge.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: ཀྱིས after ད, བ and ས. “ཕུན་ཚོགས” ends in ས, so: ཕུན་ཚོགས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "standard", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “temple, monastery” is correct?)", ["ལྷ་ཁང", "ལ་ཁང", "ལྷ་ཀང", "ལྷག་ཁང"], 0,
    "Temple is spelt ལྷ་ཁང (ལྷ ‘god’ with the subscript ཧ, and ཁང ‘house’). Source: DDC Dzongkha-English Dictionary, p. 1073.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “village” is correct?)", ["གཡུས", "ཡུས", "གཡིས", "གཡུད"], 0,
    "Village is spelt གཡུས, with the prefix ག and the subscript ཡ. Source: DDC Dzongkha-English Dictionary, p. 895.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch47():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose, sqrt
    sec = {"Services": 54.18, "Secondary": 31.67, "Primary": 14.15}  # REAL (NSB NAS 2025, shares of GDP 2024)
    assert round(sum(sec.values()), 2) == 100.0 and round(sec["Secondary"] * 3.6) == 114 and round(sec["Secondary"] * 3.6, 1) == 114.0
    assert round(sec["Services"] / sec["Primary"], 1) == 3.8 and round(sec["Services"] / sec["Secondary"], 1) == 1.7
    assert round(sec["Secondary"] / 100 * 280, 1) == 88.7 and round(sec["Primary"] / 100 * 280, 1) == 39.6 and round(sec["Services"] / 100 * 280, 1) == 151.7
    assert round(88682.47 / 280000 * 100, 2) == 31.67 and round(151706.98 / 280000 * 100, 2) == 54.18
    assert round(sec["Secondary"] - 29.40, 2) == 2.27
    cot = {2023: 9738, 2024: 10478, 2025: 11154}; med = {2023: 911, 2024: 777, 2025: 821}  # REAL (Annual Industry Report 2024-25)
    assert cot[2025] - cot[2023] == 1416 and cot[2025] - cot[2024] == 676 and cot[2024] - cot[2023] == 740
    assert round((cot[2025] - cot[2024]) / cot[2024] * 100, 1) == 6.5 and round(676 / cot[2025] * 100, 1) == 6.1
    assert round(1416 / cot[2023] * 100, 1) == 14.5 and round(740 / cot[2023] * 100, 1) == 7.6
    assert round((med[2023] - med[2024]) / med[2023] * 100, 1) == 14.7 and round(134 / med[2024] * 100, 1) == 17.2
    assert round((med[2023] - med[2025]) / med[2023] * 100, 1) == 9.9 and round((med[2025] - med[2024]) / med[2024] * 100, 1) == 5.7
    tot = {2024: 29819, 2025: 30666}; srv = {2024: 23954, 2025: 24463}  # REAL
    assert round((tot[2025] - tot[2024]) / tot[2024] * 100, 1) == 2.8 and round((srv[2025] - srv[2024]) / srv[2024] * 100, 1) == 2.1
    assert round(srv[2025] / tot[2025] * 100) == 80 and tot[2025] - srv[2025] == 6203 and tot[2024] - srv[2024] == 5865
    ws = {"W": (12, 300), "X": (15, 345), "Y": (8, 216), "Z": (10, 240)}
    per = {k: F(i, w) for k, (w, i) in ws.items()}; assert max(per, key=per.get) == "Y" and len(set(per.values())) == 4 and sum(i for _, i in ws.values()) == 1101
    mats = {"Dorji": 42, "Pema": 36, "Sonam": 48, "Yeshi": 30, "Kinga": 39}
    avg = sum(mats.values()) / 5; assert avg == 39 and sum(v > avg for v in mats.values()) == 2
    pw = [1200, 1350, 1100, 1500, 1650, 1400]; d = [b - a for a, b in zip(pw, pw[1:])]
    assert d == [150, -250, 400, 150, -250] and d.index(max(d)) == 2 and d.count(400) == 1
    assert round(sum(pw) / 6) == 1367 and sum(v > 1300 for v in pw) == 4
    assert (9.25 - 8.5) * 60 == 45 and (150 - 60) / (10.75 - 9.25) == 60 and 60 / 1.5 == 40
    wg = sorted([3200, 2800, 3500, 2900, 3100, 4000, 2800]); assert wg[3] == 3100 and wg[-1] - wg[0] == 1200
    assert (5 * 46 + 58) / 6 == 48 and (20 * 500 + 30 * 600) / 50 == 560
    assert [a * b - (a + b) for a, b in [(4, 6), (5, 7), (8, 3)]] == [14, 23, 13]
    assert 11 + 17 - 1 == 27 and isclose(.45 * 380, 171) and (3136 - 2800) / 2800 * 100 == 12 and round(336 / 3136 * 100, 1) == 10.7
    assert isclose(4680 / .9, 5200) and isclose(4680 * 1.1, 5148) and 450 // 30 * 130 == 1950
    assert [ord(c) - 64 for c in "YUPJ"] == [25, 21, 16, 10] and chr(ord("J") - 7) == "C"
    assert [chr(ord("C") + 3 * k) for k in range(4)] == list("CFIL") and [chr(ord("Y") - 3 * k) for k in range(4)] == list("YVSP")
    sr = [4, 5, 9, 18, 34]; assert [b - a for a, b in zip(sr, sr[1:])] == [1, 4, 9, 16] and 34 + 25 == 59
    assert [a * a + b * b for a, b in [(3, 4), (5, 12), (6, 8), (8, 15)]] == [25, 169, 100, 289]
    assert sorted("GENNIE") == sorted("ENGINE") and 3 * 5 == 15
    rest = 1 - F(2, 5) - F(1, 4); assert rest == F(7, 20) and 84 / rest == 240 and 72000 // 8 * 5 == 45000
    assert 2 * 60 * 60 == 5 * 24 * 60 == 7200 and sqrt(5 ** 2 + 12 ** 2) == 13
    assert (21 * 60 + 40 + 8 * 60 + 35) % (24 * 60) == 6 * 60 + 15
    days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]; assert days[(days.index("Thu") + 45) % 7] == "Sun"
    hand = [12]; [hand.append((hand[-1] + s - 1) % 12 + 1) for s in (2, 3, 4, 5)]; assert hand == [12, 2, 5, 9, 2]
    assert len(Q) == 100 and all(len(x["opts"]) == 4 and len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 5 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 4, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 10
    assert all(x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert sum(("all of the above" in o.lower() or "none of the above" in o.lower()) for x in Q for o in x["opts"]) <= 2


check_batch47()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

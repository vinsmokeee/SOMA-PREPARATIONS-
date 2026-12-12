# PE batch 37 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a SHORT SPEECH
# (གསུང་བཤད), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the five-dzongkhag population bar chart (NSB, Population and Housing Census of Bhutan 2017) and the age-structure
# table (NSB policy brief "Harnessing Demographic Dividend in Bhutan", from Population Projections Bhutan 2017-2047) use
# REAL published figures (founder rule 30 Nov 2026), each with its source named; all other charts are illustrative.
# English passage facts (monsoon June-September, moist winds from the Bay of Bengal, wettest in the southern foothills,
# drier rain-shadow inner valleys, landslides on highways) checked against: Britannica, "Bhutan: Climate"
# (https://www.britannica.com/place/Bhutan/Climate) and World Bank Climate Change Knowledge Portal, "Bhutan: Current
# Climate" (https://climateknowledgeportal.worldbank.org/country/bhutan/climate-data-historical). Wording is our own.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-37"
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
           "Each year, from about June to September, the summer monsoon sweeps into Bhutan. Moist winds blowing north "
           "from the Bay of Bengal meet the steep southern hills and are pushed upward. As the air rises it cools, and "
           "the water it carries falls as heavy rain.\n\n"
           "Rain is not shared evenly across the country. The southern foothills, which face the incoming winds, are "
           "among the wettest places in Bhutan, while some inner valleys lie in a “rain shadow” behind high ridges and "
           "stay fairly dry. Most of the year’s rain arrives in these few summer months.\n\n"
           "The monsoon is both a gift and a danger. It fills the rivers that turn the country’s hydropower turbines "
           "and waters the terraced rice fields. Yet the same downpours loosen the soil on steep slopes, and landslides "
           "can block highways for hours or even days. Travellers are therefore advised to check road conditions "
           "before setting out in the rainy season.\n\n")
PQ = [
    ("According to the passage, when does the summer monsoon come to Bhutan?", ["From about June to September", "From about December to February", "From about March to May", "Throughout the year"], 0,
     "“Each year, from about June to September, the summer monsoon sweeps into Bhutan.”"),
    ("Why are the southern foothills among the wettest places in Bhutan?", ["They face the incoming moist winds", "They lie behind high ridges", "They have no rivers", "They are covered in snow"], 0,
     "“The southern foothills, which face the incoming winds, are among the wettest places in Bhutan.”"),
    ("Why do some inner valleys stay fairly dry?", ["They lie in a rain shadow behind high ridges", "They are close to the Bay of Bengal", "Their rivers turn hydropower turbines", "They have terraced rice fields"], 0,
     "“Some inner valleys lie in a ‘rain shadow’ behind high ridges and stay fairly dry.”"),
    ("The word “loosen” in the third paragraph most nearly means", ["make less firm", "make heavier", "make warmer", "make cleaner"], 0,
     "The downpours make the soil less firm, so slopes slide."),
    ("What advice does the passage give to travellers?", ["Check road conditions before setting out in the rainy season", "Travel only at night", "Avoid the southern foothills all year", "Carry extra rice"], 0,
     "“Travellers are therefore advised to check road conditions before setting out in the rainy season.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b37-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The old wooden bridge ______ by the flood last year.", ["was washed away", "washed away it", "has washed away", "is washed away"], 0,
    "A finished action in the past (“last year”) done to the subject takes the past simple passive: was washed away.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "Pema asked me where ______.", ["I lived", "did I live", "do I live", "I did live"], 0,
    "In a reported question the normal word order (subject + verb) is used and the tense moves back: “where I lived”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "Each of the farmers ______ a raincoat.", ["has", "have", "are having", "were having"], 0,
    "“Each of …” is singular, so it takes the singular verb “has”.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The football match was postponed ______ the heavy rain.", ["owing to", "because", "although", "despite of"], 0,
    "Before a noun phrase (“the heavy rain”) we need a preposition of cause: “owing to”. “Because” needs a clause, and “despite of” is not correct English.")
add(ENG, "Grammar", "foundation", FILL + "If it rains tomorrow, the picnic ______ cancelled.", ["will be", "would be", "was", "is being"], 0,
    "A real future condition (If + present simple) is followed by “will” + verb: will be cancelled.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “precede” and “proceed”?",
    ["To precede is to come before something; to proceed is to go on or move forward.", "To proceed is to come before; to precede is to move forward.", "Both mean to stop.", "Both mean to come after."], 0,
    "Thunder is often preceded by lightning; after the stop, the bus proceeded to Paro.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “sporadic” is correct?",
    ["There was only sporadic rain in March, a shower here and there.", "The sporadic mountain stood tall.", "She sporadic the window every day.", "The sporadic of the river was blue."], 0,
    "Sporadic means happening now and then, not regularly.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “deluge” mean?", ["A very heavy fall of rain or a great flood", "A light morning mist", "A long dry season", "A cold wind from the north"], 0,
    "A deluge is a huge downpour or flood; it can also mean a great quantity of anything (“a deluge of letters”).", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The heavy rain caused the river to ______ its banks.", ["overflow", "overlook", "overtake", "overcome"], 0,
    "When water rises over the edge of its banks, a river overflows.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a scientist who studies the weather and forecasts it”.", ["Meteorologist", "Geologist", "Astrologer", "Seismologist"], 0,
    "A meteorologist studies the atmosphere and weather; a geologist studies rocks; a seismologist studies earthquakes.")

for sent, right, wrong, exp in [
    ("TORRENTIAL rain fell on the southern hills all night.", "very heavy", ["light", "warm", "short"], "Torrential rain falls fast and in great amounts, like a torrent."),
    ("We came home DRENCHED after walking through the storm.", "soaked", ["tired", "hungry", "dry"], "Drenched means completely wet."),
    ("The SWOLLEN river rose almost to the bridge.", "risen and enlarged", ["frozen", "narrow", "clean"], "A swollen river is larger than normal after rain."),
    ("The road over the pass became PERILOUS after the landslide.", "dangerous", ["wide", "crowded", "beautiful"], "Perilous means full of danger (peril)."),
    ("Only INTERMITTENT showers fell during the festival.", "stopping and starting", ["very heavy", "endless", "freezing"], "Intermittent means occurring at irregular intervals, not continuously."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("arid", "wet", ["dry", "parched", "barren"], "Arid land gets very little rain; the opposite is wet."),
    ("sturdy", "fragile", ["strong", "solid", "robust"], "Sturdy means strong and firmly built; fragile means easily broken."),
    ("transparent", "opaque", ["clear", "see-through", "glassy"], "Transparent means light passes through so you can see through it; opaque means light cannot pass through."),
    ("reckless", "careful", ["rash", "hasty", "wild"], "Reckless means acting without thinking of the danger; careful means taking care to avoid harm."),
    ("import", "export", ["purchase", "trade", "receive"], "To import is to bring goods into a country; to export is to send them out."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("transparent", "import") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a queue of 41 people, Tashi is 17th from the front. What is his position from the back?", ["25th", "24th", "26th", "23rd"], 0,
    "41 − 17 + 1 = 25th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Nima is taller than Ugyen but shorter than Kezang. Dawa is shorter than Ugyen. Pelden is taller than Kezang. Who is in the middle by height?", ["Nima", "Ugyen", "Kezang", "Dawa"], 0,
    "Tallest to shortest: Pelden, Kezang, Nima, Ugyen, Dawa. The third of five is Nima.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 35% of 260?", ["91", "86", "95", "81"], 0,
    "0.35 × 260 = 91.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "standard", "The price of a raincoat falls from Nu. 1,600 to Nu. 1,360. What is the percentage decrease?", ["15%", "24%", "18%", "12%"], 0,
    "Decrease = 1,600 − 1,360 = 240; 240 ÷ 1,600 × 100 = 15%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "A pump fills a 2,160-litre water tank in 36 minutes. How many litres does it pump each minute?", ["60 litres", "54 litres", "72 litres", "66 litres"], 0,
    "2,160 ÷ 36 = 60 litres a minute.")
add(A, "Rates and cost", "foundation", "One umbrella costs Nu. 275. How much do 12 umbrellas cost?", ["Nu. 3,300", "Nu. 3,250", "Nu. 2,750", "Nu. 3,030"], 0,
    "275 × 12 = 3,300.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nG  J  N  S  ?", ["Y", "X", "Z", "W"], 0,
    "The gaps grow by one: +3, +4, +5, +6. S (19) + 6 = Y (25).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which pair of letters comes next in the series?\n\nBY  DW  FU  ?", ["HS", "GT", "HT", "IS"], 0,
    "The first letter moves forward two (B, D, F, H) and the second moves back two (Y, W, U, S): HS.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 5, 7, 11, 19, ?", ["35", "27", "31", "38"], 0,
    "The gaps double: +1, +2, +4, +8, +16. 19 + 16 = 35.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 5 = 14\n3, 6 = 27\n4, 7 = 44\nthen 5, 8 = ?", ["65", "61", "56", "40"], 0,
    "Rule: first number × second number + first number squared. 10 + 4 = 14, 18 + 9 = 27, 28 + 16 = 44, so 40 + 25 = 65.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nRain gauge is to rainfall as thermometer is to:", ["Temperature", "Wind", "Cloud", "Mercury"], 0,
    "A rain gauge measures rainfall; a thermometer measures temperature.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nUmbrella is to rain as sunscreen is to:", ["Sunburn", "Beach", "Lotion", "Summer"], 0,
    "An umbrella protects against rain; sunscreen protects against sunburn.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters DOOLF, you get the name of a:", ["Natural disaster", "Fruit", "Musical instrument", "Bird"], 0,
    "DOOLF unscrambles to FLOOD.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out: drizzle, shower, downpour, drought?", ["Drought", "Drizzle", "Shower", "Downpour"], 0,
    "Drizzle, shower and downpour are kinds of rain; a drought is a long time without rain.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "foundation", "Statements: Some umbrellas are red. All red things are bright.\n\nConclusions:\nI. Some umbrellas are bright.\nII. All umbrellas are red.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The red umbrellas are bright, so some umbrellas are bright. Nothing says every umbrella is red.")
add(A, "Logical puzzles", "standard", "If today is Saturday, what day of the week will it be 52 days from now?", ["Tuesday", "Monday", "Wednesday", "Saturday"], 0,
    "52 = 7 × 7 + 3. After 49 days it is Saturday again; 3 more days gives Tuesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many whole numbers from 1 to 100 can be divided exactly by both 4 and 6?", ["8", "6", "12", "16"], 0,
    "A number divisible by both 4 and 6 is a multiple of 12: 12, 24, … 96, which is 8 numbers.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "What is 3/5 of 2/3 of 75?", ["30", "45", "50", "25"], 0,
    "2/3 of 75 = 50; 3/5 of 50 = 30.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "Nu. 3,600 is shared between Sonam and Dechen in the ratio 5 : 7. How much does Dechen get?", ["Nu. 2,100", "Nu. 1,500", "Nu. 2,520", "Nu. 1,800"], 0,
    "5 + 7 = 12 parts; one part = 3,600 ÷ 12 = 300; Dechen gets 7 × 300 = Nu. 2,100.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 15% of 80\nColumn B: 80% of 15", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "15% of 80 = 12 and 80% of 15 = 12.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Kinley walks 9 km south and then 12 km west. How far is she in a straight line from where she started?", ["15 km", "21 km", "3 km", "18 km"], 0,
    "The two walks form a right angle: √(9² + 12²) = √(81 + 144) = √225 = 15 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A bus leaves at 8:40 a.m. and the journey takes 5 hours 35 minutes. When does it arrive?", ["2:15 p.m.", "1:15 p.m.", "2:05 p.m.", "2:25 p.m."], 0,
    "8:40 + 5 h = 1:40 p.m.; 1:40 + 35 min = 2:15 p.m.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "In which month does the summer monsoon usually begin to bring heavy rain to Bhutan?", ["June", "January", "October", "March"], 0,
    "The monsoon usually sets in around June and lasts until about September (Britannica, “Bhutan: Climate”).",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "Which national agency issues weather forecasts and flood warnings in Bhutan?", ["National Centre for Hydrology and Meteorology", "National Statistics Bureau", "Royal Monetary Authority", "Election Commission of Bhutan"], 0,
    "The National Centre for Hydrology and Meteorology (NCHM) is Bhutan’s weather, climate and flood-warning agency (www.nchm.gov.bt).")
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a row of squares made of matchsticks. How many matchsticks will Figure 6 need?",
    ["19", "18", "24", "16"], 0,
    "Figures 1 to 4 need 4, 7, 10 and 13 matchsticks: 3 more for each new square. Figure 6 needs 3 × 6 + 1 = 19.", image="/papers/soma/b37-sticks.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Statistics Bureau, Population and Housing Census of Bhutan 2017) and answer the question.\n\n"
IMG = "/papers/soma/b37-dzpop.png"
SRC = " Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017."
add(DI, "Bar charts", "foundation", G + "How many more people lived in Thimphu than in Chhukha?", ["69,770", "70,770", "68,770", "76,146"], 0, "138,736 − 68,966 = 69,770." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "By how many people did Paro’s population exceed Sarpang’s?", ["312", "412", "1,312", "212"], 0, "46,316 − 46,004 = 312." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Thimphu’s population was about how many times Paro’s?", ["About 3 times", "About 2 times", "About 4 times", "About 1.5 times"], 0, "138,736 ÷ 46,316 ≈ 3.0." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", G + "The 2017 census counted 727,145 people in Bhutan. About what percentage of them lived in these five dzongkhags?", ["About 50%", "About 40%", "About 60%", "About 35%"], 0,
    "138,736 + 68,966 + 62,590 + 46,316 + 46,004 = 362,612; 362,612 ÷ 727,145 × 100 ≈ 49.9%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Gasa, the least populous dzongkhag, had 3,952 people in 2017. About how many times as many people lived in Thimphu?", ["About 35 times", "About 25 times", "About 45 times", "About 3.5 times"], 0,
    "138,736 ÷ 3,952 ≈ 35.1." + SRC, image=IMG)
T = ("Study the table (real figures; source: National Statistics Bureau, Population Projections Bhutan 2017–2047) and answer the question.\n\n"
     "Share of Bhutan’s population in two age groups (%)\n\n| Age group | 2017 (census) | 2047 (projected) |\n|---|---|---|\n"
     "| Under 15 years | 26 | 17 |\n| 65 years and over | 6 | 13 |\n\n")
SRC = " Source: National Statistics Bureau, policy brief “Harnessing Demographic Dividend in Bhutan” (Population Projections Bhutan 2017–2047)."
add(DI, "Tables", "foundation", T + "By how many percentage points is the share of children under 15 projected to fall from 2017 to 2047?", ["9", "11", "7", "43"], 0, "26 − 17 = 9 percentage points." + SRC)
add(DI, "Tables", "standard", T + "The share of people aged 65 and over in 2047 is projected to be about how many times its 2017 share?", ["A little more than 2 times", "Exactly 3 times", "About 1.5 times", "About 7 times"], 0, "13 ÷ 6 ≈ 2.17, a little more than double." + SRC)
add(DI, "Tables", "standard", T + "In 2017, what percentage of the population was in neither of these two age groups (that is, aged 15 to 64)?", ["68%", "32%", "70%", "74%"], 0, "100 − (26 + 6) = 68%." + SRC)
add(DI, "Tables", "advanced", T + "The NSB projects a total population of 883,866 in 2047. About how many children under 15 would that be?", ["About 150,000", "About 115,000", "About 230,000", "About 17,000"], 0,
    "17% of 883,866 ≈ 150,257, about 150,000." + SRC)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b37-rain.png"
add(DI, "Line charts", "foundation", L + "Which month had the most rain?", ["July", "June", "August", "September"], 0, "July had 880 mm, the highest point on the graph.", image=IMG)
add(DI, "Line charts", "foundation", L + "By how much did the rainfall rise from May to June?", ["370 mm", "280 mm", "230 mm", "650 mm"], 0, "650 − 280 = 370 mm.", image=IMG)
add(DI, "Line charts", "foundation", L + "By how much did the rainfall fall from August to September?", ["310 mm", "120 mm", "430 mm", "450 mm"], 0, "760 − 450 = 310 mm.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the total rainfall in June, July and August together?", ["2,290 mm", "2,190 mm", "2,390 mm", "1,640 mm"], 0, "650 + 880 + 760 = 2,290 mm.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two months did the rainfall rise the most?", ["May and June", "April and May", "June and July", "July and August"], 0,
    "Rises: April–May 160 mm, May–June 370 mm, June–July 230 mm; July–August is a fall.", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b37-water.png"
add(DI, "Pie charts", "foundation", P + "How many households get their water from a pipe?", ["132", "120", "144", "55"], 0, "55% of 240 = 132.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the “Rainwater tank” slice make?", ["18°", "5°", "12°", "36°"], 0, "5% of 360° = 18°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How many more households use piped water than spring water?", ["72", "60", "30", "84"], 0, "(55% − 25%) of 240 = 30% of 240 = 72.", image=IMG)
add(DI, "Distance–time graphs", "standard", "Study the distance–time graph (illustrative) and answer the question.\n\nWhat was the truck’s speed in the last part of the journey, after its stop?",
    ["40 km/h", "60 km/h", "35 km/h", "80 km/h"], 0, "From 2.5 h to 4 h it went from 80 km to 140 km: 60 km ÷ 1.5 h = 40 km/h.", image="/papers/soma/b37-truck.png")
add(DI, "Statistics basics", "foundation", "What is the median of 9, 3, 12, 7, 4 and 10?", ["8", "7", "9", "7.5"], 0,
    "In order: 3, 4, 7, 9, 10, 12. With six values the median is the mean of the middle two: (7 + 9) ÷ 2 = 8.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "Five night temperatures were −4, 2, −1, 5 and 3 °C. What is the range?", ["9 °C", "5 °C", "1 °C", "8 °C"], 0,
    "Range = highest − lowest = 5 − (−4) = 9 °C.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average of six numbers is 20. When one number is removed, the average of the other five is 17. Which number was removed?", ["35", "3", "20", "37"], 0,
    "6 × 20 − 5 × 17 = 120 − 85 = 35.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "standard", "A family’s electricity bill averaged Nu. 450 a month from January to April and Nu. 600 a month in May and June. What was the average monthly bill over the six months?", ["Nu. 500", "Nu. 525", "Nu. 475", "Nu. 550"], 0,
    "(4 × 450 + 2 × 600) ÷ 6 = (1,800 + 1,200) ÷ 6 = 3,000 ÷ 6 = Nu. 500.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows what share of a household’s monthly budget goes to each item?", ["Pie chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Parts of one whole are shown with a pie chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best compares the monthly rainfall of two towns over the same year?", ["Double line graph", "Pie chart", "Pictogram of one month", "Venn diagram"], 0,
    "Two series changing over the same months are best compared as two lines on one graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a staircase of squares. How many squares will Figure 5 have?", ["15", "14", "12", "20"], 0,
    "1, 3, 6, 10: each figure adds one more step than the last (+2, +3, +4), so Figure 5 has 10 + 5 = 15.", image="/papers/soma/b37-stairs.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a SHORT SPEECH, གསུང་བཤད), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. Words checked in the DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha
# (2019); a Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "གསུང་བཤད།\n"
       "གུས་ཞབས་ཅན་གྱི་ སློབ་དཔོན་དང་ སློབ་ཕྲུག་ཚུ། སྐུ་གཟུགས་བཟང་པོ།\n"
       "ང་ སློབ་གྲྭ་འདི་གི་ དབུ་འཛིན་ ཨིན། ད་རིས་ ང་བཅས་ སློབ་གྲྭའི་ མཐའ་འཁོར་ནང་ ཤིང་སོན་ ༡༥༠ བཙུགས་ནི་ ཨིན།\n"
       "དབྱར་དུས་ ཆརཔ་ ལེགས་ཤོམ་ རྐྱབ་ཨིནམ་ལས་ ཤིང་སོན་ཚུ་ ལེགས་ཤོམ་ སྐྱེ་འོང་།\n"
       "ཤིང་ཚུ་གིས་ ས་རུད་ལས་ སྲུང་སྐྱོབ་ འབདཝ་ཨིན།\n"
       "སློབ་ཕྲུག་རེ་རེ་གིས་ ཤིང་སོན་རེ་ བདག་འཛིན་ འབད་དགོ།\n"
       "བཀའ་དྲིན་ཆེ།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("གསུང་བཤད་འདི་ ག་གིས་ གནང་ཡི་ག?", "Who gave the speech?", ["སློབ་གྲྭའི་ དབུ་འཛིན", "སློབ་ཕྲུག་ཅིག", "ཞིང་པ་ཅིག", "ནགས་ཚལ་གླིང་སྐྱོང་པ"], 0,
     "The school principal (“ང་ སློབ་གྲྭ་འདི་གི་ དབུ་འཛིན་ ཨིན།”). དབུ་འཛིན = principal, head (DDC Dzongkha-English Dictionary, p. 631).", "foundation"),
    ("ཤིང་སོན་ ག་དེམ་ཅིག་ བཙུགས་ནི་ ཨིན་ན?", "How many saplings will be planted?", ["༡༥༠", "༡༠༥", "༥༠", "༡༥"], 0,
     "150 saplings (“ཤིང་སོན་ ༡༥༠ བཙུགས་ནི་ ཨིན།”). ཤིང་སོན = sapling (Dictionary, p. 983).", "foundation"),
    ("ཤིང་སོན་ཚུ་ ལེགས་ཤོམ་ སྐྱེ་ནིའི་ རྒྱུ་མཚན་ ག་ཅི་སྨོ?", "Why will the saplings grow well?", ["དབྱར་དུས་ ཆརཔ་ ལེགས་ཤོམ་ རྐྱབ་ནི", "ཉིམ་ ཚ་དྲགས་ནི", "ས་ཆ་ ཆུང་ཀུ་ ཨིན་ནི", "སློབ་ཕྲུག་ ལེ་ཤ་ ཡོད་ནི"], 0,
     "Because it rains well in summer (“དབྱར་དུས་ ཆརཔ་ ལེགས་ཤོམ་ རྐྱབ་ཨིནམ་ལས་”). དབྱར་དུས = summer season (Dictionary, p. 634); ཆརཔ = rain (p. 249).", "standard"),
    ("ཤིང་ཚུ་གིས་ ག་ཅི་ལས་ སྲུང་སྐྱོབ་ འབདཝ་ཨིན་ན?", "Trees protect against what?", ["ས་རུད", "མེ", "རླུང", "ཆོམ་རྐུན"], 0,
     "Against landslides (“ས་རུད་ལས་ སྲུང་སྐྱོབ་ འབདཝ་ཨིན།”). ས་རུད = landslide, mudslide (Dictionary, p. 1007).", "standard"),
    ("སློབ་ཕྲུག་རེ་རེ་གིས་ ག་ཅི་ འབད་དགོཔ་སྨོ?", "What must each student do?", ["ཤིང་སོན་རེ་ བདག་འཛིན་ འབད་ནི", "ཤིང་སོན་ཚུ་ བཙོང་ནི", "ཡི་གུ་ བྲི་ནི", "ཁྱིམ་ལུ་ ལོག་ནི"], 0,
     "Each student must look after one sapling (“ཤིང་སོན་རེ་ བདག་འཛིན་ འབད་དགོ།”). བདག་འཛིན་འབད་བ = look after, tend (Dictionary, p. 436).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b37-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("མགྲོན་འབོད", "མགྲོན་བརྡ", ["ཟླ་འོད", "མུན་པ", "སྐར་མ"], "invitation", "p. 152"),
    ("གློ་བུར", "ཧང་ཏོམ", ["ཡང་བསྐྱར", "མཉམ་དུ", "རེ་རེ"], "sudden, abrupt", "p. 131"),
    ("སྐད་སྒྱུར་པ", "ལོ་ཙཱ་བ", ["སློབ་དཔོན", "ཞིང་པ", "ཚོང་པ"], "translator, interpreter", "p. 27"),
    ("ཁེ་ཕམ", "ཁེ་རྒུད", ["དྲི་བ", "གཏམ་རྒྱུད", "ཞུ་ལན"], "profit and loss", "p. 72"),
    ("བློ་བདེ", "སེམས་བདེ", ["སེམས་ཁྲལ", "ངོ་ཚ", "དོན་ཚན"], "at ease, relaxed", "p. 622"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning; the dictionary lists them as synonyms (DDC Dzongkha-English Dictionary, {pg}).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nང་བཅས་ ཉི་ཤར་ལས་ ______ ཚུན་ཚོད་ ལཱ་ འབད་ཡི།\n\n(Fill the blank with the opposite: “We worked from SUNRISE until ___.”)",
    ["ཉི་ནུབ", "ཉི་ཤར", "ཉི་འོད", "ཉི་ཟེར"], 0, "The opposite of ཉི་ཤར (sunrise) is ཉི་ནུབ (sunset) (DDC Dzongkha-English Dictionary, p. 288).")
add(DZ, "Antonyms", "standard", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ དྲོ་པ་ རི་ལུ་ འཛེགས་ཡི། ཕྱི་རུ་ རི་ལས་ ______ ཡི།\n\n(Fill the blank with the opposite: “In the morning he CLIMBED the hill. In the evening he ___ from the hill.”)",
    ["བབས", "འཛེགས", "ཉལ", "བཙོང"], 0,
    "The opposite of འཛེག་པ (climb; past འཛེགས) is འབབ་པ (descend; past བབས) (Dictionary, pp. 794 and 638). དྲོ་པ (morning) and ཕྱི་རུ (evening) are also opposites (p. 578).")
for w, o, wrong, en, pg in [
    ("གཏམ་བཟང", "གཏམ་ངན", ["གསར་འགྱུར", "གཏམ་རྒྱུད", "ལེགས་བཤད"], "good news / bad news", "p. 322"),
    ("དོན་ཡོད", "དོན་མེད", ["དོན་ཚན", "ཕན་ཐོགས", "ཡང་བསྐྱར"], "meaningful / meaningless", "p. 408"),
    ("གཅིག་ཁར", "སོ་སོར", ["མཉམ་དུ", "རེ་རེ", "ཡང་བསྐྱར"], "together / separately", "p. 229"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}) (DDC Dzongkha-English Dictionary, {pg}).")
for s, en, o, exp in [
    ("བླམ་གྱིས་ ______ བཞེས་ཡི།", "The lama took ___ (medicine).", ["གསོལ་སྨན", "སྨན", "སྨན་རིན", "ཞུ་ལན"],
     "For a lama the honorific of སྨན (medicine) is གསོལ་སྨན, and the honorific of ཟ་བ (eat, take) is བཞེས (DDC Dzongkha-English Dictionary, pp. 714, 1052 and 834)."),
    ("དྲང་དཔོན་གྱིས་ ______ གནང་ཡི།", "The judge gave a ___ (reply).", ["གསུང་ལན", "ཁ་ལན", "ཞུ་ལན", "དྲི་བ"],
     "A reply from a judge or other respected person is called གསུང་ལན, the honorific of ཁ་ལན (Dictionary, p. 63)."),
    ("རྫོང་བདག་གིས་ གཡུས་ཚན་ལུ་ ______ བཏང་ཡི།", "The Dzongdag sent a ___ (message) to the village.", ["གསུང་འཕྲིན", "ཡིག་འཕྲིན", "ཞུ་བ", "དྲི་བ"],
     "For a Dzongdag the honorific of ཡིག་འཕྲིན (written message) is གསུང་འཕྲིན (Dictionary, pp. 879 and 1048)."),
    ("ཨ་ཞང་བླམ་གྱི་ ______ བདུན་ཅུ་ ཨིན།", "The uncle lama's ___ (age) is seventy.", ["སྐུ་ན", "ལོ་ན", "ལོ་རྟགས", "སྐུ་ཚེ"],
     "For a lama the honorific of ལོ་ན (age) is སྐུ་ན (Dictionary, pp. 967 and 34). སྐུ་ཚེ means life, not age."),
    ("ང་ ན་ཡི། ད་ ______ ཟ་དགོ།", "I am ill. Now I must take ___ (medicine).", ["སྨན", "གསོལ་སྨན", "སྤྱན་སྨན", "སྨན་བླ"],
     "Honorific words are not used for oneself, so the plain word སྨན goes with the plain verb ཟ (Dictionary, p. 714; The Grammar of Dzongkha, p. 216, ex. 136, uses སྨན་ … ཟ་དགོ)."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཆུ་རུད་______་ཉེན་ཁ།\n\n(Choose the correct genitive particle: “the danger of floods”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “ཆུ་རུད” ends in ད, so: ཆུ་རུད་ཀྱི་ཉེན་ཁ། (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་______་ཤིང་སོན་ བཙུགས་ཡི།\n\n(Choose the correct ergative particle: “The students planted saplings.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “སློབ་ཕྲུག” ends in ག, so: སློབ་ཕྲུག་གིས་ (The Grammar of Dzongkha, ch. 5, p. 169, with the rule of p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་ཚུ་ ཕུན་ཚོགས་གླིང་ ______ འོངས་ཡི།\n\n(Choose the correct word: “The students came FROM Phuentsholing.”)",
    ["ལས", "ལུ", "ནང", "གི"], 0, "“From” (point of departure) is shown by the ablative suffix ལས, e.g. ཕུན་ཚོགས་གླིང་ལས་ (The Grammar of Dzongkha, ch. 4, p. 104). ལུ means “to”.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “landslide” is correct?)", ["ས་རུད", "ས་རུཏ", "སཱ་རུད", "ས་རུདཔ"], 0,
    "Landslide is spelt ས་རུད (DDC Dzongkha-English Dictionary, p. 1007).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the honorific word for “speech” is correct?)", ["གསུང་བཤད", "གསུང་བཤེད", "གསུམ་བཤད", "གསུང་ཤད"], 0,
    "Speech (honorific) is spelt གསུང་བཤད (DDC Dzongkha-English Dictionary, p. 1048).")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch37():
    from collections import Counter
    from fractions import Fraction as F
    import math
    th, ch, sa, pa, sr, ga, tot = 138736, 68966, 62590, 46316, 46004, 3952, 727145  # REAL (NSB PHCB 2017)
    five = th + ch + sa + pa + sr
    assert th - ch == 69770 and pa - sr == 312 and round(th / pa) == 3 and five == 362612 and round(five / tot * 100) == 50 and round(th / ga) == 35
    k17, k47, e17, e47, p47 = 26, 17, 6, 13, 883866  # REAL (NSB projections policy brief; 2047 total)
    assert k17 - k47 == 9 and 2 < e47 / e17 < 2.2 and 100 - (k17 + e17) == 68 and round(p47 * .17, -4) == 150000
    r = dict(Apr=120, May=280, Jun=650, Jul=880, Aug=760, Sep=450)
    assert max(r, key=r.get) == "Jul" and r["Jun"] - r["May"] == 370 and r["Aug"] - r["Sep"] == 310 and r["Jun"] + r["Jul"] + r["Aug"] == 2290
    m = list(r); rises = {(m[i], m[i + 1]): r[m[i + 1]] - r[m[i]] for i in range(5)}
    assert max(rises, key=rises.get) == ("May", "Jun") and rises[("Apr", "May")] == 160 and rises[("Jun", "Jul")] == 230
    assert 240 * .55 == 132 and 360 * .05 == 18 and round(240 * (.55 - .25)) == 72
    assert (140 - 80) / (4 - 2.5) == 40
    s = sorted([9, 3, 12, 7, 4, 10]); assert (s[2] + s[3]) / 2 == 8 and 5 - (-4) == 9
    assert 6 * 20 - 5 * 17 == 35 and (4 * 450 + 2 * 600) / 6 == 500
    assert [k * (k + 1) // 2 for k in range(1, 6)] == [1, 3, 6, 10, 15] and [3 * k + 1 for k in (1, 2, 3, 4, 6)] == [4, 7, 10, 13, 19]
    assert 41 - 17 + 1 == 25 and .35 * 260 == 91 and (1600 - 1360) / 1600 == .15 and 2160 / 36 == 60 and 275 * 12 == 3300
    assert chr(ord("P") + 6) == "V" and [ord(c) for c in "GJNS"] == [71, 74, 78, 83] and chr(ord("S") + 6) == "Y" and chr(ord("F") + 2) + chr(ord("U") - 2) == "HS"
    assert 19 + 16 == 35 and [a * b + a * a for a, b in [(2, 5), (3, 6), (4, 7), (5, 8)]] == [14, 27, 44, 65]
    assert sorted("DOOLF") == sorted("FLOOD") and 52 % 7 == 3 and len([n for n in range(1, 101) if n % 4 == 0 and n % 6 == 0]) == 8
    assert F(3, 5) * F(2, 3) * 75 == 30 and 3600 // 12 * 7 == 2100 and .15 * 80 == .8 * 15 == 12 and math.hypot(9, 12) == 15
    assert (8 * 60 + 40 + 5 * 60 + 35) == 14 * 60 + 15
    days = ["Saturday", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday"]; assert days[52 % 7] == "Tuesday"
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 9


check_batch37()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

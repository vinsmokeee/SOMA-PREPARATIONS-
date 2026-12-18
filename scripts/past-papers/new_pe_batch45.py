# PE batch 45 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on an INSTRUCTIONS /
# HOW-TO piece (how to make butter tea, སྲུ་ཇ་ བཟོ་ཐངས), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling;
# needs a Dzongkha speaker's check).
# DI (ROADS, VEHICLES AND TRANSPORT): three items use REAL published figures (founder rule 30 Nov 2026), each with its
# source named; all other charts are illustrative. The official sites (moit.gov.bt, nsb.gov.bt, rbp.gov.bt) could not be
# opened from the session, so the figures were taken from web-search extracts of the reports below:
#   - Registered vehicles by RSTA region, July 2024 (Thimphu 69,947; Phuentsholing 39,551; Gelephu 8,927; Samdrupjongkhar
#     5,782; Mongar 3,109) and value of vehicle imports (2021 Nu 4.72 bn; 2022 Nu 3.2 bn; 2023 Nu 926.09 million):
#     Kuensel via Asia News Network, "Seven new cars hit Bhutan's roads daily after import ban lift" (Dec 2024),
#     https://asianews.network/seven-new-cars-hit-bhutans-roads-daily-after-import-ban-lift/ ; 2023 import value also in
#     "Car bookings in Bhutan spike after import ban ends", https://asianews.network/car-bookings-in-bhutan-spike-after-import-ban-ends/
#   - Road accidents and deaths (Royal Bhutan Police): 2022 780 accidents, 79 deaths; 2023 1,062 accidents, 104 deaths;
#     2024 1,118 accidents, 96 deaths. Bhutan Today, "Royal Bhutan Police annual report" coverage (https://www.bhutantoday.bt/?p=9950)
#     and The Bhutanese, "Crime rate declines but road accidents, drug cases and sexual offences rise" (https://thebhutanese.bt/?p=41957);
#     RBP Statistical Yearbook 2024 (https://rbp.gov.bt/wp-content/uploads/2025/05/Statistical-Yearbook-2024.pdf) is reported
#     as 97 deaths for 2024, so NO question asks about the 2024 death figure and (checker, 18 Dec) the table leaves it blank.
# English passage facts (deh-sho, Bhutanese handmade paper), checked 18 Dec 2026 from web-search extracts:
#   - made from the inner bark of the daphne shrub (sometimes a related plant, Edgeworthia/dhekap); bark soaked, boiled,
#     rinsed, bad fibres sorted out by hand, beaten into pulp, layered into sheets, pressed and dried; paper-making (de-zo)
#     is one of the thirteen traditional arts and crafts; valued for religious scriptures and historical records because it
#     is strong and resists insects; modern products include greeting cards, envelopes and wrapping paper; visitors can
#     watch it made at the Jungshi Handmade Paper Factory, Thimphu.
#     (Lonely Planet, "Jungshi Handmade Paper Factory", https://www.lonelyplanet.com/points-of-interest/jungshi-handmade-paper-factory/449075;
#     Koryo Group blog, "Jungshi Handmade Paper Factory", https://koryogroup.com/blog/jungshi-handmade-paper-factory-bhutan;
#     Springer Encyclopedia entry on Bhutanese Daphne paper, https://link.springer.com/referenceworkentry/10.1007%2F978-3-030-45597-2_76-2;
#     Global InCH, "De-zo", https://globalinch.org/?p=1265).
#   Batch 30 mentioned deh-sho briefly in a passage on the history of paper; this passage is on HOW it is made and its uses,
#   and its five questions do not repeat batch 30's questions.
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); printed pages cited in each explanation.
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batch 39).
BATCH = "pe-batch-45"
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
           "Deh-sho, the traditional handmade paper of Bhutan, comes from the inner bark of the daphne shrub, although the "
           "bark of a related plant is sometimes used as well. Paper-making is counted among the country’s thirteen "
           "traditional arts and crafts.\n\n"
           "Making the paper takes patience. The bark is first soaked in water and then boiled until it turns soft. After it "
           "has been rinsed, workers sit together and pick out the coarse and damaged fibres by hand. The clean fibres are "
           "beaten into a pulp, and thin layers of this pulp are spread out to form sheets. The wet sheets are stacked, "
           "pressed to squeeze out the water and finally dried.\n\n"
           "Because deh-sho is strong and is not easily eaten by insects, monasteries have long used it for scriptures and "
           "historical records. Today the same paper is also turned into greeting cards, envelopes and wrapping paper. At the "
           "Jungshi handmade paper factory in Thimphu, visitors can watch every stage of the work.\n\n")
PQ = [
    ("According to the passage, what is done to the bark immediately after it is rinsed?",
     ["The coarse and damaged fibres are picked out by hand", "It is boiled until it turns soft", "It is pressed to squeeze out the water", "It is soaked in water"], 0,
     "“After it has been rinsed, workers sit together and pick out the coarse and damaged fibres by hand.”"),
    ("Which two qualities of deh-sho explain why monasteries have used it for scriptures and records?",
     ["It is strong and is not easily eaten by insects", "It is cheap and quick to make", "It is thin and brightly coloured", "It is soft and easy to fold"], 0,
     "“Because deh-sho is strong and is not easily eaten by insects, monasteries have long used it.”"),
    ("Where, according to the passage, can visitors watch deh-sho being made?",
     ["At the Jungshi handmade paper factory in Thimphu", "In every monastery of the country", "At a paper mill outside Bhutan", "In a museum in Paro"], 0,
     "“At the Jungshi handmade paper factory in Thimphu, visitors can watch every stage of the work.”"),
    ("The word “coarse” in the second paragraph most nearly means",
     ["rough and thick", "fine and smooth", "wet and heavy", "bright and coloured"], 0,
     "Coarse fibres are rough and thick; they are removed so that the paper is smooth."),
    ("Which of the following is NOT mentioned as a present-day product made from deh-sho?",
     ["Banknotes", "Greeting cards", "Envelopes", "Wrapping paper"], 0,
     "The passage lists greeting cards, envelopes and wrapping paper; banknotes are not mentioned."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (2, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b45-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "When we reached the stop, the last bus ______, so we had to walk home.", ["had left", "has left", "leaves", "will leave"], 0,
    "An action completed before another past action (“we reached”) takes the past perfect: “had left”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "advanced", FILL + "If the road had been widened last year, the journey ______ shorter now.", ["would be", "will be", "would have been", "is"], 0,
    "A mixed conditional: an unreal past condition (“had been widened”) with a present result (“now”) takes “would be”. “Would have been” refers to a past result and does not fit “now”.")
add(ENG, "Grammar", "foundation", FILL + "The number of vehicles on our roads ______ rising every year.", ["is", "are", "were", "have been"], 0,
    "“The number of …” is singular, so it takes “is”. (Compare “A number of vehicles are …”, which is plural.)",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "The new bridge makes the drive to the village much shorter, ______?", ["doesn’t it", "isn’t it", "does it", "didn’t it"], 0,
    "A question tag repeats the auxiliary of the sentence in the opposite form: the verb “makes” (present simple, positive) takes the tag “doesn’t it”.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The highway was closed for two days ______ a landslide.", ["because of", "because", "although", "unless"], 0,
    "A noun phrase (“a landslide”) needs the preposition “because of”; “because”, “although” and “unless” must be followed by a clause.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “brake” and “break”?",
    ["A brake is a device that slows or stops a vehicle; to break is to separate into pieces or to stop for a rest.", "A break slows a vehicle; a brake is a short rest.", "Both mean a kind of bread.", "Both mean to drive fast."], 0,
    "She pressed the brake at the bend; the cup will break if you drop it; we took a break at Dochula.",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “detour” is correct?",
    ["The bridge was closed, so the bus took a detour through the next valley.", "He detoured the letter to his friend.", "The detour of the paper was smooth.", "She ate a detour for lunch."], 0,
    "A detour is a longer route taken to avoid something such as a closed road.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “itinerary” mean?", ["A planned route or schedule for a journey", "A kind of travel sickness", "A ticket for a bus", "A person who guides tourists"], 0,
    "An itinerary lists the places to be visited and when; a guide is a person, not a plan.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "A long ______ of army trucks moved slowly up the mountain pass.", ["convoy", "flock", "bouquet", "swarm"], 0,
    "A convoy is a group of vehicles travelling together; a flock is of birds or sheep, a bouquet of flowers, a swarm of insects.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “to travel regularly between one’s home and one’s place of work”.", ["Commute", "Migrate", "Wander", "Emigrate"], 0,
    "To commute is to make the same journey to and from work every day; to migrate or emigrate is to move to live elsewhere; to wander is to move about without a plan.")

for sent, right, wrong, exp in [
    ("When soaked, the bark becomes PLIABLE enough to be worked by hand.", "easily bent", ["easily broken", "heavy", "dark"], "Pliable means easily bent; flexible."),
    ("The old manuscript was written on LUSTROUS paper.", "shiny", ["torn", "thick", "dull"], "Lustrous means having a soft shine."),
    ("A MEANDERING road leads down to the river.", "winding", ["straight", "dusty", "narrow"], "Meandering means following a winding course."),
    ("Sorting the fibres by hand is LABORIOUS work.", "needing much effort", ["well paid", "quickly done", "dangerous"], "Laborious means needing a lot of time and effort."),
    ("The guide gave a LUCID account of how the paper is made.", "clear", ["long", "funny", "confusing"], "Lucid means clearly expressed and easy to understand."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("novice", "expert", ["beginner", "learner", "trainee"], "A novice is a beginner; an expert is highly skilled."),
    ("brittle", "flexible", ["fragile", "delicate", "crumbly"], "Brittle means hard but easily broken; flexible means able to bend without breaking."),
    ("accelerate", "decelerate", ["quicken", "hasten", "speed up"], "To accelerate is to go faster; to decelerate is to slow down."),
    ("retreat", "advance", ["withdraw", "retire", "recede"], "To retreat is to move back; to advance is to move forward."),
    ("wary", "trusting", ["cautious", "careful", "watchful"], "Wary means careful because one suspects danger or trickery; trusting means ready to believe others without suspicion."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("novice", "accelerate") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a line of cars waiting at a checkpoint, a pickup is 14th from the front and 9th from the back. How many cars are in the line?", ["22", "23", "21", "24"], 0,
    "14 + 9 − 1 = 22 (the pickup is counted twice).", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "In a cycle race, Dorji finished before Kinley but after Lhamo. Wangmo finished after Kinley, and Tenzin finished first. Who finished third?", ["Dorji", "Lhamo", "Kinley", "Wangmo"], 0,
    "Order: Tenzin, Lhamo, Dorji, Kinley, Wangmo. The third is Dorji.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 15% of 860?", ["129", "119", "139", "172"], 0,
    "0.15 × 860 = 129 (10% = 86 and 5% = 43; 86 + 43 = 129).", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "A shop buys a sheet of handmade paper for Nu. 80 and sells it for Nu. 92. What is the profit percentage?", ["15%", "12%", "13%", "20%"], 0,
    "Profit 12; 12 ÷ 80 × 100 = 15%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Speed, distance and time", "standard", "A bus travels at 40 km/h for 2 hours and then at 50 km/h for 3 hours. What total distance does it cover?", ["230 km", "225 km", "270 km", "450 km"], 0,
    "40 × 2 = 80 km and 50 × 3 = 150 km; 80 + 150 = 230 km.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nC  G  L  R  ?", ["Y", "X", "W", "Z"], 0,
    "The gaps are +4, +5, +6, +7. R (18) + 7 = Y (25).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nAC  FH  KM  ?", ["PR", "OQ", "PQ", "QS"], 0,
    "Each letter moves forward five places: A→F→K→P and C→H→M→R, giving PR.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 6, 11, 19, 30, ?", ["44", "41", "43", "45"], 0,
    "The differences are 2, 5, 8, 11 (each 3 more), so the next difference is 14: 30 + 14 = 44.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n4, 9, 15, 22, 30, ?", ["39", "38", "40", "37"], 0,
    "The differences are 5, 6, 7, 8, so the next difference is 9: 30 + 9 = 39.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 5 = 12\n4, 3 = 16\n6, 2 = 18\nthen 9, 2 = ?", ["27", "18", "11", "20"], 0,
    "Rule: multiply the two numbers and add the first. 2 × 5 + 2 = 12, 4 × 3 + 4 = 16, 6 × 2 + 6 = 18, so 9 × 2 + 9 = 27.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nOar is to boat as pedal is to:", ["Bicycle", "Foot", "Road", "Rider"], 0,
    "An oar is worked to move a boat; a pedal is worked to move a bicycle.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nHarbour is to ship as station is to:", ["Train", "Ticket", "Platform", "Passenger"], 0,
    "A ship stops and waits at a harbour; a train stops and waits at a station.",
    parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters POLTERCHEI, you get the name of a(n):", ["Aircraft", "Fruit", "River", "Flower"], 0,
    "POLTERCHEI unscrambles to HELICOPTER, an aircraft.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out: steering, brake, tyre, driver?", ["Driver", "Steering", "Brake", "Tyre"], 0,
    "Steering, brake and tyre are parts of a vehicle; a driver is a person.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All drivers have licences. Some licence holders are women.\n\nConclusions:\nI. Some drivers are women.\nII. All licence holders are drivers.",
    ["Neither conclusion follows", "Only conclusion I follows", "Only conclusion II follows", "Both follow"], 0,
    "The women who hold licences need not be drivers, so I does not follow; drivers are only some of the licence holders, so II does not follow.")
add(A, "Logical puzzles", "standard", "If three days ago it was Saturday, what day will it be tomorrow?", ["Wednesday", "Tuesday", "Thursday", "Monday"], 0,
    "Three days after Saturday is Tuesday (today), so tomorrow is Wednesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "There are 3 roads from town A to town B and 4 roads from town B to town C. In how many ways can a traveller go from A to C through B?", ["12", "7", "10", "14"], 0,
    "Each of the 3 roads can be followed by any of the 4 roads: 3 × 4 = 12 ways.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A car's 48-litre tank is full. On Monday the driver uses 3/8 of the fuel, and on Tuesday 1/3 of what is left. How many litres remain?", ["20", "18", "30", "10"], 0,
    "3/8 of 48 = 18, leaving 30; 1/3 of 30 = 10, leaving 20 litres.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "The speeds of a bus and a car are in the ratio 5 : 7. If the bus travels at 60 km/h, what is the speed of the car?", ["84 km/h", "72 km/h", "96 km/h", "80 km/h"], 0,
    "5 parts = 60, so 1 part = 12; the car's speed is 7 × 12 = 84 km/h.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 7/16\nColumn B: 0.44", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "7/16 = 0.4375, which is less than 0.44.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "A bus is heading north. It turns right, then right again, and then left. In which direction is it now heading?", ["East", "West", "North", "South"], 0,
    "North → right → east → right → south → left → east.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A taxi leaves at 6:50 a.m. and the trip takes 3 hours 45 minutes. At what time does it arrive?", ["10:35 a.m.", "10:25 a.m.", "9:35 a.m.", "10:45 a.m."], 0,
    "6:50 + 3 hours = 9:50; 9:50 + 45 minutes = 10:35 a.m.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following is one of the thirteen traditional arts and crafts (zorig chusum) of Bhutan?", ["Paper-making", "Glass-blowing", "Car repair", "Printing with a press"], 0,
    "Traditional paper-making (de-zo, from daphne bark) is one of the thirteen arts and crafts; the others listed are not.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "On which side of the road are vehicles driven in Bhutan?", ["On the left side", "On the right side", "In the middle of the road", "On either side, as the driver chooses"], 0,
    "Bhutan, like India, drives on the left side of the road.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nOn each compass the arrow is turned clockwise by the same angle as in the figure before. Which direction will the arrow show in Figure 5?",
    ["South", "North-west", "East", "North-east"], 0,
    "The arrow turns 135° clockwise each time: north, south-east, west, north-east; one more turn of 135° from north-east (45°) gives 180°, south.", image="/papers/soma/b45-compass.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: Road Safety and Transport Authority, July 2024, reported by Kuensel) and answer the question.\n\n"
IMG = "/papers/soma/b45-regions.png"
SRC = " Source: Road Safety and Transport Authority figures as of July 2024, reported by Kuensel (Asia News Network, “Seven new cars hit Bhutan’s roads daily after import ban lift”)."
add(DI, "Bar charts", "foundation", G + "How many more vehicles were registered in the Thimphu region than in the Phuentsholing region?", ["30,396", "31,396", "29,396", "30,496"], 0, "69,947 − 39,551 = 30,396." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What is the total number of vehicles registered in the five regions shown?", ["127,316", "126,316", "128,216", "117,316"], 0,
    "69,947 + 39,551 + 8,927 + 5,782 + 3,109 = 127,316." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About what percentage of the vehicles in the five regions were registered in the Thimphu region?", ["About 55%", "About 45%", "About 50%", "About 70%"], 0,
    "69,947 ÷ 127,316 × 100 ≈ 54.9%, about 55%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About how many times the number of vehicles in the Gelephu region is the number in the Phuentsholing region?", ["About 4.4 times", "About 3.4 times", "About 5.4 times", "About 2.2 times"], 0,
    "39,551 ÷ 8,927 ≈ 4.43, about 4.4 times." + SRC, image=IMG)
R = "Study the line graph (real figures; source: Kuensel report on vehicle imports, December 2024) and answer the question.\n\n"
IMG = "/papers/soma/b45-imports.png"
SRC = " Source: Kuensel report on vehicle imports (Asia News Network, “Seven new cars hit Bhutan’s roads daily after import ban lift”, December 2024); the 2023 value was low because a moratorium on most vehicle imports was in force."
add(DI, "Line charts", "foundation", R + "By how much did the value of vehicle imports fall from 2021 to 2022?", ["Nu. 1.52 billion", "Nu. 1.42 billion", "Nu. 2.27 billion", "Nu. 3.79 billion"], 0, "4.72 − 3.20 = Nu. 1.52 billion." + SRC, image=IMG)
add(DI, "Line charts", "advanced", R + "By about what percentage did the value of vehicle imports fall from 2022 to 2023?", ["About 71%", "About 29%", "About 41%", "About 78%"], 0,
    "Fall = 3,200 − 926.09 = 2,273.91 million; 2,273.91 ÷ 3,200 × 100 ≈ 71.1%." + SRC, image=IMG)
add(DI, "Line charts", "standard", R + "What was the total value of vehicles imported in the three years shown?", ["About Nu. 8.85 billion", "About Nu. 9.85 billion", "About Nu. 7.92 billion", "About Nu. 8.05 billion"], 0,
    "4.72 + 3.20 + 0.926 ≈ Nu. 8.85 billion." + SRC, image=IMG)
C = ("Study the table (real figures; source: Royal Bhutan Police annual crime figures) and answer the question.\n\n"
     "Road traffic accidents in Bhutan\n\n| Year | Accidents | Deaths |\n|---|---|---|\n| 2022 | 780 | 79 |\n| 2023 | 1,062 | 104 |\n| 2024 | 1,118 | – |\n\n(The 2024 death figure differs between reports, so it is not shown.)\n\n")
SRC = " Source: Royal Bhutan Police annual crime figures, as reported by The Bhutanese and Bhutan Today."
add(DI, "Tables", "foundation", C + "By how many did the number of road accidents increase from 2022 to 2024?", ["338", "282", "56", "438"], 0, "1,118 − 780 = 338." + SRC)
add(DI, "Tables", "standard", C + "By about what percentage did the number of road accidents increase from 2022 to 2023?", ["About 36%", "About 27%", "About 28%", "About 43%"], 0,
    "Increase 1,062 − 780 = 282; 282 ÷ 780 × 100 ≈ 36.2%." + SRC)
add(DI, "Tables", "advanced", C + "In 2023, about how many people died for every 100 road accidents?", ["About 9.8", "About 10.1", "About 8.6", "About 10.2"], 0,
    "104 ÷ 1,062 × 100 ≈ 9.8. (10.1 is the 2022 figure, and 10.2 is accidents per death in 2023.)" + SRC)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Bus routes from one town\n\n| Route | Distance (km) | Fare (Nu.) |\n|---|---|---|\n| P | 75 | 165 |\n| Q | 120 | 240 |\n| R | 150 | 345 |\n| S | 40 | 100 |\n\n")
add(DI, "Tables", "standard", T + "Which route charges the least for each kilometre travelled?", ["Q", "P", "R", "S"], 0,
    "Fare per km: P 165 ÷ 75 = 2.2, Q 240 ÷ 120 = 2.0, R 345 ÷ 150 = 2.3, S 100 ÷ 40 = 2.5. Route Q is the lowest.")
add(DI, "Tables", "foundation", T + "What is the total fare for 3 passengers on route R?", ["Nu. 1,035", "Nu. 1,005", "Nu. 690", "Nu. 1,135"], 0, "3 × 345 = Nu. 1,035.")
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b45-licence.png"
add(DI, "Bar charts", "standard", B + "In which month was the share of candidates who passed the highest?", ["February", "April", "January", "March"], 0,
    "Pass rates: January 120 ÷ 160 = 75%, February 150 ÷ 180 ≈ 83.3%, March 135 ÷ 180 = 75%, April 165 ÷ 200 = 82.5%. February is the highest.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many candidates took the test in April?", ["200", "165", "130", "190"], 0, "165 passed + 35 failed = 200.", image=IMG)
L = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b45-trip.png"
add(DI, "Line charts", "foundation", L + "How many minutes did the bus spend standing still?", ["30 minutes", "1 hour", "15 minutes", "1 hour 30 minutes"], 0,
    "The line is flat (80 km) from 10:00 to 10:30, a stop of 30 minutes.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average speed of the bus for the whole journey from 8:00 to 12:00?", ["37.5 km/h", "40 km/h", "45 km/h", "35 km/h"], 0,
    "150 km in 4 hours = 37.5 km/h (the stop is included in the total time).", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b45-town.png"
add(DI, "Pie charts", "foundation", P + "How many of the 4,000 vehicles are taxis?", ["600", "480", "800", "150"], 0, "15% of 4,000 = 600.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the “Trucks” slice make?", ["43.2°", "12°", "36°", "48.6°"], 0, "12% of 360° = 43.2°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many more cars than two-wheelers are there?", ["1,000", "800", "1,800", "250"], 0, "(45% − 20%) of 4,000 = 25% of 4,000 = 1,000.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the median of 23, 18, 31, 26, 15, 29 and 20?", ["23", "26", "20", "31"], 0,
    "In order: 15, 18, 20, 23, 26, 29, 31. The middle (4th) value is 23.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of 35, 42, 28 and 55?", ["40", "38.5", "42", "160"], 0,
    "35 + 42 + 28 + 55 = 160; 160 ÷ 4 = 40.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mode of 6, 2, 8, 2, 6, 9, 2 and 5?", ["2", "6", "9", "5"], 0,
    "2 appears three times, more often than any other value (6 appears twice).", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "advanced", "A truck climbs 60 km uphill at 20 km/h and comes back down the same road at 30 km/h. What is its average speed for the whole trip?", ["24 km/h", "25 km/h", "50 km/h", "20 km/h"], 0,
    "Time = 60 ÷ 20 + 60 ÷ 30 = 3 + 2 = 5 hours; average speed = 120 ÷ 5 = 24 km/h (not the simple average 25).", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the number of road accidents in a country changed from year to year over ten years?", ["Line graph", "Pie chart", "Scatter graph", "Pictogram of one year"], 0,
    "A change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nThe number inside each triangle is found from the three numbers at its corners by the same rule. Which number replaces the question mark?", ["42", "12", "36", "21"], 0,
    "The middle number is the product of the corners: 2 × 3 × 4 = 24, 1 × 5 × 6 = 30, so 3 × 2 × 7 = 42.", image="/papers/soma/b45-triangles.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension on an INSTRUCTIONS piece (how to make butter tea), 5 synonyms, 5 antonyms,
# 5 word usage (honorifics), 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
# Passage words in the DDC Dictionary: སྲུ་ཇ butter tea p. 1030; ཇམ་སྦྱིས kettle p. 268; ཇ་པ་ཏི tea leaf p. 267; ཇ་མར
# butter for tea p. 267; ཇ་སྲུམ churn p. 268; ཇ་ཁྲུག tea whisk, churning stick p. 267; བསྲུ churn p. 1059; ཚྭ salt p. 776;
# ཐབ stove p. 354; སྐར་མ minute p. 31; ཕོརཔ cup p. 572; འཁོལ (pst. ཁོལ) boil p. 96; བླུགས pour p. 777; བཙུགས put p. 727;
# འཐུང drink p. 380; མཇུག་ལུ in the end p. 270; ཞིནམ་ལས 'after having' (Grammar, pp. 232, 276).
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "སྲུ་ཇ་ བཟོ་ཐངས།\n"
       "༡། ཇམ་སྦྱིས་ནང་ ཆུ་ བླུགས་ཞིནམ་ལས་ ཐབ་ཁར་ བཞག།\n"
       "༢། ཆུ་ ཁོལ་ཞིནམ་ལས་ ཇ་པ་ཏི་ བཙུགས་ཏེ་ སྐར་མ་ ལྔ་ཙམ་ བཞག།\n"
       "༣། ཇ་དེ་ ཇ་སྲུམ་ནང་ བླུགས་ཞིནམ་ལས་ ཇ་མར་དང་ ཚྭ་ བཙུགས།\n"
       "༤། ཇ་ཁྲུག་གིས་ སྐར་མ་ གཉིས་ཙམ་ བསྲུ།\n"
       "༥། མཇུག་ལུ་ སྲུ་ཇ་ ཕོརཔ་ནང་ བླུགས་ཏེ་ དྲོ་ཏོག་ཏོ་ འཐུང་།\n\n")
GRP = " (Instructions passage; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཇམ་སྦྱིས་ནང་ དང་པ་ ག་ཅི་ བླུགས་དགོཔ་སྨོ?", "What is poured into the kettle first?", ["ཆུ", "ཇ་མར", "ཚྭ", "ཇ་པ་ཏི"], 0, "Step 1: water (ཆུ) is poured into the kettle.", "foundation"),
    ("ཆུ་ ཁོལ་ཞིནམ་ལས་ ག་ཅི་ བཙུགས་དགོཔ་སྨོ?", "What is put in after the water has boiled?", ["ཇ་པ་ཏི", "ཚྭ", "ཇ་མར", "ཨོམ"], 0, "Step 2: tea leaves (ཇ་པ་ཏི, DDC Dictionary p. 267) are put in.", "foundation"),
    ("ཇ་པ་ཏི་ བཙུགས་ཞིནམ་ལས་ སྐར་མ་ ག་དེམ་ཅིག་ བཞག་དགོཔ་སྨོ?", "For about how many minutes is the tea left after the tea leaves are put in?", ["ལྔ", "གཉིས", "བཅུ", "གསུམ"], 0,
     "Step 2: about five minutes (སྐར་མ་ ལྔ་ཙམ). Two minutes (གཉིས) is the churning time in step 4.", "standard"),
    ("ཇ་སྲུམ་ནང་ ཇ་དང་གཅིག་ཁར་ ག་ཅི་ བཙུགས་དགོཔ་སྨོ?", "What is put into the churn together with the tea?", ["ཇ་མར་དང་ ཚྭ", "ཆུ་དང་ ཇ་པ་ཏི", "ཨོམ་དང་ ཆུ", "ཚྭ་དང་ ཇ་པ་ཏི"], 0,
     "Step 3: butter for tea and salt (ཇ་མར་དང་ ཚྭ).", "standard"),
    ("ཇ་ ག་ཅི་གིས་ བསྲུ་དགོཔ་སྨོ?", "With what is the tea churned?", ["ཇ་ཁྲུག", "ཐུར་མ", "ཕོརཔ", "ཇམ་སྦྱིས"], 0,
     "Step 4: with the churning stick (ཇ་ཁྲུག, 'tea whisk, churning piston', DDC Dictionary p. 267).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + GRP, passage="soma-b45-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ལྟོ་གཡོ་བ", "ལྟོ་འབད་བ", ["འཐུང", "ཉོ", "ཕུལ"], "prepare food, cook", 337),
    ("ཉིན་གུང", "ཉིན་ཕྱེད", ["ཕྱི་རུ", "དྲོ་པ", "ནམ་ཕྱེད"], "midday, noon", 289),
    ("དཀྱུས་མ", "ཕལ་པ", ["གྲིབ་མ", "སློབ་གྲྭ", "ཆརཔ"], "ordinary, common", 11),
    ("འགལ་རྐྱེན", "བར་ཆད", ["ཟམ་པ", "ནམ་ཕྱེད", "སྒོ"], "misfortune, hindrance", "153 and 601"),
    ("ལྟོ་རྒྱགས", "ལྟོ་ཕོགས", ["ཕོརཔ", "ཇམ་སྦྱིས", "ཆརཔ"], "provisions, ration (paid in kind)", "336–337"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསྲུ་ཇ་འདི་ དྲོ་ཏོག་ཏོ་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “This butter tea is not WARM. It is ___.”)",
    ["བསིལ་ཏོང་ཏོ", "དྲོ་ཏོག་ཏོ", "ཞིམ་ཏོག་ཏོ", "ལེགས་ཤོམ"], 0,
    "The opposite of དྲོ་ཏོག་ཏོ (warm) is བསིལ་ཏོང་ཏོ (cold, cool). Source: DDC Dzongkha-English Dictionary, pp. 423 and 1057 (marked OPP).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nསྒོ་འདི་ མ་འཕུལ། ______ དགོ།\n\n(Fill the blank with the opposite: “Do not PUSH this door. You must ___ it.”)",
    ["འཐེན", "འཕུལ", "ཕུལ", "བཙུགས"], 0,
    "The opposite of འཕུལ (push) is འཐེན (pull). Source: DDC Dzongkha-English Dictionary, pp. 588 and 381 (marked OPP).")
for w, o, wrong, en, pg in [
    ("ཕྱེད་ཀ", "ཧྲིལ་བུམ", ["གྲིབ་མ", "ཆརཔ", "སློབ་གྲྭ"], "half / whole", "582 and 1073"),
    ("འབབ་པ", "འཛེག་པ", ["འཐུང", "ཉོ", "ཕུལ"], "descend / climb, ascend", "638 and 794"),
    ("བརྡལ", "སྤུང", ["བཙུགས", "འཐུང", "ཉོ"], "spread out, flatten / heap up, pile up", "474 and 538"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("ང་གིས་ བླམ་ལུ་ ______ ཕུལ་ཡི།", "I offered the lama ___ (snacks taken with tea).", ["བཞེས་རྩམ", "ཇ་རྩམ", "ཞབས་རྗེས", "ཕྱག་འཁར"],
     "For a lama the honorific of ཇ་རྩམ (snacks taken with tea) is བཞེས་རྩམ. Source: DDC Dzongkha-English Dictionary, p. 267 (ཕུལ 'offer', honorific form, p. 567)."),
    ("ང་གིས་ ______ ཟ་ཡི།", "I ate ___ (snacks taken with tea).", ["ཇ་རྩམ", "བཞེས་རྩམ", "ཞབས་རྗེས", "བཞེས་ཁྲི"],
     "Honorific words are not used for oneself: the speaker uses the plain verb ཟ (eat; honorific བཞེས, p. 834), so the plain word ཇ་རྩམ is correct. Source: DDC Dzongkha-English Dictionary, p. 267; honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399."),
    ("བླམ་གྱི་ ______ ཁར་ སྲུ་ཇ་ བཞག་ཡི།", "The butter tea was put on the lama's ___ (dining table).", ["བཞེས་ཁྲི", "ཟ་ཁྲི", "ཞབས་རྗེས", "ཇམ་སྦྱིས"],
     "For a lama the honorific of ཟ་ཁྲི (dining table) is བཞེས་ཁྲི. Source: DDC Dzongkha-English Dictionary, pp. 833 and 830."),
    ("བླམ་གྱི་ ______ ཞིམ་ཏོག་ཏོ་ཨིན།", "The lama's ___ (curry) is delicious.", ["གསོལ་སྒྱེས", "ཚོདམ", "བཞེས་ཁྲི", "ཕྱག་འཁར"],
     "For a lama the honorific of ཚོདམ (curry) is གསོལ་སྒྱེས. Source: DDC Dzongkha-English Dictionary, p. 773 (ཞིམ་ཏོག་ཏོ 'delicious', p. 813)."),
    ("ང་གི་ ______ ཞིམ་ཏོག་ཏོ་ཨིན།", "My ___ (curry) is delicious.", ["ཚོདམ", "གསོལ་སྒྱེས", "བཞེས་རྩམ", "ཞབས་རྗེས"],
     "Honorific words are not used for oneself, so the plain word ཚོདམ is correct. Source: DDC Dzongkha-English Dictionary, p. 773."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཇ་སྲུམ་______་ནང་ ཇ་མར་ བཙུགས།\n\n(Choose the correct genitive particle: “Put the butter in(side) the churn.”)",
    ["གྱི", "ཀྱི", "གི", "འི"], 0, "The genitive particle is written གྱི after མ, ན, ར and ལ. “ཇ་སྲུམ” ends in མ, so: ཇ་སྲུམ་གྱི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་ཞང་བསྟན་འཛིན་______་ སྲུ་ཇ་ བསྲུ་ཡི།\n\n(Choose the correct ergative particle: “Uncle Tenzin churned the butter tea.”)",
    ["གྱིས", "ཀྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: གྱིས after མ, ན, ར and ལ. “བསྟན་འཛིན” ends in ན, so: བསྟན་འཛིན་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "advanced", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཇ་ཁྲུག་______་ ཇ་ བསྲུ།\n\n(Choose the correct particle: “Churn the tea WITH the churning stick.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative ending also marks the instrument with which an action is done (The Grammar of Dzongkha, ch. 5, pp. 170–171). After ག it is written གིས, so: ཇ་ཁྲུག་གིས་ (rule on p. 103).")
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཟླཝ་ ______ ནང་ ང་ སློབ་གྲྭ་ འགྱོཝ་ཨིན།\n\n(Choose the correct word: “I go to school in the FIRST month.”)",
    ["དང་པ", "གཅིག་པ", "གཅིག་བ", "དང་བ"], 0, "The ordinal ‘first’ is དང་པ (ཟླཝ་དང་པ ‘first month’, ཟླཝ་གཉིས་པ ‘second month’); other ordinals add པ to the number (The Grammar of Dzongkha, ch. 7 §5, p. 362).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “butter tea, churned tea” is correct?)", ["སྲུ་ཇ", "སུ་ཇ", "སྲུ་ཅ", "སྲུད་ཇ"], 0,
    "Butter tea is spelt སྲུ་ཇ (from བསྲུ ‘churn’). Source: DDC Dzongkha-English Dictionary, pp. 1030 and 1059.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch45():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose
    reg = {"Thimphu": 69947, "Phuentsholing": 39551, "Gelephu": 8927, "Samdrupjongkhar": 5782, "Mongar": 3109}  # REAL (RSTA Jul 2024)
    tot = sum(reg.values())
    assert reg["Thimphu"] - reg["Phuentsholing"] == 30396 and tot == 127316
    assert round(reg["Thimphu"] / tot * 100) == 55 and round(reg["Phuentsholing"] / reg["Gelephu"], 1) == 4.4
    imp = {2021: 4720, 2022: 3200, 2023: 926.09}  # REAL, Nu million (Kuensel)
    assert imp[2021] - imp[2022] == 1520 and round((imp[2022] - imp[2023]) / imp[2022] * 100) == 71 and round(sum(imp.values()) / 1000, 2) == 8.85
    acc = {2022: (780, 79), 2023: (1062, 104), 2024: (1118, None)}  # REAL (RBP); 2024 deaths reported as 96 and 97, so not shown
    assert acc[2024][0] - acc[2022][0] == 338 and round((acc[2023][0] - acc[2022][0]) / acc[2022][0] * 100) == 36
    assert round(acc[2023][1] / acc[2023][0] * 100, 1) == 9.8 and round(acc[2022][1] / acc[2022][0] * 100, 1) == 10.1
    assert round(acc[2023][0] / acc[2023][1], 1) == 10.2
    fares = {"P": (75, 165), "Q": (120, 240), "R": (150, 345), "S": (40, 100)}
    per = {k: F(f, d) for k, (d, f) in fares.items()}; assert min(per, key=per.get) == "Q" and len(set(per.values())) == 4 and 3 * 345 == 1035
    lic = {"Jan": (120, 40), "Feb": (150, 30), "Mar": (135, 45), "Apr": (165, 35)}
    rate = {m: F(p, p + f) for m, (p, f) in lic.items()}; assert max(rate, key=rate.get) == "Feb" and sorted(rate.values())[-2] < rate["Feb"] and sum(lic["Apr"]) == 200
    assert 150 / 4 == 37.5 and (10.5 - 10) * 60 == 30
    assert .15 * 4000 == 600 and isclose(.12 * 360, 43.2) and (45 - 20) * 40 == 1000
    s = sorted([23, 18, 31, 26, 15, 29, 20]); assert s[3] == 23 and sum([35, 42, 28, 55]) / 4 == 40
    m = Counter([6, 2, 8, 2, 6, 9, 2, 5]); assert m.most_common(1)[0] == (2, 3) and m.most_common(2)[1][1] < 3
    assert 120 / (60 / 20 + 60 / 30) == 24 and [2 * 3 * 4, 1 * 5 * 6, 3 * 2 * 7] == [24, 30, 42]
    assert 14 + 9 - 1 == 22 and isclose(.15 * 860, 129) and (92 - 80) / 80 * 100 == 15 and 40 * 2 + 50 * 3 == 230
    assert [ord(c) - 64 for c in "CGLR"] == [3, 7, 12, 18] and chr(ord("R") + 7) == "Y"
    assert [chr(ord(c) + 15) for c in "AC"] == ["P", "R"] and [chr(ord(c) + 5) for c in "FH"] == ["K", "M"]
    sr = [4, 6, 11, 19, 30]; assert [b - a for a, b in zip(sr, sr[1:])] == [2, 5, 8, 11] and 30 + 14 == 44
    sq = [4, 9, 15, 22, 30]; assert [b - a for a, b in zip(sq, sq[1:])] == [5, 6, 7, 8] and 30 + 9 == 39
    assert [a * b + a for a, b in [(2, 5), (4, 3), (6, 2), (9, 2)]] == [12, 16, 18, 27]
    assert sorted("POLTERCHEI") == sorted("HELICOPTER") and 3 * 4 == 12
    left = 48 - F(3, 8) * 48; assert left == 30 and left - left / 3 == 20 and 60 // 5 * 7 == 84
    assert F(7, 16) < F(44, 100) and (6 * 60 + 50) + (3 * 60 + 45) == 10 * 60 + 35
    days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]; today = days[(days.index("Sat") + 3) % 7]; assert days[(days.index(today) + 1) % 7] == "Wed"
    dirs = ["N", "E", "S", "W"]; h = 0; h = (h + 1) % 4; h = (h + 1) % 4; h = (h - 1) % 4; assert dirs[h] == "E"
    assert [(135 * k) % 360 for k in range(5)] == [0, 135, 270, 45, 180]  # compass: N, SE, W, NE, then S
    assert len(Q) == 100 and all(len(x["opts"]) == 4 and len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 6 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 10
    assert all(x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert sum(("all of the above" in o.lower() or "none of the above" in o.lower()) for x in Q for o in x["opts"]) <= 2


check_batch45()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

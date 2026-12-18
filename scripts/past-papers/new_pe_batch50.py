# PE batch 50 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a SCHOOL
# ANNOUNCEMENT (ཁྱབ་བསྒྲགས) about the annual examination timetable and the holiday after it, 5 synonyms, 5 antonyms,
# 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI (AIR TRAVEL): two items use REAL published figures (founder rule 30 Nov 2026), each with its source named; all other
# charts are illustrative. The official sites (data.worldbank.org API, drukair.com.bt) could not be opened from the session,
# so the figures were taken from web-search extracts of the sources below:
#   - Air passengers carried by airlines registered in Bhutan (domestic + international), 2019-2023: 276,092; 48,825;
#     22,380; 130,456.7 (shown as 130,457); 189,878. ICAO Civil Aviation Statistics via World Bank, World Development
#     Indicators IS.AIR.PSGR (https://data.worldbank.org/indicator/IS.AIR.PSGR?locations=BT); same values in CEIC
#     (https://www.ceicdata.com/en/bhutan/transportation/bt-air-transport-passengers-carried) and Index Mundi
#     (https://www.indexmundi.com/facts/bhutan/air-transport).
#   - Drukair flights and passengers (including charters), 2022 and 2023: 1,944 and 3,996 flights; 91,126 and 201,979
#     passengers. Drukair Corporation, Annual Report 2023 (https://drukair.com.bt/wp-content/uploads/2024/11/Drukair-AR-2023.pdf);
#     the 2022 passenger figure is also in DHI's Drukair page (https://dhi.bt/drukair). Drukair's count includes charters and
#     is counted differently from the ICAO series, so the two are on separate items and never compared.
#   Registered-carrier departures (World Bank IS.AIR.DPRT) were NOT used: the 2022 value differed between sources.
# English passage facts (carbon-negative Bhutan), checked 18 Dec 2026 from web-search extracts:
#   - 2015 inventory: emissions about 3.8 million t CO2e, forest removals about 9.4 million t, net about −5.6 million t
#     (Royal Government of Bhutan, Second NDC 2021, https://unfccc.int/sites/default/files/NDC/2022-06/Second%20NDC%20Bhutan.pdf).
#   - Constitution Article 5: at least 60% of land under forest for all time; National Forest Inventory: forest on about 71%
#     of the land (AFOCO Bhutan country profile, https://media.afocosec.org/2023/01/Bhutan_CPC_2022.pdf; UNFCCC technical
#     annex, https://unfccc.int/sites/default/files/resource/tar2020_BTN.pdf).
#   - Carbon-neutral pledge at COP15, Copenhagen, 2009, repeated in later plans (UNDP, "Bhutan reaffirms carbon neutrality
#     in its most ambitious climate plan yet", https://www.undp.org/bhutan/stories/bhutan-reaffirms-carbon-neutrality-its-most-ambitious-climate-plan-yet);
#     electricity mostly from hydropower (same sources).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); printed pages cited in each explanation.
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batches 39 and 45).
BATCH = "pe-batch-50"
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
           "Bhutan is often described as carbon negative: each year its forests take in more carbon dioxide than the whole "
           "country gives off. According to the figures the government reported to the United Nations, Bhutan’s emissions "
           "in 2015 came to about 3.8 million tonnes of carbon dioxide equivalent, while its forests absorbed about 9.4 "
           "million tonnes.\n\n"
           "This is possible mainly because so much of the country is still covered by trees. The Constitution requires that "
           "at least 60 per cent of Bhutan’s land remain under forest for all time, and the National Forest Inventory found "
           "forest on about 71 per cent of the land. Most of the country’s electricity also comes from hydropower rather than "
           "from burning coal or oil.\n\n"
           "At the United Nations climate conference in Copenhagen in 2009, Bhutan pledged to remain carbon neutral, and it "
           "has repeated this promise in its later climate plans. However, the growing number of vehicles and new industries "
           "mean that keeping the promise will need continued care.\n\n")
PQ = [
    ("What does the Constitution of Bhutan require, according to the passage?",
     ["That at least 60 per cent of the land remain under forest for all time", "That forest cover be raised to 71 per cent",
      "That all electricity come from hydropower", "That no new industries be set up"], 0,
     "“The Constitution requires that at least 60 per cent of Bhutan’s land remain under forest for all time.” 71 per cent is what the forest inventory found, not what the Constitution requires."),
    ("By about how much did the carbon dioxide absorbed by Bhutan’s forests exceed the country’s emissions in 2015?",
     ["About 5.6 million tonnes", "About 13.2 million tonnes", "About 3.8 million tonnes", "About 9.4 million tonnes"], 0,
     "Forests absorbed about 9.4 million tonnes and emissions were about 3.8 million tonnes: 9.4 − 3.8 = 5.6 million tonnes."),
    ("The word “pledged” in the third paragraph most nearly means", ["promised", "refused", "doubted", "reported"], 0,
     "To pledge is to make a solemn promise; the next clause calls it “this promise”."),
    ("Which of the following does the passage give as a reason why Bhutan’s emissions stay low?",
     ["Most of its electricity comes from hydropower", "It has no vehicles", "It burns coal for electricity", "It has stopped all industry"], 0,
     "“Most of the country’s electricity also comes from hydropower rather than from burning coal or oil.” The passage says vehicles and industries are growing."),
    ("What, according to the passage, could make it harder for Bhutan to keep its promise?",
     ["The growing number of vehicles and new industries", "The loss of its forest inventory", "A fall in hydropower production", "A change in the Constitution"], 0,
     "“The growing number of vehicles and new industries mean that keeping the promise will need continued care.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (2, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b50-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Our flight to Bangkok ______ at 7:30 tomorrow morning, so we must leave home early.", ["departs", "departed", "had departed", "has departed"], 0,
    "A fixed timetable event in the future can take the present simple: “departs”. The past forms do not fit “tomorrow”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "The new aircraft is much ______ than the old one we flew in last year.", ["more comfortable", "comfortabler", "most comfortable", "comfortable"], 0,
    "A comparison of two things (“than”) needs the comparative; long adjectives such as “comfortable” form it with “more”: “more comfortable”.")
add(ENG, "Grammar", "foundation", FILL + "There ______ a long queue at the check-in counter when we arrived.", ["was", "were", "have been", "are"], 0,
    "The subject after “there” is “a long queue” (singular), and “arrived” puts the sentence in the past: “was”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "If the fog ______ by ten o’clock, the flight will leave on time.", ["clears", "will clear", "cleared", "had cleared"], 0,
    "A first conditional: “if” + present simple, with “will” in the main clause: “If the fog clears …, the flight will leave …”.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "Passengers must keep their seat belts fastened ______ the plane is taking off.", ["while", "during", "despite", "because of"], 0,
    "A clause (“the plane is taking off”) needs the conjunction “while”; “during”, “despite” and “because of” must be followed by a noun phrase.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “altitude” and “attitude”?",
    ["Altitude is height above sea level; attitude is a way of thinking or feeling about something.", "Attitude is height above sea level; altitude is a way of thinking.", "Both mean the speed of an aircraft.", "Both mean a kind of mountain."], 0,
    "The plane flew at an altitude of 8,000 metres; she has a positive attitude towards her studies.",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “stranded” is correct?",
    ["Heavy snow left the passengers stranded at the airport overnight.", "She stranded the rice into a pot.", "The stranded of the river was very wide.", "He bought a stranded for his tea."], 0,
    "Stranded means left in a place without a way of leaving it.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “jet lag” mean?",
    ["Tiredness and disturbed sleep after flying across several time zones", "Fear of travelling by air", "A delay caused by a broken engine", "The noise made by a jet engine"], 0,
    "Jet lag is the tiredness felt when the body clock does not match the local time after a long flight east or west.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The passengers waited in the departure ______ until their flight was called.", ["lounge", "lodge", "ledger", "league"], 0,
    "A departure lounge is the waiting room at an airport; a lodge is a small house, a ledger an account book and a league a group of teams.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “to send out gas, heat, light or smoke”.", ["Emit", "Omit", "Admit", "Remit"], 0,
    "To emit is to give off (vehicles emit carbon dioxide); to omit is to leave out, to admit is to let in or confess, and to remit is to send money.")

for sent, right, wrong, exp in [
    ("VERDANT hills surround the valley of Paro.", "green with plants", ["bare and rocky", "covered in snow", "steep"], "Verdant means green with grass or other plants."),
    ("The Constitution MANDATES that most of the land stay under forest.", "requires", ["forbids", "suggests", "doubts"], "To mandate is to require officially, by law or order."),
    ("The flight was delayed because of INCLEMENT weather.", "stormy", ["sunny", "mild", "dry"], "Inclement weather is cold, wet or stormy."),
    ("Bad weather forced the airline to CURTAIL its winter flights.", "cut back", ["extend", "advertise", "reschedule"], "To curtail is to reduce or cut short."),
    ("Passenger numbers PLUMMETED when the borders closed in 2020.", "fell sharply", ["rose steadily", "stayed the same", "doubled"], "To plummet is to fall suddenly and steeply."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("inbound", "outbound", ["incoming", "arriving", "homeward"], "An inbound flight is arriving; an outbound flight is leaving."),
    ("embark", "disembark", ["board", "enter", "go aboard"], "To embark is to go on board a ship or aircraft; to disembark is to leave it."),
    ("abundance", "scarcity", ["plenty", "wealth", "profusion"], "Abundance is a very large quantity; scarcity is a shortage."),
    ("oblivious", "aware", ["unaware", "heedless", "forgetful"], "Oblivious means not aware of what is happening; its opposite is aware."),
    ("dejected", "cheerful", ["gloomy", "downcast", "miserable"], "Dejected means sad and low in spirits; its opposite is cheerful."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("inbound", "dejected") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "standard", "Forty passengers sit in a row. Sonam is 15th from the left end, and Wangchuk is 8th to the right of Sonam. What is Wangchuk’s position from the right end?", ["18th", "17th", "19th", "23rd"], 0,
    "Wangchuk is 15 + 8 = 23rd from the left, so from the right he is 40 − 23 + 1 = 18th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Of five pilots, Dechen has flown more hours than Kuenga but fewer than Rinzin. Phurba has flown fewer hours than Kuenga, and Sonam more than Rinzin. Who has flown the second fewest hours?", ["Kuenga", "Dechen", "Phurba", "Rinzin"], 0,
    "From most to fewest hours: Sonam, Rinzin, Dechen, Kuenga, Phurba. The second fewest is Kuenga.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 55% of 460?", ["253", "243", "263", "230"], 0,
    "0.55 × 460 = 253 (50% = 230 and 5% = 23; 230 + 23 = 253).", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "An air ticket costs Nu. 16,000. The price then rises to Nu. 18,000. What is the percentage increase?", ["12.5%", "11.1%", "15%", "10%"], 0,
    "Increase 2,000; 2,000 ÷ 16,000 × 100 = 12.5%. (11.1% wrongly divides by 18,000.)", parent=(2011, "A number increases from 20 to 30"))
add(A, "Time and calendars", "advanced", "Bangkok’s clocks are 1 hour ahead of Bhutan’s. A flight leaves Paro at 9:40 a.m. Bhutan time and takes 2 hours 50 minutes. What is the local time in Bangkok when it lands?", ["1:30 p.m.", "12:30 p.m.", "11:30 a.m.", "1:50 p.m."], 0,
    "9:40 a.m. + 2 h 50 min = 12:30 p.m. Bhutan time; Bangkok is 1 hour ahead, so it is 1:30 p.m. there.", parent=(2010, "I am a time of the day"))
add(A, "Time and calendars", "advanced", "1 January 2026 was a Thursday. On which day of the week did 1 March 2026 fall?", ["Sunday", "Saturday", "Monday", "Wednesday"], 0,
    "January has 31 days and February 2026 has 28, so 1 March is 59 days after 1 January. 59 = 8 × 7 + 3, and three days after Thursday is Sunday.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nB  D  G  K  P  ?", ["V", "U", "W", "T"], 0,
    "The gaps are +2, +3, +4, +5, so the next gap is +6: P (16) + 6 = V (22).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n1, 2, 10, 37, 101, ?", ["226", "165", "202", "189"], 0,
    "The differences are 1, 8, 27, 64 (the cubes 1³, 2³, 3³, 4³), so the next difference is 5³ = 125: 101 + 125 = 226.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n7, 3 = 40\n9, 5 = 56\n6, 2 = 32\nthen 11, 5 = ?", ["96", "16", "55", "6"], 0,
    "Rule: multiply the sum of the two numbers by their difference. (7 + 3) × (7 − 3) = 40, 14 × 4 = 56, 8 × 4 = 32, so 16 × 6 = 96.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nPilot is to aircraft as jockey is to:", ["Horse", "Saddle", "Race", "Stable"], 0,
    "A pilot controls and rides in an aircraft; a jockey controls and rides a horse.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nOdometer is to distance as clock is to:", ["Time", "Hands", "Alarm", "Wall"], 0,
    "An odometer measures distance travelled; a clock measures time.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters RTPAOSPS, you get the name of a:", ["Travel document", "Fruit", "River", "Musical instrument"], 0,
    "RTPAOSPS unscrambles to PASSPORT, a travel document.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out: soar, climb, rise, plunge?", ["Plunge", "Soar", "Climb", "Rise"], 0,
    "Soar, climb and rise all mean to go up; plunge means to fall steeply.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: No aeroplane is a bird. All eagles are birds.\n\nConclusions:\nI. No eagle is an aeroplane.\nII. Some aeroplanes are eagles.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "Every eagle is a bird and no bird is an aeroplane, so no eagle is an aeroplane: I follows and II is false.")
add(A, "Logical puzzles", "standard", "Tashi, Ugyen, Kinga and Yangchen sit in a row of four seats. Kinga sits at the left end, and Ugyen sits next to Kinga. Yangchen does not sit next to Ugyen. Who sits at the right end?", ["Yangchen", "Tashi", "Ugyen", "Kinga"], 0,
    "Kinga is in seat 1 and Ugyen in seat 2. Seat 3 is next to Ugyen, so Yangchen must be in seat 4 and Tashi in seat 3.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many three-digit flight numbers can be made from the digits 1, 2, 3 and 4 if no digit is used twice in a number?", ["24", "12", "64", "16"], 0,
    "4 choices for the first digit, 3 for the second and 2 for the third: 4 × 3 × 2 = 24. (64 would allow repeats.)", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "On a flight of 120 passengers, 3/4 are tourists, and 2/5 of the tourists are from India. How many passengers are tourists from India?", ["36", "48", "54", "90"], 0,
    "3/4 of 120 = 90 tourists; 2/5 of 90 = 36.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "On an aircraft, the ratio of window seats to other seats is 2 : 3. If there are 30 window seats, how many seats are there in all?", ["75", "45", "60", "50"], 0,
    "2 parts = 30, so 1 part = 15; the total is 5 parts = 75 seats.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 2/3 of 45\nColumn B: 3/5 of 50", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "2/3 of 45 = 30 and 3/5 of 50 = 30.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "An aircraft is flying due east. It turns 90° to its left, and later it turns round through 180°. In which direction is it flying now?", ["South", "North", "West", "East"], 0,
    "East → 90° left → north → 180° → south.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A flight leaves at 10:50 p.m. and lands at 2:15 a.m. the next day (same time zone). How long is the flight?", ["3 hours 25 minutes", "4 hours 25 minutes", "3 hours 35 minutes", "2 hours 25 minutes"], 0,
    "10:50 p.m. to 2:50 a.m. is 4 hours; 2:15 is 35 minutes earlier: 4 h − 35 min = 3 h 25 min.")
add(A, "Speed, distance and time", "standard", "An aircraft flies 1,200 km in 1 hour 36 minutes. What is its average speed?", ["750 km/h", "720 km/h", "800 km/h", "780 km/h"], 0,
    "1 hour 36 minutes = 1.6 hours; 1,200 ÷ 1.6 = 750 km/h.")
add(A, "General awareness", "foundation", "Which airline is the national flag carrier of Bhutan?", ["Drukair", "Air India", "Buddha Air", "Nepal Airlines"], 0,
    "Drukair (Royal Bhutan Airlines) is Bhutan’s state-owned national airline; the others are Indian or Nepalese airlines.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "standard", "Bhutan Standard Time is how many hours ahead of Coordinated Universal Time (UTC)?", ["6 hours", "5 hours 30 minutes", "5 hours", "7 hours"], 0,
    "Bhutan keeps UTC + 6 hours all year (India is UTC + 5:30, Nepal UTC + 5:45, Thailand UTC + 7).",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nEach figure is a square of blue dots with one red dot added. How many dots in all will Figure 5 have?",
    ["26", "25", "24", "37"], 0,
    "Figures 1 to 4 have 2, 5, 10 and 17 dots: a 1 × 1, 2 × 2, 3 × 3 and 4 × 4 square plus one red dot. Figure 5 has 5 × 5 + 1 = 26.", image="/papers/soma/b50-dots.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
R = "Study the line graph (real figures; source: ICAO via World Bank, World Development Indicators) and answer the question.\n\n"
IMG = "/papers/soma/b50-passengers.png"
SRC = " Source: ICAO Civil Aviation Statistics, via World Bank, World Development Indicators (air transport, passengers carried; airlines registered in Bhutan, domestic and international; 2022 value 130,456.7 shown rounded)."
add(DI, "Line charts", "foundation", R + "In which of the years shown did Bhutan’s airlines carry the fewest passengers?", ["2021", "2020", "2022", "2019"], 0, "2021 has the lowest point (22,380)." + SRC, image=IMG)
add(DI, "Line charts", "foundation", R + "By how many did the number of passengers fall from 2019 to 2020?", ["227,267", "217,267", "237,267", "253,712"], 0,
    "276,092 − 48,825 = 227,267. (253,712 is the fall from 2019 to 2021.)" + SRC, image=IMG)
add(DI, "Line charts", "standard", R + "By about what percentage did the number of passengers fall from 2019 to 2020?", ["About 82%", "About 18%", "About 72%", "About 92%"], 0,
    "227,267 ÷ 276,092 × 100 ≈ 82.3%." + SRC, image=IMG)
add(DI, "Line charts", "advanced", R + "By about what percentage did the number of passengers rise from 2022 to 2023?", ["About 46%", "About 31%", "About 59%", "About 41%"], 0,
    "Rise 189,878 − 130,457 = 59,421; 59,421 ÷ 130,457 × 100 ≈ 45.5%, about 46%. (31% wrongly divides by the 2023 figure.)" + SRC, image=IMG)
add(DI, "Line charts", "standard", R + "The 2023 figure is about what percentage of the 2019 figure?", ["About 69%", "About 31%", "About 59%", "About 79%"], 0,
    "189,878 ÷ 276,092 × 100 ≈ 68.8%, about 69%: traffic had not yet returned to its 2019 level." + SRC, image=IMG)
C = ("Study the table (real figures; source: Drukair Corporation, Annual Report 2023) and answer the question.\n\n"
     "Drukair flights and passengers\n\n| Year | Flights | Passengers (incl. charters) |\n|---|---|---|\n| 2022 | 1,944 | 91,126 |\n| 2023 | 3,996 | 201,979 |\n\n")
SRC = " Source: Drukair Corporation, Annual Report 2023 (flights operated and passengers carried, including charters)."
add(DI, "Tables", "foundation", C + "How many more flights did Drukair operate in 2023 than in 2022?", ["2,052", "1,952", "2,152", "5,940"], 0, "3,996 − 1,944 = 2,052." + SRC)
add(DI, "Tables", "standard", C + "In 2023, about how many passengers did Drukair carry per flight on average?", ["About 51", "About 47", "About 45", "About 56"], 0,
    "201,979 ÷ 3,996 ≈ 50.5, about 51. (About 47 is the 2022 figure: 91,126 ÷ 1,944 ≈ 46.9.)" + SRC)
add(DI, "Tables", "standard", C + "About how many times the 2022 number of passengers was the 2023 number?", ["About 2.2 times", "About 1.2 times", "About 2.8 times", "About 3.2 times"], 0,
    "201,979 ÷ 91,126 ≈ 2.22, about 2.2 times." + SRC)
T = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Morning-to-afternoon domestic flights from one airport\n\n| Flight | Departs | Arrives |\n|---|---|---|\n| P | 07:20 | 08:05 |\n| Q | 09:10 | 10:20 |\n| R | 12:35 | 13:30 |\n| S | 15:05 | 16:40 |\n\n")
add(DI, "Tables", "foundation", T + "Which flight takes the longest time?", ["S", "Q", "R", "P"], 0,
    "Flying times: P 45 min, Q 70 min, R 55 min, S 95 min. S is the longest.")
add(DI, "Tables", "foundation", T + "How many minutes longer is flight Q than flight P?", ["25", "35", "15", "30"], 0,
    "Q takes 70 minutes and P takes 45 minutes: 70 − 45 = 25.")
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b50-flights.png"
add(DI, "Bar charts", "foundation", B + "How many more flights departed on Saturday than on Thursday?", ["7", "6", "8", "5"], 0, "14 − 7 = 7.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the average number of departing flights per day that week?", ["9", "8", "10", "63"], 0,
    "8 + 6 + 10 + 7 + 12 + 14 + 6 = 63; 63 ÷ 7 = 9.", image=IMG)
add(DI, "Bar charts", "standard", B + "About what percentage of the week’s flights departed on Friday and Saturday together?", ["About 41%", "About 26%", "About 35%", "About 48%"], 0,
    "12 + 14 = 26; 26 ÷ 63 × 100 ≈ 41.3%.", image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b50-cargo.png"
add(DI, "Bar charts", "standard", B + "In which quarter was the difference between imports and exports the greatest?", ["Q3", "Q2", "Q1", "Q4"], 0,
    "Differences: Q1 80, Q2 90, Q3 120, Q4 60 tonnes. Q3 is the greatest.", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the total weight of exports in the year?", ["150 tonnes", "500 tonnes", "145 tonnes", "160 tonnes"], 0,
    "40 + 45 + 30 + 35 = 150 tonnes. (500 tonnes is the total of imports.)", image=IMG)
add(DI, "Bar charts", "foundation", B + "What was the ratio of imports to exports in Q2?", ["3 : 1", "1 : 3", "2 : 1", "4 : 1"], 0,
    "135 : 45 = 3 : 1.", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b50-purpose.png"
add(DI, "Pie charts", "foundation", P + "How many of the 200 passengers were travelling to study?", ["30", "15", "24", "40"], 0, "15% of 200 = 30.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the “Tourism” slice make?", ["162°", "45°", "135°", "180°"], 0, "45% of 360° = 162°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many more passengers were travelling for tourism than for business?", ["50", "25", "40", "90"], 0,
    "(45% − 20%) of 200 = 25% of 200 = 50.", image=IMG)
L = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b50-drive.png"
add(DI, "Distance-time graphs", "standard", L + "What was the speed of the car between the 45th and the 75th minute?", ["60 km/h", "40 km/h", "30 km/h", "50 km/h"], 0,
    "It covered 50 − 20 = 30 km in 30 minutes (half an hour): 30 ÷ 0.5 = 60 km/h.", image=IMG)
add(DI, "Statistics basics", "foundation", "The delays, in minutes, of seven flights were 12, 0, 25, 8, 30, 5 and 18. What is the median delay?", ["12 minutes", "14 minutes", "8 minutes", "18 minutes"], 0,
    "In order: 0, 5, 8, 12, 18, 25, 30. The middle (4th) value is 12. (14 is the mean.)", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "The delays, in minutes, of seven flights were 12, 0, 25, 8, 30, 5 and 18. What is the mean delay?", ["14 minutes", "12 minutes", "15 minutes", "98 minutes"], 0,
    "12 + 0 + 25 + 8 + 30 + 5 + 18 = 98; 98 ÷ 7 = 14.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average age of four cabin crew is 32 years. When the pilot joins them, the average age of the five becomes 34 years. How old is the pilot?", ["42 years", "34 years", "36 years", "40 years"], 0,
    "5 × 34 = 170 and 4 × 32 = 128; 170 − 128 = 42.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the number of air passengers changed from month to month over two years?", ["Line graph", "Pie chart", "Scatter graph", "Pictogram of one month"], 0,
    "Change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nIn each triangle the number in the middle is found from the three corner numbers by the same rule. Which number replaces the question mark?", ["16", "15", "26", "105"], 0,
    "Multiply the top number by the bottom-left number and subtract the bottom-right number: 5 × 3 − 4 = 11, 6 × 4 − 2 = 22, so 7 × 3 − 5 = 16.", image="/papers/soma/b50-triangles.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a school announcement about the annual examination timetable and the holiday after it),
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
# Passage words (DDC Dictionary pages): ཁྱབ་བསྒྲགས 78, སློབ་ཕྲུག 1038, ག་ར 104, བརྡ་སྟོན 472, ལོ་འཁོར 966, ཡིག་རྒྱུགས 877,
# ཟླ 843, ཚེས 767, འགོ་བཙུགས 156, མཇུག་བསྡུ 269, ཉིནམ 290, ཨ་རྟག་ར 1081, སྔ་དྲོ 222, ཆུ་ཚོད 253, ཧེ་མ 1069, སློབ་གྲྭ 1037,
# ལྷོད་པ 1080, ཚོམས་ཆེན 774, འགྲུལ་འཕྲིན 163, འབག 636, ཆོག 258, ཚར 757, ངལ་གསོ 205, སློབ་དཔོན 1037, དབུ་འཛིན 631.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "ཁྱབ་བསྒྲགས།\n"
       "སློབ་ཕྲུག་ག་ར་ལུ་ བརྡ་སྟོན་ཞུ་མི་ནི། ལོ་འཁོར་ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པའི་ཚེས་ ༡༠ ལས་ འགོ་བཙུགས་ཏེ་ ཚེས་ ༢༠ ལུ་ མཇུག་བསྡུ་འོང་།\n"
       "ཡིག་རྒྱུགས་ ཉིནམ་ཨ་རྟག་ར་ སྔ་དྲོ་ ཆུ་ཚོད་ ༩ ལུ་ འགོ་བཙུགས་འོང་། སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ།\n"
       "ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ འགྲུལ་འཕྲིན་ འབག་མི་ཆོག།\n"
       "ཡིག་རྒྱུགས་ཚར་ཞིནམ་ལས་ ཟླ་ ༡༢ པའི་ཚེས་ ༡ ལས་ ངལ་གསོ་ འགོ་བཙུགས་འོང་།\n"
       "སློབ་དཔོན་དབུ་འཛིན།\n\n")
DDC = " (DDC Dzongkha-English Dictionary, pp. {}.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ལོ་འཁོར་ཡིག་རྒྱུགས་ ག་དུས་ འགོ་བཙུགས་འོང་ག?", "When will the annual examination begin?", ["ཟླ་ ༡༡ པའི་ཚེས་ ༡༠", "ཟླ་ ༡༡ པའི་ཚེས་ ༢༠", "ཟླ་ ༡༢ པའི་ཚེས་ ༡", "ཟླ་ ༡༠ པའི་ཚེས་ ༡༡"], 0,
     "The examination begins on the 10th of the 11th month (ཟླ་ ༡༡ པའི་ཚེས་ ༡༠) and ends on the 20th.", "foundation"),
    ("སློབ་ཕྲུག་ཚུ་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ ཧེ་མ་ལས་ སློབ་གྲྭ་ནང་ ལྷོད་དགོ་ག?", "By what time must the students reach the school?", ["ཆུ་ཚོད་ ༨:༣༠", "ཆུ་ཚོད་ ༩", "ཆུ་ཚོད་ ༨", "ཆུ་ཚོད་ ༩:༣༠"], 0,
     "Students must arrive before 8:30 (ཆུ་ཚོད་ ༨:༣༠ ཧེ་མ་ལས་); 9 o'clock is when the examination starts.", "standard"),
    ("ཁྱབ་བསྒྲགས་ནང་ལྟར་ ཡིག་རྒྱུགས་ཚོམས་ཆེན་ནང་ ག་ཅི་ འབག་མི་ཆོག་ག?", "According to the announcement, what may not be taken into the examination hall?", ["འགྲུལ་འཕྲིན", "སྨྱུ་གུ", "ཞ་སྨྱུག", "སྨྱུག་གྲི"], 0,
     "A mobile phone (འགྲུལ་འཕྲིན, p. 163) may not be taken in; pen (སྨྱུ་གུ p. 717), pencil (ཞ་སྨྱུག p. 805) and sharpener (སྨྱུག་གྲི p. 717) are not mentioned.", "foundation"),
    ("ངལ་གསོ་ ག་དུས་ འགོ་བཙུགས་འོང་ག?", "When will the holiday begin?", ["ཟླ་ ༡༢ པའི་ཚེས་ ༡", "ཟླ་ ༡༡ པའི་ཚེས་ ༢༠", "ཟླ་ ༡༡ པའི་ཚེས་ ༡༠", "ཟླ་ ༡༢ པའི་ཚེས་ ༢༠"], 0,
     "The holiday (ངལ་གསོ, p. 205) begins on the 1st of the 12th month, after the examination ends.", "standard"),
    ("ཁྱབ་བསྒྲགས་འདི་ ག་གིས་ བྲིས་ཡི་ག?", "Who wrote the announcement?", ["སློབ་དཔོན་དབུ་འཛིན", "དབུ་འཛིན་འོག་མ", "སློབ་ཕྲུག", "ཨ་པ"], 0,
     "It is signed སློབ་དཔོན་དབུ་འཛིན (the principal, དབུ་འཛིན p. 631); དབུ་འཛིན་འོག་མ is the vice principal (p. 631).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + DDC.format("78, 631, 877"), passage="soma-b50-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("བརྡ་ལན", "ལན་གསལ", ["དྲི་བ", "ཟམ", "ཁང་མིག"], "response, reply", "473 and 950"),
    ("གཞི་རིམ", "ཆུང་རིམ", ["གྲིབ་མ", "ཚོང་པ", "ཁྱིམ"], "primary, elementary (level)", "823 and 255"),
    ("དེ་མ་ཐག་ཏུ", "འདི་འཕྲོ་ལས", ["ཆུ་རུད", "ཕྱི་རུ", "སྨན"], "immediately, at once", "398 and 448"),
    ("ཁ་རམ", "མི་ཁ", ["ཟམ", "རིངམོ", "ལེགས་ཤོམ"], "malicious talk, gossip", "63 and 673"),
    ("སྤྱང་དྲགས", "གསལ་དྲགས", ["ལྕི་དྲགས", "ཕྱེད་ཀ", "རིངམོ"], "clever, shrewd", "542 and 1046"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, pp. {pg} (marked SYN).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nང་གི་ཨ་ཞང་ རྒསཔ་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “My uncle is not OLD. He is ___.”)",
    ["གཞོནམ", "རྒསཔ", "རིངམོ", "ལྕི་དྲགས"], 0, "The opposite of རྒསཔ (old) is གཞོནམ (young). Source: DDC Dzongkha-English Dictionary, pp. 166 and 828 (marked OPP).")
for w, o, wrong, en, pg in [
    ("སྐྱོ་གླུ", "སྤྱོ་གླུ", ["ཟམ", "ལམ་སྟོན", "གྲིབ་མ"], "sad song / happy song", "46 and 550"),
    ("ག་ཕུབ", "གང་རྐྱལ", ["ཆུ་རུད", "ཁྱིམ", "དྲི་བ"], "lying face down / lying face up", "103–104"),
    ("སྔུ", "བགའ", ["ཁང་མིག", "སྨན", "ཚོང་པ"], "cry, weep / laugh", "223 and 145"),
    ("བཙུམ་པ", "བརྒྱང", ["གྲིབ་མ", "ཟམ", "ཕྱི་རུ"], "close, shut / open", "728 and 197"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, pp. {pg} (marked OPP).")
for s, en, o, exp in [
    ("བླམ་གྱིས་ ཡིག་ཆ་གུ་ ______ བཀོད་ཡི།", "The lama put his ___ (signature) on the document.", ["མཚན་རྟགས", "མིང་རྟགས", "ཕྱག་སྨྱུག", "སྨྱུ་གུ"],
     "For a lama the honorific of མིང་རྟགས (signature) is མཚན་རྟགས. Source: DDC Dzongkha-English Dictionary, pp. 688 and 777."),
    ("ང་གིས་ ཡིག་ཆ་གུ་ ______ བཀོད་ཡི།", "I put my ___ (signature) on the document.", ["མིང་རྟགས", "མཚན་རྟགས", "ཕྱག་སྨྱུག", "ཡོངས་འཛིན"],
     "Honorific words are not used for oneself, so the plain word མིང་རྟགས is correct. Source: DDC Dzongkha-English Dictionary, p. 688."),
    ("བླམ་གྱི་ ______ ནང་ ཕྱག་ཕྲེང་ ཡོད།", "There are prayer beads in the lama's ___ (palm).", ["ཕྱག་མཐིལ", "ལག་མཐིལ", "རྐང་མཐིལ", "ཡོངས་འཛིན"],
     "For a lama the honorific of ལག་མཐིལ (palm) is ཕྱག་མཐིལ; the beads are also called by the honorific ཕྱག་ཕྲེང. Source: DDC Dzongkha-English Dictionary, pp. 943 and 573."),
    ("ང་གི་ ______ ནང་ དངུལ་ ཡོད།", "There is money in my ___ (palm).", ["ལག་མཐིལ", "ཕྱག་མཐིལ", "རྐང་མཐིལ", "མཚན་རྟགས"],
     "Honorific words are never used for oneself, so the plain word ལག་མཐིལ is correct; རྐང་མཐིལ is the sole of the foot. Source: DDC Dzongkha-English Dictionary, pp. 943, 211 and 21."),
    ("ཆུ་ཚོད་ གཅིག་ནང་ ______ དྲུག་ཅུ་ ཡོད།", "In one hour there are sixty ___ (minutes).", ["སྐར་མ", "ཟླ་བ", "ལོ", "ཉིནམ"],
     "སྐར་མ means minute, a part of an hour (ཆུ་ཚོད་ཀྱི་ཆ་ཤས); ཟླ་བ month/moon, ལོ year and ཉིནམ day do not fit. Source: DDC Dzongkha-English Dictionary, pp. 31, 253 and 422."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་______་ ཡིག་རྒྱུགས་ ཟླ་ ༡༡ པ་ལུ་ ཨིན།\n\n(Choose the correct genitive particle: “The students' examination is in the 11th month.”)",
    ["གི", "ཀྱི", "གྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “སློབ་ཕྲུག” ends in ག, so: སློབ་ཕྲུག་གི་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nའདི་ ཡིག་རྒྱུགས་______་ ཉིནམ་ ཨིན།\n\n(Choose the correct genitive particle: “This is the day of the examination.”)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “ཡིག་རྒྱུགས” ends in ས, so: ཡིག་རྒྱུགས་ཀྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་དཔོན་______་ ཡིག་ཆ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “The teacher wrote the document.”)",
    ["གྱིས", "ཀྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: གྱིས after ན, མ, ར and ལ. “སློབ་དཔོན” ends in ན, so: སློབ་དཔོན་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “textbook, book” is correct?)", ["དཔེ་དེབ", "དཔེ་དེབས", "དེཔ་དེབ", "དཔེ་ཏེབ"], 0,
    "Textbook, book is spelt དཔེ་དེབ. Source: DDC Dzongkha-English Dictionary, p. 533.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “peace, peaceful” is correct?)", ["ཞི་བདེ", "ཞི་བདེས", "ཞིས་བདེ", "ཞི་དེ"], 0,
    "Peace is spelt ཞི་བདེ. Source: DDC Dzongkha-English Dictionary, p. 810.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch50():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose
    pax = {2019: 276092, 2020: 48825, 2021: 22380, 2022: 130457, 2023: 189878}  # REAL (ICAO via World Bank; 2022 = 130,456.7)
    assert min(pax, key=pax.get) == 2021 and pax[2019] - pax[2020] == 227267 and pax[2019] - pax[2021] == 253712
    assert round((pax[2019] - pax[2020]) / pax[2019] * 100) == 82
    assert pax[2023] - pax[2022] == 59421 and round(59421 / pax[2022] * 100) == 46 and round(59421 / pax[2023] * 100) == 31
    assert round(130456.7) == pax[2022] and round(59421.3 / 130456.7 * 100) == 46
    assert round(pax[2023] / pax[2019] * 100) == 69
    dk = {2022: (1944, 91126), 2023: (3996, 201979)}  # REAL (Drukair Annual Report 2023)
    assert dk[2023][0] - dk[2022][0] == 2052 and round(dk[2023][1] / dk[2023][0]) == 51 and round(dk[2022][1] / dk[2022][0]) == 47
    assert round(dk[2023][1] / dk[2022][1], 1) == 2.2
    mins = lambda a, b: (int(b[:2]) * 60 + int(b[3:])) - (int(a[:2]) * 60 + int(a[3:]))
    tt = {"P": mins("07:20", "08:05"), "Q": mins("09:10", "10:20"), "R": mins("12:35", "13:30"), "S": mins("15:05", "16:40")}
    assert tt == {"P": 45, "Q": 70, "R": 55, "S": 95} and max(tt, key=tt.get) == "S" and tt["Q"] - tt["P"] == 25
    fl = {"Mon": 8, "Tue": 6, "Wed": 10, "Thu": 7, "Fri": 12, "Sat": 14, "Sun": 6}
    assert fl["Sat"] - fl["Thu"] == 7 and sum(fl.values()) == 63 and sum(fl.values()) / 7 == 9 and round((fl["Fri"] + fl["Sat"]) / 63 * 100) == 41
    imp, exp = [120, 135, 150, 95], [40, 45, 30, 35]
    gap = [a - b for a, b in zip(imp, exp)]; assert gap == [80, 90, 120, 60] and gap.index(max(gap)) == 2 and sum(exp) == 150 and sum(imp) == 500 and F(135, 45) == 3
    assert .15 * 200 == 30 and .45 * 360 == 162 and (45 - 20) * 2 == 50
    assert (50 - 20) / ((75 - 45) / 60) == 60
    s = sorted([12, 0, 25, 8, 30, 5, 18]); assert s[3] == 12 and sum(s) == 98 and sum(s) / 7 == 14
    assert 5 * 34 - 4 * 32 == 42
    assert [a * b - c for a, b, c in [(5, 3, 4), (6, 4, 2), (7, 3, 5)]] == [11, 22, 16] and 7 + 3 + 5 == 15 and 7 * 3 + 5 == 26 and 7 * 3 * 5 == 105
    assert 40 - (15 + 8) + 1 == 18 and isclose(.55 * 460, 253) and (18000 - 16000) / 16000 * 100 == 12.5 and round(2000 / 18000 * 100, 1) == 11.1
    assert (9 * 60 + 40 + 2 * 60 + 50) == 12 * 60 + 30  # 12:30 Bhutan time -> 13:30 Bangkok
    import datetime as _dt; assert _dt.date(2026, 1, 1).weekday() == 3 and _dt.date(2026, 3, 1).weekday() == 6 and (_dt.date(2026, 3, 1) - _dt.date(2026, 1, 1)).days == 59
    assert [ord(c) - 64 for c in "BDGKP"] == [2, 4, 7, 11, 16] and chr(ord("P") + 6) == "V"
    sr = [1, 2, 10, 37, 101]; assert [b - a for a, b in zip(sr, sr[1:])] == [1, 8, 27, 64] and 101 + 125 == 226
    assert [(a + b) * (a - b) for a, b in [(7, 3), (9, 5), (6, 2), (11, 5)]] == [40, 56, 32, 96] and 11 + 5 == 16 and 11 * 5 == 55 and 11 - 5 == 6
    assert sorted("RTPAOSPS") == sorted("PASSPORT")
    seats = [p for p in __import__("itertools").permutations(["T", "U", "K", "Y"]) if p[0] == "K" and p[1] == "U" and abs(p.index("Y") - p.index("U")) > 1]; assert seats == [("K", "U", "T", "Y")]
    assert 4 * 3 * 2 == 24 and 4 ** 3 == 64 and F(2, 5) * F(3, 4) * 120 == 36 and 30 // 2 * 5 == 75
    assert F(2, 3) * 45 == F(3, 5) * 50 == 30 and ["N", "E", "S", "W"][(1 - 1 + 2) % 4] == "S"
    assert (24 * 60 + 2 * 60 + 15) - (22 * 60 + 50) == 3 * 60 + 25 and 1200 / 1.6 == 750
    assert [n * n + 1 for n in range(1, 6)] == [2, 5, 10, 17, 26]
    assert isclose(9.4 - 3.8, 5.6)  # passage (Second NDC, 2015 inventory)
    assert len(Q) == 100 and all(len(x["opts"]) == 4 and len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 6 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 8
    assert all(x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert sum(("all of the above" in o.lower() or "none of the above" in o.lower()) for x in Q for o in x["opts"]) <= 2


check_batch50()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named sources (the official sites could not be opened from the session), so check each against the named source before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

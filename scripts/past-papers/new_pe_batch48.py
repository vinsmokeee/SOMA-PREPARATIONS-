# PE batch 48 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a REPORT OF AN EVENT
# (a school's annual sports competition, སློབ་གྲྭའི་ ལོ་བསྟར་ རྩེད་འགྲན་གྱི་ སྙན་ཞུ), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI (URBANISATION AND HOUSING): three charts/tables use REAL published figures (founder rule 30 Nov 2026), each with its
# source named; all other charts are illustrative. The official sites (nsb.gov.bt) could not be opened from the session, so
# the figures were taken from web-search extracts of the reports below:
#   - Thromde (town) populations, Population and Housing Census of Bhutan 2017 (NSB): Thimphu 114,551 (NSB PHCB 2017
#     Thimphu Dzongkhag report; Thimphu Thromde), Phuentsholing 27,658 and Gelephu 9,858 (same census figures quoted in
#     JICA report https://openjicareport.jica.go.jp/pdf/12359352_03.pdf). Samdrup Jongkhar is NOT used: sources disagree
#     (9,235 / 9,325 / 9,376).
#   - Urban population 274,967 (37.8%) in 2017 and 501,848 (56.8%) projected for 2047: NSB, Population Projections Bhutan
#     2017-2047 (https://nsb.gov.bt/wp-content/uploads/2026/09/Population-projection-report-2017-2047National.pdf), as quoted
#     by the ADB TA report https://www.adb.org/sites/default/files/project-documents/51252/51252-004-tacr-en_4.pdf and the
#     Ministry of Infrastructure and Transport LEDS report https://www.moit.gov.bt/wp-content/uploads/2023/10/LEDS_Surface-Transport.pdf
#   - Average household size 4.0 (urban 3.8, rural 4.1) and 164,331 households: NSB, Bhutan Living Standards Survey 2022
#     (https://nsb.gov.bt/wp-content/uploads/2026/08/BLSS-2022-for-WEB.pdf; BBS, "Almost one in every two Bhutanese does
#     not own a dwelling", https://www.bbs.bt/179886/). The urban/rural split of households is NOT used (sources disagree).
# English passage facts (BHUTAN-1), checked 18 Dec 2026 from web-search extracts:
#   - launched 29 June 2018 from Cape Canaveral on a SpaceX Falcon 9 resupply flight to the ISS; released into orbit from
#     the ISS on 10 August 2018; a 1U CubeSat (10 cm cube); built by four Bhutanese engineers doing master's degrees at the
#     Kyushu Institute of Technology, Japan, under the BIRDS-2 project with Malaysia (UiTMSAT-1) and the Philippines (MAYA-1);
#     carried a camera and an APRS digipeater (amateur radio); designed life six to nine months; last contact 16 Nov 2020,
#     re-entered the atmosphere in November 2020.
#     (DITT, "Launch of Bhutan's first satellite, BHUTAN-1", https://www.dit.gov.bt/launch-bhutans-first-satelite-bhutan-1;
#     The Bhutanese, "Bhutan launches its first satellite into space", https://thebhutanese.bt/bhutan-launches-its-first-satellite-into-space/;
#     Wikipedia, "BHUTAN-1", https://en.wikipedia.org/wiki/BHUTAN-1 and "UiTMSAT-1", https://en.wikipedia.org/wiki/UiTMSAT-1;
#     GovTech, "End of BHUTAN-1", https://tech.gov.bt/dz/node/605; BBS, https://www.bbs.bt/bhutan-1-bhutans-first-satellites-life-comes-to-an-end).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); printed pages cited in each explanation.
# Witnessed past ending: ཡི after vowel- and ng-final stems, ཅི after stems ending in p, n, m (Grammar ch. 6 §1, p. 243),
# so the passage writes གནང་ཡི / བགོ་ཡི / འབད་ཡི but ཐོབ་ཅི / འཐབ་ཅི / རྐྱབ་ཅི.
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batch 45).
BATCH = "pe-batch-48"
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
           "On 29 June 2018 a rocket lifted off from Cape Canaveral in the United States, carrying supplies to the "
           "International Space Station. Among its cargo was BHUTAN-1, a satellite no bigger than a ten-centimetre cube and "
           "the first that Bhutan had ever sent into space. On 10 August it was released from the space station into orbit "
           "around the Earth.\n\n"
           "The satellite was designed and built by four young Bhutanese engineers who were studying for master’s degrees "
           "at the Kyushu Institute of Technology in Japan. They worked in an international project called BIRDS-2, in which "
           "students from Bhutan, Malaysia and the Philippines each built a small satellite of their own.\n\n"
           "BHUTAN-1 carried a camera to photograph the Earth and a radio system through which amateur radio operators could "
           "pass on messages. It had been expected to work for only six to nine months, yet it stayed in contact for more than "
           "two years before it fell back into the atmosphere in November 2020. For many young Bhutanese, it showed that a "
           "small country could take part in space science.\n\n")
PQ = [
    ("On what date was BHUTAN-1 released into orbit around the Earth?",
     ["10 August 2018", "29 June 2018", "10 August 2020", "November 2020"], 0,
     "“On 10 August it was released from the space station into orbit.” 29 June 2018 is the launch date; November 2020 is when it fell back."),
    ("Where were the engineers studying when they built the satellite?",
     ["At the Kyushu Institute of Technology in Japan", "At Cape Canaveral in the United States", "On the International Space Station", "At a university in Malaysia"], 0,
     "“Four young Bhutanese engineers who were studying for master’s degrees at the Kyushu Institute of Technology in Japan.”"),
    ("How did the working life of BHUTAN-1 compare with what had been expected?",
     ["It lasted more than two years, far longer than the six to nine months expected", "It lasted exactly the six to nine months expected", "It stopped working before it reached orbit", "It lasted less than six months"], 0,
     "“It had been expected to work for only six to nine months, yet it stayed in contact for more than two years.”"),
    ("The word “cargo” in the first paragraph most nearly means",
     ["the goods carried by a ship, aircraft or rocket", "the fuel burnt by a rocket", "the crew of a spacecraft", "the place from which a rocket is launched"], 0,
     "Cargo is the load of goods carried by a vehicle; here, the supplies and satellites on the rocket."),
    ("According to the passage, what did BHUTAN-1 show many young Bhutanese?",
     ["That a small country could take part in space science", "That satellites can only be built in large countries", "That rockets can be launched from Bhutan", "That amateur radio is no longer needed"], 0,
     "“For many young Bhutanese, it showed that a small country could take part in space science.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (2, 3, 4) else "foundation", PASSAGE + s, o, a, e, passage="soma-b48-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The satellite, along with two others, ______ carried to the space station in June 2018.", ["was", "were", "have been", "are"], 0,
    "The subject is “the satellite” (singular); a phrase beginning “along with” does not change the number of the subject, and “in June 2018” needs the past: “was”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "The engineers had worked on the design ______ two years before it was launched.", ["for", "since", "from", "during"], 0,
    "A length of time (“two years”) takes “for”; “since” needs a starting point (since 2016), and “during” is followed by a period named as a whole (during the project).",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The young engineers were very proud ______ the satellite they had built.", ["of", "for", "with", "at"], 0,
    "The adjective “proud” is followed by the preposition “of”.",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "advanced", FILL + "If the team had not tested the radio so carefully, the satellite ______ in space.", ["might have failed", "might fail", "will fail", "has failed"], 0,
    "An unreal condition about the past (“had not tested”) takes “would/might have” + past participle in the result clause: “might have failed”.")
add(ENG, "Grammar", "standard", FILL + "The engineer ______ team built BHUTAN-1 gave a talk at our school.", ["whose", "who", "whom", "which"], 0,
    "The relative pronoun showing possession (the engineer’s team) is “whose”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “biannual” and “biennial”?",
    ["Biannual means happening twice a year; biennial means happening once every two years.", "Biannual means once every two years; biennial means twice a year.", "Both mean happening once a year.", "Both mean lasting for two hundred years."], 0,
    "A biannual meeting is held twice each year; a biennial science fair is held every second year.",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “trajectory” is correct?",
    ["Before the launch, the engineers calculated the trajectory the rocket would follow.", "She ate a trajectory for breakfast.", "The trajectory of the house was painted blue.", "He trajectoried the ball into the net."], 0,
    "A trajectory is the path followed by a moving object such as a rocket, ball or bullet.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "In space flight, what does “payload” mean?", ["The satellites, instruments or goods that a rocket carries", "The money paid to the crew of a rocket", "The tower from which a rocket is launched", "The fuel tank of a rocket"], 0,
    "The payload is the useful load a rocket carries into space; on 29 June 2018 it included BHUTAN-1.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "Because of strong winds, the launch was ______ until the next day.", ["deferred", "differed", "deflected", "defected"], 0,
    "To defer is to put off to a later time. To differ is to be unlike; to deflect is to turn aside; to defect is to desert one’s side.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “the scientific study of the stars, planets and other objects in space”.", ["Astronomy", "Astrology", "Geology", "Anatomy"], 0,
    "Astronomy is the science of objects in space; astrology claims that the stars influence human lives, which is not a science; geology studies rocks and the Earth; anatomy studies the body.")

for sent, right, wrong, exp in [
    ("From the ground, the satellite looked like a MINUSCULE dot of light.", "tiny", ["huge", "bright", "distant"], "Minuscule means extremely small."),
    ("Building a satellite calls for PAINSTAKING work.", "very careful", ["quick", "careless", "cheap"], "Painstaking means done with great care and attention to detail."),
    ("AMBITIOUS students dream of working in space science.", "eager to succeed", ["lazy", "shy", "worried"], "Ambitious means having a strong wish to succeed or achieve something."),
    ("The engineers are ESTEEMED by their colleagues for their skill.", "highly respected", ["disliked", "ignored", "envied"], "Esteemed means greatly admired and respected."),
    ("The camera on the satellite was COMPACT, so it took up very little room.", "small and neatly made", ["heavy and bulky", "old and broken", "costly and rare"], "Compact means small and closely packed, taking up little space."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("affirm", "deny", ["confirm", "declare", "assert"], "To affirm is to state firmly that something is true; to deny is to say that it is not true."),
    ("condemn", "commend", ["criticise", "blame", "denounce"], "To condemn is to say strongly that something is bad; to commend is to praise."),
    ("detach", "attach", ["separate", "remove", "unfasten"], "To detach is to separate one thing from another; to attach is to fasten or join."),
    ("exhale", "inhale", ["breathe out", "expel", "blow"], "To exhale is to breathe out; to inhale is to breathe in."),
    ("amateur", "professional", ["beginner", "novice", "layman"], "An amateur does an activity for pleasure, not as a paid job; a professional does it as a paid job."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("exhale", "detach") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a 100-metre race with 29 runners, Karma finished 11th from the front. What was his position from the back?", ["19th", "18th", "20th", "17th"], 0,
    "29 − 11 + 1 = 19th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Five satellites P, Q, R, S and T orbit at different heights. Q is higher than R, R is higher than T, P is higher than Q, and S is lower than T. Which satellite is in the middle (third highest)?", ["R", "Q", "T", "P"], 0,
    "Highest to lowest: P, Q, R, T, S. The third highest is R.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 45% of 920?", ["414", "404", "424", "460"], 0,
    "0.45 × 920 = 414 (50% = 460, minus 5% = 46).", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "A volleyball team won 26 of the 40 matches it played in a season. What percentage of the matches did it lose?", ["35%", "65%", "14%", "40%"], 0,
    "It lost 40 − 26 = 14 matches; 14 ÷ 40 × 100 = 35%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Speed, distance and time", "standard", "An athlete runs 400 metres in 50 seconds. What is her average speed in kilometres per hour?", ["28.8 km/h", "8 km/h", "24 km/h", "32 km/h"], 0,
    "400 ÷ 50 = 8 m/s; 8 × 3.6 = 28.8 km/h (8 m/s × 3,600 s = 28,800 m per hour).")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nB  C  E  H  L  ?", ["Q", "P", "R", "O"], 0,
    "The gaps are +1, +2, +3, +4, so the next gap is +5: L (12) + 5 = Q (17).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which pair of letters comes next in the series?\n\nAY  CW  FT  ?", ["JP", "IP", "JQ", "KP"], 0,
    "The first letters move forward 2, 3, then 4 (A, C, F, J); the second letters move back 2, 3, then 4 (Y, W, T, P): JP.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n5, 8, 14, 26, 50, ?", ["98", "74", "100", "94"], 0,
    "The differences double each time: 3, 6, 12, 24, so the next difference is 48: 50 + 48 = 98.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n3, 4, 8, 17, 33, ?", ["58", "49", "54", "66"], 0,
    "The differences are the square numbers 1, 4, 9, 16, so the next difference is 25: 33 + 25 = 58.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n8, 3 = 13\n5, 4 = 11\n9, 2 = 7\nthen 11, 3 = ?", ["19", "33", "14", "22"], 0,
    "Rule: multiply the two numbers and subtract their sum. 24 − 11 = 13, 20 − 9 = 11, 18 − 11 = 7, so 33 − 14 = 19.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nTelescope is to astronomer as stethoscope is to:", ["Doctor", "Heart", "Hospital", "Patient"], 0,
    "An astronomer uses a telescope in his work; a doctor uses a stethoscope.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nMoon is to Earth as Earth is to:", ["Sun", "Mars", "Sky", "Orbit"], 0,
    "The Moon travels round the Earth; the Earth travels round the Sun.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters TELLATIES, you get the name of a(n):", ["Object that orbits a planet", "Musical instrument", "Fruit", "River"], 0,
    "TELLATIES unscrambles to SATELLITE, an object that travels round a planet.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which number is the odd one out: 121, 169, 225, 290?", ["290", "121", "169", "225"], 0,
    "121, 169 and 225 are squares (11², 13², 15²); 290 is not a square.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All pilots are trained swimmers. No trained swimmer is afraid of water.\n\nConclusions:\nI. No pilot is afraid of water.\nII. Some trained swimmers are pilots.",
    ["Both conclusions follow", "Only conclusion I follows", "Only conclusion II follows", "Neither follows"], 0,
    "Every pilot is a trained swimmer and no trained swimmer is afraid of water, so no pilot is afraid of water (I). Since all pilots are trained swimmers, some trained swimmers are pilots (II).")
add(A, "Logical puzzles", "foundation", "If the day before yesterday was Tuesday, what day of the week will it be four days after tomorrow?", ["Tuesday", "Monday", "Wednesday", "Thursday"], 0,
    "The day before yesterday was Tuesday, so today is Thursday and tomorrow is Friday; four days after Friday is Tuesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "Six runners take part in a race. In how many different ways can the gold, silver and bronze medals be won (no ties)?", ["120", "18", "216", "20"], 0,
    "Gold can go to any of 6, silver to any of the remaining 5, bronze to any of the remaining 4: 6 × 5 × 4 = 120.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A rocket uses 2/3 of its fuel in the first stage and then 3/4 of the remaining fuel in the second stage. What fraction of the fuel is left?", ["1/12", "1/4", "1/6", "1/9"], 0,
    "After the first stage 1/3 is left; the second stage uses 3/4 of that, leaving 1/4 of 1/3 = 1/12.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "In a sports club the ratio of boys to girls is 7 : 4. If there are 28 boys, how many members does the club have?", ["44", "16", "35", "48"], 0,
    "7 parts = 28, so 1 part = 4; girls = 4 × 4 = 16; members = 28 + 16 = 44.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 25% of 84\nColumn B: 1/5 of 105", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "25% of 84 = 21 and 1/5 of 105 = 21, so they are equal.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A rescue helicopter flies 16 km west and then 12 km north. How far is it from its starting point in a straight line?", ["20 km", "28 km", "4 km", "24 km"], 0,
    "√(16² + 12²) = √(256 + 144) = √400 = 20 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A satellite goes once round the Earth every 90 minutes. How many complete orbits does it make in one day?", ["16", "24", "15", "18"], 0,
    "One day = 24 × 60 = 1,440 minutes; 1,440 ÷ 90 = 16 orbits.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "What is a “CubeSat”?", ["A small satellite built from standard cube-shaped units about 10 cm on each side", "A large crewed space station", "A rocket used to carry astronauts to the Moon", "A telescope that stands on a mountain top"], 0,
    "A CubeSat is a small satellite made of one or more standard 10 cm cube units; BHUTAN-1 was a one-unit (1U) CubeSat.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "Which force keeps a satellite moving in its orbit around the Earth?", ["The Earth’s gravity", "Magnetism from the Sun", "Friction with the air", "The pull of the Moon only"], 0,
    "The Earth’s gravity pulls the satellite towards it all the time; combined with the satellite’s speed, this keeps it moving round the Earth.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a T-shape built from squares. How many squares will Figure 5 need?",
    ["16", "15", "17", "19"], 0,
    "4, 7, 10, 13: each new figure adds 3 squares (one at each end of the top bar and one at the foot of the stem), so Figure 5 has 13 + 3 = 16.", image="/papers/soma/b48-tshapes.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Statistics Bureau, Population and Housing Census of Bhutan 2017) and answer the question.\n\n"
IMG = "/papers/soma/b48-towns.png"
SRC = " Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017 (thromde populations)."
add(DI, "Bar charts", "foundation", G + "How many more people lived in Thimphu Thromde than in Phuentsholing Thromde?", ["86,893", "87,893", "85,893", "104,693"], 0,
    "114,551 − 27,658 = 86,893." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What was the total population of the three thromdes shown?", ["152,067", "151,067", "142,209", "153,167"], 0,
    "114,551 + 27,658 + 9,858 = 152,067." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About what percentage of the total population of the three thromdes lived in Thimphu Thromde?", ["About 75%", "About 65%", "About 85%", "About 25%"], 0,
    "114,551 ÷ 152,067 × 100 ≈ 75.3%, about 75%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About how many times the population of Gelephu Thromde was the population of Phuentsholing Thromde?", ["About 2.8 times", "About 3.8 times", "About 2.2 times", "About 1.8 times"], 0,
    "27,658 ÷ 9,858 ≈ 2.81, about 2.8 times." + SRC, image=IMG)
U = ("Study the table (real figures; source: National Statistics Bureau, Census 2017 and Population Projections 2017–2047) and answer the question.\n\n"
     "Urban population of Bhutan\n\n| Year | Urban population | Share of total population |\n|---|---|---|\n"
     "| 2017 (census) | 274,967 | 37.8% |\n| 2047 (projected) | 501,848 | 56.8% |\n\n")
SRC = " Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017 and Population Projections Bhutan 2017–2047."
add(DI, "Tables", "foundation", U + "By how many people is the urban population projected to grow from 2017 to 2047?", ["226,881", "216,881", "236,881", "776,815"], 0,
    "501,848 − 274,967 = 226,881." + SRC)
add(DI, "Tables", "advanced", U + "By about what percentage is the urban population projected to grow from 2017 to 2047?", ["About 83%", "About 45%", "About 19%", "About 183%"], 0,
    "226,881 ÷ 274,967 × 100 ≈ 82.5%, about 83%. (45% is the growth divided by the 2047 figure, which is the wrong base.)" + SRC)
add(DI, "Tables", "standard", U + "By how many percentage points is the urban share of the population projected to rise from 2017 to 2047?", ["19.0", "50.3", "9.5", "94.6"], 0,
    "56.8 − 37.8 = 19.0 percentage points. (50.3 is the rise as a percentage of 37.8, not in percentage points.)" + SRC)
H = ("Study the table (real figures; source: National Statistics Bureau, Bhutan Living Standards Survey 2022) and answer the question.\n\n"
     "Average household size, 2022 (164,331 households in all)\n\n| Area | Persons per household |\n|---|---|\n| Bhutan | 4.0 |\n| Urban | 3.8 |\n| Rural | 4.1 |\n\n")
SRC = " Source: National Statistics Bureau, Bhutan Living Standards Survey 2022 Report."
add(DI, "Tables", "foundation", H + "On average, how many more persons live in a rural household than in an urban household?", ["0.3", "0.2", "0.1", "7.9"], 0,
    "4.1 − 3.8 = 0.3 persons." + SRC)
add(DI, "Tables", "standard", H + "A rural village has 120 households of exactly the rural average size. How many people live there?", ["492", "456", "480", "504"], 0,
    "120 × 4.1 = 492. (456 uses the urban size 3.8 and 480 the national size 4.0.)" + SRC)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b48-rooms.png"
add(DI, "Bar charts", "foundation", B + "What percentage of the households surveyed live in homes with exactly 2 rooms?", ["45%", "90%", "50%", "40%"], 0,
    "Total = 45 + 90 + 50 + 15 = 200; 90 ÷ 200 × 100 = 45%.", image=IMG)
add(DI, "Bar charts", "foundation", B + "How many of the households surveyed live in homes with 3 or more rooms?", ["65", "50", "15", "140"], 0,
    "50 (3 rooms) + 15 (4 or more rooms) = 65.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b48-rent.png"
add(DI, "Line charts", "foundation", L + "Between which two years did the average monthly rent rise the most?", ["2021 and 2022", "2022 and 2023", "2023 and 2024", "2020 and 2021"], 0,
    "Rises: 400 (2019–20), 600 (2020–21), 900 (2021–22), 700 (2022–23), 700 (2023–24). The largest is 2021–22.", image=IMG)
add(DI, "Line charts", "standard", L + "By about what percentage did the average monthly rent rise from 2019 to 2024?", ["About 37%", "About 27%", "About 33%", "About 3.7%"], 0,
    "Rise = 12,300 − 9,000 = 3,300; 3,300 ÷ 9,000 × 100 ≈ 36.7%, about 37%. (27% divides by the 2024 rent instead.)", image=IMG)
add(DI, "Line charts", "foundation", L + "A family paid the average rent for all 12 months of 2023. How much rent did it pay that year?", ["Nu. 139,200", "Nu. 130,800", "Nu. 147,600", "Nu. 116,000"], 0,
    "12 × 11,600 = Nu. 139,200.", image=IMG)
D = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b48-run.png"
add(DI, "Line charts", "foundation", D + "For how many minutes did the runner stop?", ["10 minutes", "20 minutes", "30 minutes", "4 minutes"], 0,
    "The line is flat at 4 km from minute 20 to minute 30: a stop of 10 minutes.", image=IMG)
add(DI, "Line charts", "standard", D + "What was the runner's speed between minute 30 and minute 60?", ["12 km/h", "10 km/h", "6 km/h", "20 km/h"], 0,
    "She ran from 4 km to 10 km, i.e. 6 km, in 30 minutes (half an hour): 6 ÷ 0.5 = 12 km/h.", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b48-spend.png"
add(DI, "Pie charts", "foundation", P + "How much does the family spend on rent each month?", ["Nu. 12,000", "Nu. 10,000", "Nu. 3,000", "Nu. 8,000"], 0,
    "30% of 40,000 = Nu. 12,000.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the “Education” slice make?", ["54°", "15°", "36°", "60°"], 0,
    "15% of 360° = 54°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How much more does the family put into savings than it spends on transport each month?", ["Nu. 4,000", "Nu. 2,000", "Nu. 8,000", "Nu. 10,000"], 0,
    "(20% − 10%) of 40,000 = 10% of 40,000 = Nu. 4,000.", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 42, 37, 55, 48, 39 and 51?", ["45", "45.3", "48", "42"], 0,
    "In order: 37, 39, 42, 48, 51, 55. The two middle values are 42 and 48, so the median is (42 + 48) ÷ 2 = 45. (45.3 is the mean.)", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of 16, 19, 23, 27 and 30?", ["23", "22", "24", "115"], 0,
    "16 + 19 + 23 + 27 + 30 = 115; 115 ÷ 5 = 23.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mode of 8, 2, 5, 8, 6, 2, 8, 9 and 4?", ["8", "2", "6", "9"], 0,
    "8 appears three times, more often than any other value (2 appears twice).", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "A basketball player scored an average of 18 points in her first 7 matches. How many points must she score in the 8th match to raise her average to 19?", ["26", "19", "20", "25"], 0,
    "8 × 19 = 152 points needed; 7 × 18 = 126 already scored; 152 − 126 = 26.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows whether bigger households use more electricity, using the size and the monthly electricity use of 50 households?", ["Scatter graph", "Pie chart", "Line graph", "Pictogram"], 0,
    "A scatter graph plots pairs of values (household size, electricity use) to show whether the two are related.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nLook at the grid. In each row, the third number is made from the first two numbers by one rule. Find the number that belongs in the empty cell marked ?.", ["40", "58", "45", "13"], 0,
    "Square the first number and subtract the second: 5² − 3 = 22, 4² − 6 = 10, so 7² − 9 = 40.", image="/papers/soma/b48-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension on a REPORT OF AN EVENT (school sports day), 5 synonyms, 5 antonyms, 5 word usage
# (honorifics), 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
# Passage words in the DDC Dictionary: སློབ་གྲྭ school p. 1037; ལོ་བསྟར annual p. 967; རྩེད་འགྲན competition, meet p. 740;
# སྙན་ཞུ report p. 310; ཉིནམ day p. 289; རྩེད་ཐང playground p. 741; འགོ་འདྲེན organisation p. 155; སློབ་ཕྲུག student p. 1038;
# སྡེ་ཚན division, group p. 467; བགོ divide p. 145; དམརཔོ red p. 710; སེརཔོ yellow p. 1022; ལྗང་ཁུ green p. 276; དཀར་པོ white
# p. 10; སྔ་དྲོ morning p. 222; རྒྱུག་འགྲན race p. 182; ཉིན་གུང noon p. 289; ཆརཔ rain p. 249; ཆུ་ཚོད hour p. 253; ངལ་གསོ break
# p. 205; མཇུག end p. 269; འཐེན་ཤུགས་རྩེད་འགྲན tug of war p. 381; ཨང་དང་པ first p. 1086; ཐོབ get p. 367; རྫོང་བདག district
# head p. 800; བྱ་དགའ reward, prize p. 607; གནང give (honorific) p. 494. ཆརཔ་རྐྱབ་ཞིནམ་ལས 'after it rained': Grammar p. 296, ex. 145.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "སློབ་གྲྭའི་ ལོ་བསྟར་ རྩེད་འགྲན་གྱི་ སྙན་ཞུ།\n"
       "ཉིནམ་འདི་ ང་བཅས་ཀྱི་ སློབ་གྲྭའི་ རྩེད་ཐང་ནང་ ལོ་བསྟར་ རྩེད་འགྲན་ འགོ་འདྲེན་ འཐབ་ཅི། "
       "སློབ་ཕྲུག་ཚུ་ སྡེ་ཚན་ བཞི་ལུ་ བགོ་ཡི། སྡེ་ཚན་ཚུ་ དམརཔོ་ སེརཔོ་ ལྗང་ཁུ་ དཀར་པོ་ ཨིན།\n"
       "སྔ་དྲོ་ རྒྱུག་འགྲན་ཚུ་ འབད་ཡི། ཉིན་གུང་ ཆརཔ་ རྐྱབ་ཞིནམ་ལས་ ཆུ་ཚོད་ གཅིག་ ངལ་གསོ་ རྐྱབ་ཅི།\n"
       "མཇུག་ལུ་ འཐེན་ཤུགས་རྩེད་འགྲན་ འབད་ཡི། སྡེ་ཚན་ སེརཔོ་ ཨང་དང་པ་ ཐོབ་ཅི། རྫོང་བདག་གིས་ བྱ་དགའ་ གནང་ཡི།\n\n")
GRP = " (Report passage; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("སློབ་ཕྲུག་ཚུ་ སྡེ་ཚན་ ག་དེམ་ཅིག་ལུ་ བགོ་ཡི་ག?", "Into how many teams were the students divided?", ["བཞི", "གསུམ", "ལྔ", "གཉིས"], 0,
     "Four teams (སྡེ་ཚན་ བཞི): red, yellow, green and white.", "foundation"),
    ("སྡེ་ཚན་ ག་འདི་ ཨང་དང་པ་ ཐོབ་ཅི་ག?", "Which team came first?", ["སེརཔོ", "དམརཔོ", "ལྗང་ཁུ", "དཀར་པོ"], 0,
     "The yellow team (སྡེ་ཚན་ སེརཔོ) came first (ཨང་དང་པ, DDC Dictionary p. 1086).", "foundation"),
    ("ཆརཔ་ རྐྱབ་ཞིནམ་ལས་ ཆུ་ཚོད་ ག་དེམ་ཅིག་ ངལ་གསོ་ རྐྱབ་ཅི་ག?", "After it rained, for how many hours was there a break?", ["གཅིག", "གཉིས", "གསུམ", "ལྔ"], 0,
     "One hour (ཆུ་ཚོད་ གཅིག).", "standard"),
    ("མཇུག་ལུ་ རྩེད་འགྲན་ ག་ཅི་ འབད་ཡི་ག?", "Which event was held at the end?", ["འཐེན་ཤུགས་རྩེད་འགྲན", "རྒྱུག་འགྲན", "མདའ་རྩེད", "རྟར་བཞོན་རྩེད་འགྲན"], 0,
     "At the end (མཇུག་ལུ) there was a tug of war (འཐེན་ཤུགས་རྩེད་འགྲན, DDC Dictionary p. 381); the races (རྒྱུག་འགྲན) were in the morning. "
     "མདའ་རྩེད archery p. 444 and རྟར་བཞོན་རྩེད་འགྲན joust p. 330 are not in the report.", "standard"),
    ("བྱ་དགའ་ ག་གིས་ གནང་ཡི་ག?", "Who gave the prizes?", ["རྫོང་བདག", "སློབ་དཔོན", "ཚོང་པ", "ཨ་རྒས"], 0,
     "The Dzongdag (རྫོང་བདག, 'administrative head of a district', DDC Dictionary p. 800). སློབ་དཔོན teacher p. 1037, ཚོང་པ trader p. 770, ཨ་རྒས grandfather p. 1081.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + GRP, passage="soma-b48-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
# distractors (all in the DDC Dictionary): རྩེད་ཐང p. 741, ཆུ་ཚོད p. 253, སྔ་དྲོ p. 222, ཆརཔ p. 249, བྱ་དགའ p. 607, སྡེ་ཚན p. 467,
# སློབ་གྲྭ p. 1037, ཁཝ snow p. 68, སྐུ་རྒྱན ornament (honorific) p. 32, རྡོ stone p. 460, སྙན་ཞུ p. 310, ཕྱེད་ཀ p. 582, ཆ་རོགས p. 243
for w, syn, wrong, en, pg in [
    ("རྩོད་ཟླ", "རྩོད་ཡ", ["རྩེད་ཐང", "ཆུ་ཚོད", "སྔ་དྲོ"], "opponent, the other side in a dispute", 743),
    ("ཚད་འཛིན", "མཚམས་འཛིན", ["ཆརཔ", "བྱ་དགའ", "རྡོ"], "control, regulation, limitation", "754 and 779"),
    ("མཐུན་ཏོག་ཏོ", "འཆམ་ཏོག་ཏོ", ["ཁཝ", "སློབ་གྲྭ", "སྡེ་ཚན"], "friendly, on good terms", "374 and 264"),
    ("འདོད་པ", "རེ་འདོད", ["ཕྱེད་ཀ", "ཆ་རོགས", "སྙན་ཞུ"], "wish, desire", 451),
    ("ལུས་རྩལ", "རྩལ་ལག", ["ཆུ་ཚོད", "བྱ་དགའ", "ཁཝ"], "physical exercise, gymnastics", "961 and 736"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "standard", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ སློབ་གྲྭ་ལུ་ སྐབས་སྐབས་ མེན། ______ འོང་།\n\n(Fill the blank with the opposite: “He comes to school not SOMETIMES but ___.”)",
    ["ཨ་རྟག་ར", "སྐབས་སྐབས", "ཉིན་གུང", "སྔ་དྲོ"], 0,
    "The opposite of སྐབས་སྐབས (sometimes) is ཨ་རྟག་ར (always). Source: DDC Dzongkha-English Dictionary, pp. 29 and 1081 (marked OPP).")
for w, o, wrong, en, pg in [
    ("ཆགས", "འཕུར", ["རྩེད་ཐང", "སྙན་ཞུ", "ཆ་རོགས"], "land, settle (of a bird) / fly", "244 and 588"),
    ("ཕབ", "སེང", ["ཆརཔ", "སྡེ་ཚན", "རྡོ"], "lower, reduce / raise, lift", "562 and 1011"),
    ("སྒུལ་ཅན", "སྒུལ་མེད", ["ཆུ་ཚོད", "ཕྱེད་ཀ", "སྔ་དྲོ"], "movable / immovable", 185),
    ("འཇམ", "རྩུབ་པ", ["ཁཝ", "བྱ་དགའ", "སློབ་གྲྭ"], "smooth, easy / rough", "270 and 739"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("རྩེད་འགྲན་གྱི་ སྐབས་ལུ་ རྫོང་བདག་ ______ ནང་ བཞུགས་ཡི།", "During the competition the Dzongdag sat in the ___ (row of seats, sitting order).", ["བཞུགས་གྲལ", "གྲལ", "ཕེབས་བསུ", "སྐུ་རྒྱན"],
     "For a person of rank the honorific of གྲལ (row, line) is བཞུགས་གྲལ (sitting order). Source: DDC Dzongkha-English Dictionary, pp. 121 and 830 (བཞུགས 'sit', honorific form, p. 830)."),
    ("ང་ ______ ནང་ སྡོད་ཅི།", "I sat in the ___ (row).", ["གྲལ", "བཞུགས་གྲལ", "ཕེབས་བསུ", "སྐུ་རྒྱན"],
     "Honorific words are not used for oneself, so the plain word གྲལ is correct. Source: DDC Dzongkha-English Dictionary, p. 121 (སྡོད 'sit', p. 470; past སྡོད་ཅི as in the Grammar's own examples, pp. 123 and 147); honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399."),
    ("སློབ་ཕྲུག་ཚུ་གིས་ རྫོང་བདག་ལུ་ ______ ཞུ་ཡི།", "The students gave the Dzongdag a ___ (welcome, reception).", ["ཕེབས་བསུ", "བསུ་ལེན", "བཞུགས་གྲལ", "ཆ་རོགས"],
     "For a person of rank the honorific of བསུ་ལེན (reception) is ཕེབས་བསུ (welcome). Source: DDC Dzongkha-English Dictionary, pp. 1058 and 568 (ཞུ་བ p. 814)."),
    ("ང་གིས་ ཆ་རོགས་ལུ་ ______ འབད་ཡི།", "I gave my friend a ___ (reception).", ["བསུ་ལེན", "ཕེབས་བསུ", "བཞུགས་གྲལ", "སྐུ་རྒྱན"],
     "A friend of one’s own is not addressed with honorific words, so the plain word བསུ་ལེན is correct. Source: DDC Dzongkha-English Dictionary, p. 1058 (ཆ་རོགས 'friend', p. 243)."),
    ("རྫོང་བདག་གི་ ______ དཀར་པོ་ ཨིན།", "The Dzongdag's ___ (handkerchief) is white.", ["ཕྱག་རས", "ལག་རས", "བསུ་ལེན", "གྲལ"],
     "For a person of rank the honorific of ལག་རས (napkin, handkerchief) is ཕྱག་རས. Source: DDC Dzongkha-English Dictionary, p. 945 (དཀར་པོ 'white', p. 10)."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nའདི་ ལོ་བསྟར་______་ རྩེད་འགྲན་ ཨིན།\n\n(Choose the correct genitive particle: “This is the annual competition.”)",
    ["གྱི", "ཀྱི", "གི", "འི"], 0, "The genitive particle is written གྱི after མ, ན, ར and ལ. “ལོ་བསྟར” ends in ར, so: ལོ་བསྟར་གྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་ཞང་དོན་གྲུབ་______་ སྙན་ཞུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Uncle Dhondup wrote the report.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: ཀྱིས after ད, བ and ས. “དོན་གྲུབ” ends in བ, so: དོན་གྲུབ་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103). བྲི 'write', past བྲིས: DDC Dictionary p. 617.")
add(DZ, "Grammar and spelling", "advanced", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཁ་ཙ་ ང་ལུ་ བྱ་དགའ་ ཅིག་ ཐོབ་______།\n\n(Choose the correct past-tense ending: “Yesterday I got a prize.”)",
    ["ཅི", "ཡི", "ནི", "འོང"], 0,
    "The witnessed past takes ཡི after stems ending in a vowel or ng, and ཅི after stems ending in p, n or m. ཐོབ (thop) ends in p, so: ཐོབ་ཅི (The Grammar of Dzongkha, ch. 6 §1, p. 243). ནི is the infinitive and འོང a future ending. ཁ་ཙ 'yesterday': DDC Dictionary p. 62.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “competition, sports meet” is correct?)", ["རྩེད་འགྲན", "རྩེད་འགྲིན", "རྩེས་འགྲན", "བརྩེད་འགྲན"], 0,
    "Competition, meet is spelt རྩེད་འགྲན. Source: DDC Dzongkha-English Dictionary, p. 740.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “report” is correct?)", ["སྙན་ཞུ", "སྙེན་ཞུ", "སྙན་བཞུ", "ཉན་ཞུ"], 0,
    "Report is spelt སྙན་ཞུ. Source: DDC Dzongkha-English Dictionary, p. 310.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch48():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose, sqrt
    town = {"Thimphu": 114551, "Phuentsholing": 27658, "Gelephu": 9858}  # REAL (NSB PHCB 2017)
    tot = sum(town.values())
    assert town["Thimphu"] - town["Phuentsholing"] == 86893 and tot == 152067
    assert round(town["Thimphu"] / tot * 100) == 75 and round(town["Phuentsholing"] / town["Gelephu"], 1) == 2.8
    u17, u47, s17, s47 = 274967, 501848, 37.8, 56.8  # REAL (NSB census 2017, projections 2017-2047)
    assert u47 - u17 == 226881 and round((u47 - u17) / u17 * 100) == 83 and round((u47 - u17) / u47 * 100) == 45
    assert isclose(s47 - s17, 19.0) and round((s47 - s17) / s17 * 100, 1) == 50.3
    hh = {"Bhutan": 4.0, "Urban": 3.8, "Rural": 4.1}  # REAL (NSB BLSS 2022)
    assert isclose(hh["Rural"] - hh["Urban"], 0.3) and isclose(120 * hh["Rural"], 492) and isclose(120 * hh["Urban"], 456) and isclose(120 * hh["Bhutan"], 480)
    rooms = {"1": 45, "2": 90, "3": 50, "4+": 15}
    assert sum(rooms.values()) == 200 and rooms["2"] / 200 * 100 == 45 and rooms["3"] + rooms["4+"] == 65
    rent = {2019: 9000, 2020: 9400, 2021: 10000, 2022: 10900, 2023: 11600, 2024: 12300}
    rises = {y: rent[y] - rent[y - 1] for y in range(2020, 2025)}
    assert max(rises, key=rises.get) == 2022 and sorted(rises.values())[-2] < rises[2022]
    assert round((rent[2024] - rent[2019]) / rent[2019] * 100) == 37 and round((rent[2024] - rent[2019]) / rent[2024] * 100) == 27 and 12 * rent[2023] == 139200
    assert 30 - 20 == 10 and (10 - 4) / ((60 - 30) / 60) == 12
    assert .30 * 40000 == 12000 and isclose(.15 * 360, 54) and isclose((.20 - .10) * 40000, 4000)
    s = sorted([42, 37, 55, 48, 39, 51]); assert (s[2] + s[3]) / 2 == 45 and round(sum(s) / 6, 1) == 45.3
    assert sum([16, 19, 23, 27, 30]) / 5 == 23
    m = Counter([8, 2, 5, 8, 6, 2, 8, 9, 4]); assert m.most_common(1)[0] == (8, 3) and m.most_common(2)[1][1] < 3
    assert 8 * 19 - 7 * 18 == 26 and [a * a - b for a, b in [(5, 3), (4, 6), (7, 9)]] == [22, 10, 40]
    assert 29 - 11 + 1 == 19 and isclose(.45 * 920, 414) and (40 - 26) / 40 * 100 == 35 and isclose(400 / 50 * 3.6, 28.8)
    h = {"P": 5, "Q": 4, "R": 3, "T": 2, "S": 1}
    assert h["Q"] > h["R"] > h["T"] and h["P"] > h["Q"] and h["S"] < h["T"] and sorted(h, key=h.get, reverse=True)[2] == "R"
    assert [ord(c) - 64 for c in "BCEHL"] == [2, 3, 5, 8, 12] and chr(ord("L") + 5) == "Q"
    assert [ord(c) - 64 for c in "ACFJ"] == [1, 3, 6, 10] and [ord(c) - 64 for c in "YWTP"] == [25, 23, 20, 16]
    s1 = [5, 8, 14, 26, 50]; assert [b - a for a, b in zip(s1, s1[1:])] == [3, 6, 12, 24] and 50 + 48 == 98
    s2 = [3, 4, 8, 17, 33]; assert [b - a for a, b in zip(s2, s2[1:])] == [1, 4, 9, 16] and 33 + 25 == 58
    assert [a * b - (a + b) for a, b in [(8, 3), (5, 4), (9, 2), (11, 3)]] == [13, 11, 7, 19]
    assert sorted("TELLATIES") == sorted("SATELLITE")
    assert [round(sqrt(n)) ** 2 == n for n in (121, 169, 225, 290)] == [True, True, True, False]
    days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]; today = (days.index("Tue") + 2) % 7; assert days[today] == "Thu" and days[(today + 1 + 4) % 7] == "Tue"
    assert 6 * 5 * 4 == 120 and (1 - F(2, 3)) * (1 - F(3, 4)) == F(1, 12) and 28 // 7 * 4 == 16 and 28 + 16 == 44
    assert F(25, 100) * 84 == F(1, 5) * 105 == 21 and sqrt(16 ** 2 + 12 ** 2) == 20 and 24 * 60 / 90 == 16
    assert [(2 * k + 1) + k for k in range(1, 6)] == [4, 7, 10, 13, 16]
    assert len(Q) == 100 and all(len(x["opts"]) == 4 and len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 6 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 9
    assert all(x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert sum(("all of the above" in o.lower() or "none of the above" in o.lower()) for x in Q for o in x["opts"]) <= 2


check_batch48()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

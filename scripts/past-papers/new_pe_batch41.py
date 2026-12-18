# PE batch 41 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on an APPLICATION
# LETTER for leave (ཞུ་ཡིག), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# Follows the PE audit lessons of 17 Dec 2026 (docs/PE_AUDIT_2026-12-17.md).
# DI (FORESTS AND PROTECTED AREAS): the national-park area bar chart (DoFPS park figures: Wangchuck Centennial 4,914 km2,
# Jigme Dorji 4,316, Jigme Singye Wangchuck 1,730, Royal Manas 1,057) and the protected-area table (DoFPS, Forest Facts and
# Figures 2019: protected areas 43.41% of the country, biological corridors 8.03%, whole network 51.44% = 19,750.10 km2;
# 5 national parks, 4 wildlife sanctuaries, 1 strict nature reserve, as also listed by Protected Planet 2024; Bhutan
# 38,394 km2) use REAL published figures, each with its source named; all other charts are illustrative.
#   Sources (checked 18 Dec 2026 from web-search extracts; the official sites could not be opened from the session):
#   - DoFPS, "Forest Facts and Figures 2019" (April 2020), https://www.dofps.gov.bt/download/2204/
#   - Protected Planet, "Bhutan" (2024), https://protectedplanet.net/country/BTN
#   - Wangchuck Centennial NP 4,914 km2 (Bhutan Biodiversity Clearing House, https://bt.chm-cbd.net/dz/node/621);
#     Jigme Dorji NP 4,316 km2 and Jigme Singye Wangchuck NP 1,730 km2 (Wikipedia, "National parks of Bhutan",
#     https://en.wikipedia.org/wiki/National_parks_of_Bhutan); Royal Manas NP 1,057 km2 (DoFPS, as in batch 40).
# English passage facts (the takin), checked 18 Dec 2026:
#   - Bhutan takin Budorcas taxicolor whitei, local name drong gimtse, Bhutan's national animal; fully protected under
#     Schedule I of the Forest and Nature Conservation Act 1995; Vulnerable on the IUCN Red List (Wikipedia, "Bhutan takin",
#     https://en.wikipedia.org/wiki/Bhutan_takin; Journal of Threatened Taxa 8(14), 2016,
#     https://threatenedtaxa.org/index.php/JoTT/article/download/2925/3860).
#   - Seasonal movement: high meadows in summer, lower forests in winter (Wikipedia, "Takin", https://en.wikipedia.org/wiki/Takin).
#   - Motithang Takin Preserve, Thimphu: once a mini-zoo; the freed takins would not leave and wandered Thimphu's streets
#     looking for food for weeks, so the forest was fenced as a preserve; also sambar and barking deer (Wikipedia,
#     "Motithang Takin Preserve", https://en.wikipedia.org/wiki/Motithang_Takin_Preserve; Lonely Planet,
#     https://www.lonelyplanet.com/points-of-interest/motithang-takin-preserve/449029).
#   - Chosen for its link with Bhutan's religious history and mythology (the Drukpa Kunley legend). The declaration year
#     is left out on purpose: sources disagree (1985 / 2005).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); pages cited in each explanation.
#   Thimphu is spelt ཐིམ་ཕུག as both books do (Grammar pp. 13, 199 ff.).
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-41"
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
           "Bhutan’s national animal, the takin (Budorcas taxicolor whitei), is known locally as drong gimtse. It is a heavy, "
           "shaggy-coated animal of the high mountains. In summer, herds graze on alpine meadows; as the weather turns cold, "
           "they move down to lower forests, where they feed on leaves and grasses.\n\n"
           "The takin was chosen as the national animal because it is closely linked with Bhutan’s religious history and "
           "mythology: a well-known story credits the fifteenth-century saint Drukpa Kunley with creating it. The animal is also "
           "uncommon. It is listed as vulnerable on the IUCN Red List, and in Bhutan it is fully protected under Schedule I of "
           "the Forest and Nature Conservation Act of 1995.\n\n"
           "Visitors to Thimphu can see takins at the Motithang Takin Preserve. The site was once a small zoo. When the animals "
           "were set free, they did not return to the wild but wandered the streets of the capital for weeks looking for food. "
           "The forested hillside was therefore fenced off as a preserve, where the takins now live alongside a few sambar and "
           "barking deer.\n\n")
PQ = [
    ("According to the passage, why was the takin chosen as Bhutan’s national animal?",
     ["Because it is closely linked with Bhutan’s religious history and mythology", "Because it is the largest animal in Bhutan", "Because it lives only in Thimphu", "Because it was the first animal kept in a zoo"], 0,
     "“The takin was chosen as the national animal because it is closely linked with Bhutan’s religious history and mythology.”"),
    ("Where do takin herds go when the weather turns cold?", ["Down to lower forests", "Up to the alpine meadows", "Into the streets of Thimphu", "Across the border to India"], 0,
     "“As the weather turns cold, they move down to lower forests.”"),
    ("Under which law is the takin fully protected in Bhutan?", ["The Forest and Nature Conservation Act of 1995", "The IUCN Red List", "The Motithang Preserve Rules", "The Constitution of 1995"], 0,
     "“In Bhutan it is fully protected under Schedule I of the Forest and Nature Conservation Act of 1995.” The IUCN Red List is a list of threatened species, not a Bhutanese law."),
    ("Why was the hillside at Motithang fenced off as a preserve?", ["The freed takins did not go back to the wild and wandered the streets looking for food", "Sambar and barking deer were attacking the takins", "Tourists wanted to feed the takins in a zoo", "The takins were damaging farmers’ crops in the meadows"], 0,
     "When the animals were set free, they “did not return to the wild but wandered the streets of the capital for weeks looking for food. The forested hillside was therefore fenced off as a preserve.”"),
    ("In the second paragraph, “a well-known story credits the fifteenth-century saint Drukpa Kunley with creating it” means that the story", ["says Drukpa Kunley created it", "pays money to Drukpa Kunley", "doubts that Drukpa Kunley existed", "says the takin created Drukpa Kunley"], 0,
     "To credit someone with something is to say that he or she did it or is responsible for it."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (1, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b41-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "foundation", FILL + "If it rains tomorrow, the trek to the lake ______ cancelled.", ["will be", "would have been", "had been", "was being"], 0,
    "A real future condition (If + present) takes “will” in the main clause: “will be cancelled”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "The forest guard asked us where ______.", ["we were going", "were we going", "are we going", "did we go"], 0,
    "In a reported question the subject comes before the verb (no question order), and the tense moves back after “asked”: “where we were going”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Dechen is very good ______ identifying birds by their calls.", ["at", "on", "for", "of"], 0,
    "The adjective “good” (meaning skilful) is followed by “at”: good at identifying.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The rangers prevented the poachers ______ entering the park.", ["from", "to", "of", "with"], 0,
    "The pattern is “prevent someone from doing something”.")
add(ENG, "Grammar", "standard", FILL + "The trees ______ by the students in 2010 are now taller than the school.", ["planted", "planting", "were planted", "have planted"], 0,
    "The past participle “planted” shortens the passive clause “that were planted”; “were planted” alone would give the sentence two main verbs.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “prey” and “pray”?",
    ["Prey is an animal hunted by another for food; to pray is to speak to God or a deity.", "Pray is an animal hunted for food; prey is a kind of prayer flag.", "Both mean to hunt.", "Both mean to ask politely."], 0,
    "The eagle caught its prey; the family went to the temple to pray.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “camouflage” is correct?",
    ["The snow leopard’s spotted coat is good camouflage among the grey rocks.", "We camouflaged our lunch quickly because we were hungry.", "The camouflage of the river was very loud.", "She camouflages to school every morning by bus."], 0,
    "Camouflage is colouring or covering that helps an animal or thing blend into its surroundings.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “endemic” mean when it is used of a plant or animal?", ["Found naturally only in one particular area", "Kept in a zoo", "Dying out very quickly", "Able to live both in water and on land"], 0,
    "An endemic species occurs naturally only in a particular region; living both in water and on land is “amphibious”.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "Hunting is ______ in all national parks; anyone caught is fined.", ["prohibited", "promoted", "permitted", "preferred"], 0,
    "Prohibited means forbidden by law; the second half of the sentence (a fine) shows hunting is not allowed.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a place where wild animals are protected and can live safely”.", ["Sanctuary", "Aquarium", "Orchard", "Kennel"], 0,
    "A sanctuary protects wild animals; an aquarium keeps fish in tanks; an orchard is a field of fruit trees; a kennel is a shelter for dogs.")

for sent, right, wrong, exp in [
    ("Young takin calves are VULNERABLE to attack by leopards.", "open to harm", ["used", "close", "angry"], "Vulnerable means easily hurt or attacked."),
    ("Killing a protected animal is a GRAVE offence in Bhutan.", "serious", ["minor", "common", "recent"], "Grave (adjective) means very serious."),
    ("The valley is covered with LUSH grass in summer.", "thick and healthy", ["dry", "short", "yellow"], "Lush describes plants growing thickly and healthily."),
    ("The herd moved to lower slopes when grass became SPARSE.", "thinly scattered", ["plentiful", "fresh", "frozen"], "Sparse means small in number or amount and thinly spread."),
    ("The rangers MONITOR the health of the animals every week.", "watch and check", ["cure", "ignore", "feed"], "To monitor is to observe and check something regularly."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("captive", "free", ["caged", "confined", "imprisoned"], "A captive animal is kept shut in; its opposite is free."),
    ("conserve", "waste", ["preserve", "protect", "save"], "To conserve is to use carefully and keep; to waste is to use carelessly."),
    ("dwindle", "grow", ["shrink", "decline", "fade"], "To dwindle is to become gradually smaller; to grow is to become larger."),
    ("vanish", "appear", ["disappear", "fade", "depart"], "To vanish is to disappear suddenly; to appear is to come into view."),
    ("domestic", "wild", ["tame", "household", "pet"], "A domestic animal lives with people; a wild animal lives in nature."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("captive", "vanish") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 43 trees, a blue pine is 18th from the left. What is its position from the right?", ["26th", "25th", "27th", "24th"], 0,
    "43 − 18 + 1 = 26th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Of five rangers, Phuntsho is taller than Kinley, Kinley is taller than Dechen, Tandin is shorter than Dechen and Sonam is taller than Phuntsho. Who is the second shortest?",
    ["Dechen", "Kinley", "Tandin", "Phuntsho"], 0,
    "Tallest to shortest: Sonam, Phuntsho, Kinley, Dechen, Tandin. The second shortest is Dechen.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 65% of 340?", ["221", "204", "238", "211"], 0,
    "0.65 × 340 = 221.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "A herd of 80 takins grew by 15% in one year. How many takins are in the herd now?", ["92", "95", "88", "96"], 0,
    "15% of 80 = 12; 80 + 12 = 92.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n11, 12, 15, 20, 27, ?", ["36", "34", "35", "38"], 0,
    "The differences are 1, 3, 5, 7 (odd numbers), so the next difference is 9: 27 + 9 = 36.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n120, 117, 111, 102, 90, ?", ["75", "78", "72", "80"], 0,
    "The amounts taken away are 3, 6, 9, 12, so next 15: 90 − 15 = 75.", parent=(2010, "Which number comes next in the series?"))
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nA  C  F  J  O  ?", ["U", "T", "V", "S"], 0,
    "The gaps are +2, +3, +4, +5, so next +6. O (15) + 6 = U (21).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number patterns", "advanced", "If:\n8, 3 = 55\n7, 5 = 24\n6, 1 = 35\nthen 10, 6 = ?", ["64", "136", "16", "4"], 0,
    "Rule: square the first number and subtract the square of the second. 64 − 9 = 55, 49 − 25 = 24, 36 − 1 = 35, so 100 − 36 = 64.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nFoal is to horse as calf is to:", ["Cow", "Sheep", "Goat", "Hen"], 0,
    "A foal is a young horse; a calf is a young cow. (A young sheep is a lamb, a young goat a kid, a young hen a chick.)", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nOrnithologist is to birds as entomologist is to:", ["Insects", "Words", "Fish", "Stars"], 0,
    "An ornithologist studies birds; an entomologist studies insects.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters RCHBI, you get the name of a(n):", ["Tree", "Fish", "Insect", "Fruit"], 0,
    "RCHBI unscrambles to BIRCH, a tree.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which number is the odd one out: 14, 28, 56, 90?", ["90", "14", "28", "56"], 0,
    "14, 28 and 56 are multiples of 7 (each is double the one before); 90 is not a multiple of 7.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All takins are herbivores. Some herbivores live in Bhutan.\n\nConclusions:\nI. All takins live in Bhutan.\nII. Some herbivores are takins.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "Since every takin is a herbivore, some herbivores are takins, so II follows. The herbivores that live in Bhutan need not include the takins, so I does not follow.")
add(A, "Logical puzzles", "standard", "If the day after tomorrow is Saturday, what day was the day before yesterday?", ["Tuesday", "Wednesday", "Monday", "Sunday"], 0,
    "The day after tomorrow is Saturday, so today is Thursday; the day before yesterday was Tuesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many different patrol teams of 2 rangers can be chosen from 5 rangers?", ["10", "20", "25", "5"], 0,
    "5 × 4 ÷ 2 = 10 (the order of the two rangers does not matter).", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "A forest guard patrolled 2/5 of a trail in the morning and 1/3 of it in the afternoon. What fraction of the trail is still left?", ["4/15", "3/8", "11/15", "1/5"], 0,
    "2/5 + 1/3 = 6/15 + 5/15 = 11/15; 1 − 11/15 = 4/15.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "In a preserve, the ratio of takins to sambar is 5 : 3. If there are 15 takins, how many sambar are there?", ["9", "12", "25", "6"], 0,
    "5 parts = 15, so 1 part = 3; sambar = 3 × 3 = 9.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 5/12\nColumn B: 0.42", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "5/12 = 0.4166…, which is less than 0.42.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A ranger walks 15 km north and then 8 km east. How far is he from his starting point in a straight line?", ["17 km", "23 km", "7 km", "19 km"], 0,
    "√(15² + 8²) = √(225 + 64) = √289 = 17 km.", parent=(2010, "Which two statements are needed"))
add(A, "Directions", "foundation", "Pema faces west. She turns 90° anticlockwise and then 270° clockwise. Which direction is she facing now?", ["East", "West", "North", "South"], 0,
    "West turned 90° anticlockwise is south; turning 270° clockwise from south passes west and north and ends facing east.")
add(A, "Time and calendars", "foundation", "A trek starts at 7:45 a.m. and ends at 3:20 p.m. on the same day. How long does it last?", ["7 h 35 min", "8 h 25 min", "7 h 25 min", "8 h 35 min"], 0,
    "7:45 a.m. to 3:45 p.m. is 8 hours; 3:20 is 25 minutes earlier: 8 h − 25 min = 7 h 35 min.", parent=(2010, "I am a time of the day"))
add(A, "Time and calendars", "standard", "If 5 September is a Thursday, what day of the week is 5 October of the same year?", ["Saturday", "Friday", "Sunday", "Thursday"], 0,
    "September has 30 days, so 5 October is 30 days after 5 September: 4 weeks and 2 days. Thursday + 2 days = Saturday.")
add(A, "General awareness", "standard", "What does the IUCN Red List record?", ["How threatened plant and animal species are with extinction", "The national animals of every country", "The world’s largest national parks", "The countries with the most forest"], 0,
    "The IUCN Red List of Threatened Species gives each assessed species a category such as Least Concern, Vulnerable, Endangered or Critically Endangered.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "standard", "In Bhutan’s protected-area network, what is a “biological corridor”?", ["A strip of natural habitat that links protected areas so that animals can move between them", "A road built for tourists inside a national park", "A fenced zoo for injured animals", "A river used to carry timber"], 0,
    "Biological corridors connect Bhutan’s national parks and sanctuaries so that wildlife such as tigers can move between them (Department of Forests and Park Services).",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a square pattern of dots. How many dots will Figure 5 have?",
    ["36", "30", "35", "32"], 0,
    "4, 9, 16, 25: Figure n is a square with n + 1 dots on each side, so Figure 5 has 6 × 6 = 36 dots.", image="/papers/soma/b41-dots.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: Department of Forests and Park Services) and answer the question.\n\n"
IMG = "/papers/soma/b41-parks.png"
SRC = " Source: Department of Forests and Park Services (DoFPS), national park areas."
add(DI, "Bar charts", "foundation", G + "By how many square kilometres is Wangchuck Centennial National Park larger than Royal Manas National Park?", ["3,857 km²", "3,184 km²", "3,957 km²", "598 km²"], 0, "4,914 − 1,057 = 3,857 km²." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What is the total area of the four national parks shown?", ["12,017 km²", "11,017 km²", "12,117 km²", "10,960 km²"], 0, "4,914 + 4,316 + 1,730 + 1,057 = 12,017 km²." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Jigme Dorji National Park is about how many times as large as Royal Manas National Park?", ["About 4 times", "About 3 times", "About 5 times", "About 2 times"], 0, "4,316 ÷ 1,057 ≈ 4.1, about 4 times." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", G + "Bhutan’s total area is 38,394 km². About what percentage of the country does Wangchuck Centennial National Park cover?", ["About 13%", "About 11%", "About 18%", "About 26%"], 0, "4,914 ÷ 38,394 × 100 ≈ 12.8%, about 13%." + SRC, image=IMG)
T = ("Study the table (real figures; source: Department of Forests and Park Services, Forest Facts and Figures 2019) and answer the question.\n\n"
     "Bhutan’s protected-area network\n\n| Item | Figure |\n|---|---|\n| Total area of Bhutan | 38,394 km² |\n| National parks | 5 |\n"
     "| Wildlife sanctuaries | 4 |\n| Strict nature reserve | 1 |\n| Protected areas (share of the country) | 43.41% |\n"
     "| Biological corridors (share of the country) | 8.03% |\n| Whole network (share of the country) | 51.44% |\n\n")
SRC = " Source: Department of Forests and Park Services (DoFPS), Forest Facts and Figures 2019."
add(DI, "Tables", "foundation", T + "What percentage of Bhutan lies outside the protected-area network?", ["48.56%", "56.59%", "51.44%", "91.97%"], 0, "100 − 51.44 = 48.56%." + SRC)
add(DI, "Tables", "standard", T + "About how many square kilometres do the biological corridors cover?", ["About 3,083 km²", "About 16,667 km²", "About 803 km²", "About 3,840 km²"], 0, "8.03% of 38,394 = 0.0803 × 38,394 ≈ 3,083 km²." + SRC)
add(DI, "Tables", "standard", T + "The share of the country in protected areas is about how many times the share in biological corridors?", ["About 5.4 times", "About 4.4 times", "About 6.4 times", "About 3.5 times"], 0, "43.41 ÷ 8.03 ≈ 5.41, about 5.4 times." + SRC)
add(DI, "Tables", "foundation", T + "What fraction of Bhutan’s 10 protected areas are wildlife sanctuaries?", ["2/5", "1/2", "1/10", "4/5"], 0, "5 + 4 + 1 = 10 protected areas; 4 of them are wildlife sanctuaries: 4/10 = 2/5." + SRC)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b41-saplings.png"
add(DI, "Line charts", "foundation", L + "In which year did the club plant fewer saplings than in the year before?", ["2022", "2021", "2023", "2025"], 0, "Only 2022 (1,350) is lower than the year before (1,500 in 2021).", image=IMG)
add(DI, "Line charts", "foundation", L + "How many saplings did the club plant in all six years together?", ["10,350", "9,350", "10,850", "12,350"], 0, "1,200 + 1,500 + 1,350 + 1,800 + 2,100 + 2,400 = 10,350.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did the number of saplings planted rise from 2020 to 2025?", ["100%", "50%", "120%", "200%"], 0, "(2,400 − 1,200) ÷ 1,200 × 100 = 100%.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two years was the largest rise?", ["2022 and 2023", "2020 and 2021", "2023 and 2024", "2024 and 2025"], 0, "Rises: 300 (2020–21), −150 (2021–22), 450 (2022–23), 300 (2023–24), 300 (2024–25). The largest is 2022–23.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average number of saplings planted per year?", ["1,725", "1,800", "1,650", "2,070"], 0, "10,350 ÷ 6 = 1,725.", image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b41-birds.png"
add(DI, "Bar charts", "foundation", B + "On how many mornings were more than 60 birds counted?", ["3", "2", "4", "5"], 0, "Monday (64), Wednesday (72) and Friday (80): 3 mornings.", image=IMG)
add(DI, "Bar charts", "standard", B + "About what percentage more birds were counted on Friday than on Tuesday?", ["About 67%", "40%", "32%", "60%"], 0, "(80 − 48) ÷ 48 × 100 ≈ 66.7%, about 67%.", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b41-trees.png"
add(DI, "Pie charts", "foundation", P + "How many oak trees are there in the forest?", ["450", "360", "540", "250"], 0, "25% of 1,800 = 450.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the “Rhododendron” slice make?", ["54°", "15°", "45°", "60°"], 0, "15% of 360° = 54°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How many more blue pines than firs are there?", ["504", "720", "216", "28"], 0, "40% − 12% = 28%; 28% of 1,800 = 504.", image=IMG)
DT = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b41-patrol.png"
add(DI, "Distance–time graphs", "foundation", DT + "During which period was the ranger resting?", ["From 2 to 3 hours", "From 0 to 2 hours", "From 3 to 5 hours", "He never rested"], 0, "The line is flat (distance stays at 8 km) from 2 to 3 hours.", image=IMG)
add(DI, "Distance–time graphs", "standard", DT + "What was the ranger’s average speed for the whole 5 hours?", ["2.8 km/h", "3.5 km/h", "4 km/h", "4.7 km/h"], 0, "Total distance 14 km ÷ 5 h = 2.8 km/h (the rest hour counts in the total time).", image=IMG)
add(DI, "Statistics basics", "standard", "What is the median of 14, 9, 22, 17, 11, 20 and 8?", ["14", "17", "11", "15"], 0,
    "In order: 8, 9, 11, 14, 17, 20, 22. The middle (4th) value is 14.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mode of 6, 9, 4, 9, 7, 4, 9, 5?", ["9", "4", "7", "6"], 0,
    "9 appears three times, more often than any other value.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average age of 4 forest guards is 30 years. When a fifth guard joins, the average becomes 32 years. How old is the new guard?", ["40", "32", "34", "36"], 0,
    "5 × 32 − 4 × 30 = 160 − 120 = 40 years.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the number of takins in a herd changed every year from 2015 to 2024?", ["Line graph", "Pie chart", "Scatter graph", "Distance–time graph"], 0,
    "A change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nThe same rule links the three numbers in every row of the grid. What number should take the place of the question mark in the last row?", ["30", "28", "24", "34"], 0,
    "Multiply the first two numbers and add the first: 2 × 5 + 2 = 12, 4 × 3 + 4 = 16, so 6 × 4 + 6 = 30.", image="/papers/soma/b41-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (an APPLICATION LETTER asking the head of an office for 7 days' leave to look after a sick
# father), 5 synonyms, 5 antonyms, 5 word usage (honorific / plain), 5 grammar and spelling. Key words: ཞུ་ཡིག application
# (Dictionary p. 814), ངལ་གསོ leave (p. 205), ལས་ཁུངས office (p. 954), འགོ་དཔོན officer, boss (p. 155), སྨན་ཁང hospital
# (p. 714), ཨ་པ father (p. 1082), བལྟ look after (p. 345), ཆ་རོགས colleague (p. 243), ན་བ to be ill (p. 477).
# A Dzongkha speaker must check every item before publishing.
DZP = ("ཞུ་ཡིག་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the application and answer the question.)\n\n"
       "ཞུ་ཡིག\n"
       "གུས་ཞབས་ ལས་ཁུངས་ཀྱི་ འགོ་དཔོན་ལུ།\n"
       "ང་ ཆོས་སྒྲོན་ཟེར་མི་ ལས་ཁུངས་འདི་ནང་ ལཱ་འབད་མི་ཅིག་ཨིན། ང་གི་ ཨ་པ་ ན་སྟེ་ ཐིམ་ཕུག་གི་ སྨན་ཁང་ནང་ ཡོདཔ་ལས་ "
       "ཁོ་ལུ་ བལྟ་ནི་གི་དོན་ལུ་ ཟླ་ ༤ པའི་ ཚེས་ ༡༢ ལས་ ཉིནམ་ ༧ གི་ ངལ་གསོ་ གནང་གནང་ ཟེར་ ཞུ་ནི་ཨིན། "
       "ང་ མེད་པའི་སྐབས་ ང་གི་ ལཱ་ཚུ་ ཆ་རོགས་ ཀུན་བཟང་གིས་ འབད་འོང་།\n"
       "ཞུ་ཡིག་ཕུལ་མི། ཆོས་སྒྲོན།\n\n")
DK = " (Words: DDC Dzongkha-English Dictionary — ཞུ་ཡིག p. 814, ངལ་གསོ p. 205, ལས་ཁུངས p. 954, འགོ་དཔོན p. 155, སྨན་ཁང p. 714, ཨ་པ p. 1082, ཆ་རོགས p. 243.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཞུ་ཡིག་འདི་ ག་ལུ་ བྲིས་ཡི་ག?", "To whom was this application written?", ["ལས་ཁུངས་ཀྱི་འགོ་དཔོན", "ཨ་པ", "ཆ་རོགས་ཀུན་བཟང", "སྨན་པ"], 0,
     "It is addressed to the head of the office (གུས་ཞབས་ ལས་ཁུངས་ཀྱི་ འགོ་དཔོན་ལུ).", "foundation"),
    ("ཆོས་སྒྲོན་གྱི་ ཨ་པ་ ག་ཏེ་ ཡོད་ག?", "Where is Chödron's father?", ["ཐིམ་ཕུག་གི་སྨན་ཁང་ནང", "ཁྱིམ་ནང", "ལས་ཁུངས་ནང", "སློབ་གྲྭ་ནང"], 0,
     "Her father is ill in the hospital in Thimphu (ཐིམ་ཕུག་གི་ སྨན་ཁང་ནང).", "foundation"),
    ("ཆོས་སྒྲོན་གྱིས་ ཉིནམ་ ག་དེམ་ཅིག་གི་ ངལ་གསོ་ ཞུ་ཡི་ག?", "For how many days of leave did Chödron ask?", ["༧", "༤", "༡༢", "༥"], 0,
     "She asked for seven days (ཉིནམ་ ༧) of leave; ༤ is the month and ༡༢ the date on which the leave starts.", "standard"),
    ("ཆོས་སྒྲོན་ མེད་པའི་སྐབས་ མོ་གི་ ལཱ་ཚུ་ ག་གིས་ འབད་འོང་ག?", "Who will do Chödron's work while she is away?", ["ཆ་རོགས་ཀུན་བཟང", "ལས་ཁུངས་ཀྱི་འགོ་དཔོན", "ཨ་པ", "སྨན་པ"], 0,
     "Her colleague Kunzang (ཆ་རོགས་ ཀུན་བཟང) will do her work.", "foundation"),
    ("ཆོས་སྒྲོན་གྱིས་ ངལ་གསོ་ ག་ཅི་སྦེ་ ཞུ་ཡི་ག?", "Why did Chödron ask for leave?", ["ན་མི་ ཨ་པ་ལུ་ བལྟ་ནི་གི་དོན་ལུ", "ལྟ་བཤལ་ལུ་ འགྱོ་ནི་གི་དོན་ལུ", "སློབ་གྲྭ་ལུ་ འགྱོ་ནི་གི་དོན་ལུ", "ལས་ཁུངས་ གསརཔ་ལུ་ འགྱོ་ནི་གི་དོན་ལུ"], 0,
     "To look after her sick father (ཨ་པ་ ན་སྟེ ... ཁོ་ལུ་ བལྟ་ནི་གི་དོན་ལུ). བལྟ 'look after', Dictionary p. 345; ན་མི 'sick person', p. 477.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + DK, passage="soma-b41-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("འུག་པ", "སྲིན་བྱ", ["བྱ་རོག", "ཁྲུང་ཁྲུང", "བྱ་རྒོད"], "owl (the other options are raven, crane and vulture, pp. 609, 89, 607)", "859 and 1030"),
    ("རབས་ཆད", "རྒྱུན་ཆད", ["ཞབས་ཏོག", "དཀར་ཆག", "ཡིག་ཚང"], "discontinuation, extinction", "913 and 183"),
    ("འགུལ་སྐྱོད", "གཡོ་འགུལ", ["དྲི་བ", "ཟམ", "ལམ"], "movement, motion", "154 and 896"),
    ("ཡར་འཕུལ", "ཡར་སྤེལ", ["ཉིམ", "རི", "མེ"], "boost, promote", 875),
    ("སྤུན་ཆ", "སྤུན་ཟླ", ["ཟླ་བ", "སྔ་དྲོ", "ཕྱི་རུ"], "sibling, cousin", 539),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁྱིམ་གྱི་ གདོང་ཁ་ལུ་ ཤིང་ ཡོད། ______ ལུ་ ཆུ་ ཡོད།\n\n(Fill the blank with the opposite: “In FRONT of the house there is a tree. ___ it there is water.”)",
    ["རྒྱབ་ཁ", "གདོང་ཁ", "སྣང་བ", "ཡར་འཕུལ"], 0, "The opposite of གདོང་ཁ (front) is རྒྱབ་ཁ (back, behind). Source: DDC Dzongkha-English Dictionary, pp. 432 and 172 (marked OPP); ཁྱིམ house p. 79, ཤིང tree p. 980.")
for w, o, wrong, en, pg in [
    ("ལྟོགས་པ", "འགྲང", ["ཟླ་བ", "ཉིམ", "སྔ་དྲོ"], "be hungry / be fully fed", "338 and 159"),
    ("མུན་པ", "སྣང་བ", ["ཟམ", "ཞབས་ཏོག", "དཀར་ཆག"], "darkness / light, sight", "691 and 519"),
    ("བསྟོད་པ", "སྨད་པ", ["ལན་གསལ", "ཟམ", "རི"], "praise / disgrace, humiliation", "347 and 714"),
    ("མར་ཉམས", "ཡར་འཕེལ", ["ཡིག་ཚང", "དཀར་ཆག", "མེ"], "decline / progress, improvement", "671 and 875"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, pp. {pg} (marked OPP).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ ཚུ་ ཐིམ་ཕུག་ལུ་ཨིན།", "The lama's ___ (assistants) are in Thimphu.", ["ཕྱག་རོགས", "ལས་རོགས", "ལཱ་འགན", "ཨའི"],
     "For a lama the honorific of ལས་རོགས (assistant, helper) is ཕྱག་རོགས. Source: DDC Dzongkha-English Dictionary, p. 957."),
    ("ང་གི་ ______ ཚུ་ ཐིམ་ཕུག་ལུ་ཨིན།", "My ___ (assistants) are in Thimphu.", ["ལས་རོགས", "ཕྱག་རོགས", "ཕྱག་འགན", "ཡུམ"],
     "Honorific words are not used for oneself, so the plain word ལས་རོགས is correct. Source: DDC Dzongkha-English Dictionary, p. 957."),
    ("བླམ་ལུ་ ______ མང་པོ་ཡོད།", "The lama has many ___ (duties).", ["ཕྱག་འགན", "ལཱ་འགན", "ལས་རོགས", "ཨའི"],
     "For a lama the honorific of ལཱ་འགན (duty, assignment) is ཕྱག་འགན. Source: DDC Dzongkha-English Dictionary, p. 938 (also p. 152)."),
    ("ང་ལུ་ ______ མང་པོ་ཡོད།", "I have many ___ (duties).", ["ལཱ་འགན", "ཕྱག་འགན", "ཕྱག་རོགས", "ཡུམ"],
     "Honorific words are not used for oneself, so the plain word ལཱ་འགན is correct. Source: DDC Dzongkha-English Dictionary, p. 938."),
    ("ང་གི་ ______ ཁྱིམ་ནང་ཡོད།", "My ___ (mother) is at home.", ["ཨའི", "ཡུམ", "ཕྱག་འགན", "ལས་རོགས"],
     "ཡུམ is the honorific word for mother; for one's own mother the plain word ཨའི is used. Source: DDC Dzongkha-English Dictionary, pp. 1089 and 886."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཞུ་ཡིག་______་ནང་ ཚེས་ བྲིས་ཡོད།\n\n(Choose the correct genitive particle: “The date is written in the application.”)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ཞུ་ཡིག” ends in ག, so: ཞུ་ཡིག་གི་ནང་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབསོད་ནམས་______་ ཞུ་ཡིག་ ཕུལ་ཡི།\n\n(Choose the correct ergative particle: “Sonam submitted an application.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: ཀྱིས after ད, བ and ས. “བསོད་ནམས” ends in ས, so: བསོད་ནམས་ཀྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nའགོ་དཔོན་______་ ངལ་གསོ་ གནང་ཡི།\n\n(Choose the correct ergative particle: “The officer granted the leave.”)",
    ["གྱིས", "ཀྱིས", "གིས", "ཡིས"], 0, "The ergative particle is written གྱིས after ན, མ, ར and ལ. “འགོ་དཔོན” ends in ན, so: འགོ་དཔོན་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “worker, employee” is correct?)", ["ལས་བྱེད", "ལས་བྱད", "ལས་བེད", "ལེས་བྱེད"], 0,
    "Worker, employee is spelt ལས་བྱེད. Source: DDC Dzongkha-English Dictionary, p. 955.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “forest” is correct?)", ["ནགས་ཚལ", "ནག་ཚལ", "ནགས་ཚེལ", "ནགས་ཆལ"], 0,
    "Forest is spelt ནགས་ཚལ. Source: DDC Dzongkha-English Dictionary, p. 480.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch41():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose, sqrt, comb
    pk = {"WCNP": 4914, "JDNP": 4316, "JSWNP": 1730, "RMNP": 1057}  # REAL (DoFPS park areas)
    area = 38394  # REAL (km2, DoFPS / NSB)
    assert pk["WCNP"] - pk["RMNP"] == 3857 and sum(pk.values()) == 12017 and round(pk["JDNP"] / pk["RMNP"]) == 4
    assert round(pk["WCNP"] / area * 100) == 13 and round(pk["WCNP"] / area * 100, 1) == 12.8
    pa, bc, net = 43.41, 8.03, 51.44  # REAL (DoFPS Forest Facts and Figures 2019)
    assert isclose(pa + bc, net) and isclose(100 - net, 48.56) and round(bc / 100 * area) == 3083 and round(pa / bc, 1) == 5.4
    assert abs(net / 100 * area - 19750.10) < 1 and F(4, 5 + 4 + 1) == F(2, 5)
    sp = {2020: 1200, 2021: 1500, 2022: 1350, 2023: 1800, 2024: 2100, 2025: 2400}
    rises = {y: sp[y] - sp[y - 1] for y in range(2021, 2026)}
    assert [y for y in rises if rises[y] < 0] == [2022] and max(rises, key=rises.get) == 2023 and sorted(rises.values()).count(450) == 1
    assert sum(sp.values()) == 10350 and (sp[2025] - sp[2020]) / sp[2020] * 100 == 100 and sum(sp.values()) / 6 == 1725
    bd = {"Mon": 64, "Tue": 48, "Wed": 72, "Thu": 56, "Fri": 80}
    assert sum(v > 60 for v in bd.values()) == 3 and round((bd["Fri"] - bd["Tue"]) / bd["Tue"] * 100) == 67
    assert 1800 * 25 // 100 == 450 and 360 * 15 / 100 == 54 and 1800 * (40 - 12) // 100 == 504 and 40 + 25 + 15 + 12 + 8 == 100
    assert 14 / 5 == 2.8
    s = sorted([14, 9, 22, 17, 11, 20, 8]); assert s[3] == 14
    m = [6, 9, 4, 9, 7, 4, 9, 5]; assert Counter(m).most_common(1)[0] == (9, 3) and 5 * 32 - 4 * 30 == 40
    assert [a * b + a for a, b in [(2, 5), (4, 3), (6, 4)]] == [12, 16, 30]
    assert [(n + 1) ** 2 for n in range(1, 6)] == [4, 9, 16, 25, 36]
    assert 43 - 18 + 1 == 26 and isclose(.65 * 340, 221) and 80 * 115 // 100 == 92
    assert [11 + k * k for k in range(6)] == [11, 12, 15, 20, 27, 36] and [120, 117, 111, 102, 90, 75] == [120 - 3 * k * (k + 1) // 2 for k in range(6)]
    assert [ord(c) - 64 for c in "ACFJO"] == [1, 3, 6, 10, 15] and chr(64 + 21) == "U"
    assert [a * a - b * b for a, b in [(8, 3), (7, 5), (6, 1), (10, 6)]] == [55, 24, 35, 64]
    assert sorted("RCHBI") == sorted("BIRCH") and [x % 7 for x in (14, 28, 56, 90)] == [0, 0, 0, 6] and comb(5, 2) == 10
    assert 1 - F(2, 5) - F(1, 3) == F(4, 15) and 15 // 5 * 3 == 9 and F(5, 12) < F(42, 100)
    assert sqrt(15 ** 2 + 8 ** 2) == 17 and (15 * 60 + 20) - (7 * 60 + 45) == 7 * 60 + 35
    days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
    assert days[(3 + 30) % 7] == "Saturday" and days[(5 - 2 - 2) % 7] == "Tuesday"  # Thu + 30 days; Sat - 2 = today Thu, Thu - 2 = Tue
    dirs = ["North", "East", "South", "West"]; assert dirs[(3 - 1 + 3) % 4] == "East"
    assert len(Q) == 100 and all(len(x["opts"]) == 4 and len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 6 and di_t["Line charts"] == 5 and di_t["Tables"] == 4 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 8
    assert not any(" a ______" in x["stem"] or " an ______" in x["stem"] for x in Q)
    assert all(x["opts"][x["ans"]] for x in Q)


check_batch41()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

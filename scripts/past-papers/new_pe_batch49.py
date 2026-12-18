# PE batch 49 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a MESSAGE OF
# CONGRATULATIONS (བཀྲ་ཤིས་བདེ་ལེགས་ཀྱི་ འཕྲིན་ཡིག, to a friend who did well in an exam and got a teacher's job),
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI (LIVESTOCK): three items use REAL published figures (founder rule 30 Nov 2026), each with its source named; all other
# charts are illustrative. The official sites (nsb.gov.bt, moal.gov.bt) could not be opened from the session, so the
# figures were taken from web-search extracts of these reports:
#   - Meat production 2023 (MT): pork 1,590; beef 1,475; chicken 1,165; chevon 231; yak meat 142; fish 43; mutton 22.
#     Dairy production 2023 (MT): milk 43,829; butter 1,727; cheese 2,326; chugo 132 (total 48,014).
#     National Statistics Bureau, "Integrated Agriculture and Livestock Census Report (IALC) 2023", https://nsb.gov.bt/?p=13094
#   - 2023 -> 2024: table eggs 85.7 -> 98.2 million (+14.6%); milk 43,828.51 -> 44,038 MT (+0.5%); chicken 1,165.12 ->
#     1,208.23 MT (+3.7%). Ministry of Agriculture and Livestock, "Press Release – Integrated Agriculture and Livestock
#     Census of Bhutan 2025", https://www.moal.gov.bt/?p=8013 (NSB released IALC 2025 on 3 July 2025). The 2023 milk value is
#     printed as 43,829 everywhere in this batch (one value per fact).
#   Batch 36 used the livestock HEAD COUNTS (cattle, goats, pigs, poultry ...); this batch uses livestock PRODUCTS only.
# English passage facts (De-suung), checked 18 Dec 2026 from web-search extracts:
#   - De-suung ("guardians of peace") began in 2011 (first training February 2011) under royal patronage; volunteers
#     (De-suups) are known by their orange uniforms; training builds discipline, teamwork, integrity and respect; De-suups
#     help in disasters, keep order at national events and take part in conservation work.
#     (BBS, "De-Suung: the guardians of peace", https://www.bbs.bt/de-suung-the-guardians-of-peace ; Business Bhutan,
#     "De-Suung: The 21st Century Scout", https://businessbhutan.bt/de-suung-the-21st-century-scout ; training batches of
#     two to five weeks are reported by BBS, e.g. https://www.bbs.bt/fifth-de-suung-training-begins).
#   - De-suung National Service launched 11 November 2020 to engage youth in nation-building; its water-supply projects
#     began in Guma, Punakha, and teach volunteers skills such as laying pipes on steep ground (BBS,
#     https://www.bbs.bt/139593/ ; https://www.bbs.bt/148023 ; https://www.bbs.bt/de-suung-national-service-water-project-begins-in-samdrup-jongkhar).
#   - The programme's motto could not be confirmed from a source, so no question asks about it.
#   - Gyalsung is the mandatory national service for citizens turning 18 (Gyalsung FAQ, https://gyalsung.bt/faq/).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); printed pages cited in each explanation.
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batch 39).
BATCH = "pe-batch-49"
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
           "De-suung, a name that means “guardians of peace”, is a national service programme that began in 2011 under the "
           "patronage of His Majesty the King. Its volunteers, known as De-suups, are easy to spot in their bright orange "
           "uniforms.\n\n"
           "Before they serve, volunteers complete a training course that lasts a few weeks. The course is meant to build "
           "discipline, teamwork, integrity and respect, so that the trainees are ready to help others whenever they are "
           "needed.\n\n"
           "Trained De-suups serve the country in many ways. They assist people during floods, fires and other disasters, "
           "keep order at national events and celebrations, and join efforts to protect the environment.\n\n"
           "In November 2020 the De-suung National Service was launched to involve young people in building the nation. "
           "Under it, teams of De-suups have built water-supply schemes for villages, the first of them in Guma, Punakha. "
           "While working on these schemes, the volunteers also pick up practical skills, such as laying water pipes across "
           "steep slopes.\n\n")
PQ = [
    ("According to the passage, what does the name “De-suung” mean?",
     ["Guardians of peace", "Soldiers of the King", "Friends of nature", "Builders of the nation"], 0,
     "“De-suung, a name that means ‘guardians of peace’ …”"),
    ("When was the De-suung National Service launched?",
     ["In November 2020", "In 2011", "In November 2011", "In 2010"], 0,
     "“In November 2020 the De-suung National Service was launched.” (2011 is when the De-suung programme itself began.)"),
    ("Which of the following is NOT mentioned in the passage as work that De-suups do?",
     ["Teaching in schools", "Helping people during disasters", "Keeping order at national events", "Protecting the environment"], 0,
     "The passage lists disasters, order at national events and protecting the environment; teaching in schools is not mentioned."),
    ("The word “patronage” in the first paragraph most nearly means",
     ["support and protection given by an important person", "a uniform worn on special days", "a payment made to volunteers", "a test taken after training"], 0,
     "Patronage is the support, encouragement or protection given by a powerful or important person; here, by His Majesty the King."),
    ("According to the passage, what do volunteers gain from working on the water-supply schemes?",
     ["Practical skills such as laying pipes across steep slopes", "A monthly salary from the villages", "A place in the army", "Free land in Punakha"], 0,
     "“The volunteers also pick up practical skills, such as laying water pipes across steep slopes.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (3, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b49-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "If I ______ free next month, I would join the volunteer training.", ["were", "am", "will be", "had been"], 0,
    "An unreal present or future condition with “would” in the result takes the past subjunctive: “If I were …”. “Had been” refers to the past and does not fit “next month”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "The volunteers, ______ had trained for weeks, cleared the blocked road in an hour.", ["who", "which", "whom", "whose"], 0,
    "The relative pronoun is the subject of “had trained” and refers to people, so “who” is correct; “which” is for things, “whom” is an object form and “whose” shows possession.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "My cousin has served as a volunteer ______ 2019.", ["since", "for", "ago", "at"], 0,
    "With the present perfect, “since” is used before a point in time (2019); “for” is used before a length of time (for five years).",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "The village headman, as well as the volunteers, ______ praised for the quick rescue.", ["was", "were", "have been", "are"], 0,
    "A phrase beginning “as well as” does not change the subject; the subject is “the village headman” (singular), and the event is past, so “was”.")
add(ENG, "Grammar", "foundation", FILL + "The families who lost their homes were provided ______ blankets and food.", ["with", "by", "of", "at"], 0,
    "The verb “provide” in the passive takes “with” before the things given: “They were provided with blankets.”")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “aid” and “aide”?",
    ["Aid is help or support given to people in need; an aide is a person who assists someone in an important job.", "An aide is food sent after a flood; aid is a minister's helper.", "Both mean a kind of medicine.", "Both mean a meeting of officials."], 0,
    "The flood victims received aid; the minister's aide arranged the meeting.",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “deploy” is correct?",
    ["After the landslide, hundreds of volunteers were deployed to clear the highway.", "She deployed a cup of tea after lunch.", "The deploy of the river was slow.", "He was very deploy after the long walk."], 0,
    "To deploy is to send people or equipment to a place so that they can do a particular job.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “solidarity” mean?", ["Unity and support among people who share an aim", "Living alone without friends", "A hard, solid rock", "A written promise to pay"], 0,
    "Solidarity is the feeling of unity and mutual support within a group. (Being alone is solitude, a different word.)", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "Within hours of the flood, thousands of volunteers had been ______ to help the victims.", ["mobilised", "demolished", "abolished", "polished"], 0,
    "To mobilise people is to bring them together and organise them for a task; demolish means pull down, abolish means end officially, polish means make shiny.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “the ability to understand and share the feelings of another person”.", ["Empathy", "Apathy", "Antipathy", "Telepathy"], 0,
    "Empathy is understanding and sharing another's feelings; apathy is lack of interest, antipathy is strong dislike, telepathy is supposed mind-to-mind communication.")

for sent, right, wrong, exp in [
    ("The volunteers remained STEADFAST in their duty throughout the long night.", "firm and unwavering", ["tired and careless", "doubtful", "noisy"], "Steadfast means firm and not changing in one's loyalty or purpose."),
    ("Kind words from the volunteers brought SOLACE to the families who had lost their homes.", "comfort", ["money", "blame", "fear"], "Solace is comfort in a time of sadness or distress."),
    ("Twenty more trainees were sent to BOLSTER the team at the landslide site.", "strengthen", ["replace", "inspect", "lead"], "To bolster is to support or strengthen."),
    ("Weeks of training together built a strong CAMARADERIE among the trainees.", "friendship and trust", ["rivalry", "tiredness", "boredom"], "Camaraderie is the friendship and mutual trust of people who spend time or work together."),
    ("The INDEFATIGABLE nurse cared for patients for twenty hours without a break.", "tireless", ["untrained", "impatient", "sleepy"], "Indefatigable means never tiring; persistent."),
]:
    add(ENG, "Synonyms", "standard" if "INDEF" not in sent and "CAMAR" not in sent else "advanced", CW + sent, [right] + wrong, 0, exp,
        parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("orderly", "chaotic", ["neat", "tidy", "organised"], "Orderly means arranged neatly or behaving in a calm, organised way; chaotic means in complete confusion."),
    ("conscientious", "negligent", ["careful", "diligent", "thorough"], "Conscientious means careful to do one's work well; negligent means failing to take proper care."),
    ("dauntless", "fearful", ["bold", "brave", "intrepid"], "Dauntless means fearless and determined; fearful means afraid."),
    ("perpetual", "temporary", ["endless", "constant", "eternal"], "Perpetual means lasting for ever or for a very long time; temporary means lasting only for a short time."),
    ("assemble", "disperse", ["gather", "collect", "convene"], "To assemble is to come together; to disperse is to scatter in different directions."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("orderly", "assemble") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "standard", "Five De-suups stand in a line. Choki is at the left end and Lhaden is at the right end. Dawa stands immediately to the right of Choki, and Yeshey stands between Dawa and Rinchen. Who stands in the middle?",
    ["Yeshey", "Rinchen", "Dawa", "Choki"], 0,
    "From the left: Choki, Dawa, then Yeshey and Rinchen in places 3 and 4, then Lhaden. Yeshey is between Dawa and Rinchen, so Yeshey is 3rd: Choki, Dawa, Yeshey, Rinchen, Lhaden. The middle is Yeshey.",
    parent=(2010, "Karma is heavier than Sonam"))
add(A, "Ordering and ranking", "foundation", "In a quiz, Phurba scored more than Kezang but less than Tandin. Sangay scored less than Kezang. Who scored the second highest?",
    ["Phurba", "Tandin", "Kezang", "Sangay"], 0,
    "Highest to lowest: Tandin, Phurba, Kezang, Sangay. The second highest is Phurba.", parent=(2011, "In a horse race"))
add(A, "Percentages", "foundation", "What is 12.5% of 720?", ["90", "72", "84", "96"], 0,
    "12.5% = 1/8, and 720 ÷ 8 = 90.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "Of the 480 trainees in a training batch, 15% are women. How many of the trainees are men?", ["408", "72", "390", "418"], 0,
    "15% of 480 = 72 women, so 480 − 72 = 408 men (85% of 480).", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and work", "standard", "Six volunteers can clear a blocked path in 10 hours. Working at the same rate, how long would 15 volunteers take?", ["4 hours", "25 hours", "5 hours", "6 hours"], 0,
    "The job needs 6 × 10 = 60 volunteer-hours; 60 ÷ 15 = 4 hours.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nH  J  M  Q  ?", ["V", "U", "W", "T"], 0,
    "The gaps are +2, +3, +4, so the next gap is +5: Q (17) + 5 = V (22).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nZB  XD  VF  ?", ["TH", "UH", "TG", "SH"], 0,
    "The first letter moves back two (Z, X, V, T) and the second moves forward two (B, D, F, H): TH.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n10, 13, 11, 14, 12, ?", ["15", "10", "13", "16"], 0,
    "The steps alternate +3 and −2: 10 → 13 → 11 → 14 → 12, so the next step is +3: 12 + 3 = 15.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n4, 12, 36, 108, ?", ["324", "216", "144", "432"], 0,
    "Each term is three times the one before: 108 × 3 = 324.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n4, 5 = 11\n6, 3 = 9\n7, 2 = 5\nthen 9, 5 = ?", ["31", "45", "14", "36"], 0,
    "Rule: multiply the two numbers and subtract their sum. 20 − 9 = 11, 18 − 9 = 9, 14 − 9 = 5, so 45 − 14 = 31.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nLamb is to sheep as piglet is to:", ["Pig", "Sty", "Calf", "Farmer"], 0,
    "A lamb is a young sheep; a piglet is a young pig. (A sty is where pigs are kept.)", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nBee is to hive as horse is to:", ["Stable", "Kennel", "Nest", "Saddle"], 0,
    "A bee lives in a hive; a horse is kept in a stable. (A kennel is for a dog, a nest for a bird; a saddle is ridden on, not lived in.)",
    parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters LTEACT, you get the name of:", ["Farm animals", "A fruit", "A musical instrument", "A river"], 0,
    "LTEACT unscrambles to CATTLE, farm animals.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which letter group is the odd one out: BDF, HJL, MOQ, RTW?", ["RTW", "BDF", "HJL", "MOQ"], 0,
    "In BDF, HJL and MOQ each letter is two places after the one before (B+2=D, D+2=F); in RTW, T+3=W.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All De-suups are trained. Some trained people are teachers.\n\nConclusions:\nI. Some teachers are trained.\nII. Some De-suups are teachers.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The trained people who are teachers need not be De-suups, so II does not follow. “Some trained people are teachers” means the same as “some teachers are trained”, so I follows.")
add(A, "Logical puzzles", "standard", "If tomorrow is Monday, what day was it three days before yesterday?", ["Wednesday", "Thursday", "Tuesday", "Friday"], 0,
    "Tomorrow is Monday, so today is Sunday and yesterday was Saturday; three days before Saturday is Wednesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "From 6 volunteers, a team leader and a deputy leader are to be chosen. In how many different ways can this be done?", ["30", "15", "36", "12"], 0,
    "The leader can be any of 6 and the deputy any of the other 5: 6 × 5 = 30. (15 would be the number of pairs if the two posts were the same.)", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A farmer has 72 hens. He sells 1/4 of them and then 1/3 of the hens that are left. How many hens does he still have?", ["36", "30", "42", "24"], 0,
    "1/4 of 72 = 18, leaving 54; 1/3 of 54 = 18, leaving 36 hens.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "On a farm the numbers of cows and goats are in the ratio 4 : 7. There are 27 more goats than cows. How many cows are there?", ["36", "63", "27", "44"], 0,
    "The difference is 7 − 4 = 3 parts = 27, so 1 part = 9; cows = 4 × 9 = 36 (goats = 63).", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 7/9 of 54\nColumn B: 4/7 of 77", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "Column A: 54 ÷ 9 × 7 = 42. Column B: 77 ÷ 7 × 4 = 44. Column B is greater.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A herder walks 8 km south, turns left and walks 3 km, and then turns left again and walks 8 km. Where is he now from his starting point?", ["3 km east", "3 km west", "8 km north", "11 km east"], 0,
    "Facing south, a left turn faces east (3 km), and another left turn faces north (8 km), which cancels the 8 km south. He is 3 km east of the start.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A volunteer shift starts at 6:40 a.m. and lasts 7 hours 35 minutes. At what time does it end?", ["2:15 p.m.", "1:15 p.m.", "2:05 p.m.", "2:25 p.m."], 0,
    "6:40 + 7 hours = 1:40 p.m.; 1:40 + 35 minutes = 2:15 p.m.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "What is the name of Bhutan's mandatory national service for citizens who turn 18?", ["Gyalsung", "De-suung", "Driglam Namzha", "Zorig Chusum"], 0,
    "Gyalsung is the mandatory national service for citizens turning 18; De-suung is the voluntary programme, Driglam Namzha the code of etiquette and Zorig Chusum the thirteen arts and crafts. (Source: Gyalsung FAQ, gyalsung.bt.)",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "“Chugo”, a Bhutanese dairy product, is:", ["Hard dried cheese, often chewed as a snack", "Fresh butter used in tea", "A drink made from rice", "Dried yak meat"], 0,
    "Chugo is very hard, dried cheese made from yak or cow milk; it is chewed slowly as a snack. (The NSB census counts it as a dairy product.)",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a rectangle made of squares. How many squares will Figure 5 have?",
    ["30", "25", "28", "36"], 0,
    "Figure n is n squares high and n + 1 squares wide: 1 × 2 = 2, 2 × 3 = 6, 3 × 4 = 12, 4 × 5 = 20, so Figure 5 has 5 × 6 = 30.", image="/papers/soma/b49-rects.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.\n\n"
IMG = "/papers/soma/b49-meat.png"
SRC = " Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023 (meat production in 2023)."
add(DI, "Bar charts", "foundation", G + "How much more pork than chicken was produced in 2023?", ["425 MT", "115 MT", "310 MT", "525 MT"], 0, "1,590 − 1,165 = 425 metric tonnes." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "What was the total meat production in 2023, counting all seven kinds shown?", ["4,668 MT", "4,230 MT", "4,568 MT", "4,768 MT"], 0,
    "1,590 + 1,475 + 1,165 + 231 + 142 + 43 + 22 = 4,668 metric tonnes." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "About what percentage of the total meat production was pork?", ["About 34%", "About 32%", "About 25%", "About 41%"], 0,
    "1,590 ÷ 4,668 × 100 ≈ 34.1%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Beef production was about how many times the production of yak meat?", ["About 10 times", "About 8 times", "About 12 times", "About 6 times"], 0,
    "1,475 ÷ 142 ≈ 10.4, about 10 times." + SRC, image=IMG)
C = ("Study the table (real figures; source: National Statistics Bureau, Integrated Agriculture and Livestock Census 2023) and answer the question.\n\n"
     "Dairy production in Bhutan, 2023\n\n| Product | Production (MT) |\n|---|---|\n| Milk | 43,829 |\n| Cheese | 2,326 |\n| Butter | 1,727 |\n| Chugo | 132 |\n| Total | 48,014 |\n\n")
SRC = " Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023."
add(DI, "Tables", "standard", C + "About what percentage of the total dairy production was milk?", ["About 91%", "About 87%", "About 95%", "About 83%"], 0,
    "43,829 ÷ 48,014 × 100 ≈ 91.3%." + SRC)
add(DI, "Tables", "foundation", C + "How much more cheese than butter was produced?", ["599 MT", "699 MT", "499 MT", "4,053 MT"], 0,
    "2,326 − 1,727 = 599 metric tonnes. (4,053 is the two added together.)" + SRC)
T = ("Study the table (real figures; source: Ministry of Agriculture and Livestock, Integrated Agriculture and Livestock Census of Bhutan 2025) and answer the question.\n\n"
     "Selected livestock products in Bhutan\n\n| Product | 2023 | 2024 |\n|---|---|---|\n| Table eggs (million) | 85.7 | 98.2 |\n| Milk (MT) | 43,829 | 44,038 |\n| Chicken meat (MT) | 1,165 | 1,208 |\n\n")
SRC = " Source: Ministry of Agriculture and Livestock press release on the Integrated Agriculture and Livestock Census of Bhutan 2025 (released by NSB on 3 July 2025)."
add(DI, "Tables", "standard", T + "By about what percentage did egg production rise from 2023 to 2024?", ["About 14.6%", "About 12.5%", "About 12.7%", "About 17.1%"], 0,
    "Rise = 98.2 − 85.7 = 12.5 million; 12.5 ÷ 85.7 × 100 ≈ 14.6%. (12.7% is 12.5 ÷ 98.2, the wrong base.)" + SRC)
add(DI, "Tables", "foundation", T + "By how many metric tonnes did milk production rise from 2023 to 2024?", ["209 MT", "290 MT", "109 MT", "2,090 MT"], 0,
    "44,038 − 43,829 = 209 metric tonnes." + SRC)
add(DI, "Tables", "standard", T + "Which product rose by the largest percentage from 2023 to 2024?", ["Table eggs", "Milk", "Chicken meat", "All rose by the same percentage"], 0,
    "Eggs 12.5 ÷ 85.7 ≈ 14.6%; milk 209 ÷ 43,829 ≈ 0.5%; chicken 43 ÷ 1,165 ≈ 3.7%. Eggs rose the most." + SRC)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b49-eggs.png"
add(DI, "Line charts", "foundation", L + "In which week were fewer eggs collected than in the week before?", ["Week 3", "Week 2", "Week 5", "Week 6"], 0,
    "Week 3 (880) is lower than week 2 (910); every other week is higher than the week before.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two weeks did the number of eggs collected rise the most?", ["Week 3 and week 4", "Week 1 and week 2", "Week 4 and week 5", "Week 5 and week 6"], 0,
    "Rises: week 1–2 +70, week 3–4 +100, week 4–5 +70, week 5–6 +70 (week 2–3 is a fall of 30). The largest is week 3–4.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did the number of eggs collected rise from week 1 to week 6?", ["About 33.3%", "About 25%", "About 28%", "About 40%"], 0,
    "Rise = 1,120 − 840 = 280; 280 ÷ 840 × 100 ≈ 33.3%. (25% is 280 ÷ 1,120, the wrong base.)", image=IMG)
D = "Study the distance–time graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b49-trek.png"
add(DI, "Line charts", "foundation", D + "At what speed did the team walk during the first 2 hours?", ["4 km/h", "8 km/h", "2.8 km/h", "3 km/h"], 0,
    "8 km in 2 hours = 4 km/h.", image=IMG)
add(DI, "Line charts", "standard", D + "What was the team's average speed for the whole walk, including the rest?", ["2.8 km/h", "3.5 km/h", "4 km/h", "3 km/h"], 0,
    "14 km in 5 hours = 2.8 km/h (the 1-hour rest is part of the total time; 3.5 km/h would leave the rest out).", image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b49-trees.png"
add(DI, "Bar charts", "foundation", B + "What is the average number of saplings planted per team?", ["140", "150", "130", "700"], 0,
    "120 + 150 + 90 + 180 + 160 = 700; 700 ÷ 5 = 140.", image=IMG)
add(DI, "Bar charts", "standard", B + "How many teams planted more saplings than the average for the five teams?", ["3", "2", "4", "1"], 0,
    "The average is 140; teams B (150), D (180) and E (160) are above it: 3 teams.", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b49-farm.png"
add(DI, "Pie charts", "foundation", P + "How many goats are there on the farm?", ["90", "60", "120", "150"], 0, "15% of 600 = 90.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre does the “Goats” slice make?", ["54°", "15°", "45°", "60°"], 0, "15% of 360° = 54°.", image=IMG)
add(DI, "Pie charts", "standard", P + "How many more hens than cattle are there on the farm?", ["180", "300", "120", "30"], 0,
    "(50% − 20%) of 600 = 30% of 600 = 180.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the median of 12, 7, 19, 15, 10 and 22?", ["13.5", "15", "12", "14.2"], 0,
    "In order: 7, 10, 12, 15, 19, 22. The two middle values are 12 and 15, so the median is (12 + 15) ÷ 2 = 13.5. (14.2 is the mean.)",
    parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 44, 18, 63, 29 and 51?", ["45", "33", "63", "34"], 0,
    "Largest − smallest = 63 − 18 = 45.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average age of 10 volunteers is 24 years. When their team leader joins them, the average age becomes 25 years. How old is the team leader?", ["35", "25", "34", "36"], 0,
    "11 × 25 = 275; 10 × 24 = 240; 275 − 240 = 35 years.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "foundation", "A team walked 12 km on the first day and 17 km on the second day. Their average for the three days was 14 km a day. How far did they walk on the third day?", ["13 km", "14 km", "15 km", "11 km"], 0,
    "3 × 14 = 42 km in all; 42 − 12 − 17 = 13 km.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "A researcher records, for 40 farms, the number of hens kept and the number of eggs collected in a month. Which type of graph best shows whether farms with more hens collect more eggs?", ["Scatter graph", "Pie chart", "Pictogram", "Distance–time graph"], 0,
    "A scatter graph shows the relationship between two measured quantities for many items.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nThe numbers around the wheel, read clockwise from the top, follow one rule. Which number replaces the question mark?", ["37", "29", "42", "45"], 0,
    "The differences are 2, 4, 8, so each difference doubles: 21 + 16 = 37, and then 37 + 32 = 69, which matches the last number.", image="/papers/soma/b49-wheel.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension on a MESSAGE OF CONGRATULATIONS, 5 synonyms, 5 antonyms, 5 word usage (honorifics),
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
# Passage words in the DDC Dictionary: བཀྲ་ཤིས་བདེ་ལེགས congratulation p. 19; འཕྲིན་ཡིག letter, message p. 592; གྲོགས་པོ friend p. 124; རྒྱུགས examination p. 182; སྐུགས score, mark p. 35; ལེགས་ཤོམ good;
# ཐོབ get, earn; སློབ་དཔོན teacher p. 1037; ལཱ work p. 942; གོ hear; སེམས mind; ལེ་ཤ many, much; དགའ be glad p. 139;
# ཉིནམ day; ལྟར as, every; སློབ་སྦྱོང study; ཟླཝ month; སློབ་གྲྭ school; འགོ་བཙུགས begin; དཔེ་དེབ book; བསྐུར send;
# གྲུབ་འབྲས result p. 124; སྨོན་ལམ prayer, wish p. 717; བཏབ pray p. 325; ལེགས་སོ congratulation p. 965; ཀརྨ, བདེ་ཆེན (names, both dictionary words).
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "བཀྲ་ཤིས་བདེ་ལེགས་ཀྱི་ འཕྲིན་ཡིག\n"
       "གྲོགས་པོ་ བདེ་ཆེན་ལུ།\n"
       "ཁྱོད་ རྒྱུགས་ནང་ སྐུགས་ ལེགས་ཤོམ་ ཐོབ་སྟེ་ སློབ་དཔོན་གྱི་ ལཱ་ ཐོབ་ཡི་ཟེར་ གོ་ཡི། ང་ སེམས་ ལེ་ཤ་ དགའ་ཡི།\n"
       "ཁྱོད་ཀྱིས་ ཉིནམ་ལྟར་ སློབ་སྦྱོང་ ལེགས་ཤོམ་ འབད་ཡི།\n"
       "ཁྱོད་ ཟླཝ་གསུམ་པའི་ནང་ སློབ་གྲྭ་ཅིག་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ཟེར་ གོ་ཡི།\n"
       "ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི།\n"
       "ཁྱོད་ཀྱི་ ལཱ་ནང་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ ཐོབ་པའི་ སྨོན་ལམ་ བཏབ་ཡི།\n"
       "ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ།\n\n")
GRP = " (Message of congratulations; word pages in the DDC Dzongkha-English Dictionary are listed in the batch notes.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("འཕྲིན་ཡིག་འདི་ ག་གིས་ བྲིས་ཡི་ག?", "Who wrote this message?", ["ཀརྨ", "བདེ་ཆེན", "སློབ་དཔོན", "ཨ་ཞང"], 0,
     "It is signed “your friend Karma” (ཁྱོད་ཀྱི་ གྲོགས་པོ་ ཀརྨ); Dechen is the friend who receives it.", "foundation"),
    ("བདེ་ཆེན་གྱིས་ ལཱ་ ག་ཅི་ ཐོབ་ཡི་ག?", "What job did Dechen get?", ["སློབ་དཔོན", "སྨན་པ", "ཞིང་པ", "ཚོང་པ"], 0,
     "A teacher's job (སློབ་དཔོན་གྱི་ ལཱ; སློབ་དཔོན 'teacher', DDC Dictionary p. 1037).", "foundation"),
    ("བདེ་ཆེན་གྱིས་ ཟླཝ་ ག་ཅི་ནང་ ལཱ་ འགོ་བཙུགས་ནི་ཨིན་ན?", "In which month will Dechen begin work?", ["ཟླཝ་གསུམ་པ", "ཟླཝ་དང་པ", "ཟླཝ་གཉིས་པ", "ཟླཝ་བཞི་པ"], 0,
     "In the third month (ཟླཝ་གསུམ་པ).", "standard"),
    ("འཕྲིན་ཡིག་ནང་ལྟར་ བདེ་ཆེན་ལུ་ ག་ཅི་ བསྐུར་ཡི་ག?", "According to the message, what was sent to Dechen?", ["དཔེ་དེབ", "ཁ་དར", "ཕོརཔ", "དངུལ"], 0,
     "Karma sent a book (ང་གིས་ ཁྱོད་ལུ་ དཔེ་དེབ་ཅིག་ བསྐུར་ཡི).", "standard"),
    ("འཕྲིན་ཡིག་འདི་ ག་ཅི་གི་དོན་ལུ་ བྲིས་ཡི་ག?", "Why was this message written?", ["བདེ་ཆེན་ལུ་ ལེགས་སོ་ ཞུ་ནི", "བདེ་ཆེན་ལུ་ དངུལ་ ཞུ་ནི", "སློབ་གྲྭ་ལུ་ ལཱ་ ཞུ་ནི", "དཔེ་དེབ་ ཉོ་ནི"], 0,
     "Main idea: to congratulate Dechen (ལེགས་སོ 'congratulation', DDC Dictionary p. 965) on her exam result and new job.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + GRP, passage="soma-b49-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཚ་རིམས", "རིམས་ཚད", ["ཁ་དར", "ཡིག་ཚང", "ཁྲོམ"], "influenza, flu, cold", "751 and 923"),
    ("ཟླ་ཐོ", "ལོ་ཐོ", ["ཕོརཔ", "ཞིང་པ", "སྐུགས"], "calendar, almanac", "844 and 967"),
    ("ངོ་རྟགས", "མིང་རྟགས", ["ཁྲོམ", "སྨན་པ", "ཕོརཔ"], "identification mark, insignia", 207),
    ("མནོ་བསམ", "ཀུན་སློང", ["ཁ་དར", "ཡིག་ཚང", "ཞིང་པ"], "thought, intention", 512),
    ("དགྱེས་པ", "མཉེས", ["ཉོ", "བསྐུར", "ལེན"], "gratification, being pleased (honorific)", 145),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nང་ སེམས་ སྐྱོ་སི་སི་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “I am not SAD at heart. I am ___.”)",
    ["དགའ་ཏོག་ཏོ", "སྐྱོ་སི་སི", "ཞིམ་ཏོག་ཏོ", "ལེ་ཤ"], 0,
    "The opposite of སྐྱོ་སི་སི (sad, gloomy) is དགའ་ཏོག་ཏོ (happy, cheerful). Source: DDC Dzongkha-English Dictionary, pp. 46 and 139 (marked OPP).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁང་མིག་ནང་ མ་འཛུལ། ཕྱི་ཁར་ ______ དགོ།\n\n(Fill the blank with the opposite: “Do not ENTER the room. You must ___ outside.”)",
    ["འཐོན", "འཛུལ", "ཉོ", "བསྐུར"], 0,
    "The opposite of འཛུལ (enter) is འཐོན (come out, go out). Source: DDC Dzongkha-English Dictionary, pp. 794 and 381 (marked OPP).")
for w, o, wrong, en, pg in [
    ("དྲི་བཟང", "དྲི་ངན", ["ཁ་དར", "སྐུགས", "ཡིག་ཚང"], "fragrance, scent / bad smell, stench", "420 and 419"),
    ("གཤིས་བཟང", "གཤིས་ངན", ["ཁྲོམ", "དཔེ་དེབ", "སྨན་པ"], "good character, morality / bad character", "995"),
    ("དར", "རྒུད", ["ཉོ", "ལེན", "བསྐུར"], "flourish, spread / decline, loss", "387 and 166"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ ལུ་ བཀའ་དྲིན་ཆེ།", "Thank you for the lama's ___ (prayers, good wishes).", ["ཐུགས་སྨོན", "སྨོན་ལམ", "བཞེས་ཕོར", "ཁྱིམ"],
     "For a lama the honorific of སྨོན་ལམ (prayer, wish) is ཐུགས་སྨོན. Source: DDC Dzongkha-English Dictionary, pp. 717 and 360 (བཀའ་དྲིན་ཆེ 'thank you', p. 15)."),
    ("བླམ་གྱི་ ______ ཚུ་ གསེར་གྱི་ ཨིན།", "The lama's ___ (ornaments) are of gold.", ["སྐུ་རྒྱན", "རྒྱན་ཆ", "ཐུགས་སྨོན", "དགྱེས་སྟོན"],
     "For a lama the honorific of རྒྱན་ཆ (ornaments, jewellery) is སྐུ་རྒྱན. Source: DDC Dzongkha-English Dictionary, pp. 172 and 32 (གསེར 'gold', p. 1049)."),
    ("ང་གི་ ______ ཚུ་ དངུལ་གྱི་ ཨིན།", "My ___ (ornaments) are of silver.", ["རྒྱན་ཆ", "སྐུ་རྒྱན", "ཐུགས་སྨོན", "མཛད་རྗེས"],
     "Honorific words are not used for oneself, so the plain word རྒྱན་ཆ is correct. Source: DDC Dzongkha-English Dictionary, p. 172 (དངུལ 'silver, money', p. 213); honorific speech: The Grammar of Dzongkha, ch. 8 §4, p. 399."),
    ("བླམ་གྱི་ ______ ཚུ་ ང་ཅག་གིས་ མི་བརྗེད།", "We do not forget the lama's ___ (achievements).", ["མཛད་རྗེས", "ལཱ་ཤུལ", "ཁྱིམ", "སྨོན་ལམ"],
     "For a lama the honorific of ལཱ་ཤུལ (achievement, legacy) is མཛད་རྗེས. Source: DDC Dzongkha-English Dictionary, p. 942."),
    ("བླམ་གྱི་ ______ ཆེན་པོ་ཨིན།", "The lama's ___ (wisdom) is great.", ["མཁྱེན་རབ", "ཤེས་རབ", "བཞེས་ཕོར", "ཕོརཔ"],
     "For a lama the honorific of ཤེས་རབ (wisdom, knowledge) is མཁྱེན་རབ. Source: DDC Dzongkha-English Dictionary, p. 991 (ཆེན་པོ 'great', p. 257)."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nརྒྱུགས་______་ གྲུབ་འབྲས་ ལེགས་ཤོམ་ཨིན།\n\n(Choose the correct genitive particle: “The result of the exam is good.”)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “རྒྱུགས” ends in ས, so: རྒྱུགས་ཀྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཨ་ཞང་ཚེ་རིང་______་ ཡི་གུ་ བྲིས་ཡི།\n\n(Choose the correct ergative particle: “Uncle Tshering wrote a letter.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: གིས after ག and ང. “ཚེ་རིང” ends in ང, so: ཚེ་རིང་གིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "advanced", "ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་ཕྲུག་ཚུ་གི་ནང་ ཁྱོད་ཀྱིས་ སྐུགས་ མཐོ་______ ཐོབ་ཡི།\n\n(Choose the correct word: “Among the students, you got the HIGHEST marks.”)",
    ["ཤོས", "དང", "ལུ", "གིས"], 0, "The superlative ‘most, -est’ is formed with ཤོས, e.g. གོང་མཐོ་ཤོས་ ‘most expensive’ (The Grammar of Dzongkha, ch. 4 §5, p. 126). The other choices do not make a superlative: དང is ‘and, with’ (DDC Dictionary, p. 426), ལུ is the dative ‘to, at’ and གིས the ergative particle. མཐོ་ཤོས is also a dictionary entry (DDC Dictionary, p. 377).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “letter, written message” is correct?)", ["འཕྲིན་ཡིག", "འཕྲིན་ཡི", "འཕྲིན་ཡེག", "འཕིན་ཡིག"], 0,
    "Letter, written message is spelt འཕྲིན་ཡིག. Source: DDC Dzongkha-English Dictionary, p. 592.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “score, mark” is correct?)", ["སྐུགས", "སྐུག", "ཀུགས", "བསྐུགས"], 0,
    "Score, mark is spelt སྐུགས. Source: DDC Dzongkha-English Dictionary, p. 35.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch49():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose
    meat = {"Pork": 1590, "Beef": 1475, "Chicken": 1165, "Chevon": 231, "Yak": 142, "Fish": 43, "Mutton": 22}  # REAL (NSB IALC 2023)
    tm = sum(meat.values())
    assert meat["Pork"] - meat["Chicken"] == 425 and tm == 4668 and round(meat["Pork"] / tm * 100) == 34 and round(meat["Beef"] / meat["Yak"]) == 10
    assert round(meat["Pork"] / tm * 100, 1) == 34.1 and round(meat["Beef"] / meat["Yak"], 1) == 10.4
    dairy = {"Milk": 43829, "Cheese": 2326, "Butter": 1727, "Chugo": 132}  # REAL (NSB IALC 2023)
    assert sum(dairy.values()) == 48014 and round(dairy["Milk"] / 48014 * 100) == 91 and dairy["Cheese"] - dairy["Butter"] == 599
    assert dairy["Cheese"] + dairy["Butter"] == 4053
    ch = {"Eggs": (85.7, 98.2), "Milk": (43829, 44038), "Chicken": (1165, 1208)}  # REAL (MoAL, IALC 2025)
    pc = {k: (b - a) / a * 100 for k, (a, b) in ch.items()}
    assert round(pc["Eggs"], 1) == 14.6 and round(12.5 / 98.2 * 100, 1) == 12.7 and round(pc["Milk"], 1) == 0.5 and round(pc["Chicken"], 1) == 3.7
    assert max(pc, key=pc.get) == "Eggs" and ch["Milk"][1] - ch["Milk"][0] == 209 and ch["Chicken"][0] == meat["Chicken"]
    eg = [840, 910, 880, 980, 1050, 1120]; d = [b - a for a, b in zip(eg, eg[1:])]
    assert d == [70, -30, 100, 70, 70] and [i + 2 for i, x in enumerate(d) if x < 0] == [3] and d.index(max(d)) == 2 and d.count(100) == 1
    assert round(280 / 840 * 100, 1) == 33.3 and (eg[-1] - eg[0]) / eg[-1] * 100 == 25
    assert 8 / 2 == 4 and 14 / 5 == 2.8 and 14 / 4 == 3.5
    tr = [120, 150, 90, 180, 160]; av = sum(tr) / 5; assert av == 140 and sum(x > av for x in tr) == 3
    assert .15 * 600 == 90 and .15 * 360 == 54 and (50 - 20) * 6 == 180
    s = sorted([12, 7, 19, 15, 10, 22]); assert (s[2] + s[3]) / 2 == 13.5 and round(sum(s) / 6, 1) == 14.2 and 63 - 18 == 45
    assert 11 * 25 - 10 * 24 == 35 and 3 * 14 - 12 - 17 == 13
    wh = [7, 9, 13, 21, 37, 69]; assert [b - a for a, b in zip(wh, wh[1:])] == [2, 4, 8, 16, 32]
    # aptitude
    line = ["Choki", "Dawa", "Yeshey", "Rinchen", "Lhaden"]; assert line[2] == "Yeshey"
    assert F(125, 1000) * 720 == 90 and 480 - 480 * 15 // 100 == 408 and 6 * 10 / 15 == 4
    assert [ord(c) - 64 for c in "HJMQ"] == [8, 10, 13, 17] and chr(ord("Q") + 5) == "V"
    assert [chr(ord("Z") - 6), chr(ord("B") + 6)] == ["T", "H"]
    assert [10 + 3, 13 - 2, 11 + 3, 14 - 2, 12 + 3] == [13, 11, 14, 12, 15] and 108 * 3 == 324
    assert [a * b - (a + b) for a, b in [(4, 5), (6, 3), (7, 2), (9, 5)]] == [11, 9, 5, 31]
    assert sorted("LTEACT") == sorted("CATTLE")
    assert all(ord(g[1]) - ord(g[0]) == 2 and ord(g[2]) - ord(g[1]) == 2 for g in ["BDF", "HJL", "MOQ"]) and ord("W") - ord("T") == 3
    days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]; today = days[(days.index("Mon") - 1) % 7]; assert days[(days.index(today) - 1 - 3) % 7] == "Wed"
    assert 6 * 5 == 30 and 72 - 72 // 4 == 54 and 54 - 54 // 3 == 36 and 27 // 3 * 4 == 36 and 27 // 3 * 7 == 63
    assert F(7, 9) * 54 == 42 and F(4, 7) * 77 == 44 and isclose(42 / 44, 21 / 22)
    dirs = ["N", "E", "S", "W"]; h = 2; h = (h - 1) % 4; assert dirs[h] == "E"; h = (h - 1) % 4; assert dirs[h] == "N"
    assert (6 * 60 + 40) + (7 * 60 + 35) == 14 * 60 + 15 and [n * (n + 1) for n in range(1, 6)] == [2, 6, 12, 20, 30]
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


check_batch49()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named reports (the official sites could not be opened from the session), so check each against the named source before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

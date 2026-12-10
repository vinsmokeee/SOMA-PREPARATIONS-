# PE batch 34 (written by Claude, 10 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a FOLK STORY (སྒྲུང),
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: three TOURISM data sets use REAL published figures (founder rule 30 Nov 2026), each with its source named:
#   - regional/international arrivals 2017-2019: Tourism Council of Bhutan, Bhutan Tourism Monitor 2017, 2018, 2019,
#     as reported by The Bhutanese, "Tourist arrivals increased by 21.5 % in 2017 ..." (https://thebhutanese.bt/?p=18549)
#     and Business Bhutan, "International tourist arrivals almost stagnant in past three years"
#     (https://businessbhutan.bt/international-tourist-arrivals-almost-stagnant-in-past-three-years/)
#   - August 2024/2025 and January-August arrivals, India share, ports of entry: Department of Tourism, Monthly Tourism
#     Bulletin August 2025, as reported by The Bhutanese, "Tourist arrivals increase by more than 90 percent in August 2025"
#     (https://thebhutanese.bt/tourist-arrivals-increase-by-more-than-90-percent-in-august-2025/)
#   All other charts are illustrative.
# English passage facts (own words): archery declared national sport in 1971 when Bhutan joined the UN; traditional bamboo
#   bows; targets about 140 m apart, about twice the Olympic distance (NPR, "Bhutan's alcohol-fueled archery: it's nothing
#   like the Olympics", 2018, https://www.npr.org/sections/parallels/2018/02/11/584542136/); teammates sing and dance after a
#   hit, opponents and women singers try to distract the archer (Wikipedia, "Archery in Bhutan",
#   https://en.wikipedia.org/wiki/Archery_in_Bhutan). Bhutan at every Summer Olympics since 1984: same Wikipedia article.
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019), printed pages cited.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-34"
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
           "Archery became Bhutan’s national sport in 1971, the year the country joined the United Nations. On holidays "
           "and during festivals such as Losar, villages and offices bring their teams to the archery ground for a "
           "match that can last all day.\n\n"
           "A traditional match is very different from an Olympic contest. The two small wooden targets stand about "
           "140 metres apart, roughly twice the Olympic distance, and the archers shoot from one end to the other and "
           "then back again. The old bows are made of bamboo, although many players today prefer modern compound bows.\n\n"
           "The game is as much a celebration as a competition. Whenever an arrow strikes the target, the archer’s "
           "teammates sing a short song and dance to honour the shot. Meanwhile, the other team shouts jokes to put the "
           "archer off his aim, and groups of women sing teasing songs to unsettle the opposing side.\n\n")
PQ = [
    ("In which year did archery become Bhutan’s national sport?", ["1971", "1961", "1984", "1974"], 0,
     "“Archery became Bhutan’s national sport in 1971, the year the country joined the United Nations.”"),
    ("About how far apart are the two targets in a traditional match?", ["About 140 metres", "About 70 metres", "About 14 metres", "About 280 metres"], 0,
     "“The two small wooden targets stand about 140 metres apart, roughly twice the Olympic distance.”"),
    ("What do the teammates do when an arrow hits the target?", ["They sing a short song and dance", "They stop the match", "They shout jokes at the archer", "They move the target closer"], 0,
     "“The archer’s teammates sing a short song and dance to honour the shot.” Shouting jokes is what the OTHER team does."),
    ("The word “unsettle” in the last paragraph most nearly means", ["make nervous", "pay", "sit down", "welcome"], 0,
     "The women’s teasing songs are meant to make the opposing archers nervous so that they miss."),
    ("Which statement is TRUE according to the passage?", ["Many players today use modern compound bows.", "Traditional bows are made of steel.", "Only women may take part in a match.", "A match always ends before noon."], 0,
     "“The old bows are made of bamboo, although many players today prefer modern compound bows.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b34-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "Neither the captain nor the players ______ ready for the match.", ["were", "was", "is", "has"], 0,
    "With “neither … nor”, the verb agrees with the nearer subject. “The players” is plural, so: were.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Kinley has been living in Paro ______ 2019.", ["since", "for", "from", "by"], 0,
    "“Since” is used with a starting point in time (2019); “for” is used with a length of time (for six years).",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "standard", FILL + "By the time we reached the archery ground, the match ______.", ["had already started", "has already started", "already starts", "was already start"], 0,
    "An action finished before another past action takes the past perfect: had already started.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "The archer, together with his coach, ______ arrived at the ground.", ["has", "have", "are", "were"], 0,
    "A phrase added with “together with” does not change the subject. The subject is “the archer” (singular), so: has.")
add(ENG, "Grammar", "foundation", FILL + "That was the ______ shot of the whole season.", ["best", "better", "most good", "goodest"], 0,
    "The superlative of “good” is “best”; it is used when one thing is compared with all the others.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “flair” and “flare”?",
    ["A flair is a natural talent; a flare is a sudden bright flame or light.", "A flare is a natural talent; a flair is a sudden bright flame.", "Both mean a natural talent.", "Both mean a bright flame."], 0,
    "She has a flair for music. The ship sent up a flare to call for help.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “dexterous” is correct?",
    ["The dexterous weaver tied the tiny knots quickly and neatly.", "The dexterous river flooded the fields.", "He dexterous the rope to the post.", "The soup tasted dexterous and salty."], 0,
    "Dexterous means skilful, especially with the hands.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "standard", "What does “archaic” mean?", ["Very old or no longer in use", "Shaped like an arch", "Related to archery", "Brand new and modern"], 0,
    "An archaic word, custom or machine belongs to an earlier time and is no longer in common use.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The rival supporters tried to ______ the archer, but he stayed calm and hit the target.", ["taunt", "taint", "tout", "tint"], 0,
    "To taunt is to tease or mock someone to upset them. Taint = spoil; tout = try to sell; tint = add a little colour.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a person who makes arrows”.", ["Fletcher", "Cobbler", "Mason", "Tanner"], 0,
    "A fletcher makes arrows. A cobbler mends shoes, a mason builds with stone, and a tanner turns animal skins into leather.")

for sent, right, wrong, exp in [
    ("The NIMBLE goat leapt from rock to rock.", "quick and light in movement", ["clumsy", "heavy", "sleepy"], "Nimble means able to move quickly and lightly."),
    ("The mood in the room was SOMBRE after the sad news.", "dark and serious", ["cheerful", "noisy", "careless"], "Sombre means dark, serious or gloomy."),
    ("From the LOFTY pass we could see the whole valley.", "very high", ["low", "narrow", "muddy"], "Lofty means very high."),
    ("The VALIANT soldiers defended the fort.", "brave", ["cowardly", "tired", "cruel"], "Valiant means showing courage."),
    ("The ZEALOUS volunteers worked through the night.", "eager and enthusiastic", ["lazy", "unwilling", "sleepy"], "Zealous means full of eager energy for a cause or task."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("advance", "retreat", ["progress", "proceed", "approach"], "To advance is to move forward; to retreat is to move back."),
    ("lengthen", "shorten", ["extend", "stretch", "prolong"], "To lengthen is to make longer; to shorten is to make shorter."),
    ("sincere", "insincere", ["honest", "genuine", "earnest"], "Sincere means honest and meant; insincere means not truly meant."),
    ("arrival", "departure", ["coming", "entry", "landing"], "Arrival is coming in; departure is going away."),
    ("tame", "wild", ["gentle", "trained", "domesticated"], "A tame animal is used to people; a wild one lives free in nature."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("arrival", "tame") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a row of 52 students, Choden is 19th from the left. What is her position from the right?", ["34th", "33rd", "35th", "32nd"], 0,
    "52 − 19 + 1 = 34th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "foundation", "In an archery match, Ugyen scored more than Kezang. Kezang scored more than Lhamo. Dawa scored more than Ugyen. Lhamo scored more than Nima. Who scored the least?", ["Nima", "Lhamo", "Kezang", "Dawa"], 0,
    "Dawa > Ugyen > Kezang > Lhamo > Nima, so Nima scored the least.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 35% of 460?", ["161", "151", "171", "138"], 0,
    "0.35 × 460 = 161.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "standard", "A pair of boots priced at Nu. 1,250 is sold for Nu. 1,050 in a sale. What is the percentage discount?", ["16%", "20%", "19%", "12%"], 0,
    "Discount = 1,250 − 1,050 = 200. 200 ÷ 1,250 × 100 = 16%.", parent=(2011, "3 is 80% of what number?"))
add(A, "Rates and cost", "foundation", "A machine fills 36 bottles a minute. How long does it take to fill 1,260 bottles?", ["35 minutes", "30 minutes", "40 minutes", "45 minutes"], 0,
    "1,260 ÷ 36 = 35 minutes.")
add(A, "General awareness", "foundation", "In which year did Bhutan first take part in the Summer Olympic Games?", ["1984", "1971", "1999", "2008"], 0,
    "Bhutan sent archers to the 1984 Los Angeles Games and has taken part in every Summer Olympics since. Source: Wikipedia, “Archery in Bhutan”; Bhutan Olympic Committee founded 1983.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nT  Q  M  H  ?", ["B", "C", "A", "D"], 0,
    "The letters move back by 3, 4, 5, then 6. H (8) − 6 = B (2).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "foundation", "Which pair of letters comes next in the series?\n\nCX  FU  IR  ?", ["LO", "KP", "LP", "MO"], 0,
    "The first letter moves forward three places (C, F, I, L) and the second moves back three places (X, U, R, O): LO.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n3, 8, 18, 33, 53, ?", ["78", "73", "83", "68"], 0,
    "The differences are 5, 10, 15, 20, so the next difference is 25: 53 + 25 = 78.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n625, 125, 25, 5, ?", ["1", "0", "1/5", "2"], 0,
    "Each term is divided by 5: 5 ÷ 5 = 1.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 3 = 8\n4, 5 = 24\n6, 2 = 18\nthen 9, 4 = ?", ["45", "36", "40", "49"], 0,
    "Rule: multiply the two numbers and add the first. 2×3+2 = 8, 4×5+4 = 24, 6×2+6 = 18, so 9×4+9 = 45.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nBow is to arrow as gun is to:", ["Bullet", "Soldier", "Target", "Trigger"], 0,
    "A bow shoots an arrow; a gun shoots a bullet.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nPen is to writer as brush is to:", ["Painter", "Paint", "Canvas", "Colour"], 0,
    "A writer works with a pen; a painter works with a brush.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters LGEAE, you get the name of a:", ["Bird", "Fruit", "Country", "Tool"], 0,
    "LGEAE unscrambles to EAGLE, a bird.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which word is the odd one out: arrow, spear, javelin, shield?", ["Shield", "Arrow", "Spear", "Javelin"], 0,
    "An arrow, a spear and a javelin are shot or thrown at a target; a shield is held for protection.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some teachers are singers. All singers are dancers.\n\nConclusions:\nI. Some teachers are dancers.\nII. All dancers are teachers.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The teachers who are singers must also be dancers, so I follows. Nothing says every dancer is a teacher, so II does not.")
add(A, "Time and calendars", "standard", "If today is Friday, what day of the week will it be 60 days from today?", ["Tuesday", "Monday", "Wednesday", "Friday"], 0,
    "60 = 8 × 7 + 4. Eight whole weeks bring us back to Friday; 4 more days gives Tuesday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "Seven teams play in a league. Each team plays every other team once. How many matches are played?", ["21", "42", "14", "49"], 0,
    "Each of the 7 teams meets 6 others: 7 × 6 = 42, but each match is counted twice, so 42 ÷ 2 = 21.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "What is 3/5 of 5/6 of 240?", ["120", "144", "200", "100"], 0,
    "5/6 of 240 = 200; 3/5 of 200 = 120.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "Nu. 3,600 is shared between Pema and Sonam in the ratio 5 : 7. How much does Sonam get?", ["Nu. 2,100", "Nu. 1,500", "Nu. 2,400", "Nu. 1,800"], 0,
    "5 + 7 = 12 parts; one part = 3,600 ÷ 12 = 300; Sonam gets 7 × 300 = Nu. 2,100.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 4/5 of 35\nColumn B: 7/9 of 36", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "4/5 × 35 = 28 and 7/9 × 36 = 28.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "Yeshi walks 9 km west and then 12 km north. How far is she from her starting point in a straight line?", ["15 km", "21 km", "3 km", "18 km"], 0,
    "The two walks are at right angles: √(9² + 12²) = √(81 + 144) = √225 = 15 km.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "A flight leaves at 11:50 a.m. and lands at 4:05 p.m. the same day. How long is the flight?", ["4 hours 15 minutes", "4 hours 45 minutes", "3 hours 15 minutes", "4 hours 5 minutes"], 0,
    "11:50 to 3:50 is 4 hours; 3:50 to 4:05 is 15 minutes. Total 4 h 15 min.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which planet is nearest to the Sun?", ["Mercury", "Venus", "Mars", "Earth"], 0,
    "The order from the Sun is Mercury, Venus, Earth, Mars.")
add(A, "Figure series", "standard", "Study the figures and answer the question.\n\nEach figure is a block of dots arranged in rows. How many dots will Figure 5 have?",
    ["30", "25", "28", "36"], 0,
    "Figure n has n rows of (n + 1) dots: 2, 6, 12, 20. Figure 5 has 5 × 6 = 30.", image="/papers/soma/b34-dots.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
R = "Study the bar chart (real figures; source: Tourism Council of Bhutan, Bhutan Tourism Monitor) and answer the question.\n\n"
IMG = "/papers/soma/b34-regional.png"
SRC = " Source: Tourism Council of Bhutan, Bhutan Tourism Monitor 2017–2019 (reported by The Bhutanese and Business Bhutan)."
add(DI, "Bar charts", "foundation", R + "By how many did regional arrivals rise from 2017 to 2019?", ["60,113", "41,110", "19,003", "61,113"], 0, "243,400 − 183,287 = 60,113." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", R + "By how many did international arrivals rise from 2017 to 2019?", ["782", "392", "390", "1,782"], 0, "72,199 − 71,417 = 782." + SRC, image=IMG)
add(DI, "Bar charts", "standard", R + "About what percentage of all arrivals in 2018 were regional tourists?", ["74%", "26%", "80%", "70%"], 0,
    "Total 2018 = 202,290 + 71,807 = 274,097. 202,290 ÷ 274,097 × 100 ≈ 73.8% ≈ 74%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", R + "By about what percentage did regional arrivals grow from 2018 to 2019?", ["20%", "17%", "41%", "10%"], 0,
    "Rise = 243,400 − 202,290 = 41,110. 41,110 ÷ 202,290 × 100 ≈ 20.3% ≈ 20%." + SRC, image=IMG)
add(DI, "Bar charts", "standard", R + "In 2019, about how many regional tourists came for every international tourist?", ["About 3.4", "About 2.6", "About 4.4", "About 1.3"], 0,
    "243,400 ÷ 72,199 ≈ 3.37 ≈ 3.4." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", R + "How many international tourists came in the three years altogether?", ["215,423", "214,423", "216,423", "628,977"], 0,
    "71,417 + 71,807 + 72,199 = 215,423. (628,977 is the regional total.)" + SRC, image=IMG)

T = ("Study the table (real figures; source: Department of Tourism) and answer the question.\n\n"
     "Tourist arrivals in Bhutan\n\n| | 2024 | 2025 |\n|---|---|---|\n| August | 5,092 | 10,010 |\n| January to August | 83,241 | 115,536 |\n\n"
     "In August 2025, 6,307 of the tourists came from India and 3,703 from other countries.\n\n")
SRC = " Source: Department of Tourism, Monthly Tourism Bulletin, August 2025 (reported by The Bhutanese)."
add(DI, "Tables", "standard", T + "By about what percentage did August arrivals rise from 2024 to 2025?", ["97%", "49%", "197%", "91%"], 0,
    "Rise = 10,010 − 5,092 = 4,918. 4,918 ÷ 5,092 × 100 ≈ 96.6% ≈ 97%." + SRC)
add(DI, "Tables", "foundation", T + "How many more tourists came from January to August in 2025 than in the same months of 2024?", ["32,295", "31,295", "4,918", "33,295"], 0,
    "115,536 − 83,241 = 32,295." + SRC)
add(DI, "Tables", "foundation", T + "About what percentage of the August 2025 tourists came from India?", ["63%", "37%", "58%", "70%"], 0,
    "6,307 ÷ 10,010 × 100 ≈ 63%." + SRC)
add(DI, "Tables", "standard", T + "How many tourists arrived from January to July 2025?", ["105,526", "110,444", "78,149", "125,546"], 0,
    "January–August minus August: 115,536 − 10,010 = 105,526." + SRC)
add(DI, "Tables", "standard", T + "What was the average number of arrivals per month from January to August 2025?", ["14,442", "12,837", "10,405", "11,554"], 0,
    "115,536 ÷ 8 months = 14,442." + SRC)

P = "Study the pie chart (real figures; source: Department of Tourism) and answer the question.\n\n"
IMG = "/papers/soma/b34-ports.png"
SRC = " Source: Department of Tourism, Monthly Tourism Bulletin, August 2025 (reported by The Bhutanese); “other entry points” is the remainder of the total."
add(DI, "Pie charts", "foundation", P + "About what percentage of the August 2025 tourists entered through Paro?", ["47%", "44%", "53%", "9%"], 0,
    "4,670 ÷ 10,010 × 100 ≈ 46.7% ≈ 47%." + SRC, image=IMG)
add(DI, "Pie charts", "foundation", P + "How many more tourists entered through Paro than through Phuentsholing?", ["223", "323", "213", "3,777"], 0,
    "4,670 − 4,447 = 223." + SRC, image=IMG)
add(DI, "Pie charts", "standard", P + "About what angle at the centre does the Phuentsholing slice make?", ["160°", "168°", "144°", "32°"], 0,
    "4,447 ÷ 10,010 × 360° ≈ 159.9° ≈ 160°." + SRC, image=IMG)

L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b34-occupancy.png"
add(DI, "Line charts", "foundation", L + "In which month was the highest share of rooms occupied?", ["April", "March", "May", "June"], 0, "April is the highest point on the graph (85%).", image=IMG)
add(DI, "Line charts", "foundation", L + "Between which two months did occupancy rise the most?", ["February to March", "March to April", "January to February", "April to May"], 0,
    "Rises: Jan→Feb +15, Feb→Mar +25, Mar→Apr +15. The largest is February to March.", image=IMG)
add(DI, "Line charts", "foundation", L + "What was the average occupancy over the six months?", ["55%", "60%", "50%", "57.5%"], 0,
    "(30 + 45 + 70 + 85 + 60 + 40) ÷ 6 = 330 ÷ 6 = 55%.", image=IMG)
add(DI, "Line charts", "foundation", L + "The guest house has 40 rooms. How many rooms were occupied on average in May?", ["24", "16", "20", "28"], 0,
    "60% of 40 = 24 rooms.", image=IMG)
add(DI, "Line charts", "standard", L + "By about what percentage did occupancy fall from April to June?", ["53%", "45%", "47%", "113%"], 0,
    "Fall = 85 − 40 = 45 points. 45 ÷ 85 × 100 ≈ 52.9% ≈ 53%.", image=IMG)

add(DI, "Statistics basics", "standard", "What is the median of 14, 6, 21, 8, 17 and 11?", ["12.5", "11", "14", "12.8"], 0,
    "In order: 6, 8, 11, 14, 17, 21. With six values the median is the mean of the middle two: (11 + 14) ÷ 2 = 12.5.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 18, 4, 27, 11 and 9?", ["23", "14", "27", "13.8"], 0,
    "Range = largest − smallest = 27 − 4 = 23.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average age of six friends is 21 years. When a seventh friend joins them, the average becomes 22 years. How old is the new friend?", ["28", "22", "23", "25"], 0,
    "Sum of six = 6 × 21 = 126; sum of seven = 7 × 22 = 154; new friend = 154 − 126 = 28 years.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how far a bus has travelled at each moment of a journey, including its stops?", ["Distance–time graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "A distance–time graph shows distance against time; a stop appears as a flat part of the line.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "standard", "Which type of graph best compares the number of tourists arriving by air and by road in each of five years?", ["Double (grouped) bar chart", "Single pie chart", "Scatter graph", "Venn diagram"], 0,
    "A grouped bar chart puts the two kinds of arrival side by side for each year, so they are easy to compare.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nEach triangle uses the same rule to get the number in the middle. What is the missing number?", ["42", "12", "36", "21"], 0,
    "The middle number is the product of the three corners: 2 × 3 × 4 = 24, 1 × 5 × 6 = 30, so 3 × 2 × 7 = 42.", image="/papers/soma/b34-triangle.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a FOLK STORY, སྒྲུང, a retelling of the Four Harmonious Friends), 5 synonyms,
# 5 antonyms, 5 word usage, 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
# Word checks: DDC Dzongkha-English Dictionary 2013 (DDC) printed pages; The Grammar of Dzongkha 2019 (GD) printed pages.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "སྒྲུང་། མཐུན་པ་སྤུན་བཞི།\n"
       "ཧེ་མ་ ནགས་ཚལ་ཅིག་ནང་ གླང་པོ་ཆེ་ སྤྲེའུ་ རི་བོང་ དེ་ལས་ བྱ་ ཟེར་ ཆ་རོགས་ བཞི་ སྡོད་ཡི།\n"
       "ཉིནམ་ཅིག་ ཁོང་ཚུ་གིས་ ཤིང་ཏོག་ཤིང་ཅིག་གི་འོག་ལུ་ ང་བཅས་ནང་ ག་ རྒན་ཤོས་ཨིན་ན་ ཟེར་ གྲོས་བསྡུར་ འབད་ཡི།\n"
       "གླང་པོ་ཆེ་གིས་ “ང་ ལྷོད་པའི་སྐབས་ ཤིང་འདི་ སྦོམ་ཨིན་པས།” ཟེར་ཡི།\n"
       "སྤྲེའུ་གིས་ “ང་ ལྷོད་པའི་སྐབས་ ཤིང་འདི་ ཆུང་ཀུ་ཨིན་པས། ང་གིས་ འདི་གི་ ཤིང་ཏོག་ ཟ་ཡི།” ཟེར་ཡི།\n"
       "རི་བོང་གིས་ “ང་ ལྷོད་པའི་སྐབས་ ཤིང་འདི་ ཧ་ཅང་ ཆུང་ཀུ་ཨིན་པས། ང་གིས་ འདི་གི་ ལོ་འདབ་ ཟ་ཡི།” ཟེར་ཡི།\n"
       "བྱ་གིས་ “ང་གིས་ ཤིང་ཏོག་ཅིག་ ཟ་སྟེ་ ས་ཁར་ སོན་ བཞག་ཡི། དེ་ལས་ ཤིང་འདི་ སྐྱེས་ཡི།” ཟེར་ཡི།\n"
       "དེ་ལས་ ཆ་རོགས་ཚུ་གིས་ བྱ་ རྒན་ཤོས་ཨིན་པས་ ཟེར་ ཤེས་ཏེ་ བྱ་ལུ་ གུས་ཞབས་ འབད་ཡི།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("སྒྲུང་འདི་ནང་ ཆ་རོགས་ ག་དེམ་ཅིག་ ཡོད་ག?", "How many friends are there in the story?", ["བཞི", "གསུམ", "ལྔ", "གཉིས"], 0,
     "Four friends (བཞི): the elephant, the monkey, the rabbit and the bird.", "foundation"),
    ("ཤིང་འདི་ སྦོམ་ཨིན་པའི་སྐབས་ ལྷོད་མི་ ག་སྨོ?", "Who arrived when the tree was already big?", ["གླང་པོ་ཆེ", "སྤྲེའུ", "རི་བོང", "བྱ"], 0,
     "The elephant (གླང་པོ་ཆེ) says the tree was big (སྦོམ) when he arrived.", "foundation"),
    ("རི་བོང་གིས་ ག་ཅི་ ཟ་ཡི་ག?", "What did the rabbit eat?", ["ལོ་འདབ", "ཤིང་ཏོག", "སོན", "ཟིལ་པ"], 0,
     "The rabbit ate the leaves (ལོ་འདབ, DDC p. 967); the monkey ate the fruit.", "foundation"),
    ("ས་ཁར་ སོན་ བཞག་མི་ ག་སྨོ?", "Who put the seed on the ground?", ["བྱ", "གླང་པོ་ཆེ", "སྤྲེའུ", "རི་བོང"], 0,
     "The bird ate a fruit and left the seed (སོན, DDC p. 1025) on the ground, so the tree grew from it.", "standard"),
    ("སྒྲུང་འདི་ལས་ ག་ཅི་ སློབ་ཚུགས་ག?", "What lesson does the story teach?", ["རྒན་ཤོས་ལུ་ གུས་ཞབས་ འབད་དགོ", "ཤིང་ཏོག་ ཟ་མི་ཆོག", "ནགས་ཚལ་ནང་ སྡོད་མི་ཆོག", "ཆ་རོགས་ མ་དགོ"], 0,
     "The friends showed respect (གུས་ཞབས, DDC p. 109) to the eldest: we should respect our elders.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b34-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, src in [
    ("ཉིམ་ལྡེབ", "ཉིམ་བསྲོ་བ", ["ཉལ", "ཟ་བ", "བཏབ"], "to bask in the sun", "DDC p. 290, marked as synonyms"),
    ("རྫ་མཁནམ", "རྫམ་བཟོ་མི", ["ཤིང་བཟོ་བོ", "མགརཝ", "ཚེམ་པ"], "potter", "DDC p. 796, marked as synonyms"),
    ("མངར་ཏོང་ཏོ", "མངརམོ", ["ཁག་ཏེག་ཏེ", "སྐྱུརཔོ", "ཁ་ཚ"], "sweet", "DDC p. 218, marked as synonyms"),
    ("འགྲན་ཟླ", "དོ་ཟླ", ["ཆ་རོགས", "སློབ་དཔོན", "ཁྱིམ་ཚང"], "opponent, rival", "DDC p. 160 and p. 402: both mean opponent, rival"),
    ("ལྐོག་གཏམ", "ལྐོག་ཁ", ["ཆོས་གཏམ", "གསར་འགྱུར", "སྨོན་ལམ"], "gossip", "DDC p. 26, marked as synonyms"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” and “{syn}” both mean {en} ({src}).")
for w, o, wrong, en, src in [
    ("ངན་སེམས", "བཟང་སེམས", ["ཞན་སེམས", "གུས་ཞབས", "བློ་འདོད"], "ill-will / good will", "DDC p. 204 and p. 852"),
    ("ཚ་ཏོམ", "ཁོདམ", ["ཚ་ཏོག་ཏོ", "མངརམོ", "སྐྱུརཔོ"], "piping hot / cold", "DDC p. 750 and p. 75"),
    ("ཆུ་ཆུང", "ཆུ་ཆེན", ["ཆུ་ཆུང་ཀུ", "ནགས་ཚལ", "ལྷ་ཁང"], "brook / river", "DDC p. 251"),
    ("ཁ་བཙུམ", "ཁ་བརྒྱང", ["ཞལ་བཙུམ", "ཉལ", "ཟ་བ"], "close the mouth / open the mouth", "DDC p. 62 and p. 56"),
    ("གཞན་ལུགས", "རང་ལུགས", ["ལུགས་སྲོལ", "གཏམ་རྒྱུད", "ཕན་ཚུན"], "the others' tradition / one's own tradition", "DDC p. 820"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}; {src}, marked as opposites).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ འདི་ ཐུང་ཀུ་ཨིན།", "The lama's ___ (arrow) is short.", ["ཕྱག་མདའ", "མདའ", "ཉལ་གདན", "མགོ་རས"],
     "For a lama the honorific of མདའ (arrow) is used: ཕྱག་མདའ (DDC p. 443; p. 573)."),
    ("བླམ་གྱི་ ______ འདི་ སྔོན་པོ་ཨིན།", "The lama's ___ (mattress) is blue.", ["གཟིམ་གདན", "ཉལ་གདན", "མདའ", "མགོ་རས"],
     "For a lama the honorific of ཉལ་གདན (mattress) is used: གཟིམ་གདན (DDC p. 287)."),
    ("ང་གི་ ______ འདི་ དམརཔོ་ཨིན།", "My ___ (mattress) is red.", ["ཉལ་གདན", "གཟིམ་གདན", "དབུ་རས", "ཕྱག་མདའ"],
     "Honorific words are never used for oneself, so the plain word ཉལ་གདན is correct (DDC p. 287)."),
    ("ང་གི་ ______ འདི་ སེརཔོ་ཨིན།", "My ___ (headscarf) is yellow.", ["མགོ་རས", "དབུ་རས", "གཟིམ་གདན", "ཕྱག་གྲི"],
     "Honorific words are never used for oneself, so the plain word མགོ་རས is correct; དབུ་རས is its honorific (DDC p. 150)."),
    ("ང་གི་ ______ འདི་ རིངམོ་ཨིན།", "My ___ (arrow) is long.", ["མདའ", "ཕྱག་མདའ", "ཕྱག་གྲི", "དབུ་རས"],
     "Honorific words are never used for oneself, so the plain word མདའ is correct; ཕྱག་མདའ is its honorific (DDC p. 443)."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nནགས་ཚལ་______་ནང་ སྤྲེའུ་ཚུ་ ཡོད།\n\n(Choose the correct genitive particle: “There are monkeys in the forest.”)",
    ["གྱི", "གི", "ཀྱི", "འི"], 0, "The genitive particle is written གྱི after ན, མ, ར and ལ. “ནགས་ཚལ” ends in ལ, so: ནགས་ཚལ་གྱི་ནང་ (The Grammar of Dzongkha, p. 103).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབཀྲ་ཤིས་______་ མདའ་ རྐྱབ་ཡི།\n\n(Choose the correct ergative particle: “Tashi shot an arrow.”)",
    ["ཀྱིས", "གྱིས", "གིས", "ཡིས"], 0, "The ergative particle is written ཀྱིས after ད, བ and ས. “བཀྲ་ཤིས” ends in ས, so: བཀྲ་ཤིས་ཀྱིས་ (The Grammar of Dzongkha, p. 169).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nལྷ་ཁང་______་ ཕྱི་ཁར་ མདའ་རྩེདཔ་ཚུ་ ཡོད།\n\n(Choose the correct genitive particle: “There are archers outside the temple.”)",
    ["གི", "གྱི", "ཀྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ལྷ་ཁང” ends in ང, so: ལྷ་ཁང་གི་ (The Grammar of Dzongkha, p. 103; ལྷ་ཁང temple, ཕྱི་ཁར outside, མདའ་རྩེདཔ archer: DDC p. 1073, p. 576, p. 444).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “dew” is correct?)", ["ཟིལ་པ", "ཟིལ་བ", "ཟི་ལ་པ", "ཟིལ་ཕ"], 0,
    "Dew is spelt ཟིལ་པ (DDC p. 838).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “monkey” is correct?)", ["སྤྲེའུ", "སྤྲེའོ", "སྤྲེ་འུ", "སྤྲིའུ"], 0,
    "Monkey is spelt སྤྲེའུ (DDC p. 549).")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch34():
    from collections import Counter
    from fractions import Fraction as F
    from math import hypot
    reg = {2017: 183287, 2018: 202290, 2019: 243400}  # REAL (Bhutan Tourism Monitor)
    intl = {2017: 71417, 2018: 71807, 2019: 72199}  # REAL (Bhutan Tourism Monitor)
    assert reg[2017] + intl[2017] == 254704 and reg[2018] + intl[2018] == 274097 and reg[2019] + intl[2019] == 315599  # published totals
    assert reg[2019] - reg[2017] == 60113 and reg[2019] - reg[2018] == 41110 and reg[2018] - reg[2017] == 19003
    assert intl[2019] - intl[2017] == 782 and intl[2019] - intl[2018] == 392 and intl[2018] - intl[2017] == 390
    assert round(reg[2018] / (reg[2018] + intl[2018]) * 100) == 74 and round((reg[2019] - reg[2018]) / reg[2018] * 100) == 20
    assert round((reg[2019] - reg[2018]) / reg[2019] * 100) == 17 and round(reg[2019] / intl[2019], 1) == 3.4 and round(reg[2017] / intl[2017], 1) == 2.6
    assert sum(intl.values()) == 215423 and sum(reg.values()) == 628977
    a24, a25, ja24, ja25, ind, oth = 5092, 10010, 83241, 115536, 6307, 3703  # REAL (Department of Tourism, Aug 2025 bulletin)
    assert ind + oth == a25 and round((a25 - a24) / a24 * 100) == 97 and round((a25 - a24) / a25 * 100) == 49 and ja25 - ja24 == 32295 and a25 - a24 == 4918
    assert round(ind / a25 * 100) == 63 and ja25 - a25 == 105526 and ja25 - a24 == 110444 and ja24 - a24 == 78149 and ja25 + a25 == 125546
    assert ja25 / 8 == 14442 and round(ja25 / 9) == 12837 and round(ja24 / 8) == 10405 and round(ja25 / 10) == 11554
    paro, pling = 4670, 4447  # REAL (same bulletin); other = remainder
    other = a25 - paro - pling
    assert other == 893 and round(paro / a25 * 100) == 47 and round(pling / a25 * 100) == 44 and paro - pling == 223 and paro - other == 3777
    assert round(pling / a25 * 360) == 160 and round(paro / a25 * 360) == 168 and round(other / a25 * 360) == 32
    occ = [30, 45, 70, 85, 60, 40]
    assert occ.index(max(occ)) == 3 and max(range(5), key=lambda i: occ[i + 1] - occ[i]) == 1 and sum(occ) / 6 == 55 and 40 * occ[4] / 100 == 24
    assert round((occ[3] - occ[5]) / occ[3] * 100) == 53
    s = sorted([14, 6, 21, 8, 17, 11]); assert (s[2] + s[3]) / 2 == 12.5 and round(sum(s) / 6, 1) == 12.8
    v = [18, 4, 27, 11, 9]; assert max(v) - min(v) == 23 and sum(v) / 5 == 13.8
    assert 2 * 3 * 4 == 24 and 1 * 5 * 6 == 30 and 3 * 2 * 7 == 42 and [n * (n + 1) for n in range(1, 6)] == [2, 6, 12, 20, 30]
    assert 52 - 19 + 1 == 34 and round(.35 * 460, 6) == 161 and (1250 - 1050) / 1250 * 100 == 16 and 1260 / 36 == 35
    assert chr(ord("H") - 6) == "B" and [ord(c) for c in "TQMH"] == [84, 81, 77, 72] and [chr(67 + 3 * k) + chr(88 - 3 * k) for k in range(4)] == ["CX", "FU", "IR", "LO"] and 53 + 25 == 78 and [b - a for a, b in zip([3, 8, 18, 33, 53], [8, 18, 33, 53])] == [5, 10, 15, 20]
    assert [a * b + a for a, b in [(2, 3), (4, 5), (6, 2), (9, 4)]] == [8, 24, 18, 45] and [625 // 5 ** k for k in range(5)] == [625, 125, 25, 5, 1] and sorted("LGEAE") == sorted("EAGLE")
    assert 60 % 7 == 4 and ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"][(4 + 60) % 7] == "Tue" and 7 * 6 // 2 == 21 and 7 * 22 - 6 * 21 == 28
    assert F(3, 5) * F(5, 6) * 240 == 120 and 3600 // 12 * 7 == 2100 and F(4, 5) * 35 == F(7, 9) * 36 == 28 and hypot(9, 12) == 15
    assert (16 * 60 + 5) - (11 * 60 + 50) == 4 * 60 + 15
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    assert sum("real figures" in x["stem"] for x in Q) == 14
    assert all(x["exp"] and x["topic"] and x["diff"] in ("foundation", "standard", "hard", "advanced") for x in Q)


check_batch34()

NOTE = ("Written by Claude (10 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

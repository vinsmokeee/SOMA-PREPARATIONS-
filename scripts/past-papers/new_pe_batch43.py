# PE batch 43 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a short LIFE STORY
# (རྣམ་ཐར) of Zhabdrung Ngawang Namgyal, 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a
# Dzongkha speaker's check).
# DI (CLIMATE AND WEATHER): the annual rainfall bar chart 2022-2024 and the temperature table use REAL published figures
# of the National Centre for Hydrology and Meteorology (founder rule 30 Nov 2026), each with its source named; all other
# charts are illustrative. Figures were confirmed from web-search extracts (nchm.gov.bt could not be opened from the session):
#   - Area-averaged annual rainfall 2022 = 2,006.55 mm (NCHM, Climate Highlights 2022), 2023 = 1,794.30 mm (NCHM, State of the
#     Climate 2023, https://www.nchm.gov.bt/attachment/ckfinder/userfiles/files/State%20of%20Climate%202023(1).pdf),
#     2024 = 1,802.37 mm (NCHM, State of Climate Report 2024,
#     https://www.nchm.gov.bt/attachment/ckfinder/userfiles/files/State%20of%20Climate%202024_final_18march.pdf).
#     BBS ("Rainfall slightly below average in 2023: NCHM's State of Climate Report", https://www.bbs.bt/news/?p=201267)
#     reports the 2023 fall as about 212 mm, matching 2,006.55 - 1,794.30 = 212.25.
#   - Annual average maximum temperature 2019 = 22.54 °C, 2023 = 23.18 °C, 2024 = 23.31 °C; average minimum 2024 = 12.51 °C
#     (NCHM data as reported by Dawn/ANN, https://dawn.com/news/1901453; 23.18 also in the NCHM 2023 report);
#     2024 annual mean 17.2 °C against a normal of 16.3 °C (BBS, "Bhutan's temperature continues to rise ... NCHM Report",
#     https://www.bbs.bt/224416/). (Business Bhutan gives other 2023 values, so no question uses the 2023 row.)
# English passage facts (postage stamps), checked 18 Dec 2026 from web-search extracts:
#   - First stamps 1962, the year the first regular post office opened (Phuentsholing, 10 Oct 1962); stamps designed and
#     marketed with the American Burt Todd; 3-D stamps 1967 (space theme, called the world's first); steel-foil stamps
#     2 June 1969 and silk stamps 1969; "talking stamps" 1973 = small one-sided records playing folk songs, the national
#     anthem or a short talk on history; the stamps earned foreign exchange and made Bhutan known abroad; Bhutan Postal
#     Museum, Thimphu (Wikipedia, "Postage stamps and postal history of Bhutan",
#     https://en.wikipedia.org/wiki/Postage_stamps_and_postal_history_of_Bhutan; Bhutan Postal Museum, "Rare and Innovative
#     Stamps", https://www.bhutanpostalmuseum.bt/?p=465; Amusing Planet, "The Talking Stamps of Bhutan",
#     https://www.amusingplanet.com/2022/06/the-talking-stamps-of-bhutan.html).
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019). The life story's facts are from the
# Grammar's Appendix Eight, Text D (Dr'asho Rindzi Dorji's essay on Zhabdrung Ngawang Namgyal, pp. 663-670): born 1594 in
# Tibet (p. 663); came to Bhutan in 1616 aged 22 (p. 665); at Cheri (ལྕགས་རི་ལྷ་ཁང) in 1620 founded the first monk body,
# 30 monks (p. 666); first dzong Semtokha 1629, Punakha 1637 (p. 669); named the people འབྲུག་པ and the country འབྲུག་ཡུལ (p. 669).
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-43"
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
           "Bhutan issued its first postage stamps in 1962, the same year its first regular post office opened. Working with "
           "an American businessman, Burt Todd, the young postal service soon began to produce stamps unlike any others. In "
           "1967 it released a set of three-dimensional stamps on the theme of space travel, said to be the first of their "
           "kind anywhere. Two years later came stamps printed on thin steel foil and on silk.\n\n"
           "The most surprising issue appeared in 1973: the “talking stamps”. Each one was a tiny record that could be played "
           "on a record player, and it carried a folk song, the national anthem or a short talk on the country’s history.\n\n"
           "These unusual stamps were sold mostly to collectors abroad. For a small kingdom that few foreigners had visited, "
           "they earned much-needed foreign currency and made Bhutan’s name known around the world. Today many of them can be "
           "seen in the Bhutan Postal Museum in Thimphu.\n\n")
PQ = [
    ("In which year did Bhutan issue its first postage stamps?", ["1962", "1967", "1969", "1973"], 0,
     "“Bhutan issued its first postage stamps in 1962.”"),
    ("What was special about the stamps released in 1967?", ["They were three-dimensional", "They could play music", "They were printed on silk", "They were made of steel foil"], 0,
     "“In 1967 it released a set of three-dimensional stamps on the theme of space travel.” Silk and steel came two years later; the talking stamps came in 1973."),
    ("What could be done with a “talking stamp”?", ["It could be played on a record player", "It could be read aloud by a machine at the post office", "It could be used as a coin", "It could be planted to grow a flower"], 0,
     "“Each one was a tiny record that could be played on a record player.”"),
    ("The word “issue” in the second paragraph most nearly means", ["a set of stamps put on sale at one time", "a problem to be discussed", "a child of a family", "a magazine article"], 0,
     "Here an issue is a set of stamps released by the post office at one time; the other meanings of the word do not fit the sentence."),
    ("According to the passage, how did the unusual stamps help Bhutan?", ["They earned foreign currency and made the country known abroad", "They paid for the first post office in 1962", "They brought large numbers of tourists every year", "They replaced the national anthem"], 0,
     "“They earned much-needed foreign currency and made Bhutan’s name known around the world.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (2, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b43-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The collection of old stamps ______ kept in a locked glass cabinet.", ["is", "are", "have", "were"], 0,
    "The subject is “collection” (singular), not “stamps”, so the verb is singular: “is”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "standard", FILL + "If I ______ enough money, I would buy the whole set of talking stamps.", ["had", "have", "will have", "would have"], 0,
    "An unreal condition about the present takes the past simple in the if-clause and “would” in the main clause: “If I had …, I would buy”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "foundation", FILL + "My uncle has been collecting stamps ______ 2015.", ["since", "for", "from", "at"], 0,
    "With the present perfect, a starting point in time takes “since”; “for” is used with a length of time (for ten years).", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "This is the stamp ______ my grandfather bought in 1973.", ["which", "who", "whom", "whose"], 0,
    "“Which” refers to things (the stamp); “who” and “whom” refer to people and “whose” shows possession.")
add(ENG, "Grammar", "standard", FILL + "The talking stamps were ______ than any stamps issued before them.", ["more unusual", "most unusual", "unusualer", "more unusualer"], 0,
    "A long adjective forms its comparative with “more”, and “than” shows a comparison of two things: “more unusual than”.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “assent” and “ascent”?",
    ["Assent is agreement or approval; ascent is a climb or upward movement.", "Assent is a climb; ascent is agreement.", "Both mean a smell.", "Both mean a downward slope."], 0,
    "The King gave his assent to the bill; the climbers began their ascent of the peak.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “lucid” is correct?",
    ["The museum guide gave a lucid explanation of how the talking stamps were made.", "He lucided the envelope before posting it.", "The lucid stamp was stuck on the wrong corner.", "She lucidly the letter to her aunt."], 0,
    "Lucid means clear and easy to understand.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “commemorate” mean?", ["To honour and remember an important person or event", "To send a letter by air", "To forget something on purpose", "To sell goods to other countries"], 0,
    "Many stamps are issued to commemorate events, such as a royal wedding or an anniversary.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "The museum keeps one ______ of every stamp that the country has issued.", ["specimen", "spectacle", "spectator", "speculation"], 0,
    "A specimen is a single example kept for display or study; a spectacle is a show, a spectator a watcher, speculation guessing.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “the collecting and study of postage stamps”.", ["Philately", "Numismatics", "Calligraphy", "Cartography"], 0,
    "Philately is stamp collecting; numismatics is coin collecting; calligraphy is beautiful handwriting; cartography is map-making.")

for sent, right, wrong, exp in [
    ("The three-dimensional stamps were a NOVEL idea in 1967.", "new and original", ["old-fashioned", "costly", "boring"], "Novel (adjective) means new and unusual."),
    ("Collectors abroad were EAGER to buy the talking stamps.", "keen", ["afraid", "unwilling", "slow"], "Eager means wanting very much to do something; keen."),
    ("The first stamps of 1962 are now COVETED by collectors.", "greatly desired", ["ignored", "destroyed", "printed"], "To covet is to want something very much, so coveted means greatly desired."),
    ("The INDUSTRIOUS postman delivered every letter before noon.", "hardworking", ["lazy", "careless", "angry"], "Industrious means working hard and steadily."),
    ("The price of rare stamps can SOAR over the years.", "rise sharply", ["fall slowly", "stay the same", "disappear"], "To soar is to rise quickly to a high level."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("genuine", "fake", ["real", "authentic", "true"], "Genuine means real; fake means not real."),
    ("prudent", "reckless", ["careful", "wise", "sensible"], "Prudent means careful and sensible about the future; reckless means acting without thinking of the danger."),
    ("tedious", "interesting", ["dull", "boring", "tiresome"], "Tedious means long and dull; its opposite is interesting."),
    ("dormant", "active", ["inactive", "sleeping", "resting"], "Dormant means inactive or sleeping for a time; its opposite is active."),
    ("candid", "secretive", ["frank", "honest", "open"], "Candid means frank and open; secretive means hiding one’s thoughts or plans."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("genuine",) else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a queue of 38 people at a post office counter, Dorji is 14th from the back. What is his position from the front?", ["25th", "24th", "26th", "23rd"], 0,
    "38 − 14 + 1 = 25th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Five friends posted letters on different days. Rinchen posted after Tandin but before Choki. Namgay posted before Tandin. Lhamo posted last. Who posted second?", ["Tandin", "Namgay", "Rinchen", "Choki"], 0,
    "Namgay is before Tandin, Tandin before Rinchen, Rinchen before Choki, and Lhamo is last: Namgay, Tandin, Rinchen, Choki, Lhamo. The second is Tandin.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 35% of 420?", ["147", "140", "157", "126"], 0,
    "0.35 × 420 = 147.", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "foundation", "The price of a packet of envelopes rises from Nu. 60 to Nu. 69. What is the percentage increase?", ["15%", "9%", "13%", "18%"], 0,
    "Increase 9; 9 ÷ 60 × 100 = 15%.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "A postal clerk sorts 45 letters in 9 minutes. At the same rate, how many letters does she sort in one hour?", ["300", "270", "405", "360"], 0,
    "45 ÷ 9 = 5 letters a minute; 5 × 60 = 300.")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nE  G  J  N  S  ?", ["Y", "X", "W", "Z"], 0,
    "The gaps are +2, +3, +4, +5, so the next gap is +6: S (19) + 6 = Y (25).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Letter series", "standard", "Which pair of letters comes next in the series?\n\nZW  YU  XS  ?", ["WQ", "WR", "VQ", "XQ"], 0,
    "The first letter moves back one (Z, Y, X, W) and the second moves back two (W, U, S, Q): WQ.", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 4, 10, 28, 82, ?", ["244", "246", "164", "240"], 0,
    "Each term is multiplied by 3 and 2 is taken away: 82 × 3 − 2 = 244.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "foundation", "Which number comes next in the series?\n\n5, 10, 8, 16, 14, ?", ["28", "12", "26", "30"], 0,
    "The steps alternate: × 2, − 2, × 2, − 2, × 2. So 14 × 2 = 28.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n3, 4 = 15\n5, 2 = 15\n6, 3 = 24\nthen 8, 5 = ?", ["48", "40", "45", "13"], 0,
    "Rule: multiply the two numbers and add the first. 12 + 3 = 15, 10 + 5 = 15, 18 + 6 = 24, so 40 + 8 = 48.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nEnvelope is to letter as sheath is to:", ["Sword", "Leather", "Belt", "Soldier"], 0,
    "An envelope holds and covers a letter; a sheath holds and covers a sword.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nCalendar is to dates as map is to:", ["Places", "Paper", "Compass", "Journey"], 0,
    "A calendar shows dates; a map shows places.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters ELPOEVEN, you get the name of a(n):", ["Item used for posting letters", "Fruit", "Bird", "River"], 0,
    "ELPOEVEN unscrambles to ENVELOPE.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which month is the odd one out: April, June, September, December?", ["December", "April", "June", "September"], 0,
    "April, June and September each have 30 days; December has 31.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All postmen are walkers. No walker is lazy.\n\nConclusions:\nI. No postman is lazy.\nII. Some lazy people are postmen.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "Every postman is a walker and no walker is lazy, so no postman is lazy (I follows); II contradicts I, so it does not follow.")
add(A, "Logical puzzles", "standard", "If 1 August of a year is a Friday, what day of the week is 1 September of the same year?", ["Monday", "Sunday", "Tuesday", "Friday"], 0,
    "August has 31 days = 4 weeks + 3 days, so 1 September is 3 days after Friday: Monday.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "How many different 3-letter codes can be made from the letters P, O, S and T if no letter is used twice in a code?", ["24", "12", "64", "16"], 0,
    "4 choices for the first letter, 3 for the second, 2 for the third: 4 × 3 × 2 = 24.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A postman delivered 3/5 of his letters in the morning and 1/4 of the remaining letters in the afternoon. 60 letters were left. How many letters did he start with?", ["200", "240", "150", "300"], 0,
    "After the morning 2/5 remain; 1/4 of 2/5 = 1/10 goes in the afternoon, leaving 2/5 − 1/10 = 3/10. 3/10 of the total = 60, so the total is 200.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "standard", "Pema and Kinley share some stamps in the ratio 2 : 5. Kinley has 72 more stamps than Pema. How many stamps are there in all?", ["168", "144", "120", "252"], 0,
    "The difference is 5 − 2 = 3 parts = 72, so 1 part = 24; the total is 7 × 24 = 168.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: (1/3)²\nColumn B: 1/8", ["Column B is greater", "Column A is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "(1/3)² = 1/9, and 1/9 is less than 1/8.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "standard", "A postman walks 5 km north, turns right and walks 3 km, then turns right again and walks 5 km. Where is he now from his starting point?", ["3 km east", "3 km west", "13 km north", "5 km south"], 0,
    "North 5, then right = east 3, then right = south 5. The north and south walks cancel, leaving him 3 km east of the start.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "standard", "A letter is posted at 9:45 a.m. on Monday and arrives 26 hours 30 minutes later. When does it arrive?", ["12:15 p.m. on Tuesday", "11:15 a.m. on Tuesday", "12:15 a.m. on Tuesday", "12:45 p.m. on Tuesday"], 0,
    "24 hours later is 9:45 a.m. on Tuesday; 2 hours 30 minutes more gives 12:15 p.m. on Tuesday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which United Nations specialised agency sets the rules for sending mail between countries?", ["Universal Postal Union", "World Trade Organization", "International Telecommunication Union", "World Customs Organization"], 0,
    "The Universal Postal Union (UPU), based in Bern, coordinates international postal services; Bhutan became a member in 1969.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "standard", "What is the main aim of the Paris Agreement on climate change (2015)?", ["To keep the rise in global average temperature well below 2 °C", "To ban all air travel", "To protect only the oceans", "To set world prices for electricity"], 0,
    "Under the Paris Agreement, countries aim to hold global warming well below 2 °C above pre-industrial levels and to try to limit it to 1.5 °C.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a square sheet of stamps. How many stamps will Figure 6 have?",
    ["36", "25", "30", "49"], 0,
    "Figures 1–4 have 1, 4, 9 and 16 stamps (1 × 1, 2 × 2, 3 × 3, 4 × 4), so Figure 6 has 6 × 6 = 36.", image="/papers/soma/b43-sheets.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: National Centre for Hydrology and Meteorology) and answer the question.\n\n"
IMG = "/papers/soma/b43-rain.png"
SRC = " Source: National Centre for Hydrology and Meteorology (NCHM), Climate Highlights 2022 and State of the Climate reports 2023 and 2024 (area-averaged annual rainfall)."
add(DI, "Bar charts", "foundation", G + "In which year was Bhutan’s annual rainfall the lowest?", ["2023", "2022", "2024", "It was the same in all three years"], 0, "2023 has the shortest bar (1,794.30 mm)." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", G + "By how much did the rainfall fall from 2022 to 2023?", ["212.25 mm", "204.18 mm", "8.07 mm", "222.25 mm"], 0, "2,006.55 − 1,794.30 = 212.25 mm." + SRC, image=IMG)
add(DI, "Bar charts", "advanced", G + "By about what percentage did the rainfall fall from 2022 to 2023?", ["About 10.6%", "About 11.8%", "About 9.4%", "About 21.2%"], 0,
    "212.25 ÷ 2,006.55 × 100 ≈ 10.6%. (Dividing by the 2023 figure instead gives 11.8%, which is wrong: a fall is measured from the starting year.)" + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "What was the average annual rainfall over the three years shown?", ["1,867.74 mm", "1,802.37 mm", "1,900.43 mm", "1,834.25 mm"], 0,
    "(2,006.55 + 1,794.30 + 1,802.37) ÷ 3 = 5,603.22 ÷ 3 = 1,867.74 mm." + SRC, image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b43-raindays.png"
add(DI, "Bar charts", "foundation", B + "How many more rainy days were there in July than in May?", ["13", "11", "9", "41"], 0, "27 − 14 = 13.", image=IMG)
add(DI, "Bar charts", "standard", B + "What was the average number of rainy days per month over the five months?", ["21.2", "22", "20.6", "106"], 0, "14 + 22 + 27 + 25 + 18 = 106; 106 ÷ 5 = 21.2.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b43-temps.png"
add(DI, "Line charts", "foundation", L + "In which month was the difference between the two towns the greatest?", ["January", "March", "April", "June"], 0,
    "Differences: Jan 10, Feb 9, Mar 8, Apr 6, May 6, Jun 5. The greatest is January.", image=IMG)
add(DI, "Line charts", "foundation", L + "By how many degrees did Town P’s temperature rise from January to June?", ["16 °C", "11 °C", "26 °C", "14 °C"], 0, "26 − 10 = 16 °C.", image=IMG)
add(DI, "Line charts", "standard", L + "What was Town Q’s average temperature over the six months?", ["26 °C", "25 °C", "27 °C", "28 °C"], 0,
    "20 + 22 + 25 + 28 + 30 + 31 = 156; 156 ÷ 6 = 26 °C.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two months did Town P’s temperature rise the most?", ["March and April", "February and March", "January and February", "May and June"], 0,
    "Rises for Town P: 3, 4, 5, 2, 2. The largest (5 °C) is from March (17) to April (22).", image=IMG)
add(DI, "Line charts", "foundation", L + "In how many of the six months was Town Q’s temperature 25 °C or more?", ["4", "3", "5", "2"], 0,
    "March 25, April 28, May 30 and June 31: four months.", image=IMG)
T = ("Study the table (real figures; source: National Centre for Hydrology and Meteorology) and answer the question.\n\n"
     "Bhutan’s yearly temperatures, averaged over the country\n\n| Measure | °C |\n|---|---|\n"
     "| Average maximum temperature, 2019 | 22.54 |\n| Average maximum temperature, 2023 | 23.18 |\n"
     "| Average maximum temperature, 2024 | 23.31 |\n| Average minimum temperature, 2024 | 12.51 |\n"
     "| Annual mean temperature, 2024 | 17.2 |\n| Long-term normal annual mean | 16.3 |\n\n")
SRC = " Source: National Centre for Hydrology and Meteorology (NCHM), State of the Climate report 2024 and NCHM figures as reported by BBS and Dawn."
add(DI, "Tables", "foundation", T + "By how much did the average maximum temperature rise from 2019 to 2024?", ["0.77 °C", "0.64 °C", "0.13 °C", "1.77 °C"], 0, "23.31 − 22.54 = 0.77 °C." + SRC)
add(DI, "Tables", "foundation", T + "By how much was the 2024 annual mean temperature above the long-term normal?", ["0.9 °C", "1.9 °C", "0.09 °C", "0.7 °C"], 0, "17.2 − 16.3 = 0.9 °C." + SRC)
add(DI, "Tables", "standard", T + "What is the difference between the average maximum and the average minimum temperature in 2024?", ["10.80 °C", "11.80 °C", "10.08 °C", "9.80 °C"], 0, "23.31 − 12.51 = 10.80 °C." + SRC)
S = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Stamps sold at a post office in one day\n\n| Value of stamp | Number sold |\n|---|---|\n| Nu. 5 | 120 |\n| Nu. 10 | 85 |\n| Nu. 20 | 40 |\n| Nu. 50 | 12 |\n\n")
add(DI, "Tables", "standard", S + "How much money did the post office receive from these stamps?", ["Nu. 2,850", "Nu. 2,650", "Nu. 3,050", "Nu. 257"], 0,
    "120 × 5 + 85 × 10 + 40 × 20 + 12 × 50 = 600 + 850 + 800 + 600 = Nu. 2,850.")
add(DI, "Tables", "standard", S + "Which value of stamp brought in the most money?", ["Nu. 10", "Nu. 5", "Nu. 20", "Nu. 50"], 0,
    "Income: Nu. 5 → 600, Nu. 10 → 850, Nu. 20 → 800, Nu. 50 → 600. The most is from the Nu. 10 stamp.")
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b43-seasons.png"
add(DI, "Pie charts", "foundation", P + "How many millimetres of rain fell in the monsoon season?", ["1,400 mm", "1,200 mm", "700 mm", "1,600 mm"], 0, "70% of 2,000 = 1,400 mm.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does the pre-monsoon slice make?", ["64.8°", "18°", "72°", "54.8°"], 0, "18% of 360° = 64.8°.", image=IMG)
add(DI, "Pie charts", "standard", P + "What fraction of the yearly rainfall fell in winter?", ["1/25", "1/4", "1/40", "2/25"], 0, "4% = 4/100 = 1/25.", image=IMG)
add(DI, "Statistics basics", "standard", "The highest temperatures (°C) recorded in a town on seven days were 18, 21, 19, 23, 21, 17 and 20. What is the median?", ["20", "21", "19.9", "19"], 0,
    "In order: 17, 18, 19, 20, 21, 21, 23. The middle (4th) value is 20.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "The rainfall (mm) at a station on seven days was 12, 0, 8, 12, 5, 0 and 12. What is the mode?", ["12", "0", "7", "8"], 0,
    "12 occurs three times, more than any other value, so the mode is 12.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the range of 31, 24, 28, 35 and 26?", ["11", "7", "35", "9"], 0,
    "Largest − smallest = 35 − 24 = 11.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "The average rainfall on the first four days of a week was 15 mm. The average for the first five days was 14 mm. How much rain fell on the fifth day?", ["10 mm", "14 mm", "15 mm", "11 mm"], 0,
    "5 × 14 = 70; 4 × 15 = 60; 70 − 60 = 10 mm.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the temperature of a town changes hour by hour during one day?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "A change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nIn every row the third number is made from the first two by the same rule. What number should take the place of the question mark?", ["49", "12", "25", "36"], 0,
    "Add the first two numbers and square the result: (2 + 3)² = 25, (4 + 2)² = 36, so (3 + 4)² = 49.", image="/papers/soma/b43-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a short life story, རྣམ་ཐར, of Zhabdrung Ngawang Namgyal; facts from The Grammar of
# Dzongkha, Appendix Eight, Text D, pp. 663-670), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "རྣམ་ཐར།\n"
       "ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་ སྤྱི་ལོ་ ༡༥༩༤ ལུ་ བོད་ལུ་ སྐུ་འཁྲུངས་ཡི།\n"
       "སྤྱི་ལོ་ ༡༦༡༦ ལུ་ དགུང་ལོ་ ༢༢ བཞེསཔ་ད་ འབྲུག་ལུ་ བྱོན་ཡི།\n"
       "སྤྱི་ལོ་ ༡༦༢༠ ལུ་ ལྕགས་རི་ལྷ་ཁང་ནང་ དགེ་སློང་གི་སྡེ་ དང་པ་ བཙུགས་གནང་ཡི། སྡེ་འདི་ནང་ དགེ་སློང་ ༣༠ ཡོད།\n"
       "སྤྱི་ལོ་ ༡༦༢༩ ལུ་ སེམས་རྟོགས་ཁའི་རྫོང་ བཞེངས་གནང་ཡི། འདི་ ཞབས་དྲུང་གིས་ བཞེངས་མི་ རྫོང་ དང་པ་ ཨིན།\n"
       "སྤྱི་ལོ་ ༡༦༣༧ ལུ་ སྤུ་ན་ཁ་རྫོང་ བཞེངས་གནང་ཡི།\n"
       "ཞབས་དྲུང་གིས་ མི་ལུ་ འབྲུག་པ་ དང་ རྒྱལ་ཁབ་ལུ་ འབྲུག་ཡུལ་ ཟེར་ མིང་ བཏགས་གནང་ཡི།\n\n")
GR = " (Facts from The Grammar of Dzongkha, Appendix Eight, Text D, pp. 663–670; place names as spelt there and on p. 467.)"
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཞབས་དྲུང་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ལུ་ སྐུ་འཁྲུངས་ཡི་ག?", "In which year was the Zhabdrung born?", ["༡༥༩༤", "༡༦༡༦", "༡༦༢༠", "༡༦༣༧"], 0,
     "1594 (༡༥༩༤); སྐུ་འཁྲུངས = born (honorific), DDC Dictionary p. 32.", "foundation"),
    ("ཞབས་དྲུང་ འབྲུག་ལུ་ བྱོནམ་ད་ དགུང་ལོ་ ག་དེམ་ཅིག་ བཞེསཔ་ཨིན་ན?", "How old was the Zhabdrung when he came to Bhutan?", ["༢༢", "༡༦", "༣༠", "༢༩"], 0,
     "22 (༢༢); དགུང་ལོ = age (honorific), DDC Dictionary p. 142.", "foundation"),
    ("ཞབས་དྲུང་གིས་ བཞེངས་མི་ རྫོང་ དང་པ་ ག་འདི་སྨོ?", "Which was the first dzong the Zhabdrung built?", ["སེམས་རྟོགས་ཁའི་རྫོང", "སྤུ་ན་ཁ་རྫོང", "བཀྲ་ཤིས་ཆོས་རྫོང", "མགར་ས་རྫོང"], 0,
     "Semtokha Dzong, built in 1629 (“འདི་ ཞབས་དྲུང་གིས་ བཞེངས་མི་ རྫོང་ དང་པ་ ཨིན”); Punakha came in 1637.", "standard"),
    ("ལྕགས་རི་ལྷ་ཁང་གི་ དགེ་སློང་གི་སྡེ་ནང་ དགེ་སློང་ ག་དེམ་ཅིག་ ཡོད་ག?", "How many monks were in the monk body at Cheri?", ["༣༠", "༢༢", "༡༦", "༡༢"], 0,
     "30 monks (༣༠); དགེ་སློང = monk, DDC Dictionary p. 143.", "standard"),
    ("ཞབས་དྲུང་གིས་ རྒྱལ་ཁབ་ལུ་ མིང་ ག་ཅི་ བཏགས་གནང་ཡི་ག?", "What name did the Zhabdrung give to the country?", ["འབྲུག་ཡུལ", "འབྲུག་པ", "བོད", "སྤུ་ན་ཁ"], 0,
     "འབྲུག་ཡུལ (Bhutan, DDC Dictionary p. 647); འབྲུག་པ (Bhutanese) is the name he gave to the people.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + GR, passage="soma-b43-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཕྱག་ཤུལ", "མཛད་ཤུལ", ["ཟམ", "སྐར་མ", "ལྷ་ཁང"], "legacy", "574 and 787"),
    ("ཐུགས་དམ", "སྐུ་མཚམས", ["ནུབ་མོ", "སློབ་གྲྭ", "བོད"], "deep concentration, prayer; retreat (honorific)", "360 and 34"),
    ("སྐུ་གདུང", "སྐུ་ཕུང", ["ཟླ་འོད", "སྤྱི་ལོ", "ལམ་སྟོན"], "remains, body of a departed lama (honorific)", 34),
    ("ཞལ་ཚབ", "སྐུ་ཚབ", ["གྲིབ་མ", "རྒྱལ་ཁབ", "ཟམ"], "representative (honorific)", "808 and 34"),
    ("བཀའ་སྲུང", "ཆོས་སྲུང", ["སློབ་གྲྭ", "ནུབ་མོ", "སྐར་མ"], "protector of the Dharma, guardian deity", "16 and 262"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning. Source: DDC Dzongkha-English Dictionary, {'pp.' if not str(pg).isdigit() else 'p.'} {pg} (marked SYN).")
add(DZ, "Antonyms", "standard", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ ཕྱི་པ་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “He is not a NON-BUDDHIST. He is ___.”)",
    ["ནང་པ", "ཕྱི་པ", "ཟླ་འོད", "ནུབ་མོ"], 0, "The opposite of ཕྱི་པ (non-Buddhist) is ནང་པ (Buddhist). Source: DDC Dzongkha-English Dictionary, pp. 577 and 483 (marked OPP).")
add(DZ, "Antonyms", "foundation", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nའདི་ ཞིང་ཁམས་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “This is not PARADISE. It is ___.”)",
    ["དམྱལ་བ", "ཞིང་ཁམས", "ལམ་སྟོན", "ཟླ་འོད"], 0, "The opposite of ཞིང་ཁམས (paradise, pure land) is དམྱལ་བ (hell). Source: DDC Dzongkha-English Dictionary, pp. 811 and 712 (marked OPP).")
for w, o, wrong, en, pg in [
    ("སྔ་དར", "ཕྱི་དར", ["ཆོས་སྲིད", "ལོ་རྒྱུས", "སྤྱི་ལོ"], "the early spread (of the Dharma) / the later spread", "222 and 577"),
    ("ཐེག་ཆེན", "ཐེག་དམན", ["ལྷ་ཁང", "ཟམ", "སྐར་མ"], "Mahayana / Hinayana", "363"),
    ("ཡན་ཆད", "མན་ཆད", ["ཟླ་འོད", "སློབ་གྲྭ", "གྲིབ་མ"], "above, onwards / below, under", "872 and 702"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'p.' if str(pg).isdigit() else 'pp.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ སྤུ་ན་ཁ་ནང་ཨིན།", "The lama's ___ (residence) is in Punakha.", ["བཞུགས་ས", "སྡོད་ས", "མཚན", "ཡབ་སྲས"],
     "For a lama the honorific of སྡོད་ས (place to live) is བཞུགས་ས. Source: DDC Dzongkha-English Dictionary, pp. 470 and 830."),
    ("ངེའི་ ______ ཐིམ་ཕུག་ནང་ཨིན།", "My ___ (place to live) is in Thimphu.", ["སྡོད་ས", "བཞུགས་ས", "སྐུ་ཚབ", "མཚན"],
     "Honorific words are not used for oneself, so the plain word སྡོད་ས is correct. Source: DDC Dzongkha-English Dictionary, p. 470."),
    ("བླམ་གྱི་ ______ ག་ཅི་ཨིན་ན?", "What is the lama's ___ (name)?", ["མཚན", "མིང", "བཞུགས་ས", "སྐུ་ཕུང"],
     "For a lama the honorific of མིང (name) is མཚན. Source: DDC Dzongkha-English Dictionary, pp. 688 and 777."),
    ("ངེའི་ ______ རྡོ་རྗེ་ཨིན།", "My ___ (name) is Dorji.", ["མིང", "མཚན", "སྐུ་ཚབ", "ཡབ་སྲས"],
     "Honorific words are not used for oneself, so the plain word མིང is correct. Source: DDC Dzongkha-English Dictionary, p. 688."),
    ("རྒྱལ་པོ་ ______ གཉིས་ ལྷ་ཁང་ནང་ བྱོན་ཡི།", "The king, ___ (father and son), came to the temple.", ["ཡབ་སྲས", "ཕ་བུ", "སྡོད་ས", "མིང"],
     "For a king the honorific of ཕ་བུ (father and son) is ཡབ་སྲས. Source: DDC Dzongkha-English Dictionary, pp. 557 and 873."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "foundation", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nའདི་ ཞབས་དྲུང་______་ རྣམ་ཐར་ཨིན།\n\n(Choose the correct genitive particle: “This is the Zhabdrung's biography.”)",
    ["གི", "ཀྱི", "གྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “ཞབས་དྲུང” ends in ང, so: ཞབས་དྲུང་གི་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་______་ སེམས་རྟོགས་ཁའི་རྫོང་ བཞེངས་གནང་ཡི།\n\n(Choose the correct ergative particle: “Zhabdrung Ngawang Namgyal built Semtokha Dzong.”)",
    ["གྱིས", "ཀྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: གྱིས after ན, མ, ར and ལ. “རྣམ་རྒྱལ” ends in ལ, so: རྣམ་རྒྱལ་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nའདི་ བོད་______་ ལོ་རྒྱུས་ཨིན།\n\n(Choose the correct genitive particle: “This is the history of Tibet.”)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “བོད” ends in ད, so: བོད་ཀྱི་ (The Grammar of Dzongkha, ch. 4, p. 103; བོད་ཀྱི་ is also written so in Appendix Eight, p. 664).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “biography, life story” is correct?)", ["རྣམ་ཐར", "ནམ་ཐར", "རྣམ་མཐར", "རྣམས་ཐར"], 0,
    "Biography is spelt རྣམ་ཐར. Source: DDC Dzongkha-English Dictionary, p. 514.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the honorific word for “build, construct” is correct?)", ["བཞེངས", "བཞེང", "གཞེངས", "བཞིངས"], 0,
    "The honorific verb ‘construct, erect’ (also ‘stand up’) is spelt བཞེངས. Source: DDC Dzongkha-English Dictionary, p. 830.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch43():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose
    rain = {2022: 2006.55, 2023: 1794.30, 2024: 1802.37}  # REAL (NCHM area-averaged annual rainfall)
    assert min(rain, key=rain.get) == 2023 and isclose(rain[2022] - rain[2023], 212.25) and isclose(rain[2024] - rain[2023], 8.07)
    assert round((rain[2022] - rain[2023]) / rain[2022] * 100, 1) == 10.6 and round((rain[2022] - rain[2023]) / rain[2023] * 100, 1) == 11.8
    assert round(sum(rain.values()), 2) == 5603.22 and round(sum(rain.values()) / 3, 2) == 1867.74
    t = {"max2019": 22.54, "max2023": 23.18, "max2024": 23.31, "min2024": 12.51, "mean2024": 17.2, "normal": 16.3}  # REAL (NCHM)
    assert isclose(t["max2024"] - t["max2019"], 0.77) and isclose(t["mean2024"] - t["normal"], 0.9) and isclose(t["max2024"] - t["min2024"], 10.80)
    rd = {"May": 14, "Jun": 22, "Jul": 27, "Aug": 25, "Sep": 18}
    assert rd["Jul"] - rd["May"] == 13 and sum(rd.values()) == 106 and sum(rd.values()) / 5 == 21.2 and max(rd, key=rd.get) == "Jul"
    p, q = [10, 13, 17, 22, 24, 26], [20, 22, 25, 28, 30, 31]
    diffs = [b - a for a, b in zip(p, q)]; assert diffs == [10, 9, 8, 6, 6, 5] and diffs.index(max(diffs)) == 0 and diffs.count(max(diffs)) == 1
    rises = [p[i + 1] - p[i] for i in range(5)]; assert rises == [3, 4, 5, 2, 2] and rises.index(max(rises)) == 2 and rises.count(5) == 1
    assert p[-1] - p[0] == 16 and sum(q) / 6 == 26 and sum(v >= 25 for v in q) == 4
    st = {5: 120, 10: 85, 20: 40, 50: 12}; inc = {k: k * v for k, v in st.items()}
    assert sum(inc.values()) == 2850 and max(inc, key=inc.get) == 10 and sorted(inc.values()) == [600, 600, 800, 850] and sum(st.values()) == 257
    assert 2000 * .70 == 1400 and isclose(360 * .18, 64.8) and F(4, 100) == F(1, 25) and 70 + 18 + 8 + 4 == 100
    s = sorted([18, 21, 19, 23, 21, 17, 20]); assert s[3] == 20 and round(sum(s) / 7, 1) == 19.9
    r = [12, 0, 8, 12, 5, 0, 12]; assert Counter(r).most_common(1)[0] == (12, 3) and Counter(r).most_common(2)[1][1] == 2
    assert 35 - 24 == 11 and 5 * 14 - 4 * 15 == 10
    assert [(a + b) ** 2 for a, b in [(2, 3), (4, 2), (3, 4)]] == [25, 36, 49]
    assert 38 - 14 + 1 == 25 and isclose(.35 * 420, 147) and (69 - 60) / 60 * 100 == 15 and 45 // 9 * 60 == 300
    assert [ord(c) - 64 for c in "EGJNS"] == [5, 7, 10, 14, 19] and chr(64 + 19 + 6) == "Y"
    assert [chr(ord("Z") - 3), chr(ord("W") - 6)] == ["W", "Q"]
    assert [2, 4, 10, 28, 82, 244] == [2] + [x * 3 - 2 for x in [2, 4, 10, 28, 82]] and [5, 10, 8, 16, 14, 28] == [5, 5 * 2, 10 - 2, 8 * 2, 16 - 2, 14 * 2]
    assert [a * b + a for a, b in [(3, 4), (5, 2), (6, 3), (8, 5)]] == [15, 15, 24, 48]
    assert sorted("ELPOEVEN") == sorted("ENVELOPE") and (31 % 7) == 3 and ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"][(4 + 3) % 7] == "Mon"
    assert 4 * 3 * 2 == 24
    tot = F(60) / (F(2, 5) - F(2, 5) * F(1, 4)); assert tot == 200 and F(2, 5) * F(1, 4) == F(1, 10)
    assert 72 // 3 * 7 == 168 and 72 % 3 == 0 and F(1, 3) ** 2 == F(1, 9) < F(1, 8)
    assert (9 * 60 + 45 + 26 * 60 + 30) - 24 * 60 == 12 * 60 + 15 and 6 * 6 == 36 and [k * k for k in range(1, 5)] == [1, 4, 9, 16]
    assert len(Q) == 100 and all(len(x["opts"]) == 4 and len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 6 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 7
    assert all(x["exp"] and x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert all("p. " in x["exp"] or "pp. " in x["exp"] for x in Q if x["sec"] == DZ)
    assert len({x["stem"].strip().split("\n")[-1] for x in Q if x.get("passage")}) == 10


check_batch43()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts marked real figures: the numbers were confirmed from web-search extracts of the named official sources (the official sites could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

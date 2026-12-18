# PE batch 44 (written by Claude, 18 Dec 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on a WEATHER BULLETIN
# (གནམ་གཤིས་ གནས་ཚུལ; the DDC Dictionary spells 'weather' གནམ་གཤིས, p. 499), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI (BANKING AND FINANCE): the Bank of Bhutan net-profit bar chart 2023-2025 and the Bank of Bhutan table (loans and
# advances to customers 2023-2024, customer deposits 2024-2025, NPL ratio 2023-2024) use REAL published figures from the
# bank's audited annual reports (founder rule 30 Nov 2026), each with its source named:
#   - Bank of Bhutan Ltd., Annual Report 2024, https://www.bob.bt/wp-content/uploads/2025/07/Annual-Report-2024.pdf
#     (net profit Nu 1,540.40 million in 2024 against Nu 1,002.49 million in 2023, +53.66%; loans and advances to customers
#     Nu 79,846,695,478.95 (2024) and Nu 76,538,627,843.28 (2023); NPL ratio 2.29% (2023) -> 1.95% (2024)).
#   - Bank of Bhutan Ltd., Annual Report 2025, https://www.bob.bt/wp-content/uploads/2026/06/Annual-Report-2025.pdf
#     (net profit Nu 2,046,791,331.94 in 2025, +33%; deposits from customers Nu 105,692 million (2024) -> Nu 137,400 million (2025)).
#   The figures were confirmed from web-search extracts of these reports (bob.bt could not be opened from the session).
#   All other charts and tables are illustrative.
# English passage facts (glacial lakes / GLOF), checked 18 Dec 2026 from web-search extracts; wording is our own:
#   - 1994 outburst of Luggye (Lugge) Tsho in Lunana after part of its moraine dam failed; the flood went down the Pho Chhu
#     and damaged part of Punakha Dzong (Watanabe & Rothacher, "The 1994 Lugge Tsho glacial lake outburst flood, Bhutan
#     Himalaya", https://www.researchgate.net/publication/284341651_The_1994_Lugge_Tsho_glacial_lake_outburst_flood_Bhutan_Himalaya;
#     BhutanWiki, "1994 Luggye Tsho outburst flood", https://www.bhutanwiki.org/articles/luggye-tsho-flood-1994).
#   - Thorthormi Tsho was lowered by hand (about 350 workers, above 4,300 m, no heavy machinery) in a UNDP-supported,
#     GEF-funded project that ended in 2012 (UNDP, "Preparing for a 'tsunami in the sky'",
#     https://stories.undp.org/preparing-for-a-tsunami-in-the-sky; CTCN, "Artificial lowering of a glacial lake",
#     https://www.ctc-n.org/products/artificial-lowering-glacial-lake).
#   - Early-warning sirens: near the lakes they sound automatically when sensors detect an abnormal change in water level
#     (communities there have only minutes); further downstream a team watching 24 hours a day sets them off
#     (AFP, "Round-the-clock monitors protecting Bhutan from glacier risk", The Star, 9 Sep 2026,
#     https://www.thestar.com.my/aseanplus/aseanplus-news/2026/09/09/round-the-clock-monitors-protecting-bhutan-from-glacier-risk).
#   Uncertain numbers (deaths in 1994, metres lowered, number of lakes) are left out because sources disagree.
# Dzongkha: DDC Dzongkha-English Dictionary (2013) and The Grammar of Dzongkha (2019); pages cited in each explanation.
#   Weather verbs follow the Grammar's examples ཁཝ་རྐྱབ་འོང 'it may snow', ཆརཔ་རྐྱབ་འོང 'it will rain' (ch. 7, p. 333);
#   Paro is spelt སྤ་གྲོ as in the Grammar (p. 1).
# parent = (year, stem prefix) of the real BCSE question a twin is based on (same values as batch 39).
BATCH = "pe-batch-44"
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
           "The high valleys of northern Bhutan hold many lakes fed by melting glaciers. Most of them are harmless, but a few "
           "are held back only by moraines, the loose heaps of rock and gravel that a glacier pushes along and leaves behind. "
           "If such a natural dam fails, the lake can empty in a few hours.\n\n"
           "This happened in October 1994, when part of the moraine holding back Luggye Tsho in Lunana collapsed. The water "
           "raced down the Pho Chhu and damaged part of Punakha Dzong, far downstream.\n\n"
           "Since then Bhutan has acted on two fronts. At Thorthormi Tsho, which lies more than 4,300 metres above sea level, "
           "about 350 workers lowered the water by hand, because heavy machines could not be brought to such a remote site. "
           "The project, supported by the United Nations Development Programme, ended in 2012.\n\n"
           "Bhutan has also built an early-warning system. Close to the lakes, sirens sound automatically as soon as sensors "
           "detect an unusual change in the water level, since people living there would have only minutes to escape. "
           "Further downstream, a team that keeps watch day and night decides when to sound the alarm.\n\n")
PQ = [
    ("According to the passage, what is a moraine?", ["A loose heap of rock and gravel left behind by a glacier", "A lake formed by heavy rain", "A wall built by engineers to hold water", "A siren placed near a lake"], 0,
     "“Moraines, the loose heaps of rock and gravel that a glacier pushes along and leaves behind.”"),
    ("Which building was damaged by the 1994 flood?", ["Part of Punakha Dzong", "A school in Lunana", "The dam at Thorthormi Tsho", "A bridge in Thimphu"], 0,
     "“The water raced down the Pho Chhu and damaged part of Punakha Dzong.”"),
    ("Why was the water of Thorthormi Tsho lowered by hand?", ["Heavy machines could not be brought to such a high, remote site", "Machines were too expensive to hire", "The workers wanted to avoid noise", "The lake was too small for machines"], 0,
     "“About 350 workers lowered the water by hand, because heavy machines could not be brought to such a remote site.”"),
    ("Why do the sirens close to the lakes sound automatically?", ["People living there would have only minutes to escape", "No one lives near the lakes", "The team downstream sleeps at night", "The sensors cannot measure water levels"], 0,
     "“Since people living there would have only minutes to escape.”"),
    ("The word “detect” in the last paragraph most nearly means", ["notice or discover", "prevent", "create", "ignore"], 0,
     "To detect is to notice or discover something; the sensors notice a change in the water level."),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard" if i in (3, 4, 5) else "foundation", PASSAGE + s, o, a, e, passage="soma-b44-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "advanced", FILL + "If the warning ______ earlier, more crops would have been saved.", ["had come", "came", "has come", "would come"], 0,
    "A condition about the past that did not happen (third conditional) takes the past perfect in the if-clause: “had come … would have been saved”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "The siren, together with the radio messages, ______ people in time.", ["warns", "warn", "are warning", "have warned"], 0,
    "A phrase beginning “together with” does not change the subject; “the siren” is singular, so the verb is “warns”.",
    parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "She has worked at the weather station ______ 2018.", ["since", "for", "from", "in"], 0,
    "With the present perfect, a starting point in time takes “since”; “for” is used with a length of time (for eight years).",
    parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "advanced", FILL + "Not only ______ the flood damage the dzong, but it also washed away two bridges.", ["did", "had", "was", "has"], 0,
    "When a sentence begins with “Not only”, the helping verb comes before the subject; with the past-tense main verb “damage” this is “did”: “Not only did the flood damage …”.")
add(ENG, "Grammar", "foundation", FILL + "The villagers were warned ______ crossing the swollen river.", ["against", "for", "with", "at"], 0,
    "To warn someone against doing something is to tell them not to do it.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “alternate” and “alternative”?",
    ["“Alternate” means every second one or taking turns; “alternative” means another possible choice.", "Both mean a meeting held at night.", "“Alternative” means every second day; “alternate” means a kind of tree.", "Both mean exactly the same as “final”."], 0,
    "Water is released on alternate days (every second day); if the road is blocked, take the alternative route (another choice).",
    parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “cascade” is correct?",
    ["Water cascaded down the rocks into the pool below.", "She cascaded her book on the shelf.", "The cascade dog barked all night.", "He cascades very slowly when he is tired."], 0,
    "To cascade is to pour or fall down in large amounts, like a waterfall.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “tributary” mean?", ["A stream or river that flows into a larger river", "A tax paid to a king", "The source of a glacier", "A bridge across a river"], 0,
    "A tributary joins a bigger river; for example, smaller streams join the Pho Chhu.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "foundation", FILL + "When the siren sounded, the villagers were ______ to higher ground.", ["evacuated", "evaporated", "elevated", "eliminated"], 0,
    "To evacuate people is to move them from a dangerous place to a safe one.",
    parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "standard", "Choose one word for: “a scientist who studies glaciers”.", ["Glaciologist", "Geologist", "Meteorologist", "Seismologist"], 0,
    "A glaciologist studies glaciers; a geologist studies rocks, a meteorologist the weather and a seismologist earthquakes.")

for sent, right, wrong, exp in [
    ("The wall of rock holding back the lake looked PRECARIOUS.", "likely to give way", ["beautiful", "ancient", "smooth"], "Precarious means not safe or firm; likely to fall."),
    ("The rescue team responded PROMPTLY to the alarm.", "without delay", ["slowly", "loudly", "rudely"], "Promptly means quickly, at once."),
    ("The workers remained RESOLUTE despite the bitter cold.", "determined", ["tired", "frightened", "careless"], "Resolute means firm in purpose; determined."),
    ("Many glaciers are DWINDLING year by year.", "shrinking", ["growing", "moving", "freezing"], "Dwindling means becoming gradually smaller."),
    ("The villagers felt APPREHENSIVE as the river rose.", "anxious", ["cheerful", "sleepy", "proud"], "Apprehensive means worried that something bad will happen."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("subside", "rise", ["abate", "ebb", "sink"], "When floodwater subsides it goes down; the opposite is rise. Abate, ebb and sink are close in meaning to subside."),
    ("abrupt", "gradual", ["sudden", "hasty", "sharp"], "Abrupt means sudden; gradual means happening slowly, step by step."),
    ("thaw", "freeze", ["melt", "soften", "warm"], "To thaw is to melt; to freeze is to turn into ice."),
    ("turbid", "clear", ["muddy", "cloudy", "murky"], "Turbid water is muddy and cloudy; its opposite is clear."),
    ("sluggish", "brisk", ["slow", "lazy", "idle"], "Sluggish means slow-moving and lacking energy; brisk means quick and lively."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("thaw", "abrupt") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "In a queue of 37 people at a bank counter, Kinley is 12th from the front. What is his position from the back?", ["26th", "25th", "27th", "24th"], 0,
    "37 − 12 + 1 = 26th.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Five water tanks hold different amounts. Tank A holds more than Tank B, Tank C holds less than Tank B, Tank D holds more than Tank A and Tank E holds less than Tank C. Which tank holds the second smallest amount?", ["C", "B", "E", "A"], 0,
    "From most to least: D, A, B, C, E. The smallest is E, so the second smallest is C.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "foundation", "What is 64% of 250?", ["160", "156", "164", "150"], 0,
    "0.64 × 250 = 160 (or 250 ÷ 25 × 16 = 160).", parent=(2011, "3 is 80% of what number?"))
add(A, "Percentages", "standard", "The water in a village reservoir falls from 2,500 kilolitres to 2,000 kilolitres. What is the percentage decrease?", ["20%", "25%", "50%", "80%"], 0,
    "Decrease 500; 500 ÷ 2,500 × 100 = 20%. (25% is the wrong base: 500 ÷ 2,000.)", parent=(2011, "A number increases from 20 to 30"))
add(A, "Rates and cost", "foundation", "Choki deposits Nu. 12,000 at 7.5% simple interest per year. How much interest does she earn in 4 years?", ["Nu. 3,600", "Nu. 900", "Nu. 4,500", "Nu. 3,000"], 0,
    "Interest = 12,000 × 7.5 × 4 ÷ 100 = Nu. 3,600.")
add(A, "Rates and cost", "standard", "Nu. 40,000 is kept in a bank at 5% per year, compounded yearly. What is the amount after 2 years?", ["Nu. 44,100", "Nu. 44,000", "Nu. 4,100", "Nu. 42,000"], 0,
    "After year 1: 40,000 × 1.05 = 42,000. After year 2: 42,000 × 1.05 = Nu. 44,100. (Nu. 44,000 would be simple interest.)")
add(A, "Letter series", "standard", "Which letter comes next in the series?\n\nC  E  H  L  Q  ?", ["W", "V", "X", "U"], 0,
    "The gaps are +2, +3, +4, +5, so the next gap is +6: Q (17) + 6 = W (23).", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n2, 5, 11, 20, 32, ?", ["47", "44", "45", "50"], 0,
    "The differences are 3, 6, 9, 12, so the next difference is 15: 32 + 15 = 47.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n5, 4 = 11\n7, 3 = 11\n6, 6 = 24\nthen 7, 8 = ?", ["41", "15", "56", "42"], 0,
    "Rule: multiply the two numbers and subtract their sum. 20 − 9 = 11, 21 − 10 = 11, 36 − 12 = 24, so 56 − 15 = 41.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nReservoir is to water as granary is to:", ["Grain", "Farmer", "Mill", "Bread"], 0,
    "A reservoir stores water; a granary stores grain.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nAnemometer is to wind speed as rain gauge is to:", ["Rainfall", "Cloud", "Umbrella", "Temperature"], 0,
    "An anemometer measures wind speed; a rain gauge measures rainfall.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "foundation", "If you unscramble the letters RECALIG, you get the name of a:", ["Body of ice", "Bird", "Fruit", "Musical instrument"], 0,
    "RECALIG unscrambles to GLACIER, a large mass of slowly moving ice.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "standard", "Which word is the odd one out: hail, sleet, snow, fog?", ["Fog", "Hail", "Sleet", "Snow"], 0,
    "Hail, sleet and snow fall from clouds to the ground (precipitation); fog is a cloud of tiny water drops near the ground and does not fall.",
    parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: Some savers are farmers. No farmer is lazy.\n\nConclusions:\nI. Some savers are not lazy.\nII. All savers are lazy.",
    ["Only conclusion I follows", "Only conclusion II follows", "Both follow", "Neither follows"], 0,
    "The savers who are farmers are not lazy, so I follows; since some savers are not lazy, II cannot be true.")
add(A, "Logical puzzles", "standard", "Four friends sit in a row facing north. Sonam is to the right of Wangmo, Dechen is to the left of Wangmo, and Phub is to the right of Sonam. Who sits at the left end?", ["Dechen", "Wangmo", "Sonam", "Phub"], 0,
    "From left to right: Dechen, Wangmo, Sonam, Phub. Dechen is at the left end.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "standard", "A bank locker code uses two different letters chosen from A, B, C, D and E, and the order matters (AB is not the same as BA). How many codes are possible?", ["20", "10", "25", "9"], 0,
    "5 choices for the first letter and 4 for the second: 5 × 4 = 20.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "standard", "A water tank is 3/5 full. After 24 litres are used, it is 1/5 full. How many litres does the full tank hold?", ["60", "40", "120", "48"], 0,
    "3/5 − 1/5 = 2/5 of the tank is 24 litres, so the full tank holds 24 × 5 ÷ 2 = 60 litres.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "A father and his son save money in the ratio 7 : 3. Together they save Nu. 4,000 in a month. How much does the son save?", ["Nu. 1,200", "Nu. 2,800", "Nu. 1,333", "Nu. 1,600"], 0,
    "10 parts = 4,000, so 1 part = 400; the son saves 3 × 400 = Nu. 1,200.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: 2/3 of 45\nColumn B: 3/4 of 40", ["The two quantities are equal", "Column A is greater", "Column B is greater", "The relationship cannot be determined"], 0,
    "2/3 of 45 = 30 and 3/4 of 40 = 30, so they are equal.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Pema is facing east. She turns 90° to her left and then turns around completely (180°). Which direction is she facing now?", ["South", "North", "West", "East"], 0,
    "Facing east, a left turn makes her face north; turning around from north makes her face south.", parent=(2010, "Which two statements are needed"))
add(A, "Time and work", "standard", "One pipe can fill a tank in 12 hours and another pipe can fill it in 6 hours. How long will both pipes take to fill the empty tank together?", ["4 hours", "9 hours", "6 hours", "18 hours"], 0,
    "In one hour they fill 1/12 + 1/6 = 3/12 = 1/4 of the tank, so together they take 4 hours.")
add(A, "Time and calendars", "standard", "If today is Saturday, what day of the week will it be 73 days from today?", ["Tuesday", "Monday", "Wednesday", "Saturday"], 0,
    "73 = 10 × 7 + 3. After 70 days it is Saturday again; 3 more days give Tuesday.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "foundation", "Which institution is the central bank of Bhutan?", ["Royal Monetary Authority of Bhutan", "Bank of Bhutan", "National Pension and Provident Fund", "Royal Securities Exchange of Bhutan"], 0,
    "The Royal Monetary Authority of Bhutan, set up in 1982, is the central bank: it issues the ngultrum and supervises banks. Bank of Bhutan is a commercial bank.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "General awareness", "foundation", "What does “ATM” stand for in banking?", ["Automated Teller Machine", "Automatic Transfer Money", "Account Transaction Manager", "Annual Tax Machine"], 0,
    "An ATM (automated teller machine) lets customers take out cash and check their balance without a bank clerk.",
    parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nEach figure is a plus sign made of dots. How many dots will Figure 5 have?",
    ["17", "16", "21", "25"], 0,
    "1, 5, 9, 13: each figure adds one dot to each of the four arms (+4), so Figure 5 has 13 + 4 = 17.", image="/papers/soma/b44-plus.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
G = "Study the bar chart (real figures; source: Bank of Bhutan Annual Reports 2024 and 2025) and answer the question.\n\n"
IMG = "/papers/soma/b44-profit.png"
SRC = " Source: Bank of Bhutan Ltd., audited Annual Report 2024 (2023 and 2024 profits) and Annual Report 2025 (2025 profit)."
add(DI, "Bar charts", "foundation", G + "By how much did the bank’s net profit increase from 2023 to 2025?", ["Nu. 1,044.30 million", "Nu. 537.91 million", "Nu. 506.39 million", "Nu. 3,049.28 million"], 0,
    "2,046.79 − 1,002.49 = Nu. 1,044.30 million." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "By about what percentage did the net profit grow from 2023 to 2024?", ["About 54%", "About 33%", "About 35%", "About 65%"], 0,
    "(1,540.40 − 1,002.49) ÷ 1,002.49 × 100 = 537.91 ÷ 1,002.49 × 100 ≈ 53.7%, about 54% (the bank reports 53.66%). About 33% is the growth from 2024 to 2025." + SRC, image=IMG)
add(DI, "Bar charts", "standard", G + "Which statement about the yearly increase in net profit is correct?", ["The rise from 2023 to 2024 was larger than the rise from 2024 to 2025", "The rise from 2024 to 2025 was larger than the rise from 2023 to 2024", "The two rises were equal", "Profit fell from 2024 to 2025"], 0,
    "2023 to 2024: 1,540.40 − 1,002.49 = 537.91; 2024 to 2025: 2,046.79 − 1,540.40 = 506.39. The first rise is larger." + SRC, image=IMG)
add(DI, "Averages", "standard", G + "What was the average yearly net profit over the three years?", ["Nu. 1,529.89 million", "Nu. 1,540.40 million", "Nu. 1,524.64 million", "Nu. 2,294.84 million"], 0,
    "(1,002.49 + 1,540.40 + 2,046.79) ÷ 3 = 4,589.68 ÷ 3 ≈ Nu. 1,529.89 million." + SRC, image=IMG)
T = ("Study the table (real figures; source: Bank of Bhutan Annual Reports 2024 and 2025) and answer the question.\n\n"
     "Bank of Bhutan: selected figures at 31 December\n\n| Item | 2023 | 2024 | 2025 |\n|---|---|---|---|\n"
     "| Loans and advances to customers (Nu. million) | 76,539 | 79,847 | – |\n"
     "| Deposits from customers (Nu. million) | – | 105,692 | 137,400 |\n"
     "| Non-performing loan (NPL) ratio (%) | 2.29 | 1.95 | – |\n\n")
SRC = " Source: Bank of Bhutan Ltd., audited Annual Report 2024 (loans, NPL ratio) and Annual Report 2025 (deposits); loans rounded to the nearest Nu. million."
add(DI, "Tables", "foundation", T + "By how much did deposits from customers rise from 2024 to 2025?", ["Nu. 31,708 million", "Nu. 32,708 million", "Nu. 31,292 million", "Nu. 57,553 million"], 0,
    "137,400 − 105,692 = Nu. 31,708 million." + SRC)
add(DI, "Tables", "standard", T + "By about what percentage did loans and advances to customers grow from 2023 to 2024?", ["About 4.3%", "About 4.1%", "About 3.3%", "About 43%"], 0,
    "79,847 − 76,539 = 3,308; 3,308 ÷ 76,539 × 100 ≈ 4.32%, about 4.3%. (4.1% comes from dividing by the 2024 figure, the wrong base.)" + SRC)
add(DI, "Tables", "foundation", T + "By how many percentage points did the NPL ratio fall from 2023 to 2024?", ["0.34", "0.44", "3.4", "4.24"], 0,
    "2.29 − 1.95 = 0.34 percentage points." + SRC)
F = ("Study the table (illustrative figures) and answer the question.\n\n"
     "Yearly simple interest rates offered by a bank on fixed deposits\n\n| Term | Rate per year (%) |\n|---|---|\n| 1 year | 6.0 |\n| 2 years | 6.5 |\n| 3 years | 7.0 |\n| 5 years | 7.5 |\n\n")
add(DI, "Tables", "standard", F + "Dawa puts Nu. 20,000 in a 3-year fixed deposit. How much simple interest will he earn over the 3 years?", ["Nu. 4,200", "Nu. 1,400", "Nu. 3,900", "Nu. 4,500"], 0,
    "20,000 × 7.0 × 3 ÷ 100 = Nu. 4,200.")
add(DI, "Tables", "standard", F + "For a deposit of Nu. 50,000, how much more interest is earned in ONE year at the 5-year rate than at the 1-year rate?", ["Nu. 750", "Nu. 3,750", "Nu. 3,000", "Nu. 1,500"], 0,
    "The rates differ by 7.5 − 6.0 = 1.5 percentage points; 1.5% of 50,000 = Nu. 750.")
R = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b44-rain.png"
add(DI, "Line charts", "foundation", R + "Between which two months did the rainfall increase the most?", ["May and June", "April and May", "March and April", "January and February"], 0,
    "Increases: 10, 15, 25, 50, 130 mm. The largest is May to June (240 − 110 = 130 mm).", image=IMG)
add(DI, "Line charts", "foundation", R + "What was the total rainfall at the station over the six months shown?", ["475 mm", "465 mm", "375 mm", "240 mm"], 0,
    "10 + 20 + 35 + 60 + 110 + 240 = 475 mm.", image=IMG)
add(DI, "Line charts", "standard", R + "In which month was the rainfall exactly twice that of the month before?", ["February", "March", "May", "June"], 0,
    "February: 20 = 2 × 10. March 35 ≠ 40, May 110 ≠ 120, June 240 ≠ 220.", image=IMG)
add(DI, "Line charts", "standard", R + "About what percentage of the six-month total fell in June alone?", ["About 51%", "About 46%", "About 23%", "About 74%"], 0,
    "Total 10 + 20 + 35 + 60 + 110 + 240 = 475 mm; 240 ÷ 475 × 100 ≈ 50.5%, about 51%. (About 23% is May’s share; about 74% is May and June together.)", image=IMG)
add(DI, "Line charts", "advanced", R + "By about what percentage did the rainfall increase from April to May?", ["About 83%", "About 45%", "About 50%", "About 183%"], 0,
    "(110 − 60) ÷ 60 × 100 = 50 ÷ 60 × 100 ≈ 83.3%, about 83%.", image=IMG)
P = "Study the pie chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b44-income.png"
add(DI, "Pie charts", "foundation", P + "How much money does the family save each month?", ["Nu. 6,000", "Nu. 4,000", "Nu. 10,000", "Nu. 1,500"], 0, "15% of 40,000 = Nu. 6,000.", image=IMG)
add(DI, "Pie charts", "foundation", P + "What angle at the centre do the “Savings” and “Transport” slices make together?", ["90°", "25°", "54°", "100°"], 0,
    "Savings 15% + transport 10% = 25%; 25% of 360° = 90°. (54° is the savings slice alone.)", image=IMG)
add(DI, "Pie charts", "standard", P + "How much more does the family spend on food than on education each month?", ["Nu. 8,000", "Nu. 12,000", "Nu. 4,000", "Nu. 20,000"], 0,
    "Food 30% − education 10% = 20%; 20% of 40,000 = Nu. 8,000.", image=IMG)
B = "Study the bar chart (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b44-savings.png"
add(DI, "Bar charts", "foundation", B + "Ugyen saved how many times as much as Yangchen?", ["3 times", "2 times", "1.5 times", "4 times"], 0, "1,800 ÷ 600 = 3.", image=IMG)
add(DI, "Bar charts", "standard", B + "What is the median of the five students’ savings?", ["Nu. 1,200", "Nu. 1,500", "Nu. 900", "Nu. 1,000"], 0,
    "In order: 600, 900, 1,200, 1,500, 1,800. The middle value is Nu. 1,200.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the mode of 12, 15, 11, 15, 18, 12 and 15?", ["15", "12", "14", "18"], 0,
    "15 appears three times, more often than any other number (12 appears twice).", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "standard", "What is the median of 7, 3, 9, 12, 5 and 10?", ["8", "9", "7", "7.7"], 0,
    "In order: 3, 5, 7, 9, 10, 12. The two middle values are 7 and 9, so the median is (7 + 9) ÷ 2 = 8.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "Kezang scored 60, 72 and 84 in three tests. What must she score in the fourth test to have an average of 75?", ["84", "75", "78", "90"], 0,
    "She needs 4 × 75 = 300 marks in all; 60 + 72 + 84 = 216; 300 − 216 = 84.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Averages", "foundation", "The average of six numbers is 15. If 4 is added to each number, what is the new average?", ["19", "15", "24", "39"], 0,
    "Adding the same amount to every number adds that amount to the average: 15 + 4 = 19.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the water level of a lake changed from month to month over a year?", ["Line graph", "Pie chart", "Scatter graph", "Pictogram"], 0,
    "Change over time is best shown with a line graph.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figure and answer the question.\n\nThe same rule links the three numbers in every row of the grid. What is the missing number in the bottom row?", ["14", "15", "34", "8"], 0,
    "Square the first number and add the second: 2² + 3 = 7, 4² + 1 = 17, so 3² + 5 = 14.", image="/papers/soma/b44-grid.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a WEATHER BULLETIN), 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling.
# A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "གནམ་གཤིས་ གནས་ཚུལ།\n"
       "ནངས་པ་ བྱང་ཕྱོགས་ཀྱི་ གངས་རི་ཚུ་ལུ་ ཁཝ་ རྐྱབ་འོང་།\n"
       "ལྷོ་ཕྱོགས་ལུ་ ཆར་ཤུགས་ རྐྱབ་འོང་། དེ་འབདཝ་ལས་ ས་རུད་ཀྱི་ ཉེན་ཁ་ ཡོད།\n"
       "སྤ་གྲོ་ལུ་ སྤྲིན་གྲིབ་ ཨིན། ཚ་ཚད་ མཐོ་ཤོས་ ཚད་ ༡༥ དང་ དམའ་ཤོས་ ཚད་ ༢ ཨིན།\n"
       "སྤ་གྲོ་ལུ་ ཉིན་གུང་ སེརཝ་ རྐྱབ་འོང་། དེ་འབདཝ་ལས་ ཞིང་པ་ཚུ་གིས་ ལོ་ཐོག་ལུ་ དོ་སྣང་ འབད་དགོ།\n\n")
WX = (" Words: གནམ་གཤིས weather p. 499, ཁཝ snow p. 68, ཆར་ཤུགས heavy rain p. 249, ས་རུད landslide p. 1007, སྤྲིན་གྲིབ cloudy p. 549,"
      " སེརཝ hail p. 1022, ཉིན་གུང noon p. 289, ལོ་ཐོག crop p. 967 (DDC Dzongkha-English Dictionary).")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("ཁཝ་ ག་ཏེ་ རྐྱབ་འོང་ནི་ཨིན་ན?", "Where will it snow?", ["བྱང་ཕྱོགས་ཀྱི་ གངས་རི་ཚུ་ལུ", "ལྷོ་ཕྱོགས་ལུ", "སྤ་གྲོ་ལུ", "ཤར་ཕྱོགས་ལུ"], 0,
     "On the mountains in the north (བྱང་ཕྱོགས north, p. 610; གངས་རི snowy mountain, p. 105).", "foundation"),
    ("ལྷོ་ཕྱོགས་ལུ་ ཉེན་ཁ་ ག་ཅི་ ཡོདཔ་སྨོ?", "What danger is there in the south?", ["ས་རུད", "སེརཝ", "ཁཝ", "ན་བུན"], 0,
     "Heavy rain is expected in the south, so there is a danger of landslides (ས་རུད). ན་བུན mist, p. 477.", "standard"),
    ("སྤ་གྲོ་ལུ་ ཚ་ཚད་ དམའ་ཤོས་ ག་དེམ་ཅིག་ ཨིན་ན?", "What is the lowest temperature in Paro?", ["ཚད་ ༢", "ཚད་ ༡༥", "ཚད་ ༡༣", "ཚད་ ༡༧"], 0,
     "2 degrees (དམའ་ཤོས lowest, p. 708; མཐོ་ཤོས highest, p. 377; ཚ་ཚད degree, p. 751). ༡༥ is the highest.", "foundation"),
    ("སྤ་གྲོ་ལུ་ སེརཝ་ ནམ་ རྐྱབ་འོང་ནི་ཨིན་ན?", "When will hail fall in Paro?", ["ཉིན་གུང", "དྲོ་པ", "ཕྱི་རུ", "ནུབ་མོ"], 0,
     "At noon (ཉིན་གུང). དྲོ་པ morning, p. 423.", "standard"),
    ("ཞིང་པ་ཚུ་གིས་ ག་ཅི་ལུ་ དོ་སྣང་ འབད་དགོ་ག?", "What must the farmers take care of?", ["ལོ་ཐོག", "ལམ", "གངས་རི", "ཚ་ཚད"], 0,
     "Their crops (ལོ་ཐོག), because hail may fall (དོ་སྣང care, concern, p. 402).", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp + WX, passage="soma-b44-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en, pg in [
    ("ཁ་རུད", "གངས་རུད", ["ཆར་ཤུགས", "ན་བུན", "སྤྲིན་གྲིབ"], "avalanche", "63 and 105"),
    ("རེ་ཚེ་སྐབས", "རེ་ཅིག་སྐབས", ["ཉིན་གུང", "ནངས་པ", "དྲོ་པ"], "sometimes, occasionally", "926 and 928"),
    ("ཚབས་ཆེན", "འཚུབ་དྲགས", ["ཉེན་ཁ་མེདཔ", "མཐོ་ཤོས", "དམའ་ཤོས"], "severe, serious", "757 and 784"),
    ("མ་ནོར་བ", "མ་འཛོལ་བ", ["སྤྲིན་གྲིབ", "ལོ་ཐོག", "དོ་སྣང"], "accurate, without error", "665 and 668"),
    ("རོང་ཆུ", "ལུང་ཆུ", ["གངས་རི", "ལམ་འགྲུལ་པ", "སེརཝ"], "stream, brook", "931 and 959"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” and “{syn}” have the same meaning ({en}). Source: DDC Dzongkha-English Dictionary, pp. {pg} (marked SYN).")
add(DZ, "Antonyms", "standard", "ས་སྟོང་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nན་བུན་ སྟུག་པག་པ་ མེན། ______ ཨིན།\n\n(Fill the blank with the opposite: “The mist is not THICK. It is ___.”)",
    ["སྲབ་འཕྲོས་འཕྲོས", "སྟུག་པག་པ", "ཚབས་ཆེན", "སྤྲིན་གྲིབ"], 0,
    "The opposite of སྟུག་པག་པ (thick, dense) is སྲབ་འཕྲོས་འཕྲོས (thin). Source: DDC Dzongkha-English Dictionary, pp. 340 and 1028 (marked OPP); ན་བུན mist, p. 477.")
for w, o, wrong, en, pg in [
    ("མར་ལྟབ", "ཡར་ལྟབ", ["ཉིན་གུང", "ནུབ་མོ", "དྲོ་པ"], "downwards / upwards", "671 and 874"),
    ("ཐག་ཐུང་ཀུ", "ཐག་རིང", ["ཉེན་ཁ་མེདཔ", "མཐོ་ཤོས", "སྤྲིན་གྲིབ"], "short distance / long distance, far", "350–351"),
    ("ལྷ་ཆོས", "མི་ཆོས", ["ཉེན་བརྡ", "ལོ་ཐོག", "དོ་སྣང"], "divine dharma, virtuous practice / worldly human conduct", "674 and 1073"),
    ("ཡ་སོ", "མ་སོ", ["ཉེན་ཁ", "སེརཝ", "ཚ་ཚད"], "upper teeth / lower teeth", "670 and 870"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}). Source: DDC Dzongkha-English Dictionary, {'p.' if str(pg).isdigit() else 'pp.'} {pg} (marked OPP).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ རིངམོ་ ཨིན།", "The lama's ___ (stature, height) is tall.", ["སྐུ་ཚད", "གཟུགས་ཚད", "མཚན་ཐོ", "གཟིགས་ཞིབ"],
     "For a lama the honorific of གཟུགས་ཚད (stature, body height) is སྐུ་ཚད. Source: DDC Dzongkha-English Dictionary, pp. 849 and 34."),
    ("ང་གི་ ______ རིངམོ་ མེན།", "My ___ (height) is not tall.", ["གཟུགས་ཚད", "སྐུ་ཚད", "མཚན་ཐོ", "གཟིགས་ཞིབ"],
     "Honorific words are not used for oneself, so the plain word གཟུགས་ཚད is correct. Source: DDC Dzongkha-English Dictionary, p. 849."),
    ("བླམ་ཚུ་གི་ ______ འདི་ ལྷ་ཁང་ནང་ བཞག་ཡོད།", "The ___ (name list) of the lamas is kept in the temple.", ["མཚན་ཐོ", "མིང་ཐོ", "གཟུགས་ཚད", "ལྟ་ཞིབ"],
     "For lamas the honorific of མིང་ཐོ (name list) is མཚན་ཐོ. Source: DDC Dzongkha-English Dictionary, pp. 688 and 777."),
    ("བླམ་གྱིས་ ལྷ་ཁང་ལུ་ ______ གནང་ཡི།", "The lama made an ___ (inspection) of the temple.", ["གཟིགས་ཞིབ", "ལྟ་ཞིབ", "སྐུ་ཚད", "མིང་ཐོ"],
     "For a lama the honorific of ལྟ་ཞིབ (inspection, visit) is གཟིགས་ཞིབ, used with the honorific verb གནང. Source: DDC Dzongkha-English Dictionary, pp. 334 and 847."),
    ("ང་གིས་ ལོ་ཐོག་ ______ འབད་ཡི།", "I ___ (inspected) the crops.", ["ལྟ་ཞིབ", "གཟིགས་ཞིབ", "གཟུགས་ཚད", "མཚན་ཐོ"],
     "Honorific words are not used for oneself, so the plain word ལྟ་ཞིབ is correct with the plain verb འབད. Source: DDC Dzongkha-English Dictionary, p. 334."),
]:
    add(DZ, "Word usage", "standard", f"ས་སྟོང་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབྱང་ཕྱོགས་______་ གངས་རི་ཚུ་ལུ་ ཁཝ་ རྐྱབ་འོང་།\n\n(Choose the correct genitive particle: “It may snow on the mountains OF the north.”)",
    ["ཀྱི", "གྱི", "གི", "འི"], 0, "The genitive particle is written ཀྱི after ད, བ and ས. “བྱང་ཕྱོགས” ends in ས, so: བྱང་ཕྱོགས་ཀྱི་ (The Grammar of Dzongkha, ch. 4, p. 103).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nབུམ་ཐང་______་ གནམ་གཤིས་ གྲང་ངར་ཅན་ ཨིན།\n\n(Choose the correct genitive particle: “The weather OF Bumthang is chilly.”)",
    ["གི", "ཀྱི", "གྱི", "འི"], 0, "The genitive particle is written གི after ག and ང. “བུམ་ཐང” ends in ང, so: བུམ་ཐང་གི་ (The Grammar of Dzongkha, ch. 4, p. 103; བུམ་ཐང DDC Dictionary p. 606; གྲང་ངར་ཅན chilly, p. 120).")
add(DZ, "Grammar and spelling", "standard", "ས་སྟོང་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nསློབ་དཔོན་______་ གནམ་གཤིས་ གནས་ཚུལ་ ལྷག་ཡི།\n\n(Choose the correct ergative particle: “The teacher read the weather bulletin.”)",
    ["གྱིས", "ཀྱིས", "གིས", "ཡིས"], 0, "The ergative particle follows the genitive rule: གྱིས after ན, མ, ར and ལ. “སློབ་དཔོན” ends in ན, so: སློབ་དཔོན་གྱིས་ (The Grammar of Dzongkha, ch. 5, p. 169; rule on p. 103; example སློབ་དཔོན་གྱིས་ p. 189).")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “weather” is correct?)", ["གནམ་གཤིས", "གནམ་གཤེས", "གནམ་བཤིས", "གནམ་གཤིད"], 0,
    "Weather is spelt གནམ་གཤིས. Source: DDC Dzongkha-English Dictionary, p. 499.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “heavy rain” is correct?)", ["ཆར་ཤུགས", "ཆར་ཞུགས", "ཅར་ཤུགས", "ཆར་ཤུག"], 0,
    "Heavy rain is spelt ཆར་ཤུགས. Source: DDC Dzongkha-English Dictionary, p. 249.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch44():
    from collections import Counter
    from fractions import Fraction as F
    from math import isclose
    p = {2023: 1002.49, 2024: 1540.40, 2025: 2046.79}  # REAL (Bank of Bhutan Annual Reports 2024, 2025)
    assert isclose(p[2025] - p[2023], 1044.30) and round((p[2024] - p[2023]) / p[2023] * 100, 2) == 53.66 and round((p[2025] - p[2024]) / p[2024] * 100) == 33
    assert isclose(p[2024] - p[2023], 537.91) and isclose(p[2025] - p[2024], 506.39) and p[2024] - p[2023] > p[2025] - p[2024]
    assert round(sum(p.values()) / 3, 2) == 1529.89 and isclose(sum(p.values()), 4589.68)
    loans, dep, npl = {2023: 76539, 2024: 79847}, {2024: 105692, 2025: 137400}, {2023: 2.29, 2024: 1.95}  # REAL (BoB)
    assert round(76538627843.28 / 1e6) == loans[2023] and round(79846695478.95 / 1e6) == loans[2024]
    assert dep[2025] - dep[2024] == 31708 and round((loans[2024] - loans[2023]) / loans[2023] * 100, 1) == 4.3
    assert round((loans[2024] - loans[2023]) / loans[2024] * 100, 1) == 4.1 and isclose(npl[2023] - npl[2024], 0.34)
    assert 20000 * 7 * 3 / 100 == 4200 and 50000 * (7.5 - 6.0) / 100 == 750
    r = [10, 20, 35, 60, 110, 240]; inc = [b - a for a, b in zip(r, r[1:])]
    assert inc == [10, 15, 25, 50, 130] and inc.index(max(inc)) == 4 and sum(r) == 475 and round(sum(r) / 6) == 79
    assert [i for i in range(1, 6) if r[i] == 2 * r[i - 1]] == [1] and round((110 - 60) / 60 * 100) == 83
    assert round(240 / 475 * 100) == 51 and round(110 / 475 * 100) == 23 and round(350 / 475 * 100) == 74 and 360 * 15 // 100 == 54
    assert 40000 * 15 // 100 == 6000 and 360 * 25 // 100 == 90 and 40000 * (30 - 10) // 100 == 8000
    sv = {"Tashi": 1200, "Dema": 900, "Karma": 1500, "Yangchen": 600, "Ugyen": 1800}
    assert sv["Ugyen"] / sv["Yangchen"] == 3 and sorted(sv.values())[2] == 1200
    d = [12, 15, 11, 15, 18, 12, 15]; assert max(set(d), key=d.count) == 15 and d.count(15) == 3 and d.count(12) == 2
    s = sorted([7, 3, 9, 12, 5, 10]); assert (s[2] + s[3]) / 2 == 8 and 4 * 75 - (60 + 72 + 84) == 84 and 15 + 4 == 19
    assert [a * a + b for a, b in [(2, 3), (4, 1), (3, 5)]] == [7, 17, 14]
    assert [1 + 4 * (k - 1) for k in range(1, 6)] == [1, 5, 9, 13, 17]
    assert 37 - 12 + 1 == 26 and 250 * 64 // 100 == 160 and (2500 - 2000) / 2500 * 100 == 20 and 12000 * 7.5 * 4 / 100 == 3600
    assert round(40000 * 1.05 ** 2, 2) == 44100 and 40000 * 1.05 == 42000
    let = [ord(c) - 64 for c in "CEHLQ"]; assert [b - a for a, b in zip(let, let[1:])] == [2, 3, 4, 5] and chr(64 + let[-1] + 6) == "W"
    ser = [2, 5, 11, 20, 32]; assert [b - a for a, b in zip(ser, ser[1:])] == [3, 6, 9, 12] and 32 + 15 == 47
    assert [a * b - (a + b) for a, b in [(5, 4), (7, 3), (6, 6), (7, 8)]] == [11, 11, 24, 41]
    assert sorted("RECALIG") == sorted("GLACIER") and 5 * 4 == 20 and F(24) / (F(3, 5) - F(1, 5)) == 60 and 4000 // 10 * 3 == 1200
    assert F(2, 3) * 45 == F(3, 4) * 40 == 30 and 1 / (F(1, 12) + F(1, 6)) == 4
    days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]; assert days[(5 + 73) % 7] == "Tuesday"
    dirs = ["North", "East", "South", "West"]; assert dirs[(dirs.index("East") - 1 + 2) % 4] == "South"
    order = ["Dechen", "Wangmo", "Sonam", "Phub"]; assert order.index("Sonam") > order.index("Wangmo") > order.index("Dechen") and order.index("Phub") > order.index("Sonam")
    tank = ["D", "A", "B", "C", "E"]; assert tank[-2] == "C"
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert all(x["exp"] and x["diff"] in ("foundation", "standard", "advanced") for x in Q)
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en_t = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en_t == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en_t
    di_t = Counter(x["topic"] for x in Q if x["sec"] == DI)
    assert di_t["Bar charts"] == 5 and di_t["Line charts"] == 5 and di_t["Tables"] == 5 and di_t["Pie charts"] == 3, di_t
    assert sum("real figures" in x["stem"] for x in Q) == 7
    assert all("p. " in x["exp"] or "pp. " in x["exp"] for x in Q if x["sec"] == DZ)
    assert sum(("all of the above" in o.lower() or "none of the above" in o.lower()) for x in Q for o in x["opts"]) <= 2
    assert len({x["stem"].strip().split("\n")[-1] for x in Q if x.get("passage") is None}) == len([x for x in Q if x.get("passage") is None])


check_batch44()

NOTE = ("Written by Claude (18 Dec 2026); every answer worked out twice and the calculations re-checked by a script. "
        "Charts and tables marked real figures: the numbers were confirmed from web-search extracts of the named Bank of Bhutan annual reports (the bank's site could not be opened from the session), so check each against the named report before publishing. "
        "Dzongkha items: a fluent Dzongkha speaker must check every item. Please review before publishing.")

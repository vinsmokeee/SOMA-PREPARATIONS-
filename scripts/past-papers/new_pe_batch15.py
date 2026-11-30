# PE batch 15 (written by Claude, 30 Nov 2026) — ONE complete PE paper in the real RCSC layout (founder rule 30 Nov:
# follow the RCSC PE format, style and marking; see "PE format (RCSC)" in docs/HANDOVER.md): 100 MCQs, 1 mark each,
# English 25, Aptitude 25, Data Interpretation 25, Dzongkha 25 (all in Dzongkha: 5 comprehension on an ESSAY (GNH),
# 5 synonyms, 5 antonyms, 5 word usage, 5 grammar and spelling; needs a Dzongkha speaker's check).
# DI: the 2013/2018/2024 election seats bar chart, the hydropower commissioning table and their questions use REAL published figures (founder rule
# 30 Nov 2026), each with its source named; all other charts are illustrative.
# parent = (year, stem prefix) of the real BCSE question a twin is based on.
BATCH = "pe-batch-15"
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
           "On a clear day the sky above Bhutan’s mountains is a deep blue, yet sunlight itself is white — a mixture of all the "
           "colours of the rainbow. Why, then, is the sky not white?\n\n"
           "The answer lies in the air. When sunlight enters the atmosphere, it strikes the tiny molecules of gases such as "
           "nitrogen and oxygen. These molecules scatter short wavelengths of light, such as blue, much more strongly than long "
           "wavelengths, such as red. Blue light is therefore bounced around the sky in every direction, and wherever we look, "
           "some of it reaches our eyes.\n\n"
           "At sunrise and sunset the sun is low, and its light must pass through far more air to reach us. By the time it "
           "arrives, most of the blue has been scattered away, leaving the oranges and reds that colour the evening sky. High in "
           "the mountains, where the air is thinner, the sky often looks an even darker blue.\n\n")
PQ = [
    ("According to the passage, what is sunlight made of?", ["A mixture of all the colours of the rainbow", "Only blue light", "Only red and orange light", "Nitrogen and oxygen"], 0,
     "“Sunlight itself is white — a mixture of all the colours of the rainbow.”"),
    ("Why does the sky look blue?", ["Air molecules scatter blue light much more strongly than red light", "The sea reflects its colour onto the sky", "The sun gives out only blue light", "Clouds are blue"], 0,
     "Gas molecules “scatter short wavelengths of light, such as blue, much more strongly than long wavelengths, such as red”."),
    ("The word “scatter” in the second paragraph most nearly means", ["send off in many directions", "absorb completely", "make brighter", "turn into heat"], 0,
     "Blue light “is therefore bounced around the sky in every direction”."),
    ("Why is the sky orange and red at sunset?", ["The light passes through more air, so most of the blue is scattered away", "The sun becomes cooler in the evening", "The air turns red at night", "Clouds block the blue light"], 0,
     "At sunset the light “must pass through far more air … most of the blue has been scattered away”."),
    ("Why does the sky often look darker blue high in the mountains?", ["The air is thinner there", "The mountains are closer to the Moon", "There is more blue light in the mountains", "Snow reflects the sky"], 0,
     "“High in the mountains, where the air is thinner, the sky often looks an even darker blue.”"),
]
for i, (s, o, a, e) in enumerate(PQ, 1):
    add(ENG, "Comprehension", "standard", PASSAGE + s, o, a, e, passage="soma-b15-english", pos=i,
        parent=(2011, "Read the passage and answer the question."), kind="same_objective")

add(ENG, "Grammar", "standard", FILL + "The police ______ investigating the case.", ["are", "is", "was", "has"], 0,
    "“Police” is always treated as plural: “The police are…”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nI asked the children"))
add(ENG, "Grammar", "foundation", FILL + "Pema sings ______ than her sister.", ["better", "more good", "best", "well"], 0,
    "The comparative of “well” (adverb) is “better”.", parent=(2011, "Choose the word or phrase that correctly completes the sentence.\n\nThe government"))
add(ENG, "Grammar", "foundation", FILL + "The children ______ playing outside when it started to rain.", ["were", "was", "are", "have"], 0,
    "A past action in progress uses the past continuous: “were playing”.", parent=(2010, "Choose the word or phrase that will correctly complete the sentence.\n\nThe poverty rates"))
add(ENG, "Grammar", "standard", FILL + "Could you tell me where the post office ______?", ["is", "is it", "does it", "are"], 0,
    "In an indirect question the normal word order is kept: “where the post office is”.")
add(ENG, "Grammar", "standard", FILL + "He works hard ______ he can support his family.", ["so that", "because of", "unless", "although"], 0,
    "“So that” introduces a purpose.")

add(ENG, "Vocabulary", "standard", "Which of the following makes a correct distinction between “personal” and “personnel”?",
    ["“Personal” means private or belonging to one person; “personnel” means the people employed in an organisation.", "“Personnel” means private; “personal” means the staff.", "Both mean the staff.", "Both mean private."], 0,
    "A personal letter is private; the personnel department deals with staff.", parent=(2011, "Which of the following makes a correct distinction between “adverse” and “averse”?"))
add(ENG, "Vocabulary", "standard", "Which of the following usages of the word “inevitable” is correct?",
    ["After the landslide blocked the road, delays were inevitable.", "The inevitable shop sells vegetables.", "He inevitabled the guests at the door.", "She wore an inevitable kira to the festival."], 0,
    "Inevitable means certain to happen and impossible to avoid.", parent=(2010, "Which of the following usages of the word “tortuous” is correct?"))
add(ENG, "Vocabulary", "foundation", "What does “centenarian” mean?", ["A person who is 100 years old or older", "A soldier in charge of 100 men", "A coin worth one cent", "A person who counts things"], 0,
    "A centenarian has lived for at least a hundred years.", parent=(2011, "What does “equestrian” mean?"))
add(ENG, "Vocabulary", "standard", FILL + "The official’s ______ remarks offended many of the villagers.", ["tactless", "tactful", "kind", "polite"], 0,
    "Tactless means showing no thought for other people’s feelings.", parent=(2010, "Choose the word that will correctly complete the sentence.\n\nCultivation is"))
add(ENG, "Vocabulary", "foundation", "Choose one word for: “a person who travels on foot”.", ["Pedestrian", "Passenger", "Pilot", "Driver"], 0,
    "A pedestrian is a person walking, especially in a town.")

for sent, right, wrong, exp in [
    ("The walk to Laya is long and ARDUOUS.", "difficult and tiring", ["short", "pleasant", "dangerous"], "Arduous means needing much effort."),
    ("The engineers found several FLAWS in the plan.", "faults", ["strengths", "ideas", "costs"], "A flaw is a mistake or weakness."),
    ("The festival was a JOYOUS occasion.", "very happy", ["sad", "quiet", "formal"], "Joyous means full of happiness."),
    ("The trader tried to DECEIVE his customers.", "cheat", ["help", "thank", "welcome"], "To deceive is to make someone believe what is not true."),
    ("The children were OBEDIENT to their teacher.", "willing to do as told", ["rude", "afraid", "lazy"], "Obedient means doing what one is told."),
]:
    add(ENG, "Synonyms", "standard", CW + sent, [right] + wrong, 0, exp, parent=(2011, "Choose the word closest in meaning to the word in capitals."))
for w, right, wrong, exp in [
    ("gain", "lose", ["win", "earn", "get"], "To gain is to get more; to lose is to have less."),
    ("major", "minor", ["main", "chief", "large"], "Major means important or large; minor means small or less important."),
    ("admit", "deny", ["confess", "accept", "allow"], "To admit something is to say it is true; to deny it is to say it is not."),
    ("external", "internal", ["outer", "outside", "foreign"], "External means outside; internal means inside."),
    ("fragile", "sturdy", ["delicate", "weak", "breakable"], "Fragile things break easily; sturdy things are strong."),
]:
    add(ENG, "Antonyms", "foundation" if w in ("gain", "external") else "standard", f"Which of the following words has the opposite meaning of “{w}”?", [right] + wrong, 0, exp,
        parent=(2011, "Which of the following words has the opposite meaning of “presumptuous”?"))

# ======================= APTITUDE (25) =======================
A = APT
add(A, "Ordering and ranking", "foundation", "Tashi is 9th from the top in a class of 40 students. How many students are below him?", ["31", "32", "30", "9"], 0,
    "40 − 9 = 31 students are ranked below him.", parent=(2011, "In a horse race"))
add(A, "Ordering and ranking", "standard", "Sonam is older than Kinley. Dorji is younger than Kinley but older than Pema. Who is the second youngest?", ["Dorji", "Pema", "Kinley", "Sonam"], 0,
    "Sonam > Kinley > Dorji > Pema, so Dorji is second youngest.", parent=(2010, "Karma is heavier than Sonam"))
add(A, "Percentages", "standard", "A mobile phone bought for Nu. 15,000 loses 20% of its value every year. What is it worth after 2 years?", ["Nu. 9,600", "Nu. 9,000", "Nu. 12,000", "Nu. 10,800"], 0,
    "15,000 × 0.8 = 12,000; 12,000 × 0.8 = Nu. 9,600.", parent=(2011, "A number increases from 20 to 30"))
add(A, "Percentages", "foundation", "Bhutan is divided into 20 dzongkhags and 205 gewogs. On average, about how many gewogs are there in each dzongkhag?", ["About 10", "About 20", "About 5", "About 15"], 0,
    "205 ÷ 20 = 10.25. (20 dzongkhags and 205 gewogs: NSB; Wikipedia.)", parent=(2010, "In a class of 125 students"))
add(A, "Rates and cost", "foundation", "A worker earns Nu. 650 a day and works 6 days a week. How much does he earn in 3 weeks?", ["Nu. 11,700", "Nu. 13,650", "Nu. 3,900", "Nu. 11,050"], 0,
    "3 × 6 = 18 days; 18 × 650 = Nu. 11,700.")
add(A, "Rates and cost", "standard", "Find the simple interest on Nu. 25,000 at 4% per year for 6 months.", ["Nu. 500", "Nu. 1,000", "Nu. 6,000", "Nu. 250"], 0,
    "25,000 × 4 × ½ ÷ 100 = Nu. 500.")
add(A, "Letter series", "foundation", "Which letter comes next in the series?\n\nB  F  J  N  ?", ["R", "Q", "S", "P"], 0,
    "Each letter is four places after the one before: N (14) + 4 = R (18).", parent=(2011, "What is the missing letter in this series?\n\nb  e  h"))
add(A, "Letter series", "standard", "Which pair of letters comes next in the series?\n\nAC  EG  IK  MO  ?", ["QS", "PR", "QR", "RT"], 0,
    "The letters run in order, skipping one each time: A C E G I K M O Q S.", parent=(2011, "What is the missing letter in this series?\n\na  z  b"))
add(A, "Number series", "standard", "Which number comes next in the series?\n\n1, 4, 13, 40, 121, ?", ["364", "363", "242", "365"], 0,
    "Each term is multiplied by 3 and 1 is added: 121 × 3 + 1 = 364.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number series", "advanced", "Which number comes next in the series?\n\n2, 4, 12, 48, 240, ?", ["1,440", "1,200", "480", "960"], 0,
    "Multiply by 2, 3, 4, 5, then 6: 240 × 6 = 1,440.", parent=(2010, "Which number comes next in the series?"))
add(A, "Number patterns", "advanced", "If:\n2, 3 = 8\n3, 2 = 9\n4, 2 = 16\nthen 2, 5 = ?", ["32", "10", "25", "7"], 0,
    "Rule: the first number raised to the power of the second. 2³ = 8, 3² = 9, 4² = 16, so 2⁵ = 32.", parent=(2011, "If:\n2, 3 = 10"))
add(A, "Analogies", "foundation", "Which choice makes the best comparison?\n\nEar is to hear as eye is to:", ["See", "Look", "Light", "Face"], 0,
    "We hear with our ears and see with our eyes.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Analogies", "standard", "Which choice makes the best comparison?\n\nMinute is to hour as day is to:", ["Week", "Night", "Second", "Morning"], 0,
    "A minute is a smaller unit within an hour; a day is a smaller unit within a week.", parent=(2011, "Which choice makes the best comparison?\n\nFingers"))
add(A, "Word puzzles", "standard", "If you unscramble the letters DNRUTEH, you get the name of something that happens in the:", ["Weather", "Kitchen", "Garden", "Market"], 0,
    "DNRUTEH unscrambles to THUNDER.", parent=(2011, "If you unscramble the letters YKANE"))
add(A, "Odd one out", "foundation", "Which number is the odd one out?\n\n13, 17, 19, 21, 23", ["21", "13", "19", "23"], 0,
    "13, 17, 19 and 23 are prime numbers; 21 = 3 × 7 is not.", parent=(2010, "Which letter combination is the odd one out?"))
add(A, "Logical puzzles", "standard", "Statements: All tables are furniture. Some furniture is made of bamboo.\n\nConclusions:\nI. Some tables are made of bamboo.\nII. Some furniture is tables.",
    ["Only conclusion II follows", "Only conclusion I follows", "Both follow", "Neither follows"], 0,
    "The bamboo furniture may not include any tables, so I does not follow. Every table is furniture, so some furniture is tables (II).")
add(A, "Logical puzzles", "advanced", "In a code, “A + B” means A is B’s brother and “A × B” means A is B’s mother. What does “P × Q + R” mean?", ["P is R’s mother", "P is R’s sister", "P is R’s grandmother", "R is P’s mother"], 0,
    "P is Q’s mother and Q is R’s brother, so P is also R’s mother.", parent=(2011, "Pema Dorji and Kesang Choden are two children"))
add(A, "Counting", "foundation", "How many edges does a cube have?", ["12", "8", "6", "24"], 0,
    "A cube has 6 faces, 8 corners and 12 edges.", parent=(2010, "Five teams from Thimphu"))
add(A, "Fractions", "foundation", "Which fraction is equal to 0.6?", ["3/5", "6/100", "2/3", "1/6"], 0,
    "0.6 = 6/10 = 3/5.", parent=(2010, "Sonam and Pema were each given an apple pie"))
add(A, "Ratio and proportion", "foundation", "In a school the ratio of teachers to students is 1 : 25. If there are 600 students, how many teachers are there?", ["24", "25", "30", "15"], 0,
    "600 ÷ 25 = 24.", parent=(2011, "There are 24 students in a class"))
add(A, "Quantitative comparison", "standard", "Compare Column A and Column B.\n\nColumn A: the number of days in February 2024\nColumn B: the number of days in February 2025", ["Column A is greater", "Column B is greater", "The two quantities are equal", "The relationship cannot be determined"], 0,
    "2024 was a leap year, so February had 29 days; February 2025 had 28.", parent=(2010, "Compare Column A and Column B.\n\nColumn A: 27"))
add(A, "Directions", "foundation", "Karma’s front door faces the rising sun. In which direction does his back door, on the opposite wall, face?", ["West", "East", "North", "South"], 0,
    "The sun rises in the east, so the opposite wall faces west.", parent=(2010, "Which two statements are needed"))
add(A, "Time and calendars", "foundation", "How many hours are there from 8:30 PM on Monday to 6:00 AM on Tuesday?", ["9½", "10½", "9", "14½"], 0,
    "8:30 PM to midnight is 3½ hours; midnight to 6:00 AM is 6 hours: 9½ hours.", parent=(2010, "I am a time of the day"))
add(A, "General awareness", "standard", "Which of the following correctly describes the two houses of Bhutan’s Parliament?",
    ["The National Assembly has 47 elected members; the National Council has 25 members (20 elected, one from each dzongkhag, and 5 eminent members appointed by His Majesty).", "Both houses have 47 elected members.", "The National Council has 47 members; the National Assembly has 25.", "Only the National Assembly exists."], 0,
    "Parliament consists of His Majesty the Druk Gyalpo, the National Council (25) and the National Assembly (47 at present).", parent=(2010, "Which of the following best describes the difference between Gross Domestic Product"))
add(A, "Figure series", "foundation", "Study the figures and answer the question.\n\nHow many of the six parts will be shaded in Figure 5?",
    ["5", "4", "6", "3"], 0,
    "One more part is shaded each time: 1, 2, 3, 4, so Figure 5 has 5 shaded parts.", image="/papers/soma/b15-hexagons.png",
    parent=(2010, "Which spiral figure completes the series?"))

# ======================= DATA INTERPRETATION (25) =======================
TR = "Study the bar chart (real figures; source: election results) and answer the question.\n\n"
IMG = "/papers/soma/b15-elections.png"
SRC = " Source: Election Commission of Bhutan (2024); Al Jazeera and IFES ElectionGuide (2013, 2018)."
add(DI, "Bar charts", "foundation", TR + "In which of these elections did the ruling party win the most seats?", ["2013", "2018", "2024", "All the same"], 0, "PDP won 32 seats in 2013; the ruling party won 30 in 2018 and in 2024." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", TR + "How many seats did the opposition parties win in the three elections altogether?", ["49", "47", "51", "92"], 0, "15 + 17 + 17 = 49." + SRC, image=IMG)
add(DI, "Bar charts", "standard", TR + "About what percentage of the 47 seats did the ruling party win in 2013?", ["68%", "64%", "32%", "75%"], 0, "32 ÷ 47 × 100 ≈ 68%." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", TR + "In 2018, how many more seats did the ruling party have than the opposition?", ["13", "17", "15", "30"], 0, "30 − 17 = 13." + SRC, image=IMG)
add(DI, "Bar charts", "foundation", TR + "Which party formed the government in two of these three elections?", ["PDP", "DPT", "DNT", "BTP"], 0, "PDP won in 2013 and 2024." + SRC, image=IMG)
TH = ("Study the table (real figures; source: Druk Green Power Corporation) and answer the question.\n\n"
      "| Power plant | Capacity (MW) | Fully commissioned |\n|---|---|---|\n| Chhukha | 336 | 1988 |\n| Kurichhu | 60 | 2002 |\n"
      "| Tala | 1,020 | 2007 |\n| Dagachhu | 126 | 2015 |\n| Mangdechhu | 720 | 2019 |\n\n")
SRC = " Source: Druk Green Power Corporation, Corporate Profile 2024; Embassy of India, Thimphu."
add(DI, "Tables", "foundation", TH + "How many years after Chhukha was Mangdechhu fully commissioned?", ["31", "21", "29", "33"], 0, "2019 − 1988 = 31 years." + SRC)
add(DI, "Tables", "standard", TH + "What was the total capacity of the plants commissioned after the year 2000?", ["1,926 MW", "2,262 MW", "1,866 MW", "1,806 MW"], 0, "60 + 1,020 + 126 + 720 = 1,926 MW." + SRC)
add(DI, "Tables", "foundation", TH + "What capacity was commissioned between 2010 and 2019?", ["846 MW", "720 MW", "1,146 MW", "126 MW"], 0, "Dagachhu (126) + Mangdechhu (720) = 846 MW." + SRC)
add(DI, "Tables", "foundation", TH + "Tala’s capacity is about how many times Chhukha’s?", ["About 3 times", "About 2 times", "About 4 times", "About 5 times"], 0, "1,020 ÷ 336 ≈ 3.04." + SRC)
add(DI, "Tables", "standard", TH + "What is the average capacity of the five plants?", ["452.4 MW", "336 MW", "565.5 MW", "720 MW"], 0, "(336 + 60 + 1,020 + 126 + 720) ÷ 5 = 2,262 ÷ 5 = 452.4 MW." + SRC)
P = "Study the pie chart and answer the question.\n\n"
IMG = "/papers/soma/b15-captain.png"
add(DI, "Pie charts", "foundation", P + "How many votes did Dechen receive?", ["240", "210", "200", "40"], 0, "40% of 600 = 240.", image=IMG)
add(DI, "Pie charts", "foundation", P + "By how many votes did Dechen beat Karma?", ["30", "5", "60", "35"], 0, "Dechen 240, Karma 35% of 600 = 210; 240 − 210 = 30.", image=IMG)
add(DI, "Pie charts", "standard", P + "What angle at the centre does Sonam’s slice make?", ["72°", "20°", "90°", "60°"], 0, "20% of 360° = 72°.", image=IMG)
add(DI, "Pie charts", "foundation", P + "How many votes were spoilt?", ["30", "5", "50", "20"], 0, "5% of 600 = 30.", image=IMG)
L = "Study the line graph (illustrative figures) and answer the question.\n\n"
IMG = "/papers/soma/b15-savings.png"
add(DI, "Line charts", "foundation", L + "By how much did Pema’s savings grow from January to June?", ["Nu. 12 thousand", "Nu. 22 thousand", "Nu. 10 thousand", "Nu. 8 thousand"], 0, "22 − 10 = Nu. 12 thousand.", image=IMG)
add(DI, "Line charts", "standard", L + "By what percentage did the savings grow from January to June?", ["120%", "12%", "220%", "55%"], 0, "(22 − 10) ÷ 10 × 100 = 120%.", image=IMG)
add(DI, "Line charts", "foundation", L + "In which month did the savings go down?", ["April", "March", "May", "February"], 0, "March 15 → April 13 is the only fall.", image=IMG)
add(DI, "Line charts", "standard", L + "What was the average amount in the account over the six months?", ["Nu. 15 thousand", "Nu. 16 thousand", "Nu. 14 thousand", "Nu. 18 thousand"], 0, "(10 + 12 + 15 + 13 + 18 + 22) ÷ 6 = 90 ÷ 6 = 15.", image=IMG)
add(DI, "Line charts", "standard", L + "Between which two months did the savings rise the most?", ["April and May", "May and June", "February and March", "January and February"], 0, "Changes: +2, +3, −2, +5, +4. The largest rise (5) is April to May.", image=IMG)
add(DI, "Statistics basics", "foundation", "What is the median of 4, 8, 6 and 10?", ["7", "6", "8", "28"], 0,
    "In order: 4, 6, 8, 10. The median is (6 + 8) ÷ 2 = 7.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Statistics basics", "foundation", "What is the mean of the first five multiples of 4 (4, 8, 12, 16 and 20)?", ["12", "10", "16", "60"], 0,
    "Total = 60; 60 ÷ 5 = 12.", parent=(2011, "Dechen took a quiz with five friends"))
add(DI, "Averages", "standard", "Class A has 20 students with an average mark of 65. Class B has 30 students with an average mark of 70. What is the average mark of all 50 students?", ["68", "67.5", "67", "69"], 0,
    "(20 × 65 + 30 × 70) ÷ 50 = (1,300 + 2,100) ÷ 50 = 68.", parent=(2011, "A participant in Druk Super Star"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best shows how the price of petrol changed every month over two years?", ["Line graph", "Pie chart", "Venn diagram", "Pictogram"], 0,
    "A line graph shows change over time.", parent=(2011, "Which type of graph would you use"))
add(DI, "Choosing graphs", "foundation", "Which type of graph best compares the number of tourists from five different countries in one year?", ["Bar chart", "Line graph", "Scatter graph", "Distance–time graph"], 0,
    "Separate categories are compared with a bar chart.", parent=(2011, "Which type of graph would you use"))
add(DI, "Figure series", "standard", "Study the figures and answer the question.\n\nThe number at the top of each triangle is worked out from the two bottom numbers in the same way. What number goes at the top of Figure 4?", ["24", "10", "20", "64"], 0,
    "The top number is the product of the two bottom numbers: 2 × 3 = 6, 4 × 5 = 20, 3 × 7 = 21, so 6 × 4 = 24.", image="/papers/soma/b15-products.png",
    parent=(2011, "Which flag figure completes the series?"))

# ======================= DZONGKHA (25) — all in Dzongkha (English in brackets for reviewers only) =======================
# Real-paper mix: 5 comprehension (a short ESSAY on GNH, like the 2011 passage), 5 synonyms, 5 antonyms, 5 word usage,
# 5 grammar and spelling. A Dzongkha speaker must check every item before publishing.
DZP = ("ཚིག་ཚན་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་བྲིས།\n\n(Read the passage and answer the question.)\n\n"
       "རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས།\n"
       "རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ བསམ་འཆར་འདི་ རྒྱལ་བཞི་པ་ མི་དབང་ འཇིགས་མེ་སེང་གེ་ དབང་ཕྱུག་མཆོག་གིས་ གནང་ཡི། "
       "འདི་ནང་ ཀ་ཆེན་ བཞི་ ཡོདཔ་ཨིན། དེ་ཚུ་ཡང་ དཔལ་འབྱོར་ ཡར་རྒྱས་ དང་ ལམ་སྲོལ་ ཉམས་སྲུང་ རང་བཞིན་ཁོར་ཡུག་ ཉམས་སྲུང་ "
       "དེ་ལས་ གཞུང་ ལེགས་ཤོམ་ ཚུ་ཨིན། དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ དམིགས་དོན་ཡང་ མི་ཚུ་ དགའ་སྐྱིད་ཐོག་ལུ་ སྡོད་ཚུགས་ནི་འདི་ཨིན།\n\n")
for i, (s, en, o, a, exp, diff) in enumerate([
    ("རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ བསམ་འཆར་འདི་ ག་གིས་ གནང་ཡི་ག?", "Who gave the idea of Gross National Happiness?", ["རྒྱལ་བཞི་པ་ མི་དབང་ འཇིགས་མེ་སེང་གེ་ དབང་ཕྱུག་མཆོག", "ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ", "རྒྱལ་པོ་ དང་པ་ ཨོ་རྒྱན་དབང་ཕྱུག", "འབྲུག་པ་ཀུན་ལེགས"], 0, "The passage says it was given by the Fourth King, His Majesty Jigme Singye Wangchuck.", "foundation"),
    ("དགའ་སྐྱིད་དཔལ་འཛོམས་ནང་ ཀ་ཆེན་ ག་དེམ་ཅིག་ ཡོད་ག?", "How many pillars does GNH have?", ["བཞི", "གསུམ", "ལྔ", "གཉིས"], 0, "There are four pillars (ཀ་ཆེན་ བཞི).", "foundation"),
    ("འོག་གི་ ག་འདི་ ཀ་ཆེན་ ཅིག་ ཨིན་ན?", "Which of these is one of the pillars?", ["ལམ་སྲོལ་ ཉམས་སྲུང", "དམག་གི་ སྟོབས་ཤུགས", "ཚོང་ཁང་ གསརཔ", "ལམ་ ཕྲན་ཚེགས"], 0, "Preservation of culture (ལམ་སྲོལ་ ཉམས་སྲུང) is one of the four pillars.", "foundation"),
    ("འོག་གི་ ག་འདི་ ཀ་ཆེན་ མེན་ན?", "Which of these is NOT one of the four pillars?", ["དམག་གི་ སྟོབས་ཤུགས", "དཔལ་འབྱོར་ ཡར་རྒྱས", "རང་བཞིན་ཁོར་ཡུག་ ཉམས་སྲུང", "གཞུང་ ལེགས་ཤོམ"], 0, "The four pillars are economic development, culture, environment and good governance; military strength is not one.", "standard"),
    ("དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ དམིགས་དོན་ ག་ཅི་སྨོ?", "What is the aim of GNH?", ["མི་ཚུ་ དགའ་སྐྱིད་ཐོག་ལུ་ སྡོད་ཚུགས་ནི", "དངུལ་ མང་བ་ བསགས་ནི", "ཁྲོམ་ ཆེ་བ་ བཟོ་ནི", "ཕྱི་རྒྱལ་ལུ་ འགྱོ་ནི"], 0, "Its aim is for people to be able to live happily.", "standard"),
], 1):
    add(DZ, "Comprehension", diff, DZP + s + f"\n\n({en})", o, a, exp, passage="soma-b15-dzongkha", pos=i,
        parent=(2011, "Read the passage and the question in the picture"), kind="same_objective")
for w, syn, wrong, en in [
    ("ནམ་མཁའ", "གནམ", ["ས", "ཆུ", "རི"], "sky"),
    ("ཕྱུགས", "ནོར", ["ཤིང", "ཞིང", "ཆུ"], "livestock, cattle"),
    ("གཉེན་སྟོན", "ཆང་ས", ["ཚེས་བཅུ", "ལོ་གསར", "རིམ་གྲོ"], "wedding"),
    ("ཁ་ཙ", "ཁ་སང", ["ནངས་པ", "ད་རིས", "ཕྱི་རུ"], "yesterday"),
    ("ཉེ་འཁོར", "ཉེ་འདབས", ["ཐག་རིང", "ཕྱི་རྒྱལ", "རྒྱབ་ཁ"], "nearby area, vicinity"),
]:
    add(DZ, "Synonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ མིང་གཞན་ ག་ཅི་སྨོ?\n\n(Which word has the same meaning as “{w}”?)", [syn] + wrong, 0,
        f"“{w}” ({en}) and “{syn}” have the same meaning.")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཁོ་ སྔ་དྲོ་ ཆུ་ཚོད་ ༦ ལུ་ ______ ཡི། ཕྱི་རུ་ ཆུ་ཚོད་ ༡༠ ལུ་ ཉལ་ཡི།\n\n(Fill the blank with the opposite: “He ___ (got up) at 6 in the morning and SLEPT at 10 at night.”)",
    ["ལོང", "ཉལ", "སྡོད", "འགྱོ"], 0, "The opposite of ཉལ (go to sleep) is ལོང (get up).")
add(DZ, "Antonyms", "foundation", "སྟོང་ས་ནང་ འགལ་ཟླ་གི་ཚིག་ བཙུགས།\n\nཀརྨ་ བརྩོན་འགྲུས་ཅན་ཨིན། ཁོ་གི་ ཆ་རོགས་ ______ ཨིན།\n\n(Fill the blank with the opposite: “Karma is HARD-WORKING. His friend is ___.”)",
    ["ལེ་ལོ་ཅན", "བརྩོན་འགྲུས་ཅན", "ཤེས་ཡོན་ཅན", "སྟོབས་ཅན"], 0, "The opposite of བརྩོན་འགྲུས་ཅན (hard-working) is ལེ་ལོ་ཅན (lazy).")
for w, o, wrong, en in [
    ("ཁེ་ཕན", "གྱོང་རྒུད", ["ཁེ་སང", "ཕན་ཐོགས", "ཁེ་བཟང"], "profit / loss"),
    ("ཐོབ་ཐང", "འགན་ཁུར", ["ཐོབ་རྒྱུ", "དབང་ཆ", "ཐོབ་ཁུངས"], "rights / duties"),
    ("བརྗེད", "དྲན", ["སྤང", "བཞག", "སྦས"], "forget / remember"),
]:
    add(DZ, "Antonyms", "standard", f"“{w}” ཟེར་བའི་ཚིག་གི་ འགལ་ཟླ་ ག་ཅི་སྨོ?\n\n(Which word is the opposite of “{w}”?)", [o] + wrong, 0,
        f"“{w}” and “{o}” are opposites ({en}).")
for s, en, o, exp in [
    ("བླམ་གྱི་ ______ བུམ་ཐང་ལུ་ བཞུགས་ཡོད།", "The lama's ___ (mother) lives in Bumthang.", ["ཡུམ", "ཨམ", "ཨ་ཡི", "བུམོ"],
     "The mother of a lama or respected person is called ཡུམ (honorific)."),
    ("རྫོང་བདག་གིས་ ཡིག་ཆ་ལུ་ ______ རྟགས་ བཀོད་ཡི།", "The Dzongdag put his ___ (signature) on the document.", ["ཕྱག", "ལག", "ཞབས", "སྐུ"],
     "A respected person's signature is ཕྱག་རྟགས (honorific)."),
    ("རྒྱལ་པོ་གི་ ______ ཁྱིམ་ནང་ བཀལ་ཡོད།", "His Majesty's ___ (photograph) is hung in the house.", ["སྐུ་པར", "པར", "རི་མོ", "གཟུགས"],
     "A photograph of His Majesty or a lama is called སྐུ་པར (honorific)."),
    ("ང་གི་ ______ ན་ཏེ་ སྨན་ཁང་ལུ་ འགྱོ་ཡི།", "My ___ (eye) hurt, so I went to hospital.", ["མིག", "སྤྱན", "སྙན", "ཞལ"],
     "Honorific words are never used for oneself, so the plain word མིག is correct."),
    ("བླམ་གྱིས་ ______ གནང་ཡི།", "The lama gave a ___ (religious teaching).", ["གསུང་ཆོས", "ཆོས་བཤད", "གཏམ", "སྐད་ཆ"],
     "A lama's religious teaching is called གསུང་ཆོས (honorific)."),
]:
    add(DZ, "Word usage", "standard", f"སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ བཙུགས།\n\n{s}\n\n({en})", o, 0, exp)
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཉེན་སྐྱོབ་______་ལམ་སྟོན།\n\n(Choose the correct genitive particle: “safety instructions”.)",
    ["ཀྱི", "གི", "གྱི", "འི"], 0, "The genitive particle is written ཀྱི after བ, ད and ས. “ཉེན་སྐྱོབ” ends in བ, so: ཉེན་སྐྱོབ་ཀྱི་ལམ་སྟོན། (The Grammar of Dzongkha, ch. 4).")
add(DZ, "Grammar and spelling", "standard", "སྟོང་ས་ནང་ བྱེད་སྒྲ་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nཀུན་བཟང་______་ཞིང་ཁ་ལུ་ ལཱ་ འབད་ཡི།\n\n(Choose the correct ergative particle: “Kuenzang worked in the field.”)",
    ["གིས", "གྱིས", "ཀྱིས", "ཡིས"], 0, "The ergative particle is written གིས after ག and ང. “ཀུན་བཟང” ends in ང, so: ཀུན་བཟང་གིས་ (The Grammar of Dzongkha, ch. 5).")
add(DZ, "Grammar and spelling", "foundation", "སྟོང་ས་ནང་ ཚིག་ཏག་ཏག་ག་ཅི་བཙུགས་དགོཔ་སྨོ?\n\nང་ ཉིམ་གུང་ ______ ལཱ་ འབད་ཡི།\n\n(Choose the correct word: “I worked UNTIL noon.”)",
    ["ཚུན", "ལས", "ཁར", "བར་ན"], 0, "“Until / up to” is shown by ཚུན: ཉིམ་གུང་ཚུན་ ལཱ་ འབད་ཡི།")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the title “Zhabdrung” is correct?)", ["ཞབས་དྲུང", "ཞབ་དྲུང", "ཞབས་གྲུང", "ཞབས་དྲུངས"], 0,
    "The correct spelling is ཞབས་དྲུང.")
add(DZ, "Grammar and spelling", "foundation", "ཡིག་སྡེབ་ ཏག་ཏག་ ག་འདི་སྨོ?\n\n(Which spelling of the word for “happiness” is correct?)", ["དགའ་སྐྱིད", "དགའ་སྐྱེད", "དག་སྐྱིད", "དགའ་ཀྱིད"], 0,
    "The correct spelling is དགའ་སྐྱིད.")


# ---- correct answer at a random place in each question (seeded; no A-B-C-D pattern)
def _balance():
    import random
    for k, x in enumerate(Q):
        rng = random.Random(f"{BATCH}-{k}-{x['stem'][:40]}")
        right = x["opts"][x["ans"]]
        rng.shuffle(x["opts"])
        x["ans"] = x["opts"].index(right)


_balance()


def check_batch15():
    from collections import Counter
    from fractions import Fraction as F
    win, opp = [32, 30, 30], [15, 17, 17]  # REAL (election results)
    assert all(w + o == 47 for w, o in zip(win, opp)) and win.index(max(win)) == 0 and sum(opp) == 49 and round(32 / 47 * 100) == 68 and 30 - 17 == 13
    cap = {"Chhukha": (336, 1988), "Kurichhu": (60, 2002), "Tala": (1020, 2007), "Dagachhu": (126, 2015), "Mangdechhu": (720, 2019)}  # REAL (DGPC)
    assert 2019 - 1988 == 31 and sum(c for c, y in cap.values() if y > 2000) == 1926 and sum(c for c, y in cap.values() if 2010 <= y <= 2019) == 846
    assert round(1020 / 336) == 3 and sum(c for c, _ in cap.values()) / 5 == 452.4
    assert 600 * .4 == 240 and 600 * .4 - 600 * .35 == 30 and 360 * .2 == 72 and round(600 * .05) == 30
    s = [10, 12, 15, 13, 18, 22]; ch = [s[i + 1] - s[i] for i in range(5)]
    assert 22 - 10 == 12 and (22 - 10) / 10 == 1.2 and [i for i in range(5) if ch[i] < 0] == [2] and sum(s) / 6 == 15 and ch.index(max(ch)) == 3 and ch.count(max(ch)) == 1
    assert (6 + 8) / 2 == 7 and sum([4, 8, 12, 16, 20]) / 5 == 12 and (20 * 65 + 30 * 70) / 50 == 68 and 6 * 4 == 24
    assert 40 - 9 == 31 and round(15000 * .8 * .8) == 9600 and round(205 / 20) == 10 and 3 * 6 * 650 == 11700 and 25000 * 4 * .5 / 100 == 500
    assert chr(ord("N") + 4) == "R" and 121 * 3 + 1 == 364 and 240 * 6 == 1440 and [a ** b for a, b in [(2, 3), (3, 2), (4, 2), (2, 5)]] == [8, 9, 16, 32]
    assert sorted("DNRUTEH") == sorted("THUNDER") and all(n % d for n in (13, 17, 19, 23) for d in range(2, n)) and 21 % 3 == 0
    assert F(6, 10) == F(3, 5) and 600 // 25 == 24 and 3.5 + 6 == 9.5
    assert len(Q) == 100 and all(len(set(x["opts"])) == 4 for x in Q) and len({x["stem"] for x in Q}) == 100
    assert Counter(x["sec"] for x in Q) == {ENG: 25, APT: 25, DI: 25, DZ: 25}, Counter(x["sec"] for x in Q)
    dz = Counter(x["topic"] for x in Q if x["sec"] == DZ)
    assert dz == {"Comprehension": 5, "Synonyms": 5, "Antonyms": 5, "Word usage": 5, "Grammar and spelling": 5}, dz
    en = Counter(x["topic"] for x in Q if x["sec"] == ENG)
    assert en == {"Comprehension": 5, "Grammar": 5, "Vocabulary": 5, "Synonyms": 5, "Antonyms": 5}, en
    assert sum("real figures" in x["stem"] for x in Q) == 10


check_batch15()

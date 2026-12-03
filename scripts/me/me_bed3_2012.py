"""ME B.Ed. Paper III (Teacher Aptitude Test), common to all B.Ed. graduates, BCSE 2012 - real paper (PDF sent by the
founder). Exam held 10 January 2013 (BCSE-B.Ed Graduates Examination 2012, question paper series A; a different paper
from the 2011 one - checked question by question). 100 MCQs of 1 mark, 3 h + 15 min reading; Sections I logical
reasoning, II basic data interpretation, III problem solving, IV general awareness (25 each) - the same layout, order
and marks as 2025 (Sections A-D), so no re-marking or moving was needed. ADDED to the paper's pattern (the 2025 batch sets
it; ADDS_TO_PAPER = True, nothing in the 2025 blueprint is changed).
Charts and figures were cut from the PDF into public/papers/me/bed3-2012-*.png (dot-sequence = Q16 row and its four
option figures stacked, triangles, shapes, library-pie, teacher-bar, fruit-pie, village-bar, telecom-line); chart values
are also written into the stems. Q61-63, 67-68 and 71-72 printed fractions as pictures: typed from the page image.
Q39-42: the village chart is a STACKED bar (women's part starts where men's ends) - the stem says so.
Small wording fixes: Q76, 77, 81, 89, 92, 95, 97 reworded so they are not out of date ("in 2012", past tense);
Q94 adds the institute's present name (UWICER).
Replaced by new questions of the same kind (marked new):
- A2 ("would account for the improvement except": C, not studying Dzongkha, would also free time for Maths - no single
  key) -> AN1. A7 (money statements: A, B and D are all false - more than one key) -> AN2. A11 (odd one among named
  ministers and MPs: out of date, no clear rule) -> AN3.
- C74 (Venn: only "5 like all three" is given, the pairwise overlaps are not, so "none" cannot be determined) -> CN1.
- Section D: Q80 (book "As I Am, So Is My Nation": author and date could not be confirmed), 83 ("current" President of
  India, out of date), 85 (photograph of a person), 93 ("present Minister of Education", out of date; the same Gusi
  Peace Prize fact is asked in the 2011 paper), 96 (Je Khenpo's December 2012 empowerment: could not be confirmed)
  -> DN1-DN5.
Repeats (not loaded; recorded as appearances): D78 (Pavlov, classical conditioning with dogs) = live 2015 DN5;
D87 (free education up to tenth standard: Article 9) = live 2025 D97 -> DN6, DN7 keep Section D at 25.
Sources checked (Dec 2026):
- Ngultrum notes signed by the Governor of the RMA (2011 notes, Dasho Daw Tenzin, Governor): https://banknotenews.com/?p=13149
- Drukair Singapore service from 2012 (inaugural 28 Aug, regular 1 Sep 2012): https://thebhutanese.bt/two-flights-a-week-to-singapore-from-september-1-2012/
- ABSD initiative through the McKinsey report (2010): https://core.ac.uk/download/77130006.pdf
- Kunzang Choden, women's 10 m air rifle, London 2012: https://en.wikipedia.org/wiki/Kunzang_Choden_(sport_shooter)
- Bhutan's four airports (Paro, Bathpalathang, Yonphula, Gelephu): https://en.wikipedia.org/wiki/List_of_airports_in_Bhutan
- Constitution of Bhutan 2008: Art. 2.6 (Druk Gyalpo steps down at 65), Art. 11 (National Council 25 members), Art. 12 (National Assembly at most 55),
  Art. 19 (Interim Government appointed by the Druk Gyalpo): https://www.constituteproject.org/constitution/Bhutan_2008.html
- GNH Index, 9 domains: https://www.grossnationalhappiness.com/
Answer keys are Claude's (all numerical and logical keys worked out): please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]

BATCH = "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2012, batch 1"
GROUP_TAG = "bed3y2012"
PAPER = "me-bed-3"
SUBJECT = "teacher-aptitude"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
LR, DI, PS, GA = "Logical reasoning", "Basic data interpretation", "Problem solving", "General awareness"
IMG = "/papers/me/bed3-2012-"
CHECK = ["Answer key written by Claude: please check before publishing."]

def m(key, topic, stem, opts, ans, exp, real=True, image=None, note=None):
    d = dict(key=key, real=real, new=not real, type="mcq", topic=topic, stem=stem, opts=opts, ans="ABCD".index(ans), exp=exp,
             issues=CHECK + ([note] if note else []))
    if image:
        d["image"] = IMG + image + ".png"
    return d

PASS = """Subject-wise pass percentage for 5 years:
Subject | 2008 | 2009 | 2010 | 2011 | 2012
Mathematics | 70% | 75% | 77% | 82% | 85%
Science | 80% | 81% | 82% | 84% | 85%
English | 77% | 85% | 75% | 88% | 82%
Dzongkha | 80% | 81% | 80% | 80% | 82%
History | 70% | 80% | 76% | 83% | 90%
Geography | 87% | 85% | 81% | 78% | 75%
"""
LIB = ("The pie chart shows the quantity and category of books in a library: Contemporary fiction 800, Classical fiction "
       "375, Non-fiction 175, References 150. ")
TEACH = ("The bar chart 'School Teacher Statistics' shows the number of teachers by subject and gender: Dzongkha male 13, "
         "female 2; English male 0, female 10; Mathematics male 4, female 1; Science male 4, female 3; History male 4, "
         "female 2; Geography male 1, female 1. ")
FRUIT = ("The pie chart shows the quantity of fruits a farmer harvested from her orchard: Mango 35%, Peach 25%, "
         "Banana 20%, Orange 15%, Apple 5%. ")
VIL = ("The stacked bar graph shows the population of a village in country Y from 2000 to 2006 (each bar: men first, then "
       "women added on). Men: 2000 about 2,000, 2001 2,500, 2002 3,000, 2003 4,000, 2004-2006 4,500 each. Women: 2000 about "
       "1,000, 2001 2,000, 2002 3,000, 2003 4,500, 2004 6,000, 2005 7,000, 2006 8,000. ")
TEL = ("The line graph shows the users of fixed line, mobile and internet services in country Z, 2005-2011. Fixed line: "
       "200,000 falling to about 140,000 in 2009, 100,000 in 2010 and about 10,000 in 2011. Mobile: under 10,000 in 2005, "
       "80,000 in 2008, 150,000 in 2009, 250,000 in 2010, 400,000 in 2011. Internet: under 10,000 in 2005, 50,000 in 2008, "
       "100,000 in 2010, about 155,000 in 2011. ")
MARKS = """Marks obtained by a group of students in their mid-term examination:
Student | Maths | English | Physics | Chemistry | Biology | Economics | Computer
Pema | 90 | 50 | 90 | 60 | 70 | 80 | 90
Tashi | 100 | 80 | 80 | 70 | 80 | 70 | 80
Deki | 90 | 60 | 70 | 60 | 85 | 70 | 90
Lhadon | 80 | 65 | 80 | 70 | 60 | 60 | 80
Sonam | 80 | 65 | 85 | 80 | 50 | 90 | 80
Seldon | 70 | 75 | 85 | 90 | 40 | 80 | 80
"""
FREQ = "The scores obtained by students in a subject test: score 40 (frequency 2), 45 (4), 50 (6), 60 (10), 70 (2), 80 (1). "
SEQ = "Complete the sequence: "

Q = [
# ---------------- Section A (printed Section I): Logical reasoning
m("A1", LR, "When Herodotus wrote his history of the ancient world he mixed the lives of the famous with those of the everyday. He wanted not only to record the events that shaped his world but also to give his readers a taste of life in past times and faraway places. Which of the following best summarizes the above?", ["Herodotus performed the tasks of both historian and journalist.", "Historians alone cannot reconstruct times and social circles.", "Herodotus relied on gossip and hearsay to compile his essays.", "Herodotus's history was based on scanty evidence."], "A", "He recorded great events (a historian's task) and everyday life and faraway places (a reporter's task); nothing in the passage says his evidence was gossip or scanty."),
m("A3", LR, "In a particular year there were 15 deaths from automobiles per 1,000 miles travelled, and 30,000 miles were travelled by automobile. In the same year 700 people died in airplane crashes and 500 in train disasters. A statistician concludes that it was more dangerous to travel by plane, train and automobile, in that order. Which statement refutes the statistician's conclusion?", ["There is no common denominator by which to compare the number of deaths resulting from each mode of travel.", "One year is insufficient to reach such a conclusion.", "More people travel by car than by any other mode, therefore the possibility of a car accident is greater.", "The probability of getting killed in a train disaster is the greatest."], "A", "Car deaths are given per mile travelled (450 in all) but plane and train deaths only as totals; without the distance or number of passengers for each, the danger cannot be compared."),
m("A4", LR, "Class IX students of Lungtenzampa Middle Secondary School enjoy gardening at school. Therefore, school authorities should institute gardening as a subject in the school. Which of the following statements weakens the above argument?", ["The school authorities have the power to include another subject.", "The extra subject will not hamper the students' academics.", "Class X students also enjoy and support the idea.", "Classes VIII and VII students are not very keen on gardening."], "D", "A subject for the whole school needs wider interest; if other classes are not keen, the case rests on one class only. A, B and C support the argument."),
m("A5", LR, "In country X, infant mortality was 10 deaths per 10,000 live births in 1980, 6 in 1990, and is 4 today; the downward trend is expected to continue. Each of the following would help account for this trend EXCEPT", ["The number of doctors per person in the country has increased.", "The quality and reach of medical services have seen great improvement.", "More effective birth control mechanisms have been implemented.", "Sanitary conditions have improved."], "C", "The rate is deaths per live birth; birth control changes how many babies are born, not the share of born babies who die."),
m("A6", LR, "A student observes that days are very hot every time he sees more people wearing shorts, and concludes that more people wearing shorts causes days to become hotter. Which is a correct evaluation?", ["The student is right.", "The student is wrong because he has got the cause and effect mixed up.", "Shorts can be worn on cold days also.", "This phenomenon has to be investigated further."], "B", "People wear shorts because the day is hot: the heat is the cause and the shorts the effect."),
m("A8", LR, SEQ + "1, 3, 6, 11, 18, 29, ...", ["42", "45", "66", "40"], "A", "The differences are the prime numbers 2, 3, 5, 7, 11; next add 13: 29 + 13 = 42."),
m("A9", LR, SEQ + "22, 24, 28, 34, 42, ...", ["82", "76", "52", "72"], "C", "The differences are 2, 4, 6, 8, so next add 10: 52."),
m("A10", LR, SEQ + "1, 8, 27, 64, ...", ["91", "225", "150", "125"], "D", "Cubes 1³, 2³, 3³, 4³, then 5³ = 125."),
m("A12", LR, "Determine the odd one: Facebook, YouTube, Google, Froogle, Online.", ["YouTube", "Online", "Google", "Facebook"], "B", "Facebook, YouTube, Google and Froogle (Google's old shopping search) are names of websites/companies; 'online' is just a word for being connected to the internet."),
m("A13", LR, "In a secret code each letter of a word is replaced by the second letter following it in the English alphabet. How will the word KINGDOM be written in this code?", ["LJOHEPN", "MKPIFQO", "IGLEBMK", "DOMKING"], "B", "K→M, I→K, N→P, G→I, D→F, O→Q, M→O: MKPIFQO."),
m("A14", LR, "Which of the following is NOT associated with Bhutan's democratic set-up (2008 Constitution)?", ["National Council", "National Assembly", "Parliament", "Royal Advisory Council"], "D", "Parliament has the National Council and the National Assembly; the Royal Advisory Council (Lodoi Tsokde, 1965) belonged to the system before 2008."),
m("A15", LR, "Deki prefers Economics to Maths, English to Dzongkha, and Political Science to History. If she prefers Maths to History, and Dzongkha to Maths, which is Deki's least preferred subject?", ["History", "Maths", "Dzongkha", "Economics"], "A", "History is below Maths and Political Science; Maths is below Economics and Dzongkha; Dzongkha is below English. Every other subject is above History."),
m("A16", LR, "Determine the next figure in the sequence (see the figure: the dots move one space clockwise each time and one dot is added).", ["Figure A", "Figure B", "Figure C", "Figure D"], "D", "1, 2, then 3 dots, each time one space further clockwise round the centre. Next: 4 dots in the next space clockwise (below the centre, left of the vertical line) - figure D. A has 5 dots.", image="dot-sequence"),
m("A17", LR, "Pick the odd one among the four right-angled triangles a, b, c and d (see the figure).", ["a", "b", "c", "d"], "D", "a, b and c are the same triangle turned round; d is its mirror image (the short side and the long side are swapped round the right angle), which cannot be got by turning."),
m("A18", LR, "The day before yesterday was Saturday. What day will it be the day after tomorrow?", ["Tuesday", "Wednesday", "Thursday", "Friday"], "B", "Today is Monday, so the day after tomorrow is Wednesday."),
m("A19", LR, "Sangay had 51 hens in his poultry farm. All but 11 died. How many hens does he have now?", ["10", "11", "21", "40"], "B", "'All but 11 died' means 11 are still alive."),
m("A20", LR, "How many triangles do you identify in the figure? (see the figure: four shapes in a box)", ["one", "two", "three", "four"], "B", "The first shape and the thin second shape are triangles; the third and fourth shapes have four sides.", image="shapes"),
m("A21", LR, "Which of the following words does NOT have the same meaning as the others?", ["rich", "wealthy", "affluent", "influential"], "D", "Rich, wealthy and affluent all mean having much money; influential means having power over others."),
m("A22", LR, "Sonam is your father's mother's grandson's daughter. Therefore, Sonam is your", ["niece", "sister", "uncle", "brother"], "A", "Your father's mother's grandson is you, your brother or a cousin; his daughter is (among the options) your niece. Sonam is a daughter, so not a sister of yours by this route, nor an uncle or brother."),
m("A23", LR, "Which country best fits the following list? Belgium, Japan, Monaco, Netherlands, United Kingdom", ["America", "Bhutan", "China", "India"], "B", "All are monarchies (constitutional monarchies); Bhutan is one too. America, China and India are republics."),
m("A24", LR, "Choose the most meaningful sequence for the following words: 1. Job 2. Independence 3. Study 4. Income 5. Exam", ["1, 4, 2, 3, 5", "2, 5, 3, 1, 4", "3, 1, 2, 4, 5", "3, 5, 1, 4, 2"], "D", "Study, exam, job, income, then independence."),
m("A25", LR, "Chimi, Pema, Karma, Dorji and Sonam are sitting on a bench. Chimi is sitting next to Pema, and Karma next to Dorji. Dorji is not sitting next to Sonam. If Chimi and Sonam sit at the two ends of the bench, where does Dorji sit?", ["between Pema and Dorji", "between Dorji and Sonam", "between Pema and Karma", "between Karma and Sonam"], "C", "Order: Chimi, Pema, _, _, Sonam. Dorji cannot be next to Sonam, so Dorji is 3rd and Karma 4th: Dorji sits between Pema and Karma."),
m("AN1", LR, "This year many more students borrowed books from the school library than last year. Each of the following would help explain this increase EXCEPT", ["The library now stays open on Saturdays.", "Many new storybooks were added to the library.", "Teachers started a weekly reading period for every class.", "The school canteen raised the price of snacks."], "D", "Longer opening hours, new books and reading periods all lead to more borrowing; canteen prices have nothing to do with it.", real=False),
m("AN2", LR, "All teachers in a school are graduates. Some graduates are musicians. Which conclusion definitely follows?", ["All teachers are musicians.", "Some teachers are musicians.", "No teacher is a musician.", "None of these conclusions definitely follows."], "D", "The musicians among the graduates may or may not be teachers, so nothing definite follows about teachers and musicians.", real=False),
m("AN3", LR, "Choose the odd one: Thimphu, Paro, Punakha, Phuntsholing.", ["Thimphu", "Paro", "Punakha", "Phuntsholing"], "D", "Thimphu, Paro and Punakha are names of dzongkhags; Phuntsholing is a town (thromde) in Chhukha dzongkhag, not a dzongkhag.", real=False),
# ---------------- Section B (printed Section II): Basic data interpretation
m("B26", DI, PASS + "The most consistent and marked improvement over the years is observed in", ["History.", "Dzongkha.", "Geography.", "Mathematics."], "D", "Mathematics rises every year (70, 75, 77, 82, 85). History rises more in total but falls in 2010, so it is not consistent."),
m("B27", DI, PASS + "The least change in performance over the years is observed in", ["History.", "Science.", "Dzongkha.", "Mathematics."], "C", "Dzongkha stays between 80% and 82% (range 2); Science ranges 80-85."),
m("B28", DI, PASS + "The subject in which performance has been consistently declining is", ["History.", "Dzongkha.", "Geography.", "Mathematics."], "C", "Geography falls every year: 87, 85, 81, 78, 75."),
m("B29", DI, "Mathematics test scores of Class VI: Girls 45, 53, 54, 55, 56, 66, 67, 67, 69, 73, 76, 78, 82, 89, 90; Boys 45, 46, 49, 56, 57, 59, 63, 63, 66, 69, 72, 74, 77, 88, 91. The mean scores for girls and boys are", ["67 and 63 respectively.", "68 and 65 respectively.", "90 and 91 respectively.", "45 for both girls and boys."], "B", "Girls: 1,020 / 15 = 68. Boys: 975 / 15 = 65."),
m("B30", DI, LIB + "What portion of the total number of books does the classical fiction genre account for?", ["1/2", "1/3", "1/4", "1/5"], "C", "Total = 800 + 375 + 175 + 150 = 1,500; 375 / 1,500 = 1/4.", image="library-pie"),
m("B31", DI, LIB + "Which of the following statements is NOT correct?", ["Reference books are not important in a library.", "Contemporary fiction has the largest collection in the library.", "There are more books on non-fiction than books for reference.", "The collection of books is skewed towards contemporary fiction."], "A", "B, C and D can be read from the chart; a small number of reference books says nothing about how important they are.", image="library-pie"),
m("B32", DI, TEACH + "In which subject is the gender ratio equal?", ["Dzongkha", "Mathematics", "History", "Geography"], "D", "Geography has 1 male and 1 female teacher.", image="teacher-bar"),
m("B33", DI, TEACH + "The total number of teachers in the school is how many times the number of Mathematics teachers?", ["3", "5", "9", "12"], "C", "Total = 15 + 10 + 5 + 7 + 6 + 2 = 45; Mathematics has 5; 45 / 5 = 9.", image="teacher-bar"),
m("B34", DI, TEACH + "What is the ratio of Geography teachers to English teachers?", ["1:2", "2:3", "1:5", "1:10"], "C", "Geography 2, English 10: 2:10 = 1:5.", image="teacher-bar"),
m("B35", DI, FRUIT + "Which fruit did the farmer harvest the least in quantity?", ["Peach", "Apple", "Mango", "Orange"], "B", "Apple is the smallest share (5%).", image="fruit-pie"),
m("B36", DI, FRUIT + "If 50% of the total quantity of fruits harvested was 100 kg, how many kg of apples did she harvest?", ["5 kg", "10 kg", "15 kg", "20 kg"], "B", "The total is 200 kg; 5% of 200 = 10 kg.", image="fruit-pie"),
m("B37", DI, FRUIT + "If the price of a kilo of apples is twice that of a kilo of oranges, which will fetch her more money?", ["Selling apples", "Selling oranges", "She will make the same amount of money", "Cannot be determined"], "B", "Apples 5 parts x 2 = 10; oranges 15 parts x 1 = 15. The oranges bring more.", image="fruit-pie"),
m("B38", DI, FRUIT + "What percentage is the quantity of bananas in terms of the quantity of peaches?", ["20%", "25%", "80%", "90%"], "C", "20 / 25 = 80%.", image="fruit-pie"),
m("B39", DI, VIL + "In which year was the number of men and the number of women equal or closest to each other?", ["2000", "2001", "2002", "2006"], "C", "In 2002 both parts of the bar are about 3,000.", image="village-bar"),
m("B40", DI, VIL + "Which statement is true with respect to the population of men in the village?", ["The number of men is ever increasing.", "The number of men is decreasing.", "The number of men has shown steady growth from 2000 to 2006.", "The number of men has shown little or no growth since 2004."], "D", "Men rise to 4,500 by 2004 and stay at 4,500 in 2005 and 2006.", image="village-bar"),
m("B41", DI, VIL + "Which statement is true with respect to the population of women in the village?", ["The number of women is ever increasing.", "The number of women is decreasing.", "The number of women has shown no growth from 2000 to 2006.", "The number of women has shown little or no growth since 2004."], "A", "Women rise every year, from about 1,000 to about 8,000.", image="village-bar"),
m("B42", DI, VIL + "The population of men as a percentage of the population of women in 2006 is roughly", ["56%", "30%", "10%", "80%"], "A", "4,500 / 8,000 = 56%.", image="village-bar"),
m("B43", DI, TEL + "Which is the service with the fastest growing user base?", ["Fixed line", "Mobile", "Internet", "Internet and Mobile"], "B", "Mobile users rise the most (to about 400,000), and fastest from 2008.", image="telecom-line"),
m("B44", DI, TEL + "In which year did the number of mobile users overtake the number of fixed line users?", ["2009", "2010", "2011", "2008"], "A", "In 2008 mobile (80,000) is below fixed line (150,000); in 2009 mobile (150,000) is just above fixed line (about 140,000).", image="telecom-line"),
m("B45", DI, TEL + "Looking at the trends, which service would you expect to disappear soon?", ["Mobile", "Internet", "Fixed line", "Internet and Mobile"], "C", "Fixed line users fall every year, to almost none by 2011.", image="telecom-line"),
m("B46", DI, TEL + "Which service has a negative growth rate in its number of users?", ["Mobile", "Internet", "Fixed line", "Internet and Mobile"], "C", "Only fixed line users go down.", image="telecom-line"),
m("B47", DI, MARKS + "If the three best scores of each student are taken to determine the topper, who scores highest among the following students?", ["Pema", "Deki", "Seldon", "Sonam"], "A", "Best three: Pema 90 + 90 + 90 = 270; Deki 265; Seldon 255; Sonam 255."),
m("B48", DI, MARKS + "If the three best scores in each subject are taken, in which of the following subjects did the students perform best?", ["Economics", "Biology", "Physics", "Maths"], "D", "Best three: Maths 100 + 90 + 90 = 280; Physics 260; Economics 250; Biology 235."),
m("B49", DI, MARKS + "How many students scored at least 60 marks in all subjects?", ["1", "2", "3", "4"], "C", "Tashi (lowest 70), Deki (lowest 60) and Lhadon (lowest 60); the others have a mark below 60."),
m("B50", DI, MARKS + "If all marks are taken into consideration, which of the following students has the lowest average score?", ["Pema", "Deki", "Lhadon", "Sonam"], "C", "Totals: Pema 530, Deki 525, Lhadon 495, Sonam 530 (out of 7 subjects); Lhadon's average (about 70.7) is lowest."),
# ---------------- Section C (printed Section III): Problem solving
m("C51", PS, "The pass percentage of your school stands at 91% with 455 students passing the annual examinations. How many more students would have to pass to raise the pass percentage to 95%?", ["20 students", "25 students", "50 students", "55 students"], "A", "455 is 91% of 500 students; 95% of 500 = 475, so 20 more must pass."),
m("C52", PS, "In your school, Dzongkha is taught in the first period and History in the fifth period. English is taught between History and Science. Science is taught before History but immediately after Mathematics. As the Science teacher, you teach during the", ["2nd period.", "3rd period.", "4th period.", "5th period."], "B", "Periods 2-4 are Mathematics, Science, English in that order (Science right after Maths, English between Science and History): Science is 3rd."),
m("C53", PS, "In your school the first period starts at 9:00 am and school ends at 4:00 pm, which includes 10 minutes of class cleaning. There are a morning and an evening break of 10 minutes each and a 40-minute lunch break. How long will each class period be if you plan 7 periods a day?", ["40 minutes", "45 minutes", "50 minutes", "55 minutes"], "C", "420 minutes - 10 - 20 - 40 = 350 minutes; 350 / 7 = 50 minutes."),
m("C54", PS, "Unscramble the letters HYROPGAEG to get the name of", ["a country", "a subject", "a philosopher", "an animal"], "B", "The letters spell GEOGRAPHY, a school subject."),
m("C55", PS, "Sonam's age is one third of his mother's age and half the age of his brother Dorji. Together their ages total 66. How old is Sonam?", ["11", "13", "15", "20"], "A", "s + 3s + 2s = 6s = 66, so s = 11."),
m("C56", PS, "Two shops sell the same jacket at Nu 500. Shop X: buy 4 and get one free. Shop Y: buy 2 and get one at half price. In terms of value for money per jacket:", ["the offer made by Shop X is better for buyers.", "the offer made by Shop Y is better for buyers.", "both offers are the same for buyers.", "both offers intend to cheat buyers."], "A", "X: Nu 2,000 for 5 jackets = Nu 400 each. Y: Nu 1,250 for 3 jackets = about Nu 417 each."),
m("C57", PS, "Palden spends three hours every day walking to school in the morning and back home in the evening. If he has to be in school by 8:30 am and the walk takes the same time both ways, at what time should he leave home?", ["5:30 am", "6:30 am", "7:00 am", "7:30 am"], "C", "One way takes 1.5 hours: 8:30 - 1:30 = 7:00 am."),
m("C58", PS, "Your student is writing a letter of invitation. Which word would you recommend to replace 'begin' in the sentence 'The programme will begin at 9:00 am'?", ["seize", "starts", "begun", "commence"], "D", "'Will commence' is correct and formal; 'will starts' and 'will begun' are wrong forms, and 'seize' means grab."),
m("C59", PS, "You have 36 students in your class and plan for them to work in groups of equal numbers. 6 of your students are unwell and cannot take part. How many groups can you get?", ["2 groups of 20", "3 groups of 10", "7 groups of 5", "10 groups of 4"], "B", "30 students are present; only 3 groups of 10 makes 30."),
m("C60", PS, "96 ÷ (4 × 3) + 8 ÷ 2 - 2 =", ["10", "12", "6", "0"], "A", "96 ÷ 12 = 8; 8 ÷ 2 = 4; 8 + 4 - 2 = 10."),
m("C61", PS, "The marks of four students were written as fractions and percentages: Karma 65%, Deki 3/4, Sonam 7/10 and Tashi 70%. Who scored the maximum?", ["Sonam", "Karma", "Tashi", "Deki"], "D", "Deki 3/4 = 75%; Sonam 70%, Tashi 70%, Karma 65%."),
m("C62", PS, "Which is the greatest: 200/102, 200/101, 200/103 or 200/104?", ["200/102", "200/101", "200/103", "200/104"], "B", "With the same numerator, the smallest denominator gives the largest fraction: 200/101."),
m("C63", PS, "How many grams are there in 10 1/5 kg?", ["10,020", "10,202", "10,200", "12,000"], "C", "10.2 x 1,000 = 10,200 g."),
m("C64", PS, FREQ + "What is the total number of students?", ["20", "25", "30", "35"], "B", "2 + 4 + 6 + 10 + 2 + 1 = 25."),
m("C65", PS, FREQ + "What is the average score to the nearest unit?", ["53", "54", "55", "58"], "C", "(80 + 180 + 300 + 600 + 140 + 80) / 25 = 1,380 / 25 = 55.2, about 55."),
m("C66", PS, FREQ + "How many students scored more than the average?", ["3", "10", "12", "13"], "D", "Scores above 55.2 are 60, 70 and 80: 10 + 2 + 1 = 13 students."),
m("C67", PS, "There are 40 boys and 60 girls in a class. If each student is equally likely to top the class, what is the probability of a girl topping the class?", ["40/100", "60/100", "40/60", "60/40"], "B", "60 of the 100 students are girls: 60/100."),
m("C68", PS, "A student throws a six-sided die twice. What is the probability of getting two 6s?", ["1/6", "2/6", "1/36", "2/36"], "C", "1/6 x 1/6 = 1/36."),
m("C69", PS, "Two numbers are in the ratio 5:4 and their difference is 10. What is the larger number?", ["30", "40", "50", "60"], "C", "5k - 4k = k = 10, so the larger is 50."),
m("C70", PS, "If the ratio A:B is 2:7 and the ratio B:C is 21:6, what is the ratio A:C?", ["1:1", "2:6", "7:21", "1:3"], "A", "A:B = 6:21 and B:C = 21:6, so A:C = 6:6 = 1:1."),
m("C71", PS, "If 2x + y = 5, then 4x + 2y is equal to", ["5", "8", "9", "10"], "D", "4x + 2y = 2(2x + y) = 10."),
m("C72", PS, "If y/x = 2/5, then x²/y² is equal to", ["4/25", "2/5", "25/4", "5/2"], "C", "x/y = 5/2, so x²/y² = 25/4."),
m("C73", PS, "5 workers take 1 hour to dig a trench. How long will 12 workers take to dig the same kind of trench?", ["20 minutes", "25 minutes", "65 minutes", "70 minutes"], "B", "The job is 5 x 60 = 300 worker-minutes; 300 / 12 = 25 minutes."),
m("C75", PS, "Which one of the following numbers is the largest?", ["(2 + 2 + 2)²", "((2 + 2)²)²", "(2 × 2 × 2)²", "2 + 2² + (2²)²"], "B", "36, 256, 64 and 22: ((2 + 2)²)² = 16² = 256."),
m("CN1", PS, "In a class of 50 students, 30 like Maths, 25 like English and 10 like both. How many students like neither subject?", ["5", "10", "15", "20"], "A", "Students who like at least one = 30 + 25 - 10 = 45; 50 - 45 = 5.", real=False),
# ---------------- Section D (printed Section IV): General awareness
m("D76", GA, "In 2012, whose signature appeared on Ngultrum notes?", ["Governor of the Royal Monetary Authority", "Managing Director of the Bank of Bhutan", "His Majesty the Fifth Druk Gyalpo", "Finance Minister"], "A", "Ngultrum notes are signed by the head of the central bank: from 2011 they carried the signature of the Governor of the Royal Monetary Authority (earlier notes the RMA Chairman's).", note="Source: https://banknotenews.com/?p=13149"),
m("D77", GA, "In 2012, 'Happiness is a place' was the catchphrase (brand line) of", ["National Council of Bhutan.", "Tourism Council of Bhutan.", "Royal Civil Service Commission.", "Gross National Happiness Commission."], "B", "It was the tourism brand line used by the Tourism Council of Bhutan (whose work passed to the Department of Tourism in 2022)."),
m("D79", GA, "Who among the following was the dedicated teacher of a differently-abled student?", ["Confucius", "Anne Sullivan", "Albert Einstein", "Maya Angelou"], "B", "Anne Sullivan taught Helen Keller, who was deaf and blind."),
m("D81", GA, "Where were the 2016 Summer Olympics held?", ["Chicago, United States", "Madrid, Spain", "Rio de Janeiro, Brazil", "Tokyo, Japan"], "C", "Rio de Janeiro, Brazil (the first Games in South America)."),
m("D82", GA, "Who is the main co-founder of Facebook?", ["Jack Dorsey", "Mark Zuckerberg", "Sabeer Bhatia", "Steve Jobs"], "B", "Mark Zuckerberg (2004); Dorsey co-founded Twitter, Bhatia Hotmail, Jobs Apple."),
m("D84", GA, "Who wrote the book 'The Courage to Teach'?", ["Deepak Chopra", "Donald H. Graves", "Parker J. Palmer", "Samuel L. Blumenfeld"], "C", "Parker J. Palmer, 'The Courage to Teach' (1998)."),
m("D86", GA, "Who is the head of Government in Bhutan?", ["His Majesty the King", "The Prime Minister", "The Chief Justice", "The Speaker of the Parliament"], "B", "The Druk Gyalpo is Head of State; the Prime Minister heads the Government."),
m("D88", GA, "In 2012, Drukair started flights to a new destination. Where was it?", ["Bangkok", "Mumbai", "Singapore", "Hong Kong"], "C", "Drukair began flying to Singapore in August/September 2012.", note="Source: https://thebhutanese.bt/two-flights-a-week-to-singapore-from-september-1-2012/"),
m("D89", GA, "In 2012, Bhutan contested for a seat in an international forum. Which was it?", ["A UN General Assembly seat", "A permanent seat in the UN Security Council", "A non-permanent seat in the UN Security Council", "A seat in UNESCO"], "C", "Bhutan stood for a non-permanent seat on the UN Security Council for 2013-2014 (the seat went to the Republic of Korea)."),
m("D90", GA, "The Royal Government engaged a global consultancy firm for the 'Accelerating Bhutan's Socio-economic Development' (ABSD) initiative during the 10th Five Year Plan. Which firm was it?", ["McKinsey", "Infosys", "Wipro", "Ernst and Young"], "A", "The ABSD initiative was carried out with McKinsey & Company (McKinsey report, 2010).", note="Source: https://core.ac.uk/download/77130006.pdf"),
m("D91", GA, "Whenever the National Assembly is dissolved, an Interim Government is appointed. Who appoints the Interim Government?", ["His Majesty the King", "The Prime Minister", "Parliament", "Election Commission of Bhutan"], "A", "Article 19 of the Constitution: the Druk Gyalpo appoints the Interim Government."),
m("D92", GA, "From July 2013, Bhutan started its", ["10th Five Year Plan", "11th Five Year Plan", "12th Five Year Plan", "13th Five Year Plan"], "B", "The 11th Plan ran from July 2013 to June 2018."),
m("D94", GA, "In which dzongkhag is the Ugyen Wangchuck Institute for Conservation and Environment (now UWICER) located?", ["Thimphu", "Punakha", "Wangdue Phodrang", "Bumthang"], "D", "It is at Lamai Goempa, Bumthang."),
m("D95", GA, "In which shooting event did Kunzang Choden represent Bhutan at the London 2012 Summer Olympics?", ["Women's 10 m Air Rifle", "Women's 10 m Air Pistol", "Women's 25 m Pistol", "Women's 50 m Rifle 3 Positions"], "A", "She competed in the women's 10 m air rifle on a wild card - Bhutan's first Olympian outside archery.", note="Source: https://en.wikipedia.org/wiki/Kunzang_Choden_(sport_shooter)"),
m("D97", GA, "Including Paro International Airport, how many airports does Bhutan have?", ["2", "3", "4", "5"], "C", "Paro, Bathpalathang (Bumthang), Yonphula (Trashigang) and Gelephu.", note="Source: https://en.wikipedia.org/wiki/List_of_airports_in_Bhutan"),
m("D98", GA, "Which Asian country elected its first female president in December 2012?", ["North Korea", "South Korea", "Japan", "China"], "B", "Park Geun-hye was elected President of South Korea in December 2012."),
m("D99", GA, "Who was President Obama's opponent in the 2012 US presidential election?", ["Hillary Clinton", "Joe Biden", "John McCain", "Mitt Romney"], "D", "Mitt Romney (McCain was the 2008 opponent)."),
m("D100", GA, "The winner of the 2012 Nobel Prize in Literature was from", ["the United States of America.", "Australia.", "England.", "China."], "D", "Mo Yan of China."),
m("DN1", GA, "Who described children's thinking in four stages: sensorimotor, preoperational, concrete operational and formal operational?", ["Jean Piaget", "Lev Vygotsky", "Erik Erikson", "John Dewey"], "A", "Jean Piaget's theory of cognitive development.", real=False),
m("DN2", GA, "Which of the following is an example of summative assessment?", ["An end-of-term examination", "An exit slip at the end of a lesson", "Questions the teacher asks during a lesson", "Peer feedback on a first draft"], "A", "Summative assessment sums up learning at the end of a unit or term; the others are formative (they guide learning while it happens).", real=False),
m("DN3", GA, "How many members does the National Council of Bhutan have?", ["20", "25", "47", "55"], "B", "Article 11: 25 members - 20 elected, one from each dzongkhag, and 5 eminent persons nominated by the Druk Gyalpo.", real=False),
m("DN4", GA, "How many domains does Bhutan's Gross National Happiness (GNH) Index measure?", ["4", "7", "9", "12"], "C", "Nine domains, e.g. psychological wellbeing, health, education, time use, cultural diversity, good governance, community vitality, ecological diversity, living standards.", real=False),
m("DN5", GA, "What is the national animal of Bhutan?", ["Snow leopard", "Takin", "Red panda", "Black-necked crane"], "B", "The takin (Budorcas taxicolor whitei).", real=False),
m("DN6", GA, "Under the Constitution of Bhutan, the National Assembly can have a maximum of how many members?", ["25", "47", "55", "72"], "C", "Article 12: a maximum of 55 members, elected from the dzongkhags (47 constituencies at present).", real=False),
m("DN7", GA, "Under the Constitution of Bhutan, at what age must the Druk Gyalpo step down (abdicate)?", ["60", "65", "70", "75"], "B", "Article 2.6: the Druk Gyalpo shall step down on attaining the age of sixty-five years.", real=False),
]

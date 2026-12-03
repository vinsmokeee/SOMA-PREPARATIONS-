"""ME B.Ed. Paper III (Teacher Aptitude Test), common to all B.Ed. graduates, BCSE 2014 - real paper (PDF sent by the
founder). Exam held 7 January 2015 (BCSE-B.Ed Graduates Examination 2014, question paper series B). 100 MCQs of 1 mark,
3 h + 15 min reading. ADDED to the paper's pattern (the 2025 batch sets it; ADDS_TO_PAPER = True, nothing in the 2025
blueprint is changed).
Layout change to follow 2025: in 2014 RCSC printed the sections in another order - basic data interpretation (Q1-25),
logical reasoning (Q26-50), general awareness (Q51-75), problem solving (Q76-100). They are loaded under the 2025
sections: A logical reasoning = old Q26-50, B data interpretation = old Q1-25, C problem solving = old Q76-100,
D general awareness = old Q51-75 (25 x 1 mark each, as in 2025, so no re-marking). Keys keep the old question numbers.
Charts and figures were cut from the PDF into public/papers/me/bed3-2014-*.png (magazine-pie, bhsec-bar, teacher-age,
periods-line, parent-occupation, odd-figure, venn); chart values are also written into the stems. Q49's picture
options (polygons) and Q75's stamp picture were turned into words.
Small wording fixes: Q13 option "46-45" written as 46-55 (the chart's group); Q54 "land of ten thousand lakes" written
as "land of a thousand lakes" (Finland's nickname); Q67 "new Ngultrum" written as the 2006-series notes.
Replaced by new questions of the same kind (marked new):
- A35 (ranking of five students: both "Tenzin 1st, Dolkar 2nd" and "Pema 1st, Sangay 2nd" fit all clues) -> AN1.
- C80 ("P is on the line AB - always true": none of the options is always true for a point on a line) -> CN1.
- Section D: Q51 (famous people "not a teacher": Einstein, Aristotle, Mendel and Montessori all taught - no key),
  56 (photograph of a person), 57 (Chief Justice in 2014, out of date), 58 (tobacco ban year: the sales ban dates from
  2004 and the law was amended in 2021), 60 (quote also widely credited to Einstein - more than one key), 65 (BCSE 2014
  topper, cannot be checked), 66 (RCSC commissioners in 2014, out of date), 68 (film poster), 74 (catchphrase could not be
  confirmed) -> DN1-DN9.
Repeats: none (no live me-bed-3 stem matches; 2015 Q64 is also a handshake problem but with other numbers).
Sources checked (Dec 2026):
- Constitution of Bhutan 2008, First Schedule (emblem: double diamond thunderbolt above the lotus), Art. 21 (Chief Justice
  appointed by the Druk Gyalpo; Drangpons of the Supreme Court 10 years): https://www.constituteproject.org/constitution/Bhutan_2008.html ;
  https://en.wikipedia.org/wiki/Supreme_Court_of_Bhutan
- National symbols of Bhutan (cypress, national anthem words by Dasho Gyaldun Thinley): https://en.wikipedia.org/wiki/National_symbols_of_Bhutan
- Bhutanese ngultrum (Nu 1 note, 2006 series: Simtokha Dzong): https://en.wikipedia.org/wiki/Bhutanese_ngultrum
- Bhutan 1973 rose stamps (scented): https://www.istampgallery.com/roses-2/
Answer keys are Claude's (all numerical and logical keys worked out): please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]

BATCH = "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2014, batch 1"
GROUP_TAG = "bed3y2014"
PAPER = "me-bed-3"
SUBJECT = "teacher-aptitude"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2014 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2014, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
LR, DI, PS, GA = "Logical reasoning", "Basic data interpretation", "Problem solving", "General awareness"
IMG = "/papers/me/bed3-2014-"
CHECK = ["Answer key written by Claude: please check before publishing."]

def m(key, topic, stem, opts, ans, exp, real=True, image=None):
    d = dict(key=key, real=real, new=not real, type="mcq", topic=topic, stem=stem, opts=opts, ans="ABCD".index(ans), exp=exp, issues=CHECK)
    if image:
        d["image"] = IMG + image + ".png"
    return d

SCORE = """Scoreboard for an inter-house literary competition:
House | Quiz (06/04/14) | Debate (12/05/14) | Extempore speech (30/05/14) | Essay writing (07/06/14)
White | 22 | 20 | 16 | 20
Blue | 18 | 19 | 17 | 21
Yellow | 20 | 16 | 19 | 22
Red | 16 | 23 | 18 | 23
Green | 17 | 18 | 17 | 18
"""
MAG = "The pie chart shows the costs of publishing a school magazine: Printing 55%, Binding 20.5%, Transport 11%, Photography 10%, Design ?. "
BHSEC = ("The bar chart shows the performance of four Class XII sections in the Trial and BHSEC examinations (failed in trial but "
         "passed BHSEC / failed in BHSEC but passed trial / failed in both / passed in both): Arts A 3, 2, 4, 37; Arts B 4, 5, 6, 31; "
         "Science A 3, 4, 5, 34; Science B 2, 1, 4, 37. ")
AGE = "The doughnut chart shows the age groups of teachers in a school: Below 25 22%, 26-35 21%, 36-45 20%, 46-55 19%, 56-65 17%, 66 and above 2%. "
PER = ("The line graph shows the teaching periods of four science teachers from Monday to Friday: Ms. Sunita 3, 4, 4, 5, 6; "
       "Ms. Karma 4, 4, 4, 4, 4; Mr. Sonam 6, 5, 4, 3, 2; Mr. Sunil 5, 4, 5, 5, 4. ")
TEST = """Class III literacy and numeracy test scores (English, Mathematics):
Boys: Ram 7, 7; Ajay 7, 6; Pema 5, 4; Dorji 8, 5; Sangay 6, 4; Tashi 8, 6; Penjor 9, 9; Minjur 5, 4.
Girls: Rinchen 6, 8; Dema 7, 7; Damchen 5, 6; Lhaki 7, 4; Seldon 5, 7; Kalpana 8, 8; Maya 5, 6; Sonam 7, 4; Tara 7, 6; Mamta 7, 7; Choden 6, 5; Tshering 7, 4.
"""
OCC = ("The pie chart shows parents' occupations in a school: Civil service 28%, Farmer 27%, Corporation 18%, Private business 12%, "
       "NGO 4%, and an 11% slice drawn out as a smaller circle made of RBA 8%, RBP 2% and RBG 1%. ")

Q = [
# ---------------- Section A: Logical reasoning (old Section I, Q26-50)
m("A26", LR, "To forgive an injury is often considered to be a sign of weakness; but it is really a sign of strength. It is easy to allow oneself to be carried away by resentment and hate into an act of vengeance; but it takes a strong character to restrain those natural passions. The man who forgives an injury proves himself to be the superior of the man who wronged him and puts the wrongdoer to shame. The paragraph best supports the statement that", ["People tend to forgive the things that happened in the past", "The sufferer alone knows the intensity of his sufferings", "Mercy is the noblest form of revenge", "Natural passions are difficult to suppress"], "C", "Forgiving shows strength and shames the wrongdoer: mercy is the noblest revenge."),
m("A27", LR, "Today's workforce has a new set of social values. Ten years ago, a manager who was offered a promotion and a transfer as head of a branch office in a remote village in Gasa would not have questioned the move. Today, a manager in the same situation might choose family happiness instead of career advancement. Choose the appropriate summary of the paragraph.", ["Most managers are not loyal to the organization for which they work.", "Employees' social values have changed over the past decade.", "Career advancement is not important to today's business managers.", "Companies offer promotion to send their employees to far-flung places."], "B", "The paragraph contrasts values ten years ago and today."),
m("A28", LR, "Most of the school-going children in Bhutan are now avid and regular viewers of television. Consequently, we see an alarming decline in the extent of readership of newspapers and books by the children. Conclusions: I. Government needs to study the impacts of watching television by school-going children. II. There is a concern that book-reading habits of children will slowly disappear. Which conclusion(s) follow from the paragraph?", ["I only", "II only", "Both I and II", "Neither I nor II"], "B", "II follows from the 'alarming decline'; I is a suggested action, not a conclusion drawn from the facts."),
m("A29", LR, "Statement: 'If you misbehave in the class, I will send you to the principal's office' - a teacher warns a student. Assumptions: I. With the warning, the student will behave properly. II. Students are always naughty. Which assumption(s) are implicit?", ["I only", "II only", "Both of them", "None of them"], "A", "A warning assumes it will change behaviour (I); nothing suggests all students are always naughty (II)."),
m("A30", LR, "I. The number of unemployed graduates in Bhutan is increasing every year. II. A huge number of candidates submitted applications against 5 vacancies advertised in Kuensel for contract teachers. Which of the following is the correct evaluation?", ["Statement I is the cause and Statement II is its effect.", "Statement II is the cause and Statement I is its effect.", "Both statements are independent causes.", "Both statements are effects of independent causes."], "A", "More unemployed graduates leads to many applications for few posts."),
m("A31", LR, "An informal gathering occurs when a group of people gets together in a casual, relaxed manner. Which situation is the best example of an informal gathering?", ["Dorji sends out invitations to all his friends for his upcoming wedding ceremony.", "Whenever she eats at a restaurant near the Zangdo Pelri complex, Pema seems to run into her friend Sonam.", "Members of a university alumni association meet every Saturday evening to discuss the association's activities.", "After hearing about her promotion, Dechen and a few of her friends decide to go out for a quick drink after work."], "D", "A planned but casual get-together of a group; the wedding and the association meeting are formal, the restaurant meeting is chance, not a gathering."),
m("A32", LR, "Choose the correct logical deduction from the statements: 'All students in my class are intelligent. Karma is not intelligent.'", ["Some students are not intelligent", "If someone is dull, he/she is not a student", "Karma is not a student of my class", "Karma may be intelligent if he works hard"], "C", "If Karma were in the class he would be intelligent; he is not, so he is not in the class."),
m("A33", LR, "In November, 9 Bhutanese movies were released: 4 contemporary comedies, 3 based on historical folktales and 2 cartoon animations. By the end of December only 6 were still showing, 4 of them contemporary. Which statement must be TRUE?", ["Only one of the historical folktale movies remained on air", "At least one of the movies that closed was a historical folktale", "Only one of the cartoon animations remained on air", "At least one of the movies that closed was a cartoon animation"], "B", "All 4 comedies remain, so the 3 closed movies come from the 3 folktales and 2 cartoons; only 2 are cartoons, so at least one closed movie is a folktale."),
m("A34", LR, "Dema lives in the capital city, Thimphu. Her younger cousin Tshomo lives in a small village north of Trashigang. Tshomo has visited Dema several times during the past three years; in the same period Dema visited Tshomo just once. Which of the following is TRUE?", ["Dema is too busy in the city to visit her cousin Tshomo", "Tshomo likes Dema more than Dema likes Tshomo", "Tshomo loves city life", "Dema is older than Tshomo"], "D", "Tshomo is Dema's younger cousin; the other options are guesses."),
m("A36", LR, "Identify the figure that is different from the others. (see the figure)", ["Figure I", "Figure II", "Figure III", "Figure IV"], "C", "I, II and IV are the same shape turned round; III is its mirror image (follow the curve from the free end to the end the blade crosses: it turns the opposite way in III). Claude's reading of the figure: please check.", image="odd-figure"),
m("A37", LR, "Which of the following words is the odd one?", ["Noun", "Preposition", "Adverb", "Punctuation"], "D", "Noun, preposition and adverb are parts of speech; punctuation is not."),
m("A38", LR, "Select the diagram that best illustrates the relation among M = Mothers, D = Doctors, F = Females. (see the figure)", ["Diagram A", "Diagram B", "Diagram C", "Diagram D"], "A", "All mothers are females (M inside F) and some doctors are mothers and females, some are not (D overlaps both): diagram A.", image="venn"),
m("A39", LR, "Which word does NOT belong with the others?", ["Unique", "Rare", "Beautiful", "Exceptional"], "C", "Unique, rare and exceptional all mean uncommon; beautiful does not."),
m("A40", LR, "Pick the correct analogy. DOCTOR : HOSPITAL ::", ["School : Teacher", "Waitress : Restaurant", "Farm : Farmer", "Office : Office Assistant"], "B", "Worker : workplace, in the same order."),
m("A41", LR, "Pick the correct analogy. HUMILIATED : EMBARRASSED ::", ["Terrified : Composed", "Agitated : Tranquilized", "Reckless : Responsible", "Courageous : Heroic"], "D", "A pair of words of similar meaning differing in degree; the other pairs are opposites."),
m("A42", LR, "Choose the most essential element of the word 'Monopoly'.", ["Rich", "Corrupt", "Exclusive", "Omnipresent"], "C", "A monopoly is exclusive control of a market."),
m("A43", LR, "Choose the most essential element of the word 'Knowledge'.", ["School", "Teacher", "Textbooks", "Learning"], "D", "Knowledge can exist without school, teacher or textbooks, but not without learning."),
m("A44", LR, "Words from an old extinct language: Sanophamo means tall man; Nanophamo means tall woman; Sanogapa means old man. Which word could possibly mean 'handsome man'?", ["Sanomato", "Nanoasso", "Sanonano", "Phamodera"], "A", "'Sano' = man, 'nano' = woman, 'phamo' = tall, 'gapa' = old; 'handsome man' must be sano + a new word: Sanomato."),
m("A45", LR, "The Caesar cipher shifts each letter 3 places forward in the alphabet. Which is the correct encoding of 'BHUTAN'?", ["DJWVCP", "EKXWDQ", "EJXVDP", "DKXVDQ"], "B", "B-E, H-K, U-X, T-W, A-D, N-Q."),
m("A46", LR, "If 'HOPE' is called 3, 'GOVERNMENT' is called 9 and 'PEACEFUL' is called 7, what would 'HAPPINESS' be called?", ["8", "6", "9", "5"], "A", "Each word is called by its number of letters minus 1: HAPPINESS has 9 letters, so 8."),
m("A47", LR, "What is the next number in the sequence 2, 6, 12, 20, 30, ...?", ["38", "42", "48", "52"], "B", "1x2, 2x3, 3x4, 4x5, 5x6, then 6x7 = 42."),
m("A48", LR, "Which of the following follows the pattern B²H⁸Q¹⁷ (each letter carries its position in the alphabet)?", ["J8 N14 W23", "C3 G7 R16", "D4 L12 S19", "F6 O14 T21"], "C", "D = 4, L = 12, S = 19. (J is 10; R is 18; O is 15.)"),
m("A49", LR, "A sequence of shapes shows an octagon, a heptagon, a hexagon and a pentagon. Which shape comes next?", ["A square", "A circle", "A pentagon", "A triangle"], "A", "The number of sides falls by one each time: 8, 7, 6, 5, then 4 - a square. (RCSC's picture options written as words.)"),
m("A50", LR, "Which of the following is the antonym of the word 'pacific'?", ["Elaborate", "Benevolent", "Tranquil", "Aggressive"], "D", "Pacific means peaceful; its opposite is aggressive."),
m("AN1", LR, "Five students are ranked. Karma is above Sonam but below Pema. Dawa is below Sonam. Pema is below Tashi. Who is ranked third?", ["Pema", "Karma", "Sonam", "Tashi"], "B", "The order is Tashi, Pema, Karma, Sonam, Dawa, so Karma is third.", real=False),
# ---------------- Section B: Basic data interpretation (old Section II, Q1-25)
m("B1", DI, SCORE + "Which house performed best in the literary competition?", ["White House", "Blue House", "Yellow House", "Red House"], "D", "Totals: White 78, Blue 75, Yellow 77, Red 80, Green 70."),
m("B2", DI, SCORE + "Of the four literary activities, which appears the most challenging?", ["Quiz", "Debate", "Extempore speech", "Essay writing"], "C", "Activity totals: quiz 93, debate 96, extempore 87, essay 104 - extempore has the lowest scores."),
m("B3", DI, SCORE + "Which house has the lowest total score in the literary competition?", ["Blue House", "Green House", "Red House", "Yellow House"], "B", "Green House: 17 + 18 + 17 + 18 = 70."),
m("B4", DI, SCORE + "The house which shows the highest range of scores is", ["Red House", "Blue House", "Yellow House", "White House"], "A", "Ranges: Red 23 - 16 = 7, Blue 4, Yellow 6, White 6."),
m("B5", DI, SCORE + "Which of the following statements is NOT true?", ["White House is the highest scorer in the quiz.", "Most houses performed well in essay writing.", "The average score of Red House in all activities is 20 marks.", "Yellow House stands in second position in the literary competition."], "D", "Yellow (77) is third, behind Red (80) and White (78). Red's average is 80 / 4 = 20."),
m("B6", DI, MAG + "What percent of the total cost was spent on design of the school magazine?", ["0%", "3.5%", "4.5%", "5%"], "B", "100 - (55 + 20.5 + 11 + 10) = 3.5%.", image="magazine-pie"),
m("B7", DI, MAG + "If the total cost of publishing the school magazine is Nu 364,000, what was the amount spent on transport?", ["Nu 12,740", "Nu 33,090", "Nu 40,040", "Nu 404,040"], "C", "11% of 364,000 = Nu 40,040.", image="magazine-pie"),
m("B8", DI, MAG + "Which of the following statements is TRUE according to the figure?", ["More was spent on transport and binding together than on printing.", "The cost of publishing the magazine is too high.", "The major cost was incurred in printing.", "The magazine was not well designed."], "C", "Printing is 55%, more than everything else together; transport + binding is only 31.5%.", image="magazine-pie"),
m("B9", DI, BHSEC + "If the number of students passing an examination is taken as the measure of its difficulty, which statement is true?", ["The Trial Examinations were more difficult.", "Both examinations were equally difficult.", "The BHSEC Examinations were more difficult.", "The data does not allow for comparison."], "B", "Passed only BHSEC: 3 + 4 + 3 + 2 = 12; passed only the trial: 2 + 5 + 4 + 1 = 12. With 'passed both' common, the same number passed each examination.", image="bhsec-bar"),
m("B10", DI, BHSEC + "The total number of students in Class XII Arts A is", ["33", "40", "41", "46"], "D", "3 + 2 + 4 + 37 = 46.", image="bhsec-bar"),
m("B11", DI, BHSEC + "Which section has the largest number of students passing the BHSEC Examinations?", ["XII Arts A", "XII Arts B", "XII Science A", "XII Science B"], "A", "Passed BHSEC (only BHSEC + both): Arts A 40, Arts B 35, Science A 37, Science B 39.", image="bhsec-bar"),
m("B12", DI, BHSEC + "Which section has the highest pass percentage in the BHSEC Examinations?", ["XII Arts A", "XII Arts B", "XII Science A", "XII Science B"], "D", "Arts A 40/46 = 87%, Arts B 35/46 = 76%, Science A 37/46 = 80%, Science B 39/44 = 89%.", image="bhsec-bar"),
m("B13", DI, AGE + "In which of the following age groups would you find the most teachers?", ["Below 25", "26-35", "36-45", "46-55"], "A", "Below 25 has the largest share, 22%.", image="teacher-age"),
m("B14", DI, AGE + "If there are 10 teachers in the age group 36-45, what is the total number of teachers in the school?", ["45", "50", "20", "35"], "B", "20% = 10 teachers, so 100% = 50.", image="teacher-age"),
m("B15", DI, AGE + "If there are 10 teachers in the age group 36-45, what is the ratio of the number of teachers in the oldest age group to the number in the youngest age group?", ["1:3", "1:6", "1:11", "1:22"], "C", "Total 50: oldest 2% = 1, youngest 22% = 11, so 1:11.", image="teacher-age"),
m("B16", DI, AGE + "Which of the following statements is TRUE?", ["The age groups from 46 upwards make up half of all the teachers.", "There are two teachers in the age group 60 and above.", "All teachers of the school get along with each other.", "43% of the teachers are below the age of 36."], "D", "22% + 21% = 43%. From 46 upwards is 19 + 17 + 2 = 38%, not half.", image="teacher-age"),
m("B17", DI, PER + "Which teacher has the highest number of teaching periods in a week?", ["Mr. Sunil", "Ms. Karma", "Mr. Sonam", "Ms. Sunita"], "A", "Weekly totals: Sunil 23, Sunita 22, Karma 20, Sonam 20.", image="periods-line"),
m("B18", DI, PER + "Together, the four science teachers have the fewest periods on", ["Wednesday", "Friday", "Thursday", "Tuesday"], "B", "Daily totals: Mon 18, Tue 17, Wed 17, Thu 17, Fri 16.", image="periods-line"),
m("B19", DI, PER + "Which of the following is TRUE of Mr. Sonam?", ["He has the highest number of teaching periods.", "He has the same number of teaching periods every day.", "His number of periods declines steadily as the week progresses.", "He is not sincere in his duties and does not attend class regularly."], "C", "6, 5, 4, 3, 2: one fewer each day.", image="periods-line"),
m("B20", DI, PER + "Which of the following statements is TRUE?", ["Ms. Karma's teaching is not improving.", "No teacher has more than 6 teaching periods in a day.", "Ms. Karma has the fewest periods on Thursday.", "The female teachers have more teaching periods in a week than the male teachers."], "B", "The highest daily count is 6. Karma has 4 every day; the women have 42 periods, the men 43.", image="periods-line"),
m("B21", DI, TEST + "The ratio of boys to girls in the class is", ["1:2", "1:3", "2:3", "2:4"], "C", "8 boys and 12 girls: 8:12 = 2:3."),
m("B22", DI, TEST + "Which of the following statements is TRUE?", ["In Mathematics, the average performance of boys is better than that of girls.", "In English, the average performance of girls is better than that of boys.", "On average, the girls scored higher than the boys in both tests.", "The same student scored the highest in both tests."], "D", "Penjor has the top score (9) in both tests. Averages: English boys 6.9, girls 6.4; Mathematics boys 5.6, girls 6.0."),
m("B23", DI, OCC + "The smaller circle represents the parents who are employed", ["outside Bhutan.", "in the armed forces.", "by private businesses.", "both in private businesses and corporations."], "B", "RBA, RBP and RBG are the Royal Bhutan Army, Police and Bodyguard.", image="parent-occupation"),
m("B24", DI, OCC + "Most students of the school are children of parents who are", ["Farmers", "Civil servants", "Armed force personnel", "Employed by corporations"], "B", "Civil service is the largest slice (28%); farmers are 27%.", image="parent-occupation"),
m("B25", DI, OCC + "If the total number of students in the school is 650, how many students have parents who work in NGOs?", ["4", "26", "43", "96"], "B", "4% of 650 = 26.", image="parent-occupation"),
# ---------------- Section C: Problem solving (old Section IV, Q76-100)
m("C76", PS, "How many centimetres (cm) are there in 1¾ km?", ["1,750 cm", "17,500 cm", "175,000 cm", "1,750,000 cm"], "C", "1 km = 100,000 cm; 1.75 x 100,000 = 175,000 cm."),
m("C77", PS, "Out of 150 students, 30% failed a test. The teacher had expected only 20% to fail. How many more students failed than expected?", ["10 students", "45 students", "30 students", "15 students"], "D", "45 failed, 30 were expected: 15 more."),
m("C78", PS, "A person buys a tablecloth with a marked price of Nu 300 at a 20% discount. At what price should he sell it to make a 20% profit?", ["Nu 288", "Nu 322", "Nu 240", "Nu 360"], "A", "Cost 300 x 0.8 = 240; 240 x 1.2 = Nu 288."),
m("C79", PS, "In a mathematics exam, a student divides a number by 3/4 when he is supposed to multiply it by 4/3. What is the percentage error in his answer?", ["0%", "5%", "25%", "50%"], "A", "Dividing by 3/4 is the same as multiplying by 4/3, so there is no error."),
m("C81", PS, "In a class, 3/4 of the boys like mathematics and 1/2 like science; 1/4 of those who like science do not like mathematics. What fraction of the boys like neither mathematics nor science?", ["1/4", "1/6", "1/2", "1/8"], "D", "Science but not mathematics = 1/4 x 1/2 = 1/8. Liking at least one = 3/4 + 1/8 = 7/8, so neither = 1/8."),
m("C82", PS, "Dawa signs a contract to work for 30 days. He is paid Nu 200 for each day he works and fined Nu 20 for each day he is absent. At the end of the month he earns Nu 4,900. How many days was he absent?", ["6 days", "5 days", "4 days", "7 days"], "B", "If he is absent a days: 200(30 - a) - 20a = 4,900, so 6,000 - 220a = 4,900 and a = 5."),
m("C83", PS, "Yangchen runs 5 km towards the north, then turns right and walks 4 km. Then she takes another right turn and runs 5 km. How far is she from the starting point?", ["14 km", "4 km", "5 km", "10 km"], "B", "North 5, east 4, south 5: she ends 4 km east of the start."),
m("C84", PS, "If a boarding school buys X kilograms of vegetables for Nu P, what would be the cost of buying Y kilograms?", ["Nu P/XY", "Nu PX/Y", "Nu PY/X", "Nu Y/PX"], "C", "Cost per kg = P/X; for Y kg: PY/X."),
m("C85", PS, "A student got twice as many questions wrong as he got right. If he attempted 84 questions, how many did he answer correctly?", ["28", "16", "56", "42"], "A", "Right r, wrong 2r: 3r = 84, r = 28."),
m("C86", PS, "At the end of a teachers' workshop, all 7 participants shake hands with each other once. How many handshakes are made in total?", ["28", "21", "49", "14"], "B", "7 x 6 / 2 = 21."),
m("C87", PS, "A school arranges an annual picnic. For every 20 students one teacher is assigned. If there are 672 people at the picnic, how many teachers are present?", ["34", "28", "32", "26"], "C", "Each group is 21 people (20 students + 1 teacher): 672 / 21 = 32 teachers."),
m("C88", PS, "A spreadsheet has these values - row 1: A1 = 9, B1 = 4, C1 = 6, D1 = 0; row 2: A2 = 13, B2 = 3, C2 = 7, D2 = 1; row 3: A3 = 5, B3 = 12, C3 = 10, D3 = 8. Multiply A1 by B2, add D3 to the result and then divide by C2. What is the final answer?", ["5", "10", "7", "9"], "A", "(9 x 3 + 8) / 7 = 35 / 7 = 5."),
m("C89", PS, "Last year customs at Paro International Airport caught 120 people smuggling gold, antiques and restricted plants in the ratio 5:2:3. How many were caught smuggling antiques?", ["36", "10", "60", "24"], "D", "2/10 x 120 = 24."),
m("C90", PS, "You are facing north. Turn 90 degrees left. Turn 180 degrees right. Reverse the direction. Turn 90 degrees left. Reverse the direction. In which direction are you facing now?", ["East", "West", "North", "South"], "C", "North - left: west - 180: east - reverse: west - left: south - reverse: north."),
m("C91", PS, "Pema thought of a number. She added 7 to it and multiplied the result by 3. Next she took away 5 and finally divided by 4 to get 7. What number did she start with?", ["1", "4", "9", "12"], "B", "Work backwards: 7 x 4 = 28, + 5 = 33, / 3 = 11, - 7 = 4."),
m("C92", PS, "C is 4 years older than B but 2 years younger than A, while B and D are twins. By how many years is A older than D?", ["4 years", "6 years", "2 years", "1 year"], "B", "A = C + 2 = B + 6, and D = B, so A is 6 years older than D."),
m("C93", PS, "In a class there are 5 students from Paro, 4 from Trashigang, 6 from Thimphu and 3 from Sarpang. If you pick 2 students, what is the probability that they are NOT from Lhuentse?", ["1/9", "0", "1", "Cannot be determined"], "C", "No student is from Lhuentse, so the event is certain: probability 1."),
m("C94", PS, "If 3x + 2y = 9 and 5x - y = 2, find the values of x and y.", ["x = 2 and y = 1", "x = 4 and y = 5", "x = 3 and y = 1", "x = 1 and y = 3"], "D", "y = 5x - 2; 3x + 10x - 4 = 9 gives x = 1, y = 3."),
m("C95", PS, "In a school, 20 students like basketball, 18 like football and 25 like tennis. 9 like basketball and football, 10 like football and tennis, and 12 like basketball and tennis. 5 like all three games and 6 like none. Find the total number of students.", ["63", "37", "43", "52"], "C", "At least one game: 20 + 18 + 25 - 9 - 10 - 12 + 5 = 37; plus 6 = 43."),
m("C96", PS, "A father says to his son, 'I am 20 years older than you. After five years, I will be three times your age.' What is the father's present age?", ["30 years", "25 years", "40 years", "35 years"], "B", "Son s: s + 25 = 3(s + 5), so s = 5 and the father is 25."),
m("C97", PS, "Thinley can finish a piece of work in 5 days and Sangay in 10 days. If they work together for 2 days, what fraction of the work is still remaining?", ["3/5", "1/5", "4/5", "2/5"], "D", "Together 1/5 + 1/10 = 3/10 a day; in 2 days 3/5, so 2/5 remains."),
m("C98", PS, "How many days are there in x weeks and x days?", ["7x²", "8x", "14x", "7 + x"], "B", "7x + x = 8x."),
m("C99", PS, "What is the value of [(119 + 345)² + (119 - 345)²] / (119 x 119 + 345 x 345)?", ["2", "4", "3", "1"], "A", "(a + b)² + (a - b)² = 2(a² + b²), so the value is 2."),
m("C100", PS, "If you unscramble the letters of the two words 'NLOGDE GRNLAU', you get a(n) ______ of Bhutan.", ["Flower", "Mountain", "Bird", "Animal"], "D", "GOLDEN LANGUR, a monkey found in Bhutan."),
m("CN1", PS, "Point P lies on the line segment AB, between A and B. Which of the following is always TRUE?", ["AP = PB", "AP + PB = AB", "AP > PB", "AB < PB"], "B", "The two parts of a segment add up to the whole; P need not be the midpoint.", real=False),
# ---------------- Section D: General awareness (old Section III, Q51-75)
m("D52", GA, "Which professional would have to take the Hippocratic Oath?", ["Judge", "Doctor", "Teacher", "Engineer"], "B", "The Hippocratic Oath is the traditional oath of physicians."),
m("D53", GA, "The book 'The God of Small Things' was written by", ["Arundhati Roy", "Benazir Bhutto", "Khushwant Singh", "Maya Angelou"], "A", "Arundhati Roy; it won the Booker Prize in 1997."),
m("D54", GA, "Which country in Europe is known as the 'land of a thousand lakes'?", ["Finland", "Norway", "Scotland", "Sweden"], "A", "Finland has tens of thousands of lakes and is called the land of a thousand lakes."),
m("D55", GA, "Which of the following would you find in the National Emblem of Bhutan?", ["A circle that projects a golden thunderbolt placed above the lotus", "A circle that projects a diamond thunderbolt placed above the lotus", "A circle that projects four diamond thunderbolts placed above the lotus", "A circle that projects a double diamond thunderbolt placed above the lotus"], "D", "First Schedule of the Constitution: a double diamond thunderbolt (dorji) placed above a lotus."),
m("D59", GA, "Which of the following countries lies on two continents?", ["Australia", "Turkey", "Iraq", "China"], "B", "Turkey lies in Europe (Thrace) and Asia (Anatolia)."),
m("D61", GA, "Who propounded the philosophy of education known as Naturalism?", ["Aristotle", "Plato", "Rousseau", "Tagore"], "C", "Jean-Jacques Rousseau (Emile, 1762)."),
m("D62", GA, "Who wrote the book 'Frames of Mind: The Theory of Multiple Intelligences'?", ["Howard Gardner", "Parker J. Palmer", "Paul Johnson", "Samuel L. Blumenfeld"], "A", "Howard Gardner, 1983."),
m("D63", GA, "Which communication app came to prominence and played a major role during the Hong Kong protests of 2014?", ["FireChat", "HipChat", "Snapchat", "Twitter"], "A", "FireChat works phone-to-phone without the internet and was widely used by protesters."),
m("D64", GA, "What is the full form of the acronym OPEC?", ["The Organization for Peace and Economic Cooperation", "The Organization of the Petroleum Exporting Countries", "The Organization of Police Edification and Cooperation", "The Organization for Parents Education and Counseling"], "B", "Organization of the Petroleum Exporting Countries."),
m("D67", GA, "On which denomination of the 2006-series ngultrum notes is Simtokha Dzong illustrated?", ["One ngultrum note", "Five ngultrum note", "Ten ngultrum note", "Hundred ngultrum note"], "A", "The Nu 1 note shows Simtokha Dzong; the Nu 5 note shows Paro Taktsang."),
m("D69", GA, "What is the term of office of the Drangpons of the Supreme Court of Bhutan?", ["3 years", "5 years", "10 years", "15 years"], "C", "Article 21 of the Constitution: 10 years or until the age of 65 (the Chief Justice 5 years)."),
m("D70", GA, "Who composed the original 12-line lyrics of the national anthem of Bhutan?", ["Dasho Aku Tongmi", "Dasho Gyaldun Thinley", "Dasho Sangay Dorji", "Dasho Shingkhar Lam"], "B", "The words are by Dasho Gyaldun Thinley; Aku Tongmi composed the music."),
m("D71", GA, "The national tree of Bhutan is the", ["blue pine", "rhododendron", "oak", "cypress"], "D", "The Himalayan cypress."),
m("D72", GA, "His Majesty the Fourth Druk Gyalpo was born in the year of the", ["sheep", "horse", "dragon", "monkey"], "A", "He was born on 11 November 1955, a Wood Sheep year."),
m("D73", GA, "The book 'The History of Bhutan', published in April 2013, was written by", ["Dasho Karma Ura", "Dr. C. T. Dorji", "Dr. Karma Phuntsho", "Pavan K. Varma"], "C", "Karma Phuntsho, The History of Bhutan (Random House India, 2013)."),
m("D75", GA, "In 1973 Bhutan issued a set of postage stamps showing roses. What was unique about them?", ["They were the world's first CD-ROM postage stamps.", "They were the world's first metallic stamps.", "They were the world's first scented stamps.", "They were the world's first 3D stamps."], "C", "The 1973 rose stamps were perfumed - often called the world's first scented stamps. (Bhutan's other firsts: 3D stamps 1967, steel stamps 1969, CD-ROM stamp 2008.)"),
m("DN1", GA, "Who founded the first kindergarten ('children's garden')?", ["Maria Montessori", "Friedrich Froebel", "John Locke", "Johann Pestalozzi"], "B", "Friedrich Froebel opened the first kindergarten in Germany in 1837.", real=False),
m("DN2", GA, "Who is the youngest person ever to receive a Nobel Prize (the Peace Prize, 2014, for girls' right to education)?", ["Greta Thunberg", "Kailash Satyarthi", "Malala Yousafzai", "Aung San Suu Kyi"], "C", "Malala Yousafzai was 17 when she shared the 2014 Nobel Peace Prize.", real=False),
m("DN3", GA, "Under the Constitution of Bhutan, who appoints the Chief Justice of Bhutan?", ["The Prime Minister", "The National Assembly", "The National Council", "The Druk Gyalpo"], "D", "Article 21: the Druk Gyalpo appoints the Chief Justice in consultation with the National Judicial Commission.", real=False),
m("DN4", GA, "Bhutan is often described as a 'carbon-negative' country. This means that it", ["emits no carbon dioxide at all", "absorbs more carbon dioxide than it emits", "imports all its electricity", "has banned all vehicles"], "B", "Bhutan's forests absorb more carbon dioxide than the country emits.", real=False),
m("DN5", GA, "Which educator developed a method for young children based on self-directed activity, hands-on learning materials and a prepared environment?", ["Maria Montessori", "Jean Piaget", "B. F. Skinner", "John Dewey"], "A", "The Montessori method, developed by the Italian doctor Maria Montessori.", real=False),
m("DN6", GA, "Which institution sets and conducts the BCSE (Bhutan Civil Service Examination) papers for graduates, including B.Ed. graduates?", ["Royal University of Bhutan", "Royal Civil Service Commission", "Bhutan Council for School Examinations and Assessment", "Ministry of Education and Skills Development"], "B", "The Royal Civil Service Commission (RCSC) conducts the BCSE.", real=False),
m("DN7", GA, "Thorndike's 'Law of Effect' states that", ["learning depends on the learner's readiness", "behaviour followed by a satisfying result is likely to be repeated", "what is learned first is remembered best", "learning happens only by imitation"], "B", "Responses followed by satisfaction are strengthened; those followed by discomfort are weakened.", real=False),
m("DN8", GA, "Which Bhutanese film was nominated for the Academy Award (Oscar) for Best International Feature Film?", ["Lunana: A Yak in the Classroom", "Travellers and Magicians", "The Cup", "Hema Hema: Sing Me a Song While I Wait"], "A", "Lunana: A Yak in the Classroom (Pawo Choyning Dorji) was nominated at the 2022 Academy Awards.", real=False),
m("DN9", GA, "Which United Nations Sustainable Development Goal is about quality education?", ["SDG 1", "SDG 3", "SDG 4", "SDG 10"], "C", "SDG 4: inclusive and equitable quality education and lifelong learning for all.", real=False),
]

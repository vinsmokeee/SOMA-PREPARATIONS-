"""ME B.Ed. Paper III (Teacher Aptitude Test), common to all B.Ed. graduates, BCSE 2011 - real paper (PDF sent by the
founder). Exam held 13 January 2012 (BCSE-B.Ed Graduates Examination 2011, question paper series A; a different paper
from the 2012 one - checked question by question). 100 MCQs of 1 mark, 3 h + 15 min reading; Sections I logical
reasoning, II basic data interpretation, III problem solving, IV general awareness (25 each) - the same layout, order
and marks as 2025 (Sections A-D), so no re-marking or moving was needed. ADDED to the paper's pattern (the 2025 batch
sets it; ADDS_TO_PAPER = True, nothing in the 2025 blueprint is changed).
RCSC numbered each section 1-25 in 2011; keys use the section letter + the printed number (B3 = Section II Q3).
Charts and figures were cut from the PDF into public/papers/me/bed3-2011-*.png (glasses, smiley-pictogram, cube-steps,
college-pie, youth-convention, girls-line, number-lines, drinks-bar, price-graphs, houses-pictogram, bank-bar,
temperature-line, staff-pie, membership-bar, dot-triangles); chart values are also written into the stems where they
can be read. Several "Which word does NOT belong" stems were identical: the words are now written into each stem.
Kept with a note: B13 (the number lines use filled dots although X > 1 and X < 4 are strict; line A is still the only
fit). C22 (clock "one hour behind": the stem is reworded so the clock is one hour slow).
Replaced by new questions of the same kind (marked new):
- A7 ("must be true" about a summer camp: neither C nor D must be true; no single key) -> AN1. A14 (odd one among
  periodical, academic journal, thesis, thesaurus: thesis and thesaurus both defensible) -> AN2.
- B1 (number-line ticks are unevenly drawn; C cannot be read with certainty) -> BN1. B2 (count of triangles in a
  hand-drawn figure: lines do not meet cleanly, key cannot be fixed) -> BN2. B11 ("initial number of girls in 1995 = 600":
  before or after the 1995 changes? gives 900 or 800, both options) -> BN3 (same graph, clear wording). B18 (graph with
  a cut-off axis; "no significant change" and "none of the above" both defensible) -> BN4.
- Section D, could not be confirmed or out of date: Q2 (Royal Education Council "Executive Order of March 2010": other
  sources give 2007 and 2014), 4 ("Sherig Saga" contents), 12 (Secretaries in 2011), 14 (first Director of Education:
  sources disagree), 15 (CAPSD's later name; restructured since), 19 (founder of Sangchoekor: sources disagree),
  22 and 23 (lists of ILCS and Sherubtse principals: cannot be checked), 24 (10th Plan objectives) -> DN1-DN9.
Repeats (not loaded; recorded as appearances): A15 (unique, rare, beautiful, exceptional) = live 2014 A39; A17
(word closest to KNOWLEDGE - learning) = live 2014 A43; A22 (informal gathering) = live 2014 A31; D5 (naturalism -
Rousseau) = live 2014 D61; D20 (Dewey, experiential learning) = live 2015 DN6 -> AN3-AN5, DN10, DN11 keep the sections at 25.
Sources checked (Dec 2026):
- Keio University honorary degree (Doctor of Economics, h.c.) to His Majesty, 17 Nov 2011:
  https://www.keio.ac.jp/en/keio_in_depth/keio_view/2012/04.html ; https://www.keio.ac.jp/en/about/learn-more/honorary-degrees/
- The Silken Knot: Standards for English for Schools in Bhutan (CERD, 2002): https://www.pce.edu.bt/wp-content/uploads/2019/07/The-Silken-Knot-1.pdf
- Samtse College of Education, founded as TTI in 1968: https://en.wikipedia.org/wiki/Samtse_College_of_Education
- Father William Mackey, Druk Thuksey medal 1973: https://en.wikipedia.org/wiki/William_Mackey_(Jesuit)
- First school in Haa (1913, Hindi medium) = Gongzim Ugyen Dorji HSS: https://haa.gov.bt/about-us/institutions/gongzim-ugyen-dorji-hss/
- Educating for GNH workshop, Thimphu, 7-12 Dec 2009: https://educating4gnh.blogspot.com/2009/12/december-7.html
- Dorji, J. (2005) Quality of Education in Bhutan (KMT, Thimphu): https://link.springer.com/content/pdf/10.1007/978-981-15-0032-9_12.pdf
- Gusi Peace Prize 2011 laureates (Thakur Powdyel, Bhutan, academe): https://en.wikipedia.org/wiki/Gusi_Peace_Prize
- Royal Education Council dates (2007 / 2014): https://rcsc.gov.bt/2015/06/department-of-curriculum-research-and-development-moe-established-as-royal-education-council/
- Constitution of Bhutan 2008, Art. 24 (Election Commission): https://www.constituteproject.org/constitution/Bhutan_2008.html
Answer keys are Claude's (all numerical and logical keys worked out): please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]

BATCH = "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2011, batch 1"
GROUP_TAG = "bed3y2011"
PAPER = "me-bed-3"
SUBJECT = "teacher-aptitude"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
LR, DI, PS, GA = "Logical reasoning", "Basic data interpretation", "Problem solving", "General awareness"
IMG = "/papers/me/bed3-2011-"
CHECK = ["Answer key written by Claude: please check before publishing."]

def m(key, topic, stem, opts, ans, exp, real=True, image=None, note=None):
    d = dict(key=key, real=real, new=not real, type="mcq", topic=topic, stem=stem, opts=opts, ans="ABCD".index(ans), exp=exp,
             issues=CHECK + ([note] if note else []))
    if image:
        d["image"] = IMG + image + ".png"
    return d

NB = "Which word does NOT belong with the others: "
PP = ("The pictogram shows the number of children entering Class PP in a school (each face = 15 children): 2000 3 faces, "
      "2001 4 faces, 2002 5 faces, 2003 4 faces. ")
COL = ("The pie chart shows the percentage of Class X students entering training institutes and colleges in Bhutan in "
       "2010: various colleges in Bhutan 46%, Royal Institute of Health Sciences 25%, National Institute of Education, "
       "Paro 17%, colleges in India 12%. ")
MARKS = """Marks obtained by seven students:
Student | Maths | Chemistry | Physics | Geography | History | Computer Science
Pema | 90 | 50 | 90 | 60 | 70 | 80
Tashi | 100 | 80 | 80 | 40 | 80 | 70
Karma | 90 | 60 | 70 | 70 | 90 | 70
Deki | 80 | 65 | 80 | 80 | 60 | 60
Lemo | 80 | 65 | 85 | 95 | 50 | 90
Yeshey | 70 | 75 | 65 | 85 | 40 | 60
Sonam | 65 | 35 | 50 | 77 | 80 | 80
"""
GIRLS = ("The line graph shows the number of girls who joined and who left a school at the beginning of each year, "
         "1995-1999. Joined: 1995 300, 1996 200, 1997 500, 1998 400, 1999 200. Left: 1995 200, 1996 400, 1997 300, "
         "1998 200, 1999 300. ")
DRINK = ("The bar chart shows the production of three cold drinks (in thousands of bottles) by Drangchu Beverages, "
         "Phuntsholing, 1990-1995. Mirinda: 45, 50, 60, 60, 45, 40. Pepsi: 55, 60, 50, 55, 50, 55. Coca Cola: 50, 40, 55, "
         "45, 60, 50 (for 1990 to 1995 in order). ")
BANK = ("The bar graph shows the average daily walk-in customers at three Bank of Bhutan branches. Gelephu: Mon 50, Tue 40, "
        "Wed 45, Thu 35, Fri 50. Thimphu: 40, 30, 30, 20, 45. Phuntsholing: 60, 50, 55, 40, 60. ")
TEMP = ("The line graph shows temperatures (°C) from Monday 20th to Sunday 26th June: about 18, 19, 19, 21, 22, 25 and 26. ")
BOOKS = "Books read by students: 0 books (frequency 9), 1 (3), 2 (6), 3 (5), 4 (10), 5 (2). "

Q = [
# ---------------- Section A (printed Section I): Logical reasoning
m("A1", LR, "Newspapers in Bhutan have reported increasing interest in the works of William Shakespeare among teachers and students. As scholars point out, the depth of Shakespeare's understanding of both male and female characters in his plays is unparalleled and amazing even today. Which statement best supports the author's argument?", ["Shakespeare's characters are more interesting than fictional characters today.", "People even today are interested in Shakespeare's work because of the characters.", "Academic scholars are putting together an anthology of Shakespeare's work.", "Shakespeare was a psychiatrist as well as a playwright."], "B", "The paragraph explains the renewed interest by the depth of his characters; B states exactly that link."),
m("A2", LR, "'Posthumous publication' occurs when a book is published after the author's death. Which situation is the best example of posthumous publication?", ["Sangay's illness took his life before he was able to enjoy the amazing early reviews of his novel.", "Dechen's publisher cancels her book contract after she fails to deliver the manuscript on time.", "Dawa never thought he would live to see his third book published.", "Pema is honoured with a literary award for her writing career and her daughter accepts it on behalf of her deceased mother."], "A", "Sangay died before the early reviews of his novel came out, so it appeared after his death. In C Dawa is alive to see it; D is an award, not a publication."),
m("A3", LR, "Penjore was given a list of 20 courses in his postgraduate study. All the courses but 9 were compulsory. How many courses were optional?", ["Nine courses", "Seven courses", "Eleven courses", "Two courses"], "A", "'All but 9 were compulsory' means 9 were not compulsory (optional) and 11 were compulsory."),
m("A4", LR, "Choose the pair that best represents a similar relationship to the one expressed in PROFESSOR : ERUDITE.", ["driver : licensed", "inventor : imaginative", "actor : vicious", "moderator : sinister"], "B", "A professor is expected to be learned (erudite) as an inventor is expected to be imaginative - a typical quality of the person."),
m("A5", LR, "Statement I: The school authority has asked Class 12 students to attend special classes to be held on Sundays. Statement II: The parents of Class 12 students have withdrawn their children from private tuitions held on Sundays. Which is correct?", ["Statement I is the cause and statement II is its effect.", "Statement II is the cause and statement I is its effect.", "Both statements I and II are independent causes.", "Both statements I and II are effects of independent causes."], "A", "Because the school now holds Sunday classes, parents stop the Sunday tuitions."),
m("A6", LR, NB + "book, index, glossary, bibliography?", ["book", "index", "glossary", "bibliography"], "A", "An index, a glossary and a bibliography are all parts of a book."),
m("A8", LR, "In a maths class Chuki divides 60 chalk sticks by half and adds fifteen. What answer does she show the class?", ["129 chalk sticks", "130 chalk sticks", "135 chalk sticks", "145 chalk sticks"], "C", "Dividing by a half doubles the number: 60 ÷ 1/2 = 120; 120 + 15 = 135."),
m("A9", LR, "Choose the group of letters that comes next: FAG, GAF, HAI, IAH, ...", ["JAK", "HAL", "HAK", "JAI"], "A", "Pairs: FAG then reversed GAF; HAI then reversed IAH; next J_K: JAK."),
m("A10", LR, "Karma runs in the annual school marathon. He overtakes the person in second place. What position is he in now?", ["first", "second", "third", "last"], "B", "He takes the place of the person he passed: second."),
m("A11", LR, "A school organised a knockout football competition in which 23 teams played. What was the least number of matches needed to decide the winner?", ["11 matches", "62 matches", "21 matches", "22 matches"], "D", "Each match knocks out one team; 22 teams must be knocked out, so 22 matches."),
m("A12", LR, "Six glasses stand in a row: the first three are full of lemon juice and the last three are empty (see the figure). By which one action can you make full and empty glasses alternate?", ["Pouring the juice from the first glass into the fifth", "Pouring the juice from the second glass into the sixth", "Pouring the juice from the second glass into the fifth", "Pouring the juice from the third glass into the fourth"], "C", "Emptying glass 2 into glass 5 gives full, empty, full, empty, full, empty.", image="glasses"),
m("A13", LR, NB + "teacher, professor, writer, dean?", ["teacher", "professor", "writer", "dean"], "C", "Teacher, professor and dean are posts in schools and universities; a writer is not."),
m("A16", LR, "What is the missing letter in this series: a, b, d, h, ?", ["k", "p", "o", "r"], "B", "Letter positions 1, 2, 4, 8 double each time; next is 16 = p."),
m("A18", LR, "Pointing to an elderly woman, Dechen said, 'She is the daughter of the woman who is the mother of the husband of my mother.' What is the woman's relationship to Dechen?", ["granddaughter", "sister-in-law", "aunt", "daughter"], "C", "The husband of Dechen's mother is her father; his mother is her grandmother; the grandmother's daughter is her father's sister - her aunt."),
m("A19", LR, "What is the missing letter in this series: x, ?, p, l, h", ["z", "u", "t", "w"], "C", "Positions 24, ?, 16, 12, 8 go down by 4: 20 = t."),
m("A20", LR, NB + "role plays, mind mapping, zone of proximal development, symposiums?", ["role plays", "mind mapping", "zone of proximal development", "symposiums"], "C", "Role plays, mind mapping and symposiums are teaching methods; the zone of proximal development is a learning theory concept (Vygotsky)."),
m("A21", LR, "A principal receives complaints from parents about bullying during recess and asks class teachers to watch closely. Which situation should the teachers report?", ["A girl is sitting glumly on a bench reading a book and not mixing with her peers.", "Four boys are surrounding another boy and seem to have taken his lunch pack.", "Two girls are playing basketball and arguing over the last basket scored.", "Three boys are huddled over a handheld video game, which is not allowed at school."], "B", "Ganging up on a boy and taking his lunch is bullying; the others are not bullying (D breaks another rule)."),
m("A23", LR, "In a higher secondary school in Paro, a five-day suspension is given to a student who (1) physically assaults another student, a teacher or a school employee, or (2) wilfully damages or defaces school property. Which situation is the best example of a five-day suspension?", ["Chuki is caught cheating in a maths test for the second time and is suspended.", "Tobgay is asked to leave the classroom because of his constant disruptions.", "Deki writes rude comments with a marker pen on classroom walls and furniture and is suspended.", "Seldon tells her class that students who fail the midterm exam will stay after school for tutoring."], "C", "Writing on walls and furniture is wilful defacing of school property - rule (2)."),
m("A24", LR, "Which of the following is NOT an advantage of Socratic questioning?", ["It is inexpensive.", "It reaches a large audience.", "It increases the ability to ask structured questions.", "It encourages learner activity."], "B", "Socratic questioning is a dialogue with one learner or a small group; it does not reach a large audience at once."),
m("A25", LR, "If you unscramble the letters UURLMCIUCR, you get the name of an", ["educational philosopher", "educational publication", "educational concept", "educational institution"], "C", "The letters spell CURRICULUM, an educational concept."),
m("AN1", LR, "Every student in Class VIII B passed the Dzongkha test. Tshering is in Class VIII B. Which statement must be true?", ["Tshering passed the Dzongkha test.", "Tshering topped the Dzongkha test.", "All Class VIII students passed the Dzongkha test.", "Tshering likes Dzongkha."], "A", "Only A follows from the two statements; the others go beyond them.", real=False),
m("AN2", LR, NB + "atlas, dictionary, encyclopaedia, novel?", ["atlas", "dictionary", "encyclopaedia", "novel"], "D", "An atlas, a dictionary and an encyclopaedia are reference books; a novel is a story.", real=False),
m("AN3", LR, "Choose the word that completes the analogy PEN : WRITE :: KNIFE : ?", ["sharp", "cut", "steel", "kitchen"], "B", "A pen is used to write; a knife is used to cut.", real=False),
m("AN4", LR, "Look at this series: 2, 5, 11, 23, 47, ... What number should come next?", ["71", "94", "95", "96"], "C", "Each number is doubled and 1 is added: 47 x 2 + 1 = 95.", real=False),
m("AN5", LR, "A field trip is an educational visit in which students learn outside the classroom. Which situation is the best example of a field trip?", ["Class VII students visit the National Museum in Paro with worksheets prepared by their teacher.", "Students stay back after school for remedial lessons.", "A teacher shows the class a video about the National Museum.", "Students are sent home early because of a holiday."], "A", "Only A takes students out of the classroom to learn.", real=False),
# ---------------- Section B (printed Section II): Basic data interpretation
m("B3", DI, PP + "What was the average number of children entering Class PP each year from 2000 to 2003?", ["55", "60", "45", "65"], "B", "16 faces x 15 = 240 children over 4 years; 240 / 4 = 60.", image="smiley-pictogram"),
m("B4", DI, PP + "If 90 children entered Class PP in 2004, how many faces would represent this number?", ["5", "7", "6", "8"], "C", "90 / 15 = 6 faces.", image="smiley-pictogram"),
m("B5", DI, "Steps are built from cubes: 1 cube high, then 2, then 3 (see the figure). How many cubes do you need to make the steps 8 steps high?", ["20 cubes", "30 cubes", "28 cubes", "36 cubes"], "D", "1 + 2 + 3 + ... + 8 = 36.", image="cube-steps"),
m("B6", DI, COL + "If 7,000 students sat the Class X exam in 2010, how many students entered the various colleges in Bhutan?", ["2,900", "3,100", "3,220", "3,200"], "C", "46% of 7,000 = 3,220.", image="college-pie"),
m("B7", DI, COL + "If 1,700 students joined the Royal Institute of Health Sciences in 2010, how many students passed out of Class X in 2010?", ["6,800", "7,000", "6,900", "6,000"], "A", "1,700 is 25%, so the whole is 1,700 x 4 = 6,800.", image="college-pie"),
m("B8", DI, "The chart shows the percentage of boys and girls at a National Youth Convention (1995: boys 50%, girls 50%) and a table of total attendance (1995: 716; 1996: 1,108; 1997: 1,520; 1998: 2,244). How many boys attended the 1995 National Youth Convention?", ["390", "358", "540", "407"], "B", "50% of 716 = 358.", image="youth-convention"),
m("B9", DI, MARKS + "In which subject is the overall percentage the best?", ["Mathematics", "Chemistry", "History", "Physics"], "A", "Totals: Maths 575, Physics 520, History 470, Chemistry 430."),
m("B10", DI, MARKS + "How many students obtained 60% or more in all subjects?", ["1", "2", "3", "None"], "B", "Karma (lowest 60) and Deki (lowest 60); everyone else has a mark below 60."),
m("B12", DI, GIRLS + "What is the ratio of the least number of girls who left the school to the greatest number of girls who joined the school during the period?", ["0.3", "0.4", "0.5", "0.2"], "B", "Least who left = 200; most who joined = 500; 200 / 500 = 0.4.", image="girls-line"),
m("B13", DI, "Which of the number lines A-D (see the figure) correctly shows X > 1 and X < 4?", ["Line A", "Line B", "Line C", "Line D"], "A", "Line A is marked only between 1 and 4. B shows X < 1 or X > 4, C shows X ≥ 1, D the whole line. (Strictly the end points should be open circles.)", image="number-lines"),
m("B14", DI, DRINK + "For which drink was the average annual production the highest in the period 1990-1995?", ["Mirinda only", "Coca Cola only", "Pepsi only", "Both Pepsi and Mirinda"], "C", "Totals: Pepsi 325, Mirinda 300, Coca Cola 300 (thousand bottles).", image="drinks-bar"),
m("B15", DI, DRINK + "In which year was the largest number of Pepsi bottles produced?", ["1990", "1993", "1996", "1991"], "D", "Pepsi peaks at 60 thousand in 1991.", image="drinks-bar"),
m("B16", DI, "Choose the graph (A-D in the figure) that best fits the statement: 'The price of commodities rose in January and February, fell slightly in March and is now holding steady.'", ["Graph A", "Graph B", "Graph C", "Graph D"], "D", "Graph D rises, dips a little and then runs flat.", image="price-graphs"),
m("B17", DI, BOOKS + "How many students read at least 4 books?", ["10", "12", "9", "5"], "B", "4 books: 10; 5 books: 2; 10 + 2 = 12."),
m("B19", DI, "A pictogram shows houses sold each month (one house picture = 4 houses). If six houses were sold in September, you would show this by adding a fifth column of", ["2 1/2 houses", "4 houses", "1 1/2 houses", "2 houses"], "C", "6 / 4 = 1 1/2 pictures.", image="houses-pictogram"),
m("B20", DI, BANK + "On what day would you expect the three branches together to receive the lowest number of walk-in customers?", ["Monday", "Thursday", "Tuesday", "Wednesday"], "B", "Totals: Mon 150, Tue 120, Wed 130, Thu 95, Fri 155.", image="bank-bar"),
m("B21", DI, BANK + "During a week the average number of walk-in customers per day at the Thimphu branch is approximately", ["30", "31", "33", "35"], "C", "(40 + 30 + 30 + 20 + 45) / 5 = 165 / 5 = 33.", image="bank-bar"),
m("B22", DI, TEMP + "Which were the warmest and the coldest days?", ["Tuesday and Wednesday", "Sunday and Monday", "Monday and Saturday", "Sunday and Thursday"], "B", "Warmest Sunday (about 26 °C), coldest Monday (about 18 °C).", image="temperature-line"),
m("B23", DI, TEMP + "Between which two days did the biggest change in temperature take place?", ["Between Wednesday and Thursday", "Between Monday and Tuesday", "Between Saturday and Sunday", "Between Friday and Saturday"], "D", "Friday to Saturday rises about 3 °C, the steepest part of the line.", image="temperature-line"),
m("B24", DI, "The pie chart 'Ages of Staff' shows: 16-21 10%, 22-30 20%, 31-40 25%, 41-50 30%, 51-60 15%. If there are 300 staff at this office, how many are 31-40 years old?", ["25", "50", "75", "100"], "C", "25% of 300 = 75.", image="staff-pie"),
m("B25", DI, "The bar graph shows club membership from 2001 to 2005: about 500, 450, 610, 760 and 1,000. Which statement is true?", ["The number of members in 2002 was half the number in 2001.", "The number of members in 2005 was double the number in 2001.", "The number of members in 2005 was five times the number in 2001.", "The number of members in 2003 was double the number in 2001."], "B", "2005 (1,000) is double 2001 (500). The axis starts at 400, which makes the bars look more different than they are.", image="membership-bar"),
m("BN1", DI, "A number line from 0 to 3 is divided into 12 equal parts. Point P is at the 8th mark to the right of 0. What number does P stand for?", ["1 1/2", "2", "2 1/4", "8/3"], "B", "Each part is 3/12 = 1/4; 8 x 1/4 = 2.", real=False),
m("BN2", DI, "Inside a triangle, two straight lines are drawn from the top corner to two different points on the base. How many triangles are there in the figure altogether?", ["3", "4", "5", "6"], "D", "The base is cut into 3 pieces; every pair of the 4 lines from the top corner makes a triangle: 3 + 2 + 1 = 6.", real=False),
m("BN3", DI, GIRLS + "Before any girls joined or left in 1995, the school had 600 girls. How many girls were in the school after the changes at the beginning of 1998?", ["700", "800", "900", "750"], "C", "1995: 600 + 300 - 200 = 700; 1996: 700 + 200 - 400 = 500; 1997: 500 + 500 - 300 = 700; 1998: 700 + 400 - 200 = 900.", image="girls-line", real=False),
m("BN4", DI, "The number of learners in a college over five years was 545, 530, 535, 522 and 513. By about how many did the number of learners fall from the first year to the fifth?", ["13", "32", "100", "513"], "B", "545 - 513 = 32.", real=False),
# ---------------- Section C (printed Section III): Problem solving
m("C1", PS, "Tashi likes teenagers but hates children, likes running but hates walking, likes swimming but hates the water, likes trees but hates flowers, likes jeeps but hates cars, and likes beef but hates pork. Which of the following does Tashi like?", ["Onions", "Rabbits", "Minivans", "Chicken"], "B", "He likes only words with a double letter (teenagers, running, swimming, trees, jeeps, beef): rabbits."),
m("C2", PS, "Look at the pattern of dots (see the figure: 1 dot, then a triangle of 3 dots, then a triangle of 6 dots). If the pattern continues, how many dots will be in the next triangle?", ["7", "15", "10", "20"], "C", "Triangular numbers 1, 3, 6, then 6 + 4 = 10.", image="dot-triangles"),
m("C3", PS, "As a teacher you have to be at school by 8:00. It takes you 15 minutes to get dressed, 20 minutes to eat and 35 minutes to walk to school. What time should you get up?", ["7:50 am", "5:30 am", "6:00 am", "6:50 am"], "D", "15 + 20 + 35 = 70 minutes before 8:00 = 6:50 am."),
m("C4", PS, "Start with a one-digit integer, multiply by 3, add 8, divide by 2 and subtract 6: you get the integer back. The integer is", ["3", "5", "4", "2"], "C", "(3x + 8)/2 - 6 = x gives 3x + 8 = 2x + 12, x = 4. Check: 12 + 8 = 20, 10 - 6 = 4."),
m("C5", PS, "Here is a series of numbers: 1, 11, 21, 1211, 111221, 312211, 13112221. What is the next number?", ["1113213211", "1132121211", "1112313211", "1113212311"], "A", "Each term describes the one before ('look and say'): 13112221 is one 1, one 3, two 1s, three 2s, one 1 = 1113213211."),
m("C6", PS, "Pema has two bags. The first contains a ton of feathers and the second a ton of stones. Which statement is TRUE?", ["The bag of stones is heavier than the bag of feathers.", "The bag of feathers is lighter than the bag of stones.", "The bag of feathers and the bag of stones weigh the same.", "The bag of stones weighs twice as much as the bag of feathers."], "C", "A ton is a ton."),
m("C7", PS, "If 7 cats catch 7 rats in 7 minutes, how many cats are needed to catch 140 rats in 140 minutes?", ["20 cats", "15 cats", "10 cats", "7 cats"], "D", "Each cat catches 1 rat in 7 minutes, so 20 rats in 140 minutes; 140 / 20 = 7 cats."),
m("C8", PS, "A teacher wants to arrange three different books on a bookshelf. In how many ways can she arrange them?", ["9 ways", "6 ways", "27 ways", "3 ways"], "B", "3 x 2 x 1 = 6."),
m("C9", PS, "Tashi is older than Pema, and Pema is older than Karma. Karma is younger than Tashi, and Deki is older than Tashi. A listing of the girls from oldest to youngest would be", ["Deki, Tashi, Pema, Karma", "Tashi, Deki, Pema, Karma", "Pema, Tashi, Deki, Karma", "Karma, Tashi, Pema, Deki"], "A", "Deki > Tashi > Pema > Karma."),
m("C10", PS, "As sports custodian you arrange a tennis tournament for 16 players. There are no draws and a player is out after one loss. How many games must be played?", ["12 games", "14 games", "16 games", "15 games"], "D", "15 players must be knocked out, one per game."),
m("C11", PS, "Your boss asks you for a word that he/she can use in place of 'change'. Which would you give?", ["allure", "altar", "allude", "alter"], "D", "Alter means change; altar is a table in a temple, allure means attract, allude means refer to."),
m("C12", PS, "On Pelki's first birthday her mother gave her Nu 100, and on each birthday after that she doubled the previous gift. By the day after Pelki's seventh birthday, how much had her mother given her in total?", ["Nu 12,000", "Nu 800", "Nu 12,700", "Nu 1,600"], "C", "100 + 200 + 400 + 800 + 1,600 + 3,200 + 6,400 = Nu 12,700."),
m("C13", PS, "What is the missing number? 83 - 17 = 56 + ?", ["15", "10", "20", "12"], "B", "83 - 17 = 66 = 56 + 10."),
m("C14", PS, "My father is four times as old as me. In 20 years he will be only twice as old as me. How old are my father and I now?", ["32 and 8", "40 and 10", "36 and 9", "60 and 15"], "B", "4a + 20 = 2(a + 20) gives a = 10, father 40."),
m("C15", PS, "Deki's job is to recruit, develop and manage the staff of her organisation. Which is her designation?", ["personal manager", "personnal manager", "personnel manager", "personality manager"], "C", "Personnel (staff) manager - correctly spelt."),
m("C16", PS, "If you write down all the numbers from 1 to 100, how many times will you write the digit 2?", ["20 times", "18 times", "19 times", "21 times"], "A", "As a units digit 10 times (2, 12, ..., 92) and as a tens digit 10 times (20-29): 20."),
m("C17", PS, "If you unscramble the letters ECEATHR, you get the name of a", ["country", "ocean", "profession", "flower"], "C", "TEACHER, a profession."),
m("C18", PS, "Dago spent 1/3 of his birthday money and then lost 1/2 of the rest. He now has Nu 100 left. How much did he get for his birthday?", ["Nu 200", "Nu 300", "Nu 350", "Nu 250"], "B", "After spending he had 2/3; after losing half, 1/3 = Nu 100, so he got Nu 300."),
m("C19", PS, "A student had an average of exactly 84 marks after three tests. On the fourth test he scored 96. What is the average for all four tests?", ["84", "86", "87", "82"], "C", "(3 x 84 + 96) / 4 = 348 / 4 = 87."),
m("C20", PS, "There are 20 chickens, 4 dogs and 8 horses on a farm. How many legs are there?", ["88", "98", "78", "108"], "A", "40 + 16 + 32 = 88."),
m("C21", PS, "What is the colour of Ling Gesar's black horse?", ["brown", "white", "dark brown", "black"], "D", "The question itself says the horse is black."),
m("C22", PS, "The time in city A is three hours ahead of the time in city B. A clock in city B that runs one hour slow shows 4 o'clock. What time is it in city A?", ["1 o'clock", "6 o'clock", "7 o'clock", "8 o'clock"], "D", "The real time in city B is 5 o'clock; city A is 3 hours ahead: 8 o'clock."),
m("C23", PS, "Tashi's mother has three children. One of them is called Pema and another Deki. What is the third child called?", ["Inadequate information to answer the question", "Karma", "Tashi", "None of the above"], "C", "Tashi is one of his mother's children."),
m("C24", PS, "Two boys can read three books in four days. At the same rate, how long will it take eight boys to read a dozen books?", ["2 days", "5 days", "4 days", "3 days"], "C", "Four times as many boys read four times as many books (12) in the same 4 days."),
m("C25", PS, "A man and his son were in a car crash. The father was killed and the son was taken to hospital with serious injuries. The examining doctor exclaims, 'But this is my son!' What is the relationship between the doctor and the patient?", ["Doctor and patient", "Father and son", "No relationship", "Mother and son"], "D", "The doctor is the boy's mother (the father died in the crash)."),
# ---------------- Section D (printed Section IV): General awareness
m("D1", GA, "Who among the following educational thinkers is known for his seminal work on educational change?", ["Michael Fullan", "Lev Vygotsky", "Swami Vivekananda", "Howard Gardner"], "A", "Michael Fullan ('The New Meaning of Educational Change')."),
m("D3", GA, "At which university was His Majesty King Jigme Khesar Namgyel Wangchuck conferred an honorary degree of Doctor of Economics?", ["University of Melbourne (Australia)", "University of Aberdeen (UK)", "University of Texas (US)", "Keio University (Japan)"], "D", "Keio University, Tokyo, conferred it on 17 November 2011 during the State Visit to Japan.", note="Source: https://www.keio.ac.jp/en/keio_in_depth/keio_view/2012/04.html"),
m("D6", GA, "Which organisation published the 'Tertiary Education Policy of the Kingdom of Bhutan, 2010'?", ["Royal Civil Service Commission", "Royal Education Council", "Ministry of Education", "Royal University of Bhutan"], "C", "It was issued by the Ministry of Education (Department of Adult and Higher Education)."),
m("D7", GA, "Which of the following has the title 'The Silken Knot'?", ["Standards for English for Schools in Bhutan", "Standards for Mathematics for Schools in Bhutan", "Values education curriculum", "Driglam namzha syllabus"], "A", "'The Silken Knot: Standards for English for Schools in Bhutan' (CERD, 2002).", note="Source: https://www.pce.edu.bt/wp-content/uploads/2019/07/The-Silken-Knot-1.pdf"),
m("D8", GA, "What was the former Bhutan Board of Examinations (BBE) renamed?", ["Royal Bhutan Council for School Examinations and Assessment", "Royal Council for School Examinations and Assessment", "Council for Bhutan School Examinations and Assessment", "Bhutan Council for School Examinations and Assessment"], "D", "It became the Bhutan Council for School Examinations and Assessment (BCSEA)."),
m("D9", GA, "In which year was Samtse College of Education established as a Teacher Training Institute (TTI)?", ["1961", "1969", "1966", "1968"], "D", "The TTI at Samtse was opened in 1968 (inaugurated 29 May 1968); it became the National Institute of Education in 1983 and Samtse College of Education in 2003.", note="Source: https://samtse.gov.bt/pages/civil/samtse-college-of-education/"),
m("D10", GA, "Which of the following educationists was awarded the Druk Thuksey medal for his service to education in Bhutan?", ["Dr. Jagar Dorji", "Father Mirenda", "Dasho Pema Thinley", "Father William Joseph Mackey"], "D", "Father William Mackey, the Canadian Jesuit who founded Sherubtse, received the Druk Thuksey in 1973.", note="Source: https://en.wikipedia.org/wiki/William_Mackey_(Jesuit)"),
m("D11", GA, "Which of the following intelligences is NOT in Howard Gardner's theory of multiple intelligences?", ["psychosomatic intelligence", "linguistic intelligence", "spatial intelligence", "bodily-kinesthetic intelligence"], "A", "Gardner's list includes linguistic, logical-mathematical, spatial, bodily-kinesthetic, musical, interpersonal, intrapersonal and naturalist - not psychosomatic."),
m("D13", GA, "Which of the following schools began in 1913 as a Hindi-medium school?", ["Bitekha Lower Secondary School", "Jakar Higher Secondary School", "Trashigang Middle Secondary School", "Ugyen Dorji Higher Secondary School"], "D", "The first modern school, at Haa (1913, some sources say 1914), set up under Gongzim Ugyen Dorji; it is today's Ugyen Dorji Higher Secondary School.", note="Source: https://haa.gov.bt/about-us/institutions/gongzim-ugyen-dorji-hss/"),
m("D16", GA, "In educational literature (Holland's personality types), which of the following is NOT a personality type?", ["the deceptive", "the enterprising", "the conventional", "the investigative"], "A", "Holland's six types are realistic, investigative, artistic, social, enterprising and conventional."),
m("D17", GA, "When was the first major international workshop on 'Educating for Gross National Happiness' held in Thimphu?", ["15 to 20 December 2008", "10 to 15 December 2010", "7 to 12 December 2009", "20 to 25 December 2011"], "C", "7-12 December 2009; it led to the Educating for GNH (green schools) programme.", note="Source: https://educating4gnh.blogspot.com/2009/12/december-7.html"),
m("D18", GA, "Who wrote the book 'Quality of Education in Bhutan: The Story of Growth and Change in the Bhutanese Education System' (2005)?", ["Dr. Singye Namgyel", "Dasho Pema Thinley", "Michael Rutland", "Dr. Jagar Dorji"], "D", "Dorji, J. (2005), KMT Publisher, Thimphu - Dr. Jagar Dorji, former Director of Sherubtse College.", note="Source: reference list in https://link.springer.com/content/pdf/10.1007/978-981-15-0032-9_12.pdf (gives 'Dorji, J.'; editor please confirm the first name)"),
m("D21", GA, "Who among the following was awarded the 2011 Gusi Peace Prize in the Philippines?", ["Dasho Kinzang Wangdi", "Dasho Neten Zangmo", "Lyonpo Sonam Tobgay", "Lyonpo Thakur S. Powdyel"], "D", "Thakur S. Powdyel, then Minister of Education, was a 2011 Gusi Peace Prize laureate (education).", note="Source: https://en.wikipedia.org/wiki/Gusi_Peace_Prize"),
m("D25", GA, "Which of the following is NOT one of the stages in Lawrence Kohlberg's theory of moral development?", ["the instrumental-relativist orientation", "the divine-enlightenment orientation", "the 'law and order' orientation", "the universal-ethical-principle orientation"], "B", "Kohlberg's stages include instrumental-relativist, 'law and order' and universal ethical principle orientations; there is no 'divine-enlightenment' stage."),
m("DN1", GA, "Who wrote 'Pedagogy of the Oppressed', which argues for dialogue instead of 'banking' knowledge into learners?", ["Paulo Freire", "Maria Montessori", "Jean Piaget", "B. F. Skinner"], "A", "Paulo Freire (Brazil, 1968).", real=False),
m("DN2", GA, "Who wrote 'Democracy and Education' (1916)?", ["John Dewey", "Friedrich Froebel", "Howard Gardner", "Lev Vygotsky"], "A", "John Dewey.", real=False),
m("DN3", GA, "Albert Bandura's Bobo doll experiment is linked with which theory?", ["Social learning (observational learning) theory", "Classical conditioning", "Multiple intelligences", "Hierarchy of needs"], "A", "Children copied the aggressive behaviour they had watched an adult model: learning by observation.", real=False),
m("DN4", GA, "The Socratic method of teaching is based mainly on", ["questioning and dialogue", "lecturing and note-taking", "rewards and punishments", "drill and repetition"], "A", "Socrates led learners to think through a chain of questions.", real=False),
m("DN5", GA, "Which independent body conducts parliamentary and local government elections in Bhutan?", ["Election Commission of Bhutan", "Royal Civil Service Commission", "Anti-Corruption Commission", "National Council of Bhutan"], "A", "The Election Commission of Bhutan (Constitution, Article 24).", real=False),
m("DN6", GA, "The two colleges of education of the Royal University of Bhutan are located in", ["Paro and Samtse", "Thimphu and Punakha", "Kanglung and Gelephu", "Mongar and Bumthang"], "A", "Paro College of Education and Samtse College of Education.", real=False),
m("DN7", GA, "Sherubtse College, Bhutan's first degree college, is located at", ["Kanglung, Trashigang", "Rinchending, Phuntsholing", "Lobesa, Punakha", "Taktse, Trongsa"], "A", "Sherubtse is at Kanglung in Trashigang dzongkhag.", real=False),
m("DN8", GA, "Planned development in Bhutan, with the First Five Year Plan in 1961, was started by", ["the First Druk Gyalpo", "the Second Druk Gyalpo", "the Third Druk Gyalpo", "the Fourth Druk Gyalpo"], "C", "His Majesty Jigme Dorji Wangchuck, the Third Druk Gyalpo, launched the First Five Year Plan (1961-1966).", real=False),
m("DN9", GA, "Which of the following is a learner-centred teaching method?", ["Project-based learning", "Lecturing for the whole period", "Dictating notes", "Rote recitation"], "A", "In project-based learning students investigate and build their own understanding; the others make the teacher the centre.", real=False),
m("DN10", GA, "What does UNESCO stand for?", ["United Nations Educational, Scientific and Cultural Organization", "United Nations Economic and Social Council Organization", "United Nations Education and Science Commission", "Union of Nations for Education, Science and Culture"], "A", "UNESCO, founded in 1945, is based in Paris.", real=False),
m("DN11", GA, "The Dzongkha Development Commission is mainly responsible for", ["developing and promoting Dzongkha, the national language", "building dzongs", "conducting school examinations", "training civil servants"], "A", "The DDC develops Dzongkha (standard spelling, dictionaries, grammar, terms) and promotes its use.", real=False),
]

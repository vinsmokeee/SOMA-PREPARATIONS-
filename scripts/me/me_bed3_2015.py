"""ME B.Ed. Paper III (Teacher Aptitude Test), common to all B.Ed. graduates, BCSE 2015 - real paper (PDF sent by the
founder). Exam held 13 January 2016 (BCSE-B.Ed Graduates Examination 2015, question paper series A). 100 MCQs of 1 mark,
3 h + 15 min reading; Sections A logical reasoning, B basic data interpretation, C problem solving, D general awareness
(25 each) - the same layout and marks as 2025, so no re-marking was needed. ADDED to the paper's pattern (the 2025 batch
sets it; ADDS_TO_PAPER = True, nothing in the 2025 blueprint is changed).
Charts and figures were cut from the PDF into public/papers/me/bed3-2015-*.png (wheel, absentees, voters, cosmetics-bar,
qualified-line, sports-pie, two-circles, circle-line); the chart values are also written into the stems.
Small wording fixes: Q45 "Rs. 20 lakhs" written as Nu 20 lakh (the options are in Nu); the cosmetics chart's axis says
"lakh packs" while the RCSC lead-in says "thousand packets" - the questions only use ratios and percentages, so the
stem just gives the chart values.
Replaced by new questions of the same kind (marked new):
- A24 (number grid "which number stands for n": no rule fits all rows and columns, key cannot be determined) -> AN1.
- C63 (option A, y = 3x - 8, is line l itself, which passes through (3, 1) and (4, 4); no option is a DIFFERENT
  parallel line) -> CN1. C70 (facing pages 8556: (i), (ii) and (iii) are all usable, more than one key) -> CN2.
- Section D, out of date or not checkable now: Q76 (head of Department of School Education, 2015), 77 (2016 thromde
  election), 78 (a 2015 news case about a named school), 79 (number of universities), 82 (MoLHR programmes; ministry
  restructured in 2022), 87 (party election symbols), 89 (Guinness tree-planting record), 90 (heads of constitutional
  bodies, 2015), 92 (embassy list), 93 (BBIN rally start), 95 (HIV cases by dzongkhag, 2015 report), 99 (RCSC
  catchphrase), and 96 (questioning pause: "2 to 5 seconds" and "depends on the level of question" both defensible)
  -> DN1-DN13.
Kept with a note: D80 (the 2010 Tertiary Education Policy set up the Bhutan Accreditation Council for recognition of
qualifications; these functions now sit with the Bhutan Qualifications and Professionals Certification Authority, BQPCA).
Repeats: none (no live me-bed-3 stem matches; 2014 Q86 is also a handshake problem but with other numbers).
Sources checked (Dec 2026):
- Constitution of Bhutan 2008, Art. 5 / First Schedule (flag, emblem), Art. 21 (Drangpon terms):
  https://www.constituteproject.org/constitution/Bhutan_2008.html
- Guidelines for Recognition of Qualifications 2021 (BAC constituted under the Tertiary Education Policy 2010):
  https://bqpca.education.gov.bt/wp-content/uploads/2019/01/Guidelines-for-Recognition-of-Qualifications-2021_2.pdf
- National symbols of Bhutan (blue poppy Meconopsis gakyidiana, takin, cypress): https://en.wikipedia.org/wiki/National_symbols_of_Bhutan
- Royal University of Bhutan (royal decree 2 June 2003): https://en.wikipedia.org/wiki/Royal_University_of_Bhutan
- Bhutan and the UN (admitted 21 September 1971, 128th member): https://bhutan.un.org/en/download/88045/157356
- Mary Budd Rowe, wait time (about 3 seconds): https://en.wikipedia.org/wiki/Mary_Budd_Rowe ;
  https://www.kent.edu/ctl/wait-time-making-space-authentic-learning
Answer keys are Claude's (all numerical and logical keys worked out): please check before publishing.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_bed3_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]

BATCH = "ME B.Ed. Paper III (Teacher Aptitude): BCSE 2015, batch 1"
GROUP_TAG = "bed3y2015"
PAPER = "me-bed-3"
SUBJECT = "teacher-aptitude"
ADDS_TO_PAPER = True
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, B.Ed. Paper III - Teacher Aptitude Test", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}
LR, DI, PS, GA = "Logical reasoning", "Basic data interpretation", "Problem solving", "General awareness"
IMG = "/papers/me/bed3-2015-"
CHECK = ["Answer key written by Claude: please check before publishing."]

def m(key, topic, stem, opts, ans, exp, real=True, image=None, note=None):
    d = dict(key=key, real=real, new=not real, type="mcq", topic=topic, stem=stem, opts=opts, ans="ABCD".index(ans), exp=exp,
             issues=CHECK + ([note] if note else []))
    if image:
        d["image"] = IMG + image + ".png"
    return d

PAIR = "Look carefully for the pattern, and then choose which pair of numbers comes next: "
SER = "Look at this series: "
COS = ("The bar graph shows the sales of five products of a cosmetic company in 1995 and 2000 (in lakh packs): "
       "Lipsticks 20.15 and 48.17; Nail enamels 5.93 and 37.76; Talcum powder 14.97 and 29.14; Shampoos 7.88 and 12.21; "
       "Conditioners 5.01 and 10.19. ")
QUAL = ("The line graph gives the percentage of students who qualified in an examination out of those who appeared: "
        "1994 30%, 1995 50%, 1996 60%, 1997 50%, 1998 80%, 1999 80%, 2000 60%. ")
PIE = ("The circle graph shows a country's spending on sports in a year (central angles): Cricket 81°, Hockey 63°, "
       "Football 54°, Basketball 50°, Tennis 45°, Golf 36°, Others 31°. ")
BAT = """Number of batteries of each type sold by a company (numbers in 100s):
Year | 4AH | 7AH | 32AH | 35AH | 55AH | Total
1992 | 75 | 144 | 114 | 102 | 108 | 543
1993 | 90 | 126 | 102 | 84 | 126 | 528
1994 | 96 | 114 | 75 | 105 | 135 | 525
1995 | 105 | 90 | 150 | 90 | 75 | 510
1996 | 90 | 75 | 135 | 75 | 90 | 465
1997 | 105 | 60 | 165 | 45 | 120 | 495
1998 | 115 | 85 | 160 | 100 | 145 | 605
"""

Q = [
# ---------------- Section A: Logical reasoning
m("A1", LR, "Choose the pair that best represents a similar relationship to the one expressed in the pair PETAL : FLOWER.", ["SALT : PEPPER", "TYRE : BICYCLE", "BASE : BALL", "SANDAL : SHOES"], "B", "A petal is a part of a flower, as a tyre is a part of a bicycle."),
m("A2", LR, "Choose the pair that best represents a similar relationship to the one expressed in the pair SOUND : CACOPHONY.", ["SPEECH : ORATION", "TOUCH : MASSAGE", "SMELL : STENCH", "SIGHT : PANORAMA"], "C", "A cacophony is a harsh, unpleasant sound; a stench is an unpleasant smell."),
m("A3", LR, SER + "22, 21, 23, 22, 24, 23, ... What number should come next?", ["22", "24", "25", "26"], "C", "-1, +2 alternately: 23 + 2 = 25."),
m("A4", LR, SER + "7, 10, 8, 11, 9, 12, ... What number should come next?", ["7", "10", "12", "13"], "B", "+3, -2 alternately: 12 - 2 = 10."),
m("A5", LR, SER + "1.5, 2.3, 3.1, 3.9, ... What number should come next?", ["4.2", "4.4", "4.7", "5.1"], "C", "Add 0.8 each time: 3.9 + 0.8 = 4.7."),
m("A6", LR, SER + "201, 202, 204, 207, ... What number should come next?", ["205", "208", "210", "211"], "D", "Add 1, 2, 3, then 4: 207 + 4 = 211."),
m("A7", LR, SER + "8, 6, 9, 23, 87, ... What number should come next?", ["128", "226", "324", "429"], "D", "x1 - 2, x2 - 3, x3 - 4, x4 - 5, so next is 87 x 5 - 6 = 429."),
m("A8", LR, PAIR + "28, 25, 5, 21, 18, 5, 14", ["11, 5", "10, 7", "11, 8", "5, 10"], "A", "The main series goes -3, -4 alternately (28, 25, 21, 18, 14, 11) and 5 is put in after every two numbers: 14, 11, 5."),
m("A9", LR, PAIR + "8, 11, 21, 15, 18, 21, 22", ["25, 18", "25, 21", "25, 29", "24, 21"], "B", "Main series +3, +4 alternately (8, 11, 15, 18, 22, 25) with 21 after every two numbers: 22, 25, 21."),
m("A10", LR, PAIR + "9, 16, 23, 30, 37, 44, 51", ["59, 66", "56, 62", "58, 66", "58, 65"], "D", "Add 7 each time: 58, 65."),
m("A11", LR, PAIR + "84, 78, 72, 66, 60, 54, 48", ["44, 34", "42, 36", "42, 32", "40, 34"], "B", "Subtract 6 each time: 42, 36."),
m("A12", LR, PAIR + "20, 20, 17, 17, 14, 14, 11", ["8, 8", "11, 11", "8, 11", "11, 8"], "D", "Each number is written twice, then 3 is subtracted: 11, 11, 8, 8 - so 11 then 8 come next."),
m("A13", LR, PAIR + "42, 40, 38, 35, 33, 31, 28", ["25, 22", "26, 23", "26, 24", "25, 23"], "C", "Subtract 2, 2, 3 and repeat: 28 - 2 = 26, 26 - 2 = 24."),
m("A14", LR, PAIR + "6, 10, 14, 18, 22, 26, 30", ["34, 38", "33, 37", "36, 40", "34, 36"], "A", "Add 4 each time: 34, 38."),
m("A15", LR, PAIR + "8, 12, 9, 13, 10, 14, 11", ["14, 11", "15, 12", "8, 15", "15, 19"], "B", "Two series: 8, 9, 10, 11, 12 and 12, 13, 14, 15. Next come 15 and 12."),
m("A16", LR, PAIR + "2, 44, 4, 41, 6, 38, 8", ["10, 12", "35, 32", "34, 9", "35, 10"], "D", "Two series: 2, 4, 6, 8, 10 and 44, 41, 38, 35. Next come 35 and 10."),
m("A17", LR, PAIR + "17, 32, 19, 29, 21, 26, 23", ["25, 25", "20, 22", "23, 25", "25, 22"], "C", "Two series: 17, 19, 21, 23, 25 (+2) and 32, 29, 26, 23 (-3). Next come 23 and 25."),
m("A18", LR, SER + "F2, __, D8, C16, B32, ... What should fill the blank?", ["A16", "G4", "E4", "E3"], "C", "Letters go back one (F, E, D, C, B) and numbers double (2, 4, 8, 16, 32): E4."),
m("A19", LR, SER + "664, 332, 340, 170, ____, 89, ... What number should fill the blank?", ["85", "97", "109", "178"], "D", "Divide by 2, then add 8, alternately: 170 + 8 = 178, 178 / 2 = 89."),
m("A20", LR, SER + "1/9, 1/3, 1, ____, 9, ... What number should fill the blank?", ["2/3", "3", "6", "27"], "B", "Multiply by 3 each time: 1 x 3 = 3."),
m("A21", LR, SER + "0.15, 0.3, ____, 1.2, 2.4, ... What number should fill the blank?", ["4.8", "0.006", "0.6", "0.9"], "C", "Each number doubles: 0.3 x 2 = 0.6."),
m("A22", LR, SER + "70, 71, 76, __, 81, 86, 70, 91, ... What number should fill the blank?", ["70", "71", "80", "96"], "A", "The series 71, 76, 81, 86, 91 goes up by 5, and 70 is put in after every two numbers."),
m("A23", LR, "If 4, 7, 9 gives 12 and 1, 1, 4 gives 4, then what does 2, 5, 6 give?", ["6", "9", "4", "8"], "B", "Second + third - first: 7 + 9 - 4 = 12; 1 + 4 - 1 = 4; so 5 + 6 - 2 = 9."),
m("A25", LR, "Which number replaces the letter W? (see the figure: 1, 5, 13 on top, 29 in the centre, 61, 125, W below)", ["253", "234", "341", "321"], "A", "Each number is twice the one before plus 3: 1, 5, 13, 29, 61, 125, then 125 x 2 + 3 = 253.", image="wheel"),
m("AN1", LR, "Look at the rows of numbers: (3, 5, 8), (4, 6, 10), (7, 2, ?). Which number replaces the question mark?", ["5", "9", "11", "14"], "B", "In each row the third number is the sum of the first two: 7 + 2 = 9.", real=False),
# ---------------- Section B: Basic data interpretation
m("B26", DI, "Look at the following set of 8 numbers: 93, 43, 93, 91, 67, 37, 99, 93. How would the mode change if the number 31 were added to the set?", ["Increase", "Decrease", "No change", "Cannot be determined."], "C", "The mode is 93 (it appears three times). Adding 31 once does not change that."),
m("B27", DI, "The line graph shows the number of student absentees each month from September to June (Sep 4, Oct 4, Nov 7, Dec 5, Jan 3, Feb 5, Mar 6, Apr 3, May 4, Jun 6). What was the total number of student absentees during the three-month period of September, October and November?", ["8", "11", "12", "15"], "D", "4 + 4 + 7 = 15.", image="absentees"),
m("B28", DI, "The bar graph shows the number of voters in five gewogs: Zobel, Shingkhar, Gomdar, Darla and Chumey. Which gewog has the most voters?", ["Chumey", "Zobel", "Darla", "Gomdar"], "C", "Darla's bar is by far the longest (about 1,600 voters).", image="voters"),
m("B29", DI, "The odd one out in the following is", ["Quartiles", "Mode", "Deciles", "Median"], "B", "Quartiles, deciles and the median are partition values that divide ordered data into equal parts (the median is the 2nd quartile); the mode is not."),
m("B30", DI, "The frequency table shows the number of visits to a pan shop last week. Visits 0, 1, 2, 3, 4, 5 had frequencies 1, 17, 6, 4, 10, 12. How many people went to the pan shop more than 3 times?", ["4", "10", "24", "22"], "D", "More than 3 means 4 or 5 visits: 10 + 12 = 22."),
m("B31", DI, COS + "By what percent was the sale of lipsticks in 2000 more than the sales of nail enamels in the same year (rounded off to the whole number)?", ["22%", "28%", "31%", "33%"], "B", "(48.17 - 37.76) / 37.76 = 10.41 / 37.76 = 27.6%, about 28%.", image="cosmetics-bar"),
m("B32", DI, COS + "During the period 1995-2000, the minimum rate of increase in sales was in the case of", ["Lipsticks", "Nail enamels", "Shampoos", "Talcum powders"], "C", "Increases: lipsticks 139%, nail enamels 537%, talcum powder 95%, shampoos 55%: shampoos is the smallest.", image="cosmetics-bar"),
m("B33", DI, COS + "What is the approximate ratio of the sales of nail enamels in 2000 to the sales of talcum powders in 1995?", ["7:2", "5:2", "4:3", "2:1"], "B", "37.76 / 14.97 = 2.52, about 5:2.", image="cosmetics-bar"),
m("B34", DI, COS + "The sales have increased nearly 55% from 1995 to 2000 in the case of", ["Conditioners", "Lipsticks", "Nail enamels", "Shampoos"], "D", "Shampoos: (12.21 - 7.88) / 7.88 = 55%. Conditioners rose about 103%.", image="cosmetics-bar"),
m("B35", DI, COS + "By what percent were the sales of conditioners in 1995 less than the sales of shampoos in 1995 (to the nearest natural number)?", ["57%", "36%", "29%", "25%"], "B", "(7.88 - 5.01) / 7.88 = 2.87 / 7.88 = 36.4%, about 36%.", image="cosmetics-bar"),
m("B36", DI, QUAL + "In which of the following pairs of years was there a maximum difference between the percentages of students who qualified?", ["1994 and 1995", "1995 and 1996", "1997 and 1998", "1998 and 1999"], "C", "Differences: 20, 10, 30 and 0 percentage points; 1997-1998 is the largest.", image="qualified-line"),
m("B37", DI, QUAL + "In which pair of years was the number of students qualified the same?", ["1995 and 1997", "1995 and 2000", "1998 and 1999", "Data inadequate"], "D", "The graph gives only percentages; without the number who appeared each year the numbers qualified cannot be compared.", image="qualified-line"),
m("B38", DI, QUAL + "If the number of students qualified in 1998 was 21,200, what was the number of students who appeared in 1998?", ["32,000", "28,500", "26,500", "25,000"], "C", "80% appeared = 21,200, so appeared = 21,200 / 0.8 = 26,500.", image="qualified-line"),
m("B39", DI, QUAL + "If the total number of students who appeared in 1996 and 1997 together was 47,400, what was the total number of students qualified in these two years?", ["34,700", "32,100", "31,500", "Data inadequate"], "D", "1996 (60%) and 1997 (50%) have different rates, so the split of the 47,400 between the two years is needed; it is not given.", image="qualified-line"),
m("B40", DI, QUAL + "The total number of students qualified in 1999 and 2000 together was 33,500 and the number of students who appeared in 1999 was 26,500. What was the number of candidates who appeared in 2000?", ["19,000", "20,500", "22,000", "24,500"], "B", "Qualified in 1999 = 80% of 26,500 = 21,200; in 2000 = 33,500 - 21,200 = 12,300 = 60% of the candidates, so 12,300 / 0.6 = 20,500.", image="qualified-line"),
m("B41", DI, PIE + "What percent of total spending is spent on golf?", ["36%", "20%", "10%", "12.5%"], "C", "36 / 360 = 10%.", image="sports-pie"),
m("B42", DI, PIE + "How much percent more is spent on hockey than on golf?", ["27%", "35%", "37.5%", "75%"], "D", "(63 - 36) / 36 = 27 / 36 = 75%.", image="sports-pie"),
m("B43", DI, PIE + "If the total amount spent on sports during the year was Nu 18,00,000, the amount spent on basketball exceeds the amount spent on tennis by", ["Nu 25,000", "Nu 36,000", "Nu 37,500", "Nu 41,000"], "A", "(50 - 45) / 360 x 18,00,000 = 5 x 5,000 = Nu 25,000.", image="sports-pie"),
m("B44", DI, PIE + "How much percent (to the nearest whole number) less is spent on football than on cricket?", ["23%", "27%", "33%", "37%"], "C", "(81 - 54) / 81 = 27 / 81 = 33.3%, about 33%.", image="sports-pie"),
m("B45", DI, PIE + "If the total amount spent on sports during the year was Nu 20 lakh, the amount spent on cricket and hockey together was", ["Nu 80,000", "Nu 8,00,000", "Nu 12,00,000", "Nu 16,00,000"], "B", "(81 + 63) / 360 = 144 / 360 = 40%; 40% of 20,00,000 = Nu 8,00,000.", image="sports-pie"),
m("B46", DI, BAT + "What was the approximate percentage increase in the sales of 55AH batteries in 1998 compared to 1992?", ["28%", "31%", "33%", "34%"], "D", "(145 - 108) / 108 = 37 / 108 = 34.3%, about 34%."),
m("B47", DI, BAT + "For which battery is the total sales of all seven years the maximum?", ["4AH", "7AH", "32AH", "35AH"], "C", "Totals: 4AH 676, 7AH 694, 32AH 901, 35AH 601 (hundreds): 32AH is the largest."),
m("B48", DI, BAT + "What is the difference in the number of 35AH batteries sold in 1993 and 1997?", ["3,900", "3,500", "2,900", "2,400"], "A", "84 - 45 = 39 hundred = 3,900."),
m("B49", DI, BAT + "In which year was the percentage of 4AH batteries sold to the total number of batteries sold the minimum?", ["1994", "1998", "1992", "1997"], "C", "Shares: 1992 75/543 = 13.8%, 1994 18.3%, 1997 21.2%, 1998 19.0%: 1992 is the lowest."),
m("B50", DI, BAT + "For which battery was there a continuous decrease in sales from 1992 to 1997?", ["4AH", "7AH", "32AH", "35AH"], "B", "7AH: 144, 126, 114, 90, 75, 60 - falls every year."),
# ---------------- Section C: Problem solving
m("C51", PS, "The value of x + x(xˣ) when x = 2 is:", ["10", "16", "18", "36"], "A", "2 + 2 x 2² = 2 + 8 = 10."),
m("C52", PS, "Mr. Penjore sold two books at Nu 120 each. Based on the cost, his profit on one was 20% and his loss on the other was 20%. On the sale of the books, he:", ["Lost Nu 40", "Gained Nu 40", "Broke even", "Lost Nu 10"], "D", "Costs: 120 / 1.2 = 100 and 120 / 0.8 = 150, total 250. He received 240, so he lost Nu 10."),
m("C53", PS, "The distance light travels in one year is approximately 5,870,000,000,000 miles. The distance light travels in 100 years is:", ["587 x 10⁸ miles", "587 x 10¹⁰ miles", "587 x 10⁻¹⁰ miles", "587 x 10¹² miles"], "D", "5.87 x 10¹² x 10² = 5.87 x 10¹⁴ = 587 x 10¹² miles."),
m("C54", PS, "If 10²ʸ = 25, then 10⁻ʸ equals:", ["-1/5", "1/5", "1/25", "-1/25"], "B", "10²ʸ = 25 gives 10ʸ = 5, so 10⁻ʸ = 1/5."),
m("C55", PS, "Which of the following could NOT be the lengths of the sides of a right-angled triangle?", ["3, 4, 5", "5, 12, 13", "3, 6, 9", "6, 8, 10"], "C", "3² + 6² = 45, not 81 (and 3 + 6 = 9 cannot even make a triangle)."),
m("C56", PS, "Consider the expression (a² - b²)/(a + b). If a and b are both positive, which of the following is the simplification of the expression?", ["ab", "a + b", "a - b", "It cannot be simplified further"], "C", "a² - b² = (a + b)(a - b), so the fraction is a - b."),
m("C57", PS, "Two equal circles are cut out of a rectangle of card of dimensions 16 by 8. The circles have the maximum diameter possible. What is the approximate area of the card remaining after the circles have been cut out?", ["13", "28", "50", "104"], "B", "Each circle has diameter 8 (radius 4): 2 x 16π = 100.5. 128 - 100.5 = 27.5, about 28.", image="two-circles"),
m("C58", PS, "The rotation that the hour hand of a clock makes between noon and 2.30 in the afternoon of the same day is", ["720 degrees", "180 degrees", "120 degrees", "75 degrees"], "D", "The hour hand turns 30 degrees an hour: 2.5 x 30 = 75 degrees."),
m("C59", PS, "A and B are equidistant from the line l, on opposite sides of it, and AB is perpendicular to l (see the figure). How many circles can be drawn with their centres on the line l that pass through both A and B?", ["1", "2", ">10", "The information given is inadequate."], "C", "Every point of l is the same distance from A and from B (l is the perpendicular bisector of AB), so any point of l can be a centre: infinitely many circles.", image="circle-line"),
m("C60", PS, "12 litres of water are poured into an aquarium of length 50 cm, breadth 30 cm and height 40 cm. How high (in cm) will the water rise? (1 litre = 1,000 cm³)", ["6", "8", "10", "20"], "B", "12,000 / (50 x 30) = 8 cm."),
m("C61", PS, "Six years ago Deki was P times as old as Benita was. If Deki is now 17 years old, how old is Benita now in terms of P?", ["11/P + 6", "P/11 + 6", "17 - P/6", "17/P"], "A", "Six years ago Deki was 11, so Benita was 11/P; now she is 11/P + 6."),
m("C62", PS, "If the product of 6 integers is negative, at the most how many of the integers can be negative?", ["3", "4", "5", "6"], "C", "A negative product needs an odd number of negative factors: at most 5."),
m("C64", PS, "6 people meet for a business lunch. Each person shakes hands once with each other person present. How many handshakes take place?", ["21", "18", "15", "10"], "C", "6 x 5 / 2 = 15."),
m("C65", PS, "Palden's father makes 4-legged tables and 3-legged stools as a hobby. Last month he used 37 legs. Which of these could he have made? (i) One table and 11 stools (ii) Two tables and 9 stools (iii) Four tables and 7 stools", ["(i) and (ii)", "(i) and (iii)", "(ii) and (iii)", "All the three"], "B", "(i) 4 + 33 = 37; (ii) 8 + 27 = 35; (iii) 16 + 21 = 37."),
m("C66", PS, "The length of a tennis court is 6 feet more than twice its width. If the court is 36 feet wide, what is its perimeter?", ["132 feet", "208 feet", "216 feet", "228 feet"], "D", "Length = 2 x 36 + 6 = 78; perimeter = 2(78 + 36) = 228 feet."),
m("C67", PS, "Leki received four stamps from England, Spain, France and Italy. Clues: the French stamp is red; the English stamp has a picture of a castle; the white stamp has a picture of a fountain; the flower is on the blue stamp; the Spanish stamp is not white; the tower is not on the green stamp. Which of the following is correct?", ["The white stamp with a fountain is from Italy.", "The red stamp with a flower is from France.", "The green stamp with a tower is from Spain.", "The blue stamp with a castle is from England."], "A", "White = fountain, blue = flower, so red and green have the castle and tower; the tower is not green, so red = tower (France) and green = castle (England). Spain is not white, so Spain is blue; Italy is white with the fountain."),
m("C68", PS, "A pie can be cut into seven pieces with three straight cuts. What is the largest number of pieces that can be made with eight straight cuts?", ["29", "33", "37", "41"], "C", "The most pieces with n cuts is n(n + 1)/2 + 1 (3 cuts: 7); for 8 cuts: 36 + 1 = 37."),
m("C69", PS, "If 3 people can complete half of a job in 20 days, how long would it take 12 people to do the complete job?", ["8 days", "10 days", "20 days", "24 days"], "B", "Half the job = 60 person-days, the whole job = 120 person-days; 120 / 12 = 10 days."),
m("C71", PS, "A stamping machine in a toy factory can produce 35 toy cars each minute at a cost of Nu 770. How much would it cost to produce 385 toy cars?", ["Nu 1,540", "Nu 3,080", "Nu 6,160", "Nu 8,470"], "D", "385 / 35 = 11 minutes; 11 x 770 = Nu 8,470."),
m("C72", PS, "A train running at 60 km/h crosses a pole in 9 seconds. What is the length of the train?", ["120 m", "150 m", "180 m", "324 m"], "B", "60 km/h = 50/3 m/s; 50/3 x 9 = 150 m."),
m("C73", PS, "The percentage profit earned by selling a watch for Nu 1,920 is equal to the percentage loss incurred by selling the same watch for Nu 1,280. At what price should the watch be sold to make a 25% profit?", ["Nu 2,000", "Nu 2,200", "Nu 2,400", "Data inadequate"], "A", "1,920 - C = C - 1,280 gives C = 1,600; 1.25 x 1,600 = Nu 2,000."),
m("C74", PS, "The average weight of 8 persons increases by 2.5 kg when a new person comes in place of one of them weighing 65 kg. What might be the weight of the new person?", ["76 kg", "80 kg", "85 kg", "Data inadequate"], "C", "Total rises by 8 x 2.5 = 20 kg, so the new person weighs 65 + 20 = 85 kg."),
m("C75", PS, "Six bells start tolling together and toll at intervals of 2, 4, 6, 8, 10 and 12 seconds respectively. In 30 minutes, how many times do they toll together?", ["4", "10", "15", "16"], "D", "LCM of the intervals = 120 s; 1,800 / 120 = 15 times after the start, plus the first toll together = 16."),
m("CN1", PS, "Line l passes through the points (1, 2) and (3, 8). Line m is a different line, parallel to l, in the same coordinate plane. Which of the following could be the equation of line m?", ["y = 3x - 1", "y = 3x + 4", "y = -3x + 4", "y = (1/3)x + 4"], "B", "The slope of l is (8 - 2)/(3 - 1) = 3, and l itself is y = 3x - 1. A different parallel line has slope 3 and another intercept: y = 3x + 4.", real=False),
m("CN2", PS, "A book is lying open on a table. The product of the two facing page numbers is 8,556. What is the sum of the two page numbers?", ["183", "185", "187", "189"], "B", "Facing pages are consecutive: n(n + 1) = 8,556 gives n = 92 (92 x 93 = 8,556). 92 + 93 = 185.", real=False),
# ---------------- Section D: General awareness
m("D80", GA, "Under the Tertiary Education Policy of the Kingdom of Bhutan 2010, the service of recognition of qualifications is offered by", ["Bhutan Council for School Examination and Assessment", "Bhutan Medical and Health Council", "Royal Civil Service Commission", "Bhutan Accreditation Council"], "D", "The policy set up the Bhutan Accreditation Council for quality assurance, accreditation and recognition of qualifications. (These functions are now with the Bhutan Qualifications and Professionals Certification Authority, BQPCA.)", note="Source: Guidelines for Recognition of Qualifications 2021, https://bqpca.education.gov.bt/wp-content/uploads/2019/01/Guidelines-for-Recognition-of-Qualifications-2021_2.pdf"),
m("D81", GA, "Which dzongkhag in Bhutan has the lowest density of population?", ["Gasa", "Haa", "Lhuentse", "Zhemgang"], "A", "Gasa has very few people (about 4,000) spread over a large, high mountain area - about 1 person per km²."),
m("D83", GA, "What is the collection and study of postage stamps called?", ["Prosody", "Philately", "Etymology", "Herpetology"], "B", "Philately is stamp collecting; prosody is about verse rhythm, etymology about word origins, herpetology about reptiles."),
m("D84", GA, "COP21 in Paris was the summit held in 2015 to discuss", ["Terrorism", "Corruption", "Climate change", "Human trafficking"], "C", "COP21 (UN Climate Change Conference) adopted the Paris Agreement."),
m("D85", GA, "The headquarters (secretariat) of the South Asian Association for Regional Cooperation (SAARC) is in", ["India", "Nepal", "Bangladesh", "Sri Lanka"], "B", "The SAARC Secretariat is in Kathmandu, Nepal."),
m("D86", GA, "Who is known as the 'Lady with the Lamp'?", ["Florence Nightingale", "Indira Gandhi", "Joan of Arc", "Sarojini Naidu"], "A", "Florence Nightingale, the nursing pioneer, who visited wounded soldiers at night with a lamp."),
m("D88", GA, "Where in the Constitution of Bhutan will you find the specifications of the National Flag and the National Emblem?", ["Article 1", "Article 2", "First Schedule", "Second Schedule"], "C", "Article 5 says the flag and emblem are as specified in the First Schedule (the Second Schedule holds the National Anthem)."),
m("D91", GA, "In 2015, Yaya Toure was named the", ["Asian Footballer of the Year", "African Footballer of the Year", "American Footballer of the Year", "European Footballer of the Year"], "B", "The Ivorian midfielder was named (CAF) African Footballer of the Year for the fourth time in a row in January 2015."),
m("D94", GA, "'Make it happen' was the theme for", ["International Day of Persons with Disabilities 2015", "International Women's Day 2015", "World AIDS Day 2015", "World Environment Day 2015"], "B", "'Make It Happen' was the International Women's Day 2015 theme."),
m("D97", GA, "What is the word used to describe an animal or plant that has both male and female reproductive organs?", ["Hermaphrodite", "Transgender", "Intersex", "Androgynous"], "A", "Hermaphrodite is the biological term (e.g. earthworms, many flowering plants)."),
m("D98", GA, "What is an infant whale commonly called?", ["Cub", "Pup", "Calf", "Fawn"], "C", "A baby whale is a calf."),
m("D100", GA, "How old is a horse when it changes from a filly to a mare?", ["One year", "Two years", "Three years", "Four years"], "D", "A filly is a female horse under four years old; from four she is called a mare."),
m("DN1", GA, "What is the national flower of Bhutan?", ["Rhododendron", "Blue poppy", "Lotus", "Edelweiss"], "B", "The blue poppy (identified in 2017 as the new species Meconopsis gakyidiana).", real=False),
m("DN2", GA, "In which year was Bhutan admitted as a member of the United Nations?", ["1962", "1985", "1971", "2008"], "C", "Bhutan joined the UN on 21 September 1971 as its 128th member.", real=False),
m("DN3", GA, "In which year was the Royal University of Bhutan established by royal decree?", ["2003", "1999", "2008", "2013"], "A", "The Royal University of Bhutan was founded by royal decree on 2 June 2003.", real=False),
m("DN4", GA, "Research on questioning (Mary Budd Rowe) found that student answers become longer and more thoughtful when, after asking a question, the teacher waits", ["less than one second", "at least about three seconds", "until a student volunteers, however long it takes", "only for slow learners"], "B", "Rowe found that teachers usually wait about one second; raising the pause to about three seconds or more improves the quality of answers.", real=False),
m("DN5", GA, "Classical conditioning, learning by pairing a neutral stimulus with a natural one (the bell and food experiment), was first demonstrated by", ["B. F. Skinner", "Jean Piaget", "Ivan Pavlov", "Albert Bandura"], "C", "Ivan Pavlov's experiments with dogs.", real=False),
m("DN6", GA, "The idea of 'learning by doing' in education is most closely linked with", ["John Dewey", "Sigmund Freud", "Ivan Pavlov", "Lawrence Kohlberg"], "A", "John Dewey, the American pragmatist philosopher, stressed experience and activity in learning.", real=False),
m("DN7", GA, "In Maslow's hierarchy of needs, which needs are at the base of the pyramid?", ["Esteem needs", "Self-actualisation needs", "Love and belonging needs", "Physiological needs"], "D", "Physiological needs (food, water, sleep) come first; self-actualisation is at the top.", real=False),
m("DN8", GA, "According to Erik Erikson, the first stage of psychosocial development (infancy) is", ["Trust vs. mistrust", "Industry vs. inferiority", "Identity vs. role confusion", "Initiative vs. guilt"], "A", "Infancy: trust vs. mistrust; then autonomy vs. shame, initiative vs. guilt, industry vs. inferiority, identity vs. role confusion.", real=False),
m("DN9", GA, "Lawrence Kohlberg is best known for his theory of", ["multiple intelligences", "stages of moral development", "operant conditioning", "the hierarchy of needs"], "B", "Kohlberg described pre-conventional, conventional and post-conventional levels of moral reasoning.", real=False),
m("DN10", GA, "Bhutan celebrates its National Day on", ["17 December", "2 June", "11 November", "21 February"], "A", "17 December marks the enthronement of the First Druk Gyalpo, Gongsar Ugyen Wangchuck, in 1907.", real=False),
m("DN11", GA, "How many dzongkhags (districts) does Bhutan have?", ["18", "19", "20", "22"], "C", "Bhutan has 20 dzongkhags.", real=False),
m("DN12", GA, "How many Articles does the Constitution of the Kingdom of Bhutan (2008) have?", ["25", "30", "35", "40"], "C", "The Constitution has 35 Articles and four Schedules; it was adopted on 18 July 2008.", real=False),
m("DN13", GA, "The highest mountain in Bhutan is", ["Jomolhari", "Masang Gang", "Gangkar Puensum", "Kulha Gangri"], "C", "Gangkar Puensum (about 7,570 m), also the highest unclimbed mountain in the world.", real=False),
]

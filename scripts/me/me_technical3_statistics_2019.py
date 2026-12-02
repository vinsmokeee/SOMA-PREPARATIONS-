"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2019 (exam 13 October 2019) - real paper (PDF
sent by the founder). Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5,
Case I or II x 50. Both cases already total 50 (Case I 10 + 20 + 10 + 10; Case II 10 + 10 + 20 + 10): marks unchanged.
Re-layout: the short answers printed no marks for their parts: SAQ 1 a) 2, b) 1.5, c) 1.5; SAQ 2 a) 1, b) 1, c) 1.5,
d) 1.5; SAQ 4 a) 2.5, b) 2.5 (each = 5). SAQ 3 is one 5-mark question.
Fixes: shared information (hospital-visit table, statistics scores, petrol prices) is written into each MCQ stem;
MCQ 28 printed option b and d both as 0.3643 and MCQ 29 printed b and c both as 0.3643 - the duplicate option is
changed to 0.1587 (the key is unaffected); MCQ 30 options '0.6000 60.00%' written as '0.6000 (60.00%)'. Case I Q4
equation (an image) typed as ht = 108.74 + 1.01 x wt (checked: the least-squares line of height on weight from the
data is 108.74 + 1.008 wt). Case II alpha (an image) typed as 0.05. The formula sheet and z/t tables printed with the
paper are not reproduced (students use standard tables).
MCQ 22: z = (55 - 50)/3 = 1.67 gives 0.0475 (key c); the exact value is 0.0478 - option d (0.0485, z = 1.66) is a
rounding distractor. No MCQ needed replacing.
Figures cropped from the paper: MCQ 3 box plot (public/papers/me/tech3-statistics-2019-boxplot.png) and MCQs 12-14 IQ
histogram (tech3-statistics-2019-iq-histogram.png).
Repeat (already in the bank; recorded as a 2019 appearance, not loaded, not padded): MCQ 9 (mean 5, median 6, mode 7 ->
negatively skewed = Statistics 2021 MCQ 9 'Which of the following is a negatively skewed distribution?', same numbers).
29 MCQs loaded (all real).
Similar topics already in the bank (kept, different questions): right skew and mean/median (MCQ 8), standard normal
probabilities (MCQ 19 asks P(Z > 0), the bank asks P(Z > 1.96)), empirical rule (other numbers).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2019, batch 1"
GROUP_TAG = "stat2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Statistics", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

HOSP = ("The variable X represents the number of times a student visits hospital in a month. The table gives X and its "
        "probabilities: X = 0, 1, 2, 3 with P(x) = 0.1, 0.3, 0.4, 0.2.")
SCORE = ("The scores on a statistics subject are normally distributed with a mean score of 50 and a standard deviation of 15. "
         "A sample of 25 students selected from the student population produced a mean score of 55.")
PETROL = "The price of a litre of petrol in Thimphu is normally distributed with a mean of Nu. 60 and a standard deviation of Nu. 5."
IQ = ("The IQ of students has been categorised and presented in the histogram below. The IQ of students is grouped into three "
      "categories on the x-axis and the number of students in each IQ category is shown on the y-axis.")

MCQ = json.dumps([
    {"n": 1, "stem": "The National Statistics Bureau (NSB) wants to study the use of statistics by civil servants and decides to select 100 civil servants from a list of almost 26,355 regular civil servants as on 31st January 2019. The 100 civil servants selected in the study are called", "opts": ["Sample", "Population", "Statistics", "Parameter"]},
    {"n": 2, "stem": "The Director of the Royal Civil Service Commission (RCSC) instructs the statistical officer in the commission to conduct a job satisfaction survey of all of the almost 26,355 regular civil servants in the country. All the civil servants included in the study are called", "opts": ["Sample", "Population", "Statistics", "Parameter"]},
    {"n": 3, "stem": "The box-and-whisker plot of the distance travelled by students to school is shown below. What is the median distance travelled by all students to school?", "opts": ["5", "10", "15", "20"], "image": "/papers/me/tech3-statistics-2019-boxplot.png"},
    {"n": 4, "stem": "Descriptive statistics consists of procedures used to", "opts": ["summarise the information and describe the characteristics of a set of data.", "decide how large a sample should be taken.", "make inferences about population characteristics from information contained in a sample.", "All of the above."]},
    {"n": 5, "stem": "A small corporation employs 100 people. Which descriptive measure would best characterise a typical employee's salary?", "opts": ["Mean", "Median", "Variance", "Mode"]},
    {"n": 6, "stem": "A disadvantage of the range as a measure of dispersion is that", "opts": ["it can be distorted by a large mean.", "it is based on only two observations.", "it is not in the same units as the original data.", "All of the above."]},
    {"n": 7, "stem": "The measure of central tendency which separates the lower 50% of a set of values from the upper 50% of the set is called the", "opts": ["Mean", "Mode", "Median", "Interquartile range"]},
    {"n": 8, "stem": "Given a frequency distribution that has positive skewness,", "opts": ["the mode will be greater than the median.", "the mean will be greater than the median.", "the mode will be greater than the mean.", "none of the above is necessarily true."]},
    {"n": 9, "stem": "If the mean, median and mode of a distribution are 5, 6 and 7 respectively, then the distribution is", "opts": ["not skewed.", "skewed negatively.", "skewed positively.", "symmetrical."]},
    {"n": 10, "stem": "Which measures of central tendency are least affected when an extremely low or an extremely high value is added to a given set of data?", "opts": ["Mean and median.", "Mean and mode.", "Mode and median.", "None of the above."]},
    {"n": 11, "stem": "You are told that a population has a mean of 40 and there is no variance. What can you conclude from this?", "opts": ["All the elements in the population are 40.", "There is only one element in the population.", "Someone has made a mistake.", "None of the above."]},
    {"n": 12, "stem": IQ + " What is the total number of students?", "opts": ["20", "30", "40", "10"], "image": "/papers/me/tech3-statistics-2019-iq-histogram.png"},
    {"n": 13, "stem": IQ + " What is the total number of students with IQ between 75 and 95?", "opts": ["11", "6", "17", "None of the above."], "image": "/papers/me/tech3-statistics-2019-iq-histogram.png"},
    {"n": 14, "stem": IQ + " What is the total number of students with IQ greater than 95 but less than 135?", "opts": ["11", "3", "14", "None of the above."], "image": "/papers/me/tech3-statistics-2019-iq-histogram.png"},
    {"n": 15, "stem": HOSP + " The average (mean) number of times a student visits hospital in a month is", "opts": ["1.5", "0.25", "0.35", "1.70"]},
    {"n": 16, "stem": HOSP + " The variance of the number of times a student visits hospital in a month is", "opts": ["1.67", "0.81", "0.85", "1.25"]},
    {"n": 17, "stem": "The ages of all the boys in a class are 38, 26, 13, 41 and 22. What is the population variance?", "opts": ["106.8", "91.4", "240.3", "42.4"]},
    {"n": 18, "stem": "The value of z0 such that P(Z < z0) = 0.8531, where Z is a standard normal variable, is", "opts": ["0.8023", "0.8051", "1.0500", "0.0500"]},
    {"n": 19, "stem": "If Z is a standard normal variable, then P(Z > 0) is", "opts": ["0", "0.5", "1.0", "None of the above"]},
    {"n": 20, "stem": SCORE + " If a student is selected at random, the probability that the student will obtain a score of 55 or more is", "opts": ["0.4525", "0.1293", "0.3707", "0.6293"]},
    {"n": 21, "stem": SCORE + " From the sample of 25 students, the standard error of the sample mean score is", "opts": ["0.6", "9.0", "3.0", "15.0"]},
    {"n": 22, "stem": SCORE + " From the sample of 25 students, the probability of obtaining a sample mean score of 55 or more is", "opts": ["0.4525", "0.4515", "0.0475", "0.0485"]},
    {"n": 23, "stem": "The quality control manager at a light bulb factory needs to estimate the mean life of a large shipment of light bulbs. The population standard deviation is 100 hours. A random sample of 64 light bulbs gives a sample mean life of 350 hours. What is the 95% confidence interval estimate of the population mean?", "opts": ["(325.5, 374.5)", "(329.4, 370.6)", "(330.5, 375.5)", "(330.0, 375.0)"]},
    {"n": 24, "stem": "What does the normal distribution curve look like?", "opts": ["A bell.", "A circle.", "A square.", "A straight line."]},
    {"n": 25, "stem": "The total area under the normal distribution curve is equal to", "opts": ["100", "1", "0", "None of the above."]},
    {"n": 26, "stem": "Under the 68-95-99.7 empirical rule for a unimodal, symmetric distribution, about 68% of the values fall within", "opts": ["0 standard deviations of the mean.", "1 standard deviation of the mean.", "2 standard deviations of the mean.", "3 standard deviations of the mean."]},
    {"n": 27, "stem": "A normal distribution has a mean of 36, and 19% of the values are above 50. What is the standard deviation?", "opts": ["15.0", "15.91", "16.0", "16.91"]},
    {"n": 28, "stem": PETROL + " What is the probability that, at a randomly chosen petrol station in Thimphu, the price of petrol will be between Nu. 60 and Nu. 65?", "opts": ["0.3159", "0.3643", "0.3413", "0.1587"]},
    {"n": 29, "stem": PETROL + " What is the probability that, at a randomly chosen petrol station in Thimphu, the price of petrol will be between Nu. 55 and Nu. 60?", "opts": ["0.3159", "0.3643", "0.1587", "0.3413"]},
    {"n": 30, "stem": PETROL + " What percentage of the petrol stations have prices between Nu. 55 and Nu. 65?", "opts": ["0.6000 (60.00%)", "0.6500 (65.00%)", "0.6826 (68.26%)", "None of the above."]},
])

KEY = {
    1: ("a", "The 100 civil servants actually selected from the list form the sample."),
    2: ("b", "All the civil servants in the study (the whole group of interest) form the population."),
    3: ("a", "The line inside the box is the median, at a distance of 5."),
    4: ("a", "Descriptive statistics summarise and describe data; inference about a population from a sample is inferential statistics."),
    5: ("b", "Salaries are usually skewed by a few high earners, so the median best describes a typical salary."),
    6: ("b", "The range uses only the largest and smallest values, so it ignores the rest of the data and is sensitive to outliers."),
    7: ("c", "The median is the middle value: half the values lie below it and half above."),
    8: ("b", "In a positively (right) skewed distribution the long right tail pulls the mean above the median (mean > median > mode)."),
    10: ("c", "The mode and median depend on the frequency and position of values, not their size, so one extreme value barely affects them; the mean is pulled towards it."),
    11: ("a", "Zero variance means no value differs from the mean, so every element equals 40."),
    12: ("a", "6 + 11 + 3 = 20 students."),
    13: ("b", "The 75-95 bar has a frequency of 6."),
    14: ("c", "95-115 and 115-135: 11 + 3 = 14 students."),
    15: ("d", "E(X) = 0(0.1) + 1(0.3) + 2(0.4) + 3(0.2) = 1.7."),
    16: ("b", "E(X²) = 0.3 + 1.6 + 1.8 = 3.7; Var(X) = 3.7 - 1.7² = 0.81."),
    17: ("a", "Mean = 140/5 = 28; squared deviations 100 + 4 + 225 + 169 + 36 = 534; 534/5 = 106.8."),
    18: ("c", "From the z table, Φ(1.05) = 0.8531, so z0 = 1.05."),
    19: ("b", "The standard normal is symmetric about 0, so half the area lies above 0."),
    20: ("c", "z = (55 - 50)/15 = 0.33; P(Z ≥ 0.33) = 1 - 0.6293 = 0.3707."),
    21: ("c", "SE = σ/√n = 15/√25 = 3.0."),
    22: ("c", "z = (55 - 50)/3 = 1.67; P(Z ≥ 1.67) = 1 - 0.9525 = 0.0475."),
    23: ("a", "350 ± 1.96 x 100/√64 = 350 ± 24.5 = (325.5, 374.5)."),
    24: ("a", "The normal curve is bell-shaped and symmetric."),
    25: ("b", "The total area under any probability density curve, including the normal curve, is 1."),
    26: ("b", "About 68% of values lie within 1 SD of the mean (95% within 2, 99.7% within 3)."),
    27: ("b", "P(Z > z) = 0.19 gives z ≈ 0.88; σ = (50 - 36)/0.88 ≈ 15.91."),
    28: ("c", "z = 0 to 1: P = 0.8413 - 0.5 = 0.3413."),
    29: ("d", "z = -1 to 0: by symmetry P = 0.3413."),
    30: ("c", "z = -1 to 1: 2 x 0.3413 = 0.6826, about 68.26%."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)

Q += [
    saq(1, T, """Descriptive and inferential statistics, population and sample, and parameters and statistics are basic concepts of statistics. Differentiate between the following:
a) Descriptive and inferential statistics (2 marks)
b) Population and sample (1.5 marks)
c) Parameters and statistics (1.5 marks)""",
        [("a) Descriptive: organises, summarises and presents data (tables, graphs, mean, SD) and describes only the data in hand; inferential: uses sample data to draw conclusions/ generalise about a population (estimation, confidence intervals, hypothesis tests) with a measure of uncertainty", 2),
         ("b) Population: the whole group of units of interest (e.g. all civil servants); sample: a subset of the population actually selected and studied", 1.5),
         ("c) Parameter: a numerical measure describing a population (µ, σ, p), usually unknown and fixed; statistic: a measure computed from a sample (x̄, s, p̂), varies from sample to sample and is used to estimate the parameter", 1.5)],
        """a) Descriptive statistics organise, summarise and present data - for example with frequency tables, charts, the mean, median and standard deviation - and describe only the data that were collected. Inferential statistics use data from a sample to draw conclusions about a larger population, for example estimating a population mean with a confidence interval or testing a hypothesis, and they state the uncertainty (margin of error, p-value) of those conclusions.
b) A population is the complete set of all units of interest in a study (e.g. all 26,355 regular civil servants). A sample is a subset of the population that is actually selected and observed (e.g. 100 civil servants chosen from the list); it is used because studying the whole population is often too costly or slow.
c) A parameter is a numerical characteristic of a population, such as the population mean µ, standard deviation σ or proportion p; it is fixed but usually unknown. A statistic is a numerical characteristic calculated from a sample, such as the sample mean x̄, standard deviation s or proportion p̂; it varies from sample to sample and is used to estimate the corresponding parameter."""),
    saq(2, T, """The study time and test scores of 200 students are presented in the two-way table below (amount of time spent studying mathematics per day, in minutes, against the score on the mathematics test, in %).
Score 80-100: 0-20 min 0, 21-40 min 4, 41-60 min 16, more than 60 min 20, total 40
Score 60-79: 0-20 min 0, 21-40 min 20, 41-60 min 30, more than 60 min 10, total 60
Score 40-59: 0-20 min 2, 21-40 min 4, 41-60 min 32, more than 60 min 32, total 70
Score 20-39: 0-20 min 10, 21-40 min 2, 41-60 min 8, more than 60 min 0, total 20
Score 0-19: 0-20 min 2, 21-40 min 0, 41-60 min 0, more than 60 min 8, total 10
Total: 0-20 min 14, 21-40 min 30, 41-60 min 86, more than 60 min 70, total 200
Based on the table, answer the following:
a) What is the number of students who studied more than 60 minutes a day and scored 80-100% in mathematics? (1 mark)
b) What is the percentage of students who scored more than 60% in mathematics? (1 mark)
c) What would be the overall pass percentage in mathematics if the school management set the pass mark at 40%? (1.5 marks)
d) How much time did most of the students who scored above 80% spend studying, and what percentage of them is this? (1.5 marks)""",
        [("a) 20 students", 1),
         ("b) (40 + 60)/200 = 100/200 = 50% (score bands 60-79 and 80-100)", 1),
         ("c) Scores 40 and above: 40 + 60 + 70 = 170; 170/200 = 85%", 1.5),
         ("d) More than 60 minutes a day: 20 of the 40 students scoring 80-100 = 50% (the largest group)", 1.5)],
        """a) Reading the cell for the 80-100% row and the 'more than 60 minutes' column: 20 students.
b) Students scoring more than 60% are those in the 60-79 and 80-100 bands: 40 + 60 = 100 students; 100/200 x 100 = 50%. (The 60-79 band starts at 60, so strictly 'more than 60%' could exclude a few students scoring exactly 60; with the grouped data the answer is 50%.)
c) With a pass mark of 40%, students in the 40-59, 60-79 and 80-100 bands pass: 70 + 60 + 40 = 170 students; pass percentage = 170/200 x 100 = 85%.
d) Of the 40 students who scored 80-100%, 20 studied more than 60 minutes a day (16 studied 41-60 minutes, 4 studied 21-40 minutes, none 0-20 minutes). So the largest group spent more than 60 minutes a day: 20/40 = 50% of the top scorers."""),
    saq(3, T, "Investing in Sonam's Furniture House has a 60% chance of gaining Nu 10,000 and a 40% chance of losing Nu 3,000. What is the expected value of investing in Sonam's Furniture House?",
        [("Correct set-up: E(X) = Σ x P(x) with gain +10,000 (0.6) and loss -3,000 (0.4)", 2), ("Calculation: 6,000 - 1,200", 2), ("Answer and interpretation: Nu 4,800 expected gain per investment on average", 1)],
        """Let X be the gain from the investment: X = +Nu 10,000 with probability 0.6 and X = -Nu 3,000 with probability 0.4.
E(X) = Σ x P(x) = 10,000 x 0.6 + (-3,000) x 0.4 = 6,000 - 1,200 = Nu 4,800.
The expected value is a gain of Nu 4,800: if such an investment were made many times, the average gain per investment would be about Nu 4,800, so it is favourable on average (although any single investment either gains Nu 10,000 or loses Nu 3,000)."""),
    saq(4, T, """Assume that the weight of 1-year-old babies in Bhutan is normally distributed with a mean of 9.5 kg and a standard deviation of approximately 1.1 kg. Using the empirical rule of the normal distribution (68-95-99.7), estimate the percentage of 1-year-old babies that meet the following conditions. Draw a sketch and shade the proper region for each.
a) Less than 8.4 kg (2.5 marks)
b) Between 7.3 kg and 11.7 kg (2.5 marks)""",
        [("a) 8.4 = µ - 1σ; 68% within ±1σ so 32% outside, half below: about 16%; sketch with left tail below 8.4 shaded", 2.5),
         ("b) 7.3 = µ - 2σ and 11.7 = µ + 2σ: about 95%; sketch with central region shaded", 2.5)],
        """a) z = (8.4 - 9.5)/1.1 = -1, so 8.4 kg is one standard deviation below the mean. About 68% of babies weigh within 1 SD of the mean (8.4 to 10.6 kg), leaving 32% in the two tails, 16% in each. So about 16% of 1-year-olds weigh less than 8.4 kg. Sketch: a bell curve centred at 9.5 with 8.4 and 10.6 marked; shade the left tail below 8.4.
b) 7.3 = 9.5 - 2 x 1.1 and 11.7 = 9.5 + 2 x 1.1, i.e. within 2 standard deviations of the mean (z = -2 to 2). By the empirical rule about 95% of 1-year-olds weigh between 7.3 kg and 11.7 kg. Sketch: a bell curve centred at 9.5 with 7.3 and 11.7 marked; shade the whole central area between them."""),
]

C1 = """Case I
A statistics teacher investigates the relationship between the height and weight of 10 students in a class. The height and weight of the 10 students are recorded as follows:
Height (cm): 158, 162, 163, 170, 154, 167, 177, 170, 179, 179
Weight (kg): 48, 57, 57, 60, 45, 55, 62, 65, 70, 68
The most effective way to display such information is a scatterplot, as it gives a visual representation of the relation between the two variables. The relationship can be quantified by calculating the sample correlation coefficient (r), r = Σ(x - x̄)(y - ȳ) / √[Σ(x - x̄)² Σ(y - ȳ)²]. For the height and weight of the 10 students, answer the following."""
C2 = """Case II
Sonam grows apples in two different fields. When the apples are ready to be picked, he is curious whether the sizes of the apple plants differ between the two fields. He takes a random sample of plants from each field and measures the heights of the plants. A summary of the results:
Field A: mean 1.3 m, standard deviation 0.5 m, number of plants 22
Field B: mean 1.6 m, standard deviation 0.3 m, number of plants 24
Using this information, you will conduct a two-sample t-test at the α = 0.05 level of significance, with t = (x̄A - x̄B) / √(sA²/nA + sB²/nB)."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("Q1. Draw a scatterplot showing the relationship between these two variables.", 10,
       [("Correct axes: one variable on each axis (e.g. weight on x, height on y, or the reverse), labelled with units and suitable scales", 3), ("All 10 points plotted correctly (e.g. (48, 158), (57, 162), (57, 163), (60, 170), (45, 154), (55, 167), (62, 177), (65, 170), (70, 179), (68, 179))", 5), ("Title and comment: points rise from lower left to upper right - strong positive linear pattern", 2)],
       """Put weight (kg) on the horizontal axis (about 40 to 75 kg) and height (cm) on the vertical axis (about 150 to 185 cm), both labelled with units, and give the plot a title such as 'Height against weight of 10 students'. Plot the 10 points (weight, height): (48, 158), (57, 162), (57, 163), (60, 170), (45, 154), (55, 167), (62, 177), (65, 170), (70, 179), (68, 179). The points rise from the lower left (light, short students such as 45 kg/154 cm) to the upper right (heavy, tall students such as 70 kg/179 cm) and lie fairly close to a straight line: a strong positive linear relationship. (Height on the x-axis and weight on the y-axis is equally acceptable.)"""),
    it("Q2. Calculate the sample correlation between these two variables.", 20,
       [("Means: height x̄ = 1679/10 = 167.9 cm; weight ȳ = 587/10 = 58.7 kg", 4), ("Sum of cross-products Σ(x - x̄)(y - ȳ) = 592.7", 6), ("Sums of squares Σ(x - x̄)² = 688.9 and Σ(y - ȳ)² = 588.1", 6), ("r = 592.7/√(688.9 x 588.1) = 592.7/636.5 ≈ 0.93", 4)],
       """Let x = height and y = weight (n = 10).
Means: x̄ = 1679/10 = 167.9 cm; ȳ = 587/10 = 58.7 kg.
Deviations (x - x̄, y - ȳ): (-9.9, -10.7), (-5.9, -1.7), (-4.9, -1.7), (2.1, 1.3), (-13.9, -13.7), (-0.9, -3.7), (9.1, 3.3), (2.1, 6.3), (11.1, 11.3), (11.1, 9.3).
Products (x - x̄)(y - ȳ): 105.93, 10.03, 8.33, 2.73, 190.43, 3.33, 30.03, 13.23, 125.43, 103.23; sum Σ(x - x̄)(y - ȳ) = 592.7.
Σ(x - x̄)² = 98.01 + 34.81 + 24.01 + 4.41 + 193.21 + 0.81 + 82.81 + 4.41 + 123.21 + 123.21 = 688.9.
Σ(y - ȳ)² = 114.49 + 2.89 + 2.89 + 1.69 + 187.69 + 13.69 + 10.89 + 39.69 + 127.69 + 86.49 = 588.1.
r = 592.7 / √(688.9 x 588.1) = 592.7 / √405 142 = 592.7 / 636.5 ≈ 0.93."""),
    it("Q3. Interpret your results.", 10,
       [("r ≈ 0.93: strong (very strong) positive linear relationship", 4), ("Meaning: taller students tend to be heavier; points close to a straight line; r² ≈ 0.87, about 87% of the variation in one explained by the other", 4), ("Cautions: correlation is not causation; only 10 students from one class, so generalise with care", 2)],
       """r ≈ 0.93 is close to +1, so there is a strong positive linear relationship between height and weight in these 10 students: taller students tend to be heavier, and the points lie close to a straight upward-sloping line (as the scatterplot shows). r² ≈ 0.87, so about 87% of the variation in weight is associated with the linear relationship with height (and vice versa). Cautions: correlation measures association, not cause and effect (both depend on age, growth, diet and so on); the sample is only 10 students from one class, so the result should not be generalised to all students without a larger random sample (and a significance test)."""),
    it("Q4. The linear relationship between height and weight was derived as ht = 108.74 + 1.01 x wt (height in cm, weight in kg). What would be the estimated height of a student whose weight is about 80 kg?", 10,
       [("Substitution: ht = 108.74 + 1.01 x 80", 4), ("= 108.74 + 80.8 = 189.54 ≈ 189.5 cm", 4), ("Caution: 80 kg is outside the observed weights (45-70 kg) - extrapolation, so the estimate is less reliable", 2)],
       """ht = 108.74 + 1.01 x 80 = 108.74 + 80.80 = 189.54, so the estimated height is about 189.5 cm. Caution: the weights in the data range only from 45 to 70 kg, so 80 kg is outside the observed range; this is an extrapolation and the linear relationship may not hold there, so the estimate should be treated with care."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("Q1. What would be your null and alternative hypotheses?", 10,
       [("H0: µA = µB (no difference in mean plant height between the two fields)", 5), ("H1: µA ≠ µB (the mean heights differ) - two-sided, since the question is whether they differ", 5)],
       """Let µA and µB be the population mean heights of apple plants in Field A and Field B.
H0: µA = µB (µA - µB = 0): there is no difference in the mean height of apple plants between the two fields.
H1: µA ≠ µB (µA - µB ≠ 0): the mean heights differ. This is a two-sided test, because Sonam wants to know whether the sizes differ, not whether one field is specifically larger."""),
    it("Q2. What is the value of the t-statistic?", 10,
       [("SE = √(0.5²/22 + 0.3²/24) = √(0.01136 + 0.00375) = √0.01511 ≈ 0.123", 5), ("t = (1.3 - 1.6)/0.123 ≈ -2.44", 5)],
       """SE = √(sA²/nA + sB²/nB) = √(0.25/22 + 0.09/24) = √(0.011364 + 0.003750) = √0.015114 ≈ 0.1229 m.
t = (x̄A - x̄B)/SE = (1.3 - 1.6)/0.1229 = -0.3/0.1229 ≈ -2.44 (|t| = 2.44)."""),
    it("Q3. What is the approximate p-value? (Use the t-distribution table.)", 20,
       [("Degrees of freedom: conservative df = smaller of nA - 1 and nB - 1 = 21 (Welch df ≈ 34 also accepted)", 6), ("Two-sided test: from the t table with 21 df, t(0.025) = 2.080 and t(0.01) = 2.518; 2.08 < 2.44 < 2.52", 8), ("So the one-tail area is between 0.01 and 0.025, and the two-sided p-value is between 0.02 and 0.05 (about 0.02-0.024)", 6)],
       """Degrees of freedom: with unequal variances, the conservative choice is df = min(nA - 1, nB - 1) = min(21, 23) = 21. (The Welch-Satterthwaite formula gives df ≈ 33.8; either is accepted.)
From the t table with 21 df: t(0.025) = 2.080 and t(0.01) = 2.518. Our |t| = 2.44 lies between them, so the area in one tail is between 0.01 and 0.025.
For the two-sided test the p-value is twice this: 0.02 < p < 0.05. (Exact values: about 0.024 with 21 df, 0.020 with Welch df.) So the approximate p-value is about 0.02."""),
    it("Q4. At the α = 0.05 level of significance, is there sufficient evidence to conclude that the mean size of apple plants differs between the two fields?", 10,
       [("Decision: p-value (≈ 0.02) < 0.05, or |t| = 2.44 > critical 2.080 - reject H0", 5), ("Conclusion in context: sufficient evidence that the mean plant heights differ; Field B plants taller on average (about 0.3 m)", 5)],
       """Since the p-value (about 0.02, below 0.05) is less than α = 0.05 - equivalently |t| = 2.44 is greater than the critical value 2.080 (21 df, two-sided) - we reject H0. At the 5% level there is sufficient evidence that the mean height of apple plants differs between the two fields: plants in Field B are taller on average (1.6 m against 1.3 m, a difference of about 0.3 m). (Assumes random, independent samples and roughly normal heights in each field.)"""),
])
PATTERN = STANDARD

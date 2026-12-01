"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2020 (exam held early 2021) - real paper (PDF
sent by the founder, 1 Dec 2026). Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short
answers x 5, Case I or II x 50. Both cases already total 50 (Case I 5 + 10 + 30 + 5; Case II 10 + 10 + 20 + 10): marks
unchanged. Case I Q3 (one 30-mark ANOVA table) keeps its marks, with the sub-parts written as (i)-(iv).
Re-layout: short answer 1 printed no marks for its parts a)-c): given a) 2, b) 1.5, c) 1.5 (= 5). Short answers 2-4 share
two datasets: each repeats the data.
Fixes: MCQ 8 stem-and-leaf plot, MCQs 12-13 drug-test table, MCQ 18 table (mean/SD were images: maths 55/10,
statistics 65/20) and MCQs 20-21 heights information are written into each stem; MCQ 29 'apple tree ... mango orchard'
-> 'apple orchard'; MCQ 30 'equation represents' -> 'equations represents'. Case I: the printed 'Sample mean' and 'Sample SD'
columns do not match the observations (e.g. Diet A 9.18/2.29 printed, 8.52/2.19 from the data; B 8.91 vs 7.70) and the
question asks students to compute these values, so the two columns are left out; Q4 alpha (an image) typed as 0.05.
Figures cropped from the paper: box plot (public/papers/me/tech3-stat-2020-boxplot.png) and histogram
(tech3-stat-2020-histogram.png), both reused for new MCQs 3 and 4 because the printed questions on them were flawed.
Repeat (already in the bank; recorded as a 2020 appearance, not loaded again, not padded): MCQ 9 ('Which of the
following is a negatively skewed distribution?', same options = Statistics 2021 MCQ 9). 29 MCQs loaded (17 real + 12 new).
Replaced by new MCQs (marked new): 1 (educational attainment and coded gender are both categorical - two answers),
2 (percentile rank of 30 among 15, 20, 30, 75 is 50, 62.5 or 75 depending on the formula, none given), 3 (box plot: all four
statements are true - median 14, mean x at 14, range 22 - 6 = 16, symmetric), 6 (histogram has no x-axis values, so range and
mode cannot be read), 14 (P(user | negative) = 5/9410 = 0.0005, not an option), 15 (printed mean 64 is wrong - the data
sum to 800, mean 61.5), 16 (all four statements are true: every dataset has mean 6, ranges 9 and 8; the same bar graph is
already live with Statistics 2021 MCQ 16), 19 (P(Z>0) = 0.5 holds for any distribution symmetric about 0 - no single
answer), 22 (z = -3 to 3 gives 0.9974, not an option), 23 (z > 3 gives 0.0013, not an option), 27 (skewed right and 'not
normally distributed' are both true), 28 (CV 17% (b) and the left-outlier claim (d: lower fence 2.60 < 2.92) are both
NOT true).
Similar topics already in the bank (kept, different questions): one-way ANOVA (2021 Part II uses tuition-fee data),
percentiles and normal-curve areas (other years ask different values).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2020, batch 1"
GROUP_TAG = "stat2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Statistics", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

DRUG = """The Ministry of Health (MoH) conducted drug tests of 10,000 individuals in 2019. The summary of the test results:
Drug user: tested positive 495, tested negative 5, total 500
Non-user: tested positive 95, tested negative 9,405, total 9,500
Total: tested positive 590, tested negative 9,410, total 10,000"""
HEIGHT = "The heights of students who appeared for the RCSC Preliminary Exam (PE) are normally distributed with a mean of 150 cm and a standard deviation of 20 cm."

MCQ = r"""[
{"n": 1, "stem": "Variables can be categorical or numerical. Which one of the following is a categorical variable?", "opts": ["Heights of basketball players.", "Age of basketball players.", "Educational attainment of basketball players.", "Gender of basketball players with 0 representing male and 1 representing female."]},
{"n": 2, "stem": "The test scores of 4 students in a statistics test are 20, 30, 15 and 75. What is the percentile rank of the student who scored 30?", "opts": ["80th percentile", "75th percentile", "45th percentile", "35th percentile"]},
{"n": 3, "stem": "Which of the following statements is NOT true?", "opts": ["About 50% of the time, these customers waited 14 minutes or more.", "The mean waiting time for these customers is 14 minutes.", "The range of the waiting time for this group of customers is 16 minutes.", "The distribution of waiting times for this group of customers is symmetric."]},
{"n": 4, "stem": "In a set of 15 observations, the mean is equal to 27. A value of 43 is added to the dataset. What is the new mean of these 16 observations?", "opts": ["27", "28", "29", "30"]},
{"n": 5, "stem": "The median of a dataset is 36. One value of the dataset was mistakenly listed as 42 when it should have been 82. What is the new median after the correction is made?", "opts": ["46", "36", "26", "16"]},
{"n": 6, "stem": "A histogram of a set of 39 observations is shown below with frequency listed above each bar. Which of the following is NOT true about the distribution?", "opts": ["The mean is greater than median and the distribution is skewed to the right.", "The range of the distribution is 6.", "The mode of the distribution is 1.", "The distribution has outliers."]},
{"n": 7, "stem": "If all values in a dataset are exactly the same, what is the standard deviation?", "opts": ["0", "1", "Less than 0", "Greater than 1"]},
{"n": 8, "stem": "The stem-and-leaf plot below shows the test scores of 30 students.\n6 | 5 8\n7 | 0 1 1\n7 | 5 6 9 9\n8 | 1 2 2 3 4 4\n8 | 5 5 6 6 7 8 8\n9 | 0 1 2 3\n9 | 5 5 8 9\nHow do you interpret the percentile for the student who scored 92?", "opts": ["The student who scored 92 is higher than approximately 85% of the scores.", "The student who scored 92 is higher than approximately 83% of the scores.", "The student who scored 92 is higher than approximately 80% of the scores.", "The student who scored 92 is higher than approximately 75% of the scores."]},
{"n": 9, "stem": "Which of the following is a negatively skewed distribution?", "opts": ["Mean=5, median=6, mode=7", "Mean=6, median=5, mode=7", "Mean=5, median=5, mode=7", "Mean=5, median=5, mode=5"]},
{"n": 10, "stem": "For most large-scale studies, it is impossible to study the entire population. Statisticians or researchers typically gather a sample, which is a subset of the population, and then study the sample to draw inferences about the population. This type of study method is called", "opts": ["Census", "Survey", "Mixed of census and survey", "None of the above"]},
{"n": 11, "stem": "Which of the following is TRUE about the 95% confidence level?", "opts": ["A confidence level of 95% means that if we repeat the experiment numerous times (under the same conditions), the results will match that of the population in 95% of all possible cases.", "A confidence level of 95% means that if we repeat the experiment numerous times (under the same conditions), the results will match that of the population in 5% of all possible cases.", "A confidence level of 95% means that if we repeat the experiment numerous times (under the same conditions), the probability that you will get the results will be 95%.", "None of the above."]},
{"n": 12, "stem": "__DRUG__\nWhat is the probability that an individual with a positive test result is an actual drug user?", "opts": ["0.01", "0.16", "0.84", "0.99"]},
{"n": 13, "stem": "__DRUG__\nWhat is the probability that an individual with a positive test result is a non-drug user (false positive)?", "opts": ["0.01", "0.16", "0.84", "0.99"]},
{"n": 14, "stem": "What is the probability that an individual with a negative test result is an actual drug user (false negative)?", "opts": ["0.010", "0.05", "0.95", "0.99"]},
{"n": 15, "stem": "The mean and median of the dataset: 90, 89, 84, 80, 77, 70, 70, 59, 55, 33, 32, 31, 30 is 64 and 70 respectively. It was observed later that instead of 30, the number is 24. What is the new mean and median?", "opts": ["Mean=64 and median=70", "Mean=64 and median=70.5", "Mean=63.5 and median=70", "Mean=63.5 and median=70.5"]},
{"n": 16, "stem": "Based on the information provided in the bar graph, which of the following is NOT true about the Dataset 1, Dataset 2 and Dataset 3?", "opts": ["Dataset 3 is more variable compared to Dataset 1 and Dataset 2.", "Dataset 1 has less variation compared to Dataset 2 and Dataset 3.", "Dataset 1, Dataset 2 and Dataset 3 have same mean.", "Dataset 1 and Dataset 2 have a similar range."]},
{"n": 17, "stem": "A total of 100 students have a mean study time of 22 hours and a standard deviation of 5.7. What would be the confidence interval for 95% confidence with an alpha of 0.05?", "opts": ["(20.88, 23.12)", "(21.43, 22.57)", "(22.00, 27.70)", "(22.00, 28.00)"]},
{"n": 18, "stem": "The summary statistics for the maths and statistics tests taken by students are: Maths - mean µ = 55, standard deviation σ = 10; Statistics - mean µ = 65, standard deviation σ = 20.\nSonam took both the exams and scored 75 in maths and 85 in statistics. In which exam did he do relatively better?", "opts": ["Statistics exam", "Maths exam", "Equally good in both the exams", "None of the above"]},
{"n": 19, "stem": "The probability P(Z>0) is 0.5. What can you say about the variable Z?", "opts": ["Z is a standard normal variable.", "Z is not a standard normal variable.", "Z is not a variable at all.", "None of the above."]},
{"n": 20, "stem": "__HEIGHT__ Jigme, with a height of 161.4 cm, was selected at random. What proportion of students' heights are lower than Jigme's height?", "opts": ["0.7054", "0.7088", "0.7123", "0.7157"]},
{"n": 21, "stem": "__HEIGHT__ Norbu, with a height of 170 cm, was selected at random. What proportion of students' heights are higher than his height?", "opts": ["0.8413", "0.8438", "0.1587", "0.1562"]},
{"n": 22, "stem": "What proportions of students' heights are between 90 cm and 210 cm?", "opts": ["0.9968", "0.9969", "0.9970", "0.9971"]},
{"n": 23, "stem": "What proportions of students' heights are above 210 cm?", "opts": ["0.0015", "0.0030", "0.0035", "0.0040"]},
{"n": 24, "stem": "A normal distribution with mean 0 and standard deviation 1 is called", "opts": ["Standard normal distribution.", "Binomial distribution.", "Poisson distribution.", "None of the above."]},
{"n": 25, "stem": "Which of the following is TRUE about the standard normal distribution?", "opts": ["The total area under the standard normal distribution curve is 100.", "The total area under the standard normal distribution curve is 1.", "The total area under the standard normal distribution curve is 0.50", "The total area under the standard normal distribution curve is 0.25"]},
{"n": 26, "stem": "An approximately normal distribution has a mean of 48 and a standard deviation of 6. Without using the calculator, what percentage of the distribution is between 36 and 60?", "opts": ["68%", "95%", "97%", "99%"]},
{"n": 27, "stem": "Given the information above, which of the following is TRUE?", "opts": ["It is reasonable to believe that the distribution is skewed towards the right.", "It is reasonable to believe that the distribution is skewed towards the left.", "It is reasonable to believe that the distribution is not normally distributed.", "It is reasonable to believe that the distribution is approximately normally distributed."]},
{"n": 28, "stem": "Using the same information above, which of the following observations is NOT true?", "opts": ["The distribution has a centre of 4.09 with a spread of 0.71.", "The distribution has a Co-efficient of Variation (CV) approximately 50%.", "The distribution has at least one outlier at the right because 6.72 is greater than Q3+1.5*(IQR).", "The distribution has at least one outlier at the left because 2.92 is less than Q1-1.5*(IQR)."]},
{"n": 29, "stem": "To measure the average height of apple trees, a researcher divides a large apple orchard into hundreds of 10-metre-by-10-metre plots. The researcher then chooses 10 of these plots at random and measures the heights of all the apple trees in those plots. Which of the following represents the sampling plan?", "opts": ["Stratified random sampling", "Simple random sampling", "Systematic sampling", "Cluster sampling"]},
{"n": 30, "stem": "Which one of the following equations represents a relatively strong negative linear relationship?", "opts": ["r = 0.23, y = 16.5332 - 0.4451x", "r = -0.93, y = 16.5332 + 0.4451x", "r = 0.93, y = 16.5332 + 0.4451x", "r = -0.83, y = 16.5332 - 0.4451x"]}
]
""".replace("__DRUG__", DRUG.replace("\n", "\\n")).replace("__HEIGHT__", HEIGHT)
KEY = {
    4: ("b", "New mean = (15 x 27 + 43) / 16 = (405 + 43) / 16 = 448 / 16 = 28."),
    5: ("b", "Both 42 and 82 lie above the median 36, so the middle value does not change: the median stays 36."),
    7: ("a", "If all values are equal, every deviation from the mean is 0, so the variance and the standard deviation are 0."),
    8: ("c", "Ordered, 92 is the 25th of 30 scores; 24 scores lie below it: 24/30 = 80%."),
    10: ("b", "Studying a sample (a subset) to draw conclusions about the population is a (sample) survey; a census studies every unit."),
    11: ("a", "95% confidence means that if the sampling were repeated many times under the same conditions, about 95% of the intervals built would contain (match) the true population value."),
    12: ("c", "P(user | positive) = 495 / 590 = 0.839, about 0.84."),
    13: ("b", "P(non-user | positive) = 95 / 590 = 0.161, about 0.16."),
    17: ("a", "22 ± 1.96 x 5.7/√100 = 22 ± 1.96 x 0.57 = 22 ± 1.117: (20.88, 23.12)."),
    18: ("b", "z (maths) = (75 - 55)/10 = 2.0; z (statistics) = (85 - 65)/20 = 1.0. He is 2 SDs above the mean in maths, so relatively better in maths."),
    20: ("d", "z = (161.4 - 150)/20 = 0.57; area to the left of 0.57 = 0.7157."),
    21: ("c", "z = (170 - 150)/20 = 1.00; P(Z > 1) = 1 - 0.8413 = 0.1587."),
    24: ("a", "A normal distribution with mean 0 and SD 1 is the standard normal (z) distribution."),
    25: ("b", "The total area under any probability density curve, including the standard normal curve, is 1."),
    26: ("b", "36 and 60 are 2 SDs either side of 48 (48 ± 2 x 6); by the empirical rule about 95% lies within 2 SDs."),
    29: ("d", "The plots are clusters: some clusters are chosen at random and every tree in them is measured - cluster sampling."),
    30: ("d", "Strong negative: r = -0.83 with a negative slope. In (b) r = -0.93 but the slope +0.4451 is positive - r and the slope must have the same sign, so (b) is impossible."),
}
T = TOPIC
DSETS = """Consider the following two datasets:
Set 1: 1, 2, 3, 4, 5, 6, 6, 7, 8, 9, 10, 11
Set 2: 4, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 8"""
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Variables can be categorical or numerical. Which one of the following is a NUMERICAL (quantitative) variable?", ["Blood group of patients", "Dzongkhag of residence of households", "Monthly household income in Ngultrum", "Gender of students coded 0 = male and 1 = female"], "c",
            "Income in Nu is measured on a numerical (ratio) scale. Blood group and dzongkhag are categorical; gender stays categorical even when coded with numbers."),
    new_mcq(2, T, "Using the formula percentile rank = (number of values below x + 0.5) / n x 100, what is the percentile rank of a score of 30 among the scores 15, 20, 30, 40 and 75?", ["40th percentile", "50th percentile", "60th percentile", "75th percentile"], "b",
            "Two values (15, 20) are below 30 and n = 5: (2 + 0.5)/5 x 100 = 50."),
    dict(new_mcq(3, T, "The box-and-whisker plot shows the waiting time in minutes of a sample of 27 customers who called a help line. What is the interquartile range (IQR) of the waiting times?", ["6 minutes", "12 minutes", "14 minutes", "16 minutes"], "b",
            "From the plot Q1 = 8 and Q3 = 20 (median 14, minimum 6, maximum 22): IQR = Q3 - Q1 = 20 - 8 = 12 minutes. 16 is the range."),
         image="/papers/me/tech3-stat-2020-boxplot.png"),
    dict(new_mcq(4, T, "The histogram shows a set of 39 observations with the frequency listed above each bar. Which best describes the shape of the distribution?", ["Symmetric", "Skewed to the right (positively skewed)", "Skewed to the left (negatively skewed)", "Uniform"], "b",
            "Most observations are in the lower classes and a long tail of small bars (2, 1, 1, 1) stretches to the right: positively (right) skewed, so the mean is greater than the median."),
         image="/papers/me/tech3-stat-2020-histogram.png"),
    new_mcq(5, T, DRUG + "\nWhat is the probability that a drug user tests negative, P(negative | drug user)?", ["0.0005", "0.01", "0.05", "0.99"], "b",
            "Among the 500 drug users, 5 tested negative: 5/500 = 0.01. (0.0005 = 5/9410 is P(user | negative).)"),
    new_mcq(6, T, "The data 12, 15, 18, 20, 25 have mean 18 and median 18. It was found later that 25 should have been 35. What are the new mean and median?", ["Mean = 18, median = 18", "Mean = 20, median = 18", "Mean = 20, median = 20", "Mean = 18, median = 20"], "b",
            "The sum rises by 10 (from 90 to 100), so the mean becomes 100/5 = 20; the middle value is still 18, so the median does not change."),
    new_mcq(7, T, "Dataset X = 5, 6, 7 and dataset Y = 1, 6, 11. Which of the following is NOT true?", ["X and Y have the same mean.", "X and Y have the same median.", "Y has a larger standard deviation than X.", "X has a larger range than Y."], "d",
            "Both have mean and median 6; the range of X is 2 and of Y is 10, so Y (not X) has the larger range and larger SD."),
    new_mcq(8, T, "If Z is a standard normal variable, P(Z > 1.96) is", ["0.025", "0.05", "0.95", "0.975"], "a",
            "The area to the left of 1.96 is 0.9750, so P(Z > 1.96) = 1 - 0.9750 = 0.025."),
    new_mcq(9, T, HEIGHT + " What proportion of students' heights are between 130 cm and 190 cm?", ["0.6826", "0.8185", "0.9544", "0.8413"], "b",
            "z = (130 - 150)/20 = -1 and z = (190 - 150)/20 = 2: 0.9772 - 0.1587 = 0.8185."),
    new_mcq(10, T, HEIGHT + " What proportion of students' heights are above 190 cm?", ["0.0228", "0.0456", "0.9772", "0.1587"], "a",
            "z = (190 - 150)/20 = 2; P(Z > 2) = 1 - 0.9772 = 0.0228."),
    new_mcq(11, T, "A dataset has minimum 10, Q1 = 50, median = 60, Q3 = 66, maximum 70 and mean 52. The distribution is most likely", ["Skewed to the right", "Skewed to the left", "Symmetric", "Uniform"], "b",
            "The mean (52) is below the median (60) and the lower tail (10 to 50) is much longer than the upper tail (66 to 70): skewed to the left (negatively skewed)."),
    new_mcq(12, T, "A sample has mean 4.10 and standard deviation 0.71. Its coefficient of variation (CV) is about", ["5.8%", "17.3%", "50%", "71%"], "b",
            "CV = SD/mean x 100 = 0.71/4.10 x 100 = 17.3%."),
    saq(1, T, """Define and differentiate between the following.
a) Data and variable (2 marks)
b) Nominal and ordinal scale (1.5 marks)
c) Parameters and statistics (1.5 marks)""",
        [("a) Data: the values/ observations collected (facts and figures, e.g. 52 kg, 61 kg); variable: a characteristic that can take different values from unit to unit (e.g. weight). Data are the recorded values of variables", 2),
         ("b) Nominal: categories with names only, no order (gender, blood group, dzongkhag); ordinal: categories with a meaningful order but unequal/ unknown gaps (education level, satisfaction rating, ranks)", 1.5),
         ("c) Parameter: a numerical measure describing a population (µ, σ, P), usually unknown and fixed; statistic: the same measure computed from a sample (x̄, s, p̂), known and varies from sample to sample, used to estimate the parameter", 1.5)],
        """a) Data are the facts and figures (observations) collected for study, e.g. the weights 52, 61 and 58 kg of three students. A variable is a characteristic of the units being studied that can take different values from one unit to another, e.g. weight, age, gender. Variables are what we measure; data are the recorded values of the variables.
b) A nominal scale only names or labels categories, with no order among them (gender, blood group, dzongkhag of residence); only counts and the mode are meaningful. An ordinal scale has categories with a meaningful order or rank, but the differences between categories are not equal or known (education level: primary < secondary < tertiary; satisfaction: poor, fair, good); the median and percentiles can also be used.
c) A parameter is a numerical value describing a whole population (population mean µ, standard deviation σ, proportion P); it is fixed but usually unknown. A statistic is the corresponding value computed from a sample (sample mean x̄, s, p̂); it is known but varies from sample to sample, and is used to estimate the parameter."""),
    saq(2, T, f"""{DSETS}
What are the mean, median and mode of each of the two datasets?""",
        [("Set 1: mean = 72/12 = 6; median = (6th + 7th)/2 = (6 + 6)/2 = 6; mode = 6 (twice)", 2.5),
         ("Set 2: mean = 72/12 = 6; median = (6 + 6)/2 = 6; mode = 6 (four times)", 2.5)],
        """Set 1 (n = 12): sum = 1 + 2 + 3 + 4 + 5 + 6 + 6 + 7 + 8 + 9 + 10 + 11 = 72, so mean = 72/12 = 6. The values are already ordered; the median is the average of the 6th and 7th values = (6 + 6)/2 = 6. The mode is 6 (the only value that occurs twice).
Set 2 (n = 12): sum = 4 + 5 + 5 + 5 + 6 + 6 + 6 + 6 + 7 + 7 + 7 + 8 = 72, so mean = 6. Median = (6th + 7th)/2 = (6 + 6)/2 = 6. Mode = 6 (occurs four times).
Both datasets have mean = median = mode = 6."""),
    saq(3, T, f"""{DSETS}
What is the main difference between these two datasets? Apply a statistical method to check the main difference between these two datasets.""",
        [("Main difference: same centre (mean = median = mode = 6) but different spread/ variability - Set 1 is much more spread out", 1),
         ("Range: Set 1 = 11 - 1 = 10; Set 2 = 8 - 4 = 4", 1),
         ("Variance/ SD: Set 1 Σ(x - x̄)² = 110, s² = 110/11 = 10, s = 3.16; Set 2 Σ(x - x̄)² = 14, s² = 14/11 = 1.27, s = 1.13", 2),
         ("CV (3.16/6 = 52.7% vs 1.13/6 = 18.8%) or IQR (5 vs 2) confirms Set 1 is more variable; conclusion", 1)],
        """The two datasets have the same centre - mean, median and mode are all 6 - so the main difference is their spread (variability). Set 1 is spread out evenly from 1 to 11, while Set 2 is concentrated around 6.
Measures of dispersion:
Range: Set 1 = 11 - 1 = 10; Set 2 = 8 - 4 = 4.
Variance and standard deviation (sample, n - 1 = 11): Set 1 deviations from 6 are -5, -4, -3, -2, -1, 0, 0, 1, 2, 3, 4, 5; Σ(x - x̄)² = 25 + 16 + 9 + 4 + 1 + 0 + 0 + 1 + 4 + 9 + 16 + 25 = 110, s² = 110/11 = 10, s = 3.16. Set 2 deviations are -2, -1, -1, -1, 0, 0, 0, 0, 1, 1, 1, 2; Σ(x - x̄)² = 14, s² = 14/11 = 1.27, s = 1.13.
Coefficient of variation: Set 1 = 3.16/6 x 100 = 52.7%; Set 2 = 1.13/6 x 100 = 18.8%.
Interquartile range (median of each half): Set 1 Q1 = 3.5, Q3 = 8.5, IQR = 5; Set 2 Q1 = 5, Q3 = 7, IQR = 2.
Every measure shows that Set 1 is much more variable than Set 2, although both have the same average."""),
    saq(4, T, f"""{DSETS}
Are there any outliers in any of these datasets? Apply a statistical method to check for data outliers.""",
        [("Method: 1.5 x IQR rule (or z-scores beyond ±3/ box plot) stated", 1),
         ("Set 1: Q1 = 3.5, Q3 = 8.5, IQR = 5; fences 3.5 - 7.5 = -4 and 8.5 + 7.5 = 16; all values 1 to 11 inside - no outlier", 1.5),
         ("Set 2: Q1 = 5, Q3 = 7, IQR = 2; fences 5 - 3 = 2 and 7 + 3 = 10; values 4 to 8 inside - no outlier", 1.5),
         ("Check with z-scores (largest |z|: Set 1 (11 - 6)/3.16 = 1.58; Set 2 (8 - 6)/1.13 = 1.77, all below 3) and conclusion: no outliers in either dataset", 1)],
        """Method: the 1.5 x IQR rule - a value is an outlier if it is below Q1 - 1.5 x IQR or above Q3 + 1.5 x IQR (quartiles as medians of the lower and upper halves).
Set 1: lower half 1, 2, 3, 4, 5, 6 gives Q1 = (3 + 4)/2 = 3.5; upper half 6, 7, 8, 9, 10, 11 gives Q3 = (8 + 9)/2 = 8.5; IQR = 5. Lower fence = 3.5 - 7.5 = -4; upper fence = 8.5 + 7.5 = 16. All values (1 to 11) lie inside the fences: no outliers.
Set 2: lower half 4, 5, 5, 5, 6, 6 gives Q1 = 5; upper half 6, 6, 7, 7, 7, 8 gives Q3 = 7; IQR = 2. Lower fence = 5 - 3 = 2; upper fence = 7 + 3 = 10. All values (4 to 8) lie inside: no outliers.
Check with z-scores: the most extreme values are 1 and 11 in Set 1, z = ±5/3.16 = ±1.58, and 4 and 8 in Set 2, z = ±2/1.13 = ±1.77 - all well within ±3.
Conclusion: neither dataset has an outlier."""),
]
C1 = """CASE I
The table below shows the observations of weight loss for individuals who were on different diets (A, B, C and D).
Diet A: 9.9, 9.6, 8.0, 4.9, 10.2
Diet B: 9.5, 3.8, 11.5, 9.2, 4.5
Diet C: 10.8, 10.2, 14.4, 8.7, 12.2
Diet D: 13.2, 9.5, 10.6, 9.9, 9.5
Using the information provided in the table above, you as a statistician are given an assignment to check whether there is a difference in the mean weight loss for individuals who were on different diets. Based on the information provided, you will do an ANOVA (Analysis of Variance) test."""
C2 = """CASE II
The table below shows the production of potatoes (MT) by dzongkhag in 2018 and 2019 according to the Ministry of Agriculture & Forests, with summary statistics.
Dzongkhag: 2018 | 2019
Bumthang: 3,926.07 | 4,007.93
Chhukha: 2,515.55 | 2,420.65
Dagana: 140.96 | 283.39
Gasa: 118.58 | 185.24
Haa: 2,267.68 | 1,512.00
Lhuentse: 711.47 | 593.20
Monggar: 3,235.33 | 3,171.93
Paro: 4,661.30 | 4,246.45
Pema Gatshel: 1,236.13 | 1,356.54
Punakha: 154.93 | 173.71
Samdrup Jongkhar: 536.11 | 1,102.89
Samtse: 226.12 | 433.88
Sarpang: 197.10 | 364.76
Thimphu: 1,820.06 | 1,470.04
Trashigang: 4,400.06 | 4,222.53
Trashi Yangtse: 1,697.88 | 1,476.45
Trongsa: 448.72 | 627.24
Tsirang: 219.87 | 265.78
Wangdue Phodrang: 15,661.85 | 15,569.87
Zhemgang: 102.24 | 75.78
Mean: 2,214 | 2,178
SD: 3,514 | 3,452
n: 20 | 20
Using the above information, you will conduct a two-sample t-test with unequal variances to test whether the mean production of potatoes differs by year at α = 0.05 level of significance."""
Q += case("stat2020", 1, T, C1, items=[
    ("1. What would be your null and alternative hypothesis?", 5,
     [("H0: µA = µB = µC = µD - the mean weight loss is the same for all four diets", 2.5),
      ("H1: at least one diet's mean weight loss differs from the others (not all means are equal) - not 'all different'", 2.5)],
     """Null hypothesis H0: µA = µB = µC = µD - the population mean weight loss is the same for all four diets.
Alternative hypothesis H1: at least one population mean differs from the others (the means are not all equal).
(One-way ANOVA, k = 4 groups, n = 5 each, α = 0.05.)"""),
    ("2. Calculate and provide the missing information in the table below. An example of the missing information for Diet A is provided.\nDiet | No. of observations | Sum | Average | Variance\nExample A | 5 | 42.6 | 8.52 | 4.82\nB | | | |\nC | | | |\nD | | | |", 10,
     [("Diet B: n = 5, sum = 38.5, average = 7.70, variance = 45.38/4 = 11.35", 3.5),
      ("Diet C: n = 5, sum = 56.3, average = 11.26, variance = 18.632/4 = 4.66", 3.5),
      ("Diet D: n = 5, sum = 52.7, average = 10.54, variance = 9.652/4 = 2.41 (sample variance with n - 1)", 3)],
     """Sample variance s² = Σ(x - x̄)²/(n - 1), as in the example for A (19.268/4 = 4.82).
Diet B: n = 5; sum = 9.5 + 3.8 + 11.5 + 9.2 + 4.5 = 38.5; average = 38.5/5 = 7.70; deviations 1.8, -3.9, 3.8, 1.5, -3.2; squares 3.24 + 15.21 + 14.44 + 2.25 + 10.24 = 45.38; variance = 45.38/4 = 11.35.
Diet C: n = 5; sum = 10.8 + 10.2 + 14.4 + 8.7 + 12.2 = 56.3; average = 11.26; deviations -0.46, -1.06, 3.14, -2.56, 0.94; squares 0.2116 + 1.1236 + 9.8596 + 6.5536 + 0.8836 = 18.632; variance = 4.66.
Diet D: n = 5; sum = 13.2 + 9.5 + 10.6 + 9.9 + 9.5 = 52.7; average = 10.54; deviations 2.66, -1.04, 0.06, -0.64, -1.04; squares 7.0756 + 1.0816 + 0.0036 + 0.4096 + 1.0816 = 9.652; variance = 2.41."""),
    ("3. Calculate the following and complete the ANOVA table (the p-value for Between Group is given as 0.11):\nSource of variation | Sum of squares (SS) | Degrees of freedom (df) | Mean square (MS) | F-stat | F-critical | P-value\nBetween Group | | | | | | 0.11\nWithin Group | | | | | |\nTotal | | | | | |\n(i) the sums of squares, (ii) the degrees of freedom, (iii) the mean squares, (iv) the F-statistic and the F-critical value.", 30,
     [("(i) Grand mean = 190.1/20 = 9.505; SSB = Σ nj(x̄j - x̄)² = 5(0.9702 + 3.2580 + 3.0800 + 1.0712) = 41.90", 6),
      ("(i) SSW = Σ (nj - 1)sj² = 4(4.817 + 11.345 + 4.658 + 2.413) = 92.93; SST = SSB + SSW = 134.83 (check Σ(x - x̄)²)", 6),
      ("(ii) df between = k - 1 = 3; df within = N - k = 20 - 4 = 16; df total = N - 1 = 19", 6),
      ("(iii) MSB = 41.90/3 = 13.97; MSW = 92.93/16 = 5.81", 6),
      ("(iv) F = MSB/MSW = 13.97/5.81 = 2.40; F-critical (α = 0.05, df 3 and 16) = 3.24; p = 0.11 (0.105)", 6)],
     """Totals: N = 20, k = 4, grand total = 42.6 + 38.5 + 56.3 + 52.7 = 190.1, grand mean = 190.1/20 = 9.505.
(i) Between-group sum of squares: SSB = Σ nj(x̄j - x̄)² = 5[(8.52 - 9.505)² + (7.70 - 9.505)² + (11.26 - 9.505)² + (10.54 - 9.505)²] = 5[0.9702 + 3.2580 + 3.0800 + 1.0712] = 5 x 8.3795 = 41.90.
Within-group sum of squares: SSW = Σ(nj - 1)sj² = 4(4.817 + 11.345 + 4.658 + 2.413) = 4 x 23.233 = 92.93.
Total: SST = 41.90 + 92.93 = 134.83 (the same as Σ(x - 9.505)² over all 20 values).
(ii) Degrees of freedom: between = k - 1 = 3; within = N - k = 16; total = N - 1 = 19.
(iii) Mean squares: MSB = 41.90/3 = 13.97; MSW = 92.93/16 = 5.81.
(iv) F = MSB/MSW = 13.97/5.81 = 2.40. F-critical from the F table at α = 0.05 with df (3, 16) = 3.24. The p-value is 0.105, about 0.11 (as given).
Completed table:
Between Group: SS 41.90, df 3, MS 13.97, F 2.40, F-critical 3.24, p 0.11
Within Group: SS 92.93, df 16, MS 5.81
Total: SS 134.83, df 19"""),
    ("4. At α = 0.05 level of significance, is there sufficient evidence to conclude that the mean weight loss differs by diets?", 5,
     [("Decision rule: reject H0 if F > F-critical (3.24) or p < 0.05", 1.5),
      ("F = 2.40 < 3.24 and p = 0.11 > 0.05: fail to reject (do not reject) H0", 2),
      ("Conclusion in context: not sufficient evidence at the 5% level that mean weight loss differs among the four diets (differences in sample means may be due to chance)", 1.5)],
     """Decision rule: reject H0 if F > F(0.05; 3, 16) = 3.24, or equivalently if p < 0.05.
Here F = 2.40 < 3.24 and p = 0.11 > 0.05, so we fail to reject H0.
Conclusion: at the 5% level there is not sufficient evidence to conclude that the mean weight loss differs by diet. Diet C has the highest sample mean (11.26) and Diet B the lowest (7.70), but with these small samples and large within-diet variation the differences could be due to chance."""),
])
Q += case("stat2020", 2, T, C2, items=[
    ("1. What would be your null and alternative hypothesis?", 10,
     [("Defines the parameters: µ1 = mean potato production per dzongkhag in 2018, µ2 = in 2019", 2),
      ("H0: µ1 = µ2 (µ1 - µ2 = 0) - mean production does not differ between the years", 3.5),
      ("H1: µ1 ≠ µ2 (two-sided, because the question asks whether it 'differs')", 3.5),
      ("States α = 0.05 and the test: two-sample (Welch) t-test with unequal variances", 1)],
     """Let µ1 be the population mean potato production per dzongkhag in 2018 and µ2 that in 2019.
Null hypothesis H0: µ1 = µ2 (µ1 - µ2 = 0) - the mean production of potatoes does not differ between 2018 and 2019.
Alternative hypothesis H1: µ1 ≠ µ2 - the mean production differs between the years. This is two-sided (two-tailed) because the question asks whether the means differ, not whether one is larger.
Test: two-sample t-test with unequal variances (Welch), α = 0.05."""),
    ("2. What is the value of the t-statistic?", 10,
     [("Formula t = (x̄1 - x̄2)/√(s1²/n1 + s2²/n2)", 3),
      ("s1²/n1 = 3514²/20 = 617,410; s2²/n2 = 3452²/20 = 595,815; sum = 1,213,225; standard error = 1,101.5", 4),
      ("t = (2214 - 2178)/1101.5 = 36/1101.5 = 0.033", 3)],
     """t = (x̄1 - x̄2) / √(s1²/n1 + s2²/n2)
s1²/n1 = 3514²/20 = 12,348,196/20 = 617,409.8
s2²/n2 = 3452²/20 = 11,916,304/20 = 595,815.2
Standard error = √(617,409.8 + 595,815.2) = √1,213,225 = 1,101.5
t = (2214 - 2178)/1101.5 = 36/1101.5 = 0.033 (about 0.03)."""),
    ("3. What is the approximate p-value? [hint: refer to the t-distribution table]", 20,
     [("Degrees of freedom: Welch df = (s1²/n1 + s2²/n2)² / [(s1²/n1)²/(n1 - 1) + (s2²/n2)²/(n2 - 1)] ≈ 38 (or conservative df = min(n1, n2) - 1 = 19)", 6),
      ("Table: at df 19 (or 30-40) the smallest tabled value is about 0.68-0.69 for upper-tail 0.25; t = 0.033 is far below it", 6),
      ("So one-tail p > 0.25 and two-tailed p > 0.50", 5),
      ("Exact value about 0.97 (two-tailed) - t is almost 0", 3)],
     """Degrees of freedom (Welch-Satterthwaite):
df = (617,409.8 + 595,815.2)² / [617,409.8²/19 + 595,815.2²/19] = 1,213,225² / [(3.812 x 10^11 + 3.550 x 10^11)/19] = 1.4719 x 10^12 / 3.875 x 10^10 ≈ 38.
(A conservative choice is df = min(n1, n2) - 1 = 19.)
From the t-table: for df = 19 the upper-tail probability 0.25 corresponds to t = 0.688 (for df 30-40 about 0.68). Our t = 0.033 is far smaller than 0.688, so the upper-tail probability is greater than 0.25 and the two-tailed p-value is greater than 2 x 0.25 = 0.50.
Approximate p-value: p > 0.50 (two-tailed); computed exactly it is about 0.97, because t is almost 0."""),
    ("4. At α = 0.05 level of significance, is there sufficient evidence to conclude that the mean production of potatoes differs by year?", 10,
     [("Decision rule: reject H0 if p < 0.05 or |t| > t-critical (two-tailed: 2.093 at df 19; about 2.024 at df 38)", 3),
      ("|t| = 0.033 < t-critical and p (> 0.5, about 0.97) > 0.05: fail to reject H0", 3),
      ("Conclusion: no sufficient evidence that mean potato production per dzongkhag differs between 2018 and 2019 (2214 vs 2178 MT)", 2),
      ("Comment: very large SD (Wangdue Phodrang outlier, skewed data) and the same dzongkhags in both years - a paired t-test on the differences would be more suitable (t = 0.59, p = 0.57: same conclusion)", 2)],
     """Decision rule: reject H0 if p < 0.05, or if |t| exceeds the two-tailed critical value (t0.025 = 2.093 at df 19; about 2.024 at df 38).
Here |t| = 0.033 is far below the critical value and p (> 0.50; about 0.97) is much larger than 0.05, so we fail to reject H0.
Conclusion: at the 5% level there is not sufficient evidence that the mean production of potatoes per dzongkhag differs between 2018 (2,214 MT) and 2019 (2,178 MT); the small difference can be explained by chance.
Comment: the data are strongly right-skewed (Wangdue Phodrang produces about 15,600 MT, far above the other dzongkhags), which inflates the standard deviations, and the same 20 dzongkhags are measured in both years. A paired t-test on the year-to-year differences would be more appropriate; it gives t = 0.59 with 19 df (p ≈ 0.57) - the same conclusion."""),
])
PATTERN = STANDARD

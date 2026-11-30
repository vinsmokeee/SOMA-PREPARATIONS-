"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2022 - real paper (PDF sent by the founder).
Standard pattern, same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5, Case I or II x 50. The
2022 paper already has this layout (Case I 10 + 15 + 10 + 15; Case II 15 + 10 + 10 + 10 + 5), so no marks were changed.
Fixes: MCQ 30 options were formula images (re-typed: mean = / ≈ / < / > median); MCQ 23 equation image re-typed
(y = a + bx); data tables of MCQs 12-13, 21, 26 and 29 written into the stems; MCQ 10 stem said "with respect to the
completed age" for a list of weights (corrected to weight); MCQ 4 stem said "data on weight were collected on the completed
age" for an age histogram (reworded to age; class frequencies added to the stem).
Figures cropped from the paper: MCQ 1 dotplot (public/papers/me/tech3-stat-2022-dotplot.png), MCQ 4 histogram
(tech3-stat-2022-histogram.png), MCQ 8 scatterplots (tech3-stat-2022-scatterplots.png).
Replaced (marked new): MCQ 7 (Type I error - none of the options describes a Type I error: rejecting "not defective" when the
car is in fact not defective is not offered) -> N1; MCQ 24 (sample size versus population size - no defensible answer: for
a large population the required sample size hardly depends on population size) -> N2.
Repeats: none (2022 MCQ 20 variance from CV and MCQ 18 shift of data are similar in kind to 2024 items, with other data).
The four short answers share the STATA correlation output, which is repeated in each stem. Normal and t probabilities use
the tables printed with the paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2022, batch 1"
GROUP_TAG = "stat2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Statistics", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

MCQ = r"""[
{
"n": 1,
"stem": "The dotplot below displays the total number of students with different completed ages in years. Which of the following is the 50th percentile?",
"opts": [
"50 years",
"55 years",
"65 years",
"75 years"
],
"image": "/papers/me/tech3-stat-2022-dotplot.png"
},
{
"n": 2,
"stem": "NSB surveyed a large random sample of people aged 19 to 30 years living in the Thimphu to determine the cost of living expenses and to derive some associated socio-economic indicators. To which of the following populations can the results of this survey be safely generalized?",
"opts": [
"Only people aged 19 to 30 years living in Thimphu who were involved in the survey",
"Only people aged 19 to 30 years living in Thimphu",
"All people living in Thimphu",
"Only people aged 19 to 30 years living in Bhutan"
]
},
{
"n": 3,
"stem": "NSB wants to estimate the proportion of defective umbrellas supplied in boxes by one of the suppliers in Thimphu for distribution to census enumerators for data collection. A total of 5,000 umbrellas were supplied in 200 boxes. The store receiver numbers the boxes from 1 to 200 and then randomly selects 6 boxes. She then opens the 6 boxes with the corresponding numbers and examines all 25 umbrellas in each of these boxes, and determines the proportion of the 150 umbrellas that are defective. What type of sampling approach is used?",
"opts": [
"Non-random sampling",
"Simple random sampling",
"Stratified random sampling",
"Cluster random sampling"
]
},
{
"n": 4,
"stem": "Random samples of 15 students were surveyed. In this survey, data were collected on the completed age of the students. The histogram below displays the data collected in the survey (class frequencies: 50-60: 6, 61-70: 6, 71-80: 2, 81-90: 1). In which of the following intervals is the median of these data located?",
"opts": [
"50-60 years’ old",
"61-70 years’ old",
"71-80 years’ old",
"81-90 years’ old"
],
"image": "/papers/me/tech3-stat-2022-histogram.png"
},
{
"n": 5,
"stem": "Test scores of students are being transformed by applying the following rule to each of the raw scores. Transformed score=3.5(raw score) +6.2 Which of the following statements is NOT TRUE?",
"opts": [
"The mean transformed score equals 3.5(the mean raw score) +6.2",
"The median transformed score equals 3.5 (the median raw score) +6.2",
"The range of the transformed score equals 3.5 (the median raw score) +6.2",
"The standard deviation of the transformed score equals 3.5 (the standard deviation of the raw scores)"
]
},
{
"n": 6,
"stem": "Which one of the following is NOT the summary of statistical measures?",
"opts": [
"Measures of central tendency",
"Measures of dispersion",
"Measures of association",
"Measures of hypothesis testing"
]
},
{
"n": 7,
"stem": "A researcher wants to test the null hypothesis that a car is not defective. Under which of the following conditions would a type-1 error would be committed?",
"opts": [
"The researcher concludes that the car is not defective when it actually is not.",
"The researcher concludes that the car is not defective when it actually is.",
"The researcher concludes that the car is defective when it actually is.",
"A type-1 error cannot be committed in this situation."
]
},
{
"n": 8,
"stem": "The following scatterplots (A), (B), (C) and (D) show the association between the number of students and the time spent preparing for a maths exam. Which one of the scatterplots represents a data set with a correlation coefficient of r = -1?",
"opts": [
"Scatterplot A",
"Scatterplot B",
"Scatterplot C",
"Scatterplot D"
],
"image": "/papers/me/tech3-stat-2022-scatterplots.png"
},
{
"n": 9,
"stem": "Based on a random sample of 50 Royal Thimphu College (RTC) students, the 90 percent confidence interval for the mean amount of money students spent per meal on lunch in the canteen is found to be (100, 150). Which of the following statements is TRUE?",
"opts": [
"90% of the time, the mean amount of money that all students spend on lunch at the canteen will be between Nu 100 and Nu 150.",
"90% of all students spend between Nu 100 and Nu 150 on lunch at this high school.",
"90% of the random sample of 50 students surveyed at RTC would result in a sample mean amount of money students spend on lunch between Nu 100 and Nu 150.",
"90% of the random sample of 50 students surveyed at RTC would result in a 90% confidence interval that contains the true mean amount of money students spend on lunch."
]
},
{
"n": 10,
"stem": "An outlier may be defined as a data point that is more than 1.5 times the interquartile range below the lower quartile or more than 1.5 times the interquartile range above the upper quartile. The following are the weights (kg) of 15 students in a school:\n50 60 65 55 70 75 80 85 50 65 65 65 50 55 65\nAccording to this definition, how many students can we treat as outliers with respect to weight?",
"opts": [
"There are 0 student that we can treat as outlier",
"There are 5 students that we can treat as outlier",
"There are 6 students that we can treat as outlier",
"There are 10 students that we can treat as outlier"
]
},
{
"n": 11,
"stem": "Which of the following is the best way to decrease the margin of error?",
"opts": [
"Increase the confidence level to 99%",
"Increase the sample size",
"Decrease the sample size",
"Use the population standard deviation"
]
},
{
"n": 12,
"stem": "Use the following data pairs (x, y): (1, 1.24), (2, 5.23), (3, 7.24), (4, 7.60), (5, 9.97), (6, 14.31), (7, 13.99), (8, 14.88), (9, 18.04), (10, 20.70). What is the least-squares regression equation of y on x?",
"opts": [
"y=0.490x-0.053",
"y=2.04x",
"y=1.98x+0.436",
"y=0.49x"
]
},
{
"n": 13,
"stem": "Use the following data pairs (x, y): (1, 1.24), (2, 5.23), (3, 7.24), (4, 7.60), (5, 9.97), (6, 14.31), (7, 13.99), (8, 14.88), (9, 18.04), (10, 20.70). What is the value of the correlation coefficient?",
"opts": [
"r=0.490",
"r=0.985",
"r=0.971",
"r=0.240"
]
},
{
"n": 14,
"stem": "For some statistical representation, the median is used instead of the mean. Which of the following statements is TRUE?",
"opts": [
"The mean is affected by the skewness, whereas the median is not.",
"The median is always the preferred statistics.",
"The mean will be less than the median when the data are strongly skewed to the right.",
"The mean should be used only when data are strongly skewed to the left."
]
},
{
"n": 15,
"stem": "Researchers want to compare the mean time taken to complete maths test by students. 20 randomly selected students who sat for maths test took a mean of 2.5 minutes and a standard deviation of 0.8 minute. Another 20 different randomly selected students who sat for maths test took a mean of 2.1 minutes and a standard deviation of 1.1 minutes. Assuming that the conditions for inference are met, which of the following statements about the p-value obtained from the data and the conclusion of the significance test is TRUE?",
"opts": [
"The p-value is less than 0.01; therefore, there is a significant difference in mean time taken to complete the maths test.",
"The p-value is greater than 0.01 but less than 0.05; therefore, there is a significant difference in mean time taken to complete the maths test.",
"The p-value is greater than 0.05 but less than 0.10; therefore, there is a significant difference in mean time taken to complete the maths test.",
"The p-value is greater than 0.10; therefore, there is no significant difference in mean time taken to complete the maths test."
]
},
{
"n": 16,
"stem": "The Population and Housing Census of Bhutan (PHCB) was last conducted in 2017 to gather key information for the purposes of policy formulation, socio-economic planning, service delivery, and other indicators for measuring progress towards the achievement of key government targets. Which government agency in Bhutan is responsible for conducting nationwide population and housing census?",
"opts": [
"Department of Civil Registration and Census, Ministry of Home and Cultural Affairs",
"National Statistics Bureau",
"Ministry of Labour and Human Resources",
"HM’s Secretariat"
]
},
{
"n": 17,
"stem": "What is the median if the mean and mode of the data set are respectively 4 and 10?",
"opts": [
"1.5",
"5.3",
"6",
"16"
]
},
{
"n": 18,
"stem": "If the standard deviation of data 0,1,2,3,4,5,6,7,8,9 is ‘k’, what would be the standard deviation of data 10,11,12,13,14,15,16,17,18,19?",
"opts": [
"k",
"k+1",
"k+4",
"k+8"
]
},
{
"n": 19,
"stem": "The mean of four numbers is 37. The mean of the smallest three of them is 34. If the range of the data is 15, what is the mean of the largest three?",
"opts": [
"41",
"40",
"39",
"38"
]
},
{
"n": 20,
"stem": "What is the value of variance given the mean of the data is 100 and the coefficient of variation is 45%?",
"opts": [
"2025",
"450",
"45",
"4.5"
]
},
{
"n": 21,
"stem": "What is the value of k given that the mode of the following data is 7?\n3, 8, 6, 7, 1, 6, 10, 6, 7, 2k+5, 9, 7, 13",
"opts": [
"1",
"3",
"4",
"7"
]
},
{
"n": 22,
"stem": "The mean and the variance of 10 observations are 4 and 2 respectively. What will be the new mean and variance, if every observation is multiplied by 2?",
"opts": [
"(8, 4)",
"(8, 8)",
"(8, 20)",
"(80, 40)"
]
},
{
"n": 23,
"stem": "In the regression equation y = a + bx, what is the variable y called?",
"opts": [
"Independent variable",
"Dependent variable",
"Constant",
"Intercept"
]
},
{
"n": 24,
"stem": "If the size of the population is large, what is the expected size of the sample?",
"opts": [
"Smaller",
"Larger",
"Accurate",
"Fixed"
]
},
{
"n": 25,
"stem": "A statistician obtained the mean and the standard deviation of 100 observations as 40 and 5.1. Later, it was observed that one observation was wrongly entered as 50 instead of the correct figure 40. What are the corrected mean and the standard deviation?",
"opts": [
"(39.9, 6)",
"(39.9, 5)",
"(39.9, 4)",
"(39.9, 3)"
]
},
{
"n": 26,
"stem": "The table below gives the probability distribution of the random variable x.\nx: 8, 12, 16, 20, 24\np(x): 1/8, 1/6, 3/8, 1/4, 1/12\nWhat is the variance of the random variable x?",
"opts": [
"20",
"21",
"22",
"23"
]
},
{
"n": 27,
"stem": "What is the relationship among the mode, median and mean for a symmetric distribution?",
"opts": [
"Mode=2 median-3 mean",
"Mode=3 median-4 mean",
"Mode=3 median-2 mean",
"Mode=2 median- 4 mean"
]
},
{
"n": 28,
"stem": "Based on the best sampling practices, what would be the order of the sampling schemes from best to worst?",
"opts": [
"Simple random, stratified, convenience",
"Simple random, convenience, stratified",
"Stratified, simple random, convenience",
"Stratified, convenience, simple random"
]
},
{
"n": 29,
"stem": "The table below gives the number of children per family in a survey of families.\nNumber of children (number of families): 0 (8), 1 (16), 2 (22), 3 (14), 4 (6), 5 (4), 6 (2)\nUsing this information, what is the mean number of children per family?",
"opts": [
"1.91",
"2.19",
"2.47",
"3.14"
]
},
{
"n": 30,
"stem": "For a right skewed distribution, what is the relationship between the mean and median?",
"opts": [
"mean = median",
"mean ≈ median",
"mean < median",
"mean > median"
]
}
]"""

KEY = {
    1: ("c", "15 students; the 8th value in order is 65 (3 at 50, 2 at 55, 1 at 60, then 65s)."),
    2: ("b", "A random sample of 19-30-year-olds in Thimphu represents only that population."),
    3: ("d", "Boxes (clusters) are chosen at random and every unit in each chosen box is examined."),
    4: ("b", "n = 15, median is the 8th value; 6 values lie in 50-60, so the 8th is in 61-70."),
    5: ("c", "The range is multiplied by 3.5 only (adding 6.2 does not change it); it is not 3.5 x median + 6.2."),
    6: ("d", "Hypothesis testing is inferential, not a summary (descriptive) measure."),
    8: ("b", "Scatterplot B is a perfect straight line sloping downwards: r = -1."),
    9: ("d", "Confidence level refers to the method: about 90% of samples of 50 give intervals that contain the true mean."),
    10: ("a", "Sorted: Q1 = 55, Q3 = 70, IQR = 15; fences 32.5 and 92.5; no value lies outside, so no outliers."),
    11: ("b", "Margin of error falls as sample size rises (it is proportional to 1/√n)."),
    12: ("c", "b = Sxy/Sxx = 163.26/82.5 = 1.979, a = 11.32 - 1.979 x 5.5 = 0.436: y = 1.98x + 0.436."),
    13: ("b", "r = Sxy/√(Sxx Syy) = 163.26/√(82.5 x 332.89) = 0.985."),
    14: ("a", "The mean is pulled by skewness and outliers; the median is resistant."),
    15: ("d", "SE = √(0.8²/20 + 1.1²/20) = 0.304, t = 0.4/0.304 = 1.32; two-sided p ≈ 0.2 > 0.10: no significant difference."),
    16: ("b", "The National Statistics Bureau conducted the PHCB 2017."),
    17: ("c", "Mode = 3 median - 2 mean: 10 = 3M - 8, so M = 6."),
    18: ("a", "Adding 10 to every value does not change the spread: SD stays k."),
    19: ("c", "Sum = 148, largest = 148 - 102 = 46, smallest = 46 - 15 = 31; largest three = (148 - 31)/3 = 39."),
    20: ("a", "SD = 0.45 x 100 = 45; variance = 45² = 2025."),
    21: ("a", "6 and 7 each appear three times; for the mode to be 7, 2k + 5 = 7, so k = 1."),
    22: ("b", "Mean x 2 = 8; variance x 2² = 8."),
    23: ("b", "y is the dependent (response) variable; x is independent."),
    25: ("b", "Corrected mean = (4000 - 50 + 40)/100 = 39.9; Σx² = 100(5.1² + 40²) - 2500 + 1600 = 161 701; variance = 1617.01 - 39.9² = 25; SD = 5."),
    26: ("a", "E(x) = 16, E(x²) = 276; variance = 276 - 16² = 20."),
    27: ("c", "Empirical relation Mode = 3 Median - 2 Mean (in a symmetric distribution all three are equal, which satisfies it)."),
    28: ("c", "Stratified (most precise), then simple random, then convenience (non-probability, biased)."),
    29: ("b", "Σfx = 158, Σf = 72: mean = 158/72 = 2.19."),
    30: ("d", "Right (positive) skew: the long right tail pulls the mean above the median."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "A quality inspector tests the null hypothesis that a machine part is not defective. Under which of the following conditions is a Type I error committed?",
            ["The inspector concludes that the part is defective when it is actually not defective.", "The inspector concludes that the part is not defective when it is actually defective.",
             "The inspector concludes that the part is defective when it is actually defective.", "The inspector concludes that the part is not defective when it is actually not defective."], "a",
            "A Type I error is rejecting a true null hypothesis: calling a good part defective. (b) is a Type II error; (c) and (d) are correct decisions."),
    new_mcq(2, T, "A survey is planned to estimate a population mean with a given margin of error and confidence level. If the population is very large, the required sample size",
            ["increases in proportion to the population size", "depends mainly on the variability of the data, the margin of error and the confidence level, and hardly on the population size",
             "must be at least 10% of the population", "is always 30"], "b",
            "n = (zσ/E)²; the finite population correction matters only when the sample is a large fraction of the population."),
]

TAB = """The table below shows the correlations between the variables read, write, math and science (scores students received on these tests). The variable female is a 0/1 variable coded 1 if the student was female and 0 otherwise. The STATA syntax and output of the correlation between these variables are provided.
corr read write math science female
(obs = 200)
         | read     write    math     science  female
read     | 1.0000
write    | 0.5968   1.0000
math     | 0.6623   0.6174   1.0000
science  | 0.6302   0.5704   0.6307   1.0000
female   | -0.0531  0.2565   -0.0293  -0.1277  1.0000
Using the information provided above, answer the following:
"""
Q += [
    saq(1, T, TAB + "What is the total number of observations that were used in the correlations? Is there any missing observation?",
        [("200 observations used (obs = 200 in the output)", 2), ("corr uses listwise (casewise) deletion: only students with non-missing values on all five variables are included", 2), ("No missing observations among the 200 students in the data (to confirm, compare with the number of records, e.g. count/ misstable or pwcorr, obs)", 1)],
        """The output shows (obs = 200), so 200 observations (students) were used in every correlation. STATA's corr command uses listwise (casewise) deletion: a student is included only if he or she has non-missing values on all five variables (read, write, math, science, female). Because all 200 students in the data are used, no observation is missing on any of these variables. (If the data set had more than 200 records, the difference would be the number of students with at least one missing value; this can be checked with count, misstable summarize, or pwcorr ..., obs, which shows the number of observations for each pair.)"""),
    saq(2, T, TAB + "The correlation between read and read is 1.0000. What does that mean?",
        [("A variable correlates perfectly with itself: r = 1 is a perfect positive linear relationship", 2), ("These are the diagonal elements of the correlation matrix; always 1, so they carry no information", 2), ("Correlation ranges from -1 to +1; 1 is the maximum", 1)],
        """A correlation of 1.0000 is a perfect positive linear relationship. Any variable is perfectly correlated with itself, because every value of read is plotted against the same value of read - all points lie exactly on the line y = x. These 1s form the diagonal of the correlation matrix; they are always 1 and give no information about the data. The correlation coefficient always lies between -1 and +1, so 1 is the largest possible value (only the lower triangle is shown because the matrix is symmetric)."""),
    saq(3, T, TAB + "What is the correlation between read and write? What does the value indicate?",
        [("r = 0.5968 (about 0.60)", 1), ("Moderate (fairly strong) positive linear relationship: students who score high in reading tend to score high in writing", 2), ("r² ≈ 0.36: about 36% of the variation shared; with n = 200, t = r√(n - 2)/√(1 - r²) ≈ 10.5, significant; correlation is not causation", 2)],
        """The correlation between read and write is 0.5968 (about 0.60). It indicates a moderate to fairly strong positive linear relationship: students with higher reading scores tend to have higher writing scores, and those with low reading scores tend to have low writing scores. r² = 0.5968² ≈ 0.36, so about 36% of the variation in one score is shared with (explained by a linear relationship with) the other. With n = 200, t = 0.5968 x √198 / √(1 - 0.356) ≈ 10.5, so the correlation is highly significant. It shows association, not that reading causes better writing."""),
    saq(4, T, TAB + "What is the correlation between read and female?",
        [("r = -0.0531", 1), ("Female is a 0/1 (dummy) variable, so this is a point-biserial correlation: compares mean reading scores of females and males", 1), ("Very weak/ negligible negative relationship: females scored very slightly lower in reading on average", 2), ("Not significant (t ≈ -0.75 with n = 200): no real difference in reading by sex", 1)],
        """The correlation between read and female is -0.0531. Because female is coded 1 for females and 0 for males, this is a point-biserial correlation, which compares the average reading scores of the two groups. The value is very close to zero and slightly negative: females scored very slightly lower in reading than males on average, but the relationship is negligible. With n = 200, t = -0.0531 x √198 / √(1 - 0.0028) ≈ -0.75, well below the critical value of about 1.97, so it is not statistically significant - reading scores do not differ meaningfully between female and male students (in contrast, write and female, r = 0.2565, shows females writing somewhat better)."""),
]

C1 = """Case I
Below is the descriptive information on the score students received on a writing test, including the STATA command and the annotated output.
summarize write, detail
writing score
Percentiles: 1% 31; 5% 35.5; 10% 39; 25% 45.5; 50% 54; 75% 60; 90% 65; 95% 65; 99% 67
Smallest: 31, 31, 31, 31. Largest: 67, 67, 67, 67
Obs 200; Sum of Wgt. 200; Mean 52.775; Std. Dev. 9.478586; Variance 89.84359; Skewness -.4784158; Kurtosis 2.238527
Using the information provided above, answer all the questions."""
C2 = """Case II
For survey data analysis, most people do not conduct their own surveys. Rather, they use survey data that some agency has already collected and made available to the public. It is very important to know what kind of sampling design was used to collect the data.
Answer all the questions with regard to the sampling designs."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("stat2022", 1, T, C1, items=[
    it("1. What is the value of the first quartile and what does that value indicate?", 10,
       [("First quartile Q1 = 45.5 (the 25th percentile)", 3), ("Meaning: 25% of the 200 students (about 50) scored 45.5 or below and 75% scored above it", 4), ("Use: with Q3 = 60 the interquartile range = 14.5, the spread of the middle 50%; Q1 is the lower edge of the box in a boxplot", 3)],
       "The first quartile (Q1) is the 25th percentile, 45.5. It indicates that 25% of the students (about 50 of the 200) scored 45.5 or less on the writing test, and 75% scored more than 45.5. Together with the third quartile (Q3 = 60) it gives the interquartile range, 60 - 45.5 = 14.5 points, which is the spread of the middle half of the scores and is not affected by extreme values; Q1 is the lower edge of the box in a boxplot and is used to identify low outliers (below Q1 - 1.5 IQR = 23.75; none here, since the minimum is 31)."),
    it("2. What is the value of the median? What does that value indicate? Is median a good measure of central tendency? If yes, when and why?", 15,
       [("Median = 54 (50th percentile)", 3), ("Meaning: half of the students scored 54 or below and half scored above 54; the middle score", 4), ("Yes, a good measure: not affected by extreme values/ outliers; best for skewed data (e.g. income), ordinal data and open-ended classes", 5), ("Here the distribution is negatively skewed (mean 52.8 < median 54), so the median represents the typical score well; the mean is better for symmetric data and further analysis", 3)],
       """The median is the 50th percentile, 54. It indicates that half of the 200 students scored 54 or below and half scored above 54 - it is the middle score when the scores are put in order.
Yes, the median is a good measure of central tendency, especially when: (1) the distribution is skewed - it is not pulled towards the long tail as the mean is (for example household income, house prices, waiting times); (2) there are outliers or extreme values; (3) the data are ordinal (ranks, ratings) where a mean is not meaningful; (4) a frequency table has open-ended classes (e.g. '60 and above'). It is easy to understand and is resistant to extreme values because it depends only on the position of the middle value.
Here the writing scores are negatively skewed (skewness -0.48; mean 52.775 is below the median 54), so the median describes the typical student's score slightly better than the mean. For symmetric data without outliers the mean is preferred, because it uses every value and is the basis of most further statistical analysis."""),
    it("3. What is the range of the writing test score? What is the mean writing test score? What can you say about the data distribution?", 10,
       [("Range = 67 - 31 = 36", 3), ("Mean = 52.775", 2), ("Distribution: mean < median (54) and skewness -0.48, so slightly to moderately negatively (left) skewed; most scores in upper part with a tail of low scores; SD 9.48; several students at the minimum (31) and the maximum 67 (ceiling - 95th and 99th percentiles 65-67)", 5)],
       "Range = largest - smallest = 67 - 31 = 36 points. Mean = 52.775. The mean (52.8) is a little below the median (54), and the skewness is negative (-0.48), so the distribution is slightly to moderately negatively (left) skewed: most students scored in the upper part of the range, with a longer tail of lower scores. The standard deviation is 9.48 points, so most scores lie roughly between 43 and 62. The scores are bunched at the top - the 95th percentile is 65 and the four largest values are all 67 - suggesting a ceiling (maximum possible score near 67), and several students share the lowest score of 31."),
    it("4. What do you understand by skewness and kurtosis? What can you say about the data distribution by referring to the values of skewness and kurtosis?", 15,
       [("Skewness: measure of asymmetry of a distribution; 0 symmetric, positive = long right tail (mean > median), negative = long left tail (mean < median)", 4), ("Kurtosis: measure of the heaviness of the tails/ peakedness compared with the normal; normal = 3 (STATA reports raw kurtosis; excess kurtosis = kurtosis - 3); > 3 leptokurtic, < 3 platykurtic", 4), ("Skewness -0.478: moderately negatively (left) skewed - tail of low scores; consistent with mean < median", 3.5), ("Kurtosis 2.24 < 3: platykurtic - flatter with lighter tails than a normal distribution (excess -0.76); so the scores are not exactly normal", 3.5)],
       """Skewness measures the asymmetry of a distribution. A symmetric distribution (such as the normal) has skewness 0 and mean = median. Positive skewness means a long tail to the right (a few very high values; mean > median); negative skewness means a long tail to the left (a few very low values; mean < median). As a rough guide, values between -0.5 and 0.5 indicate approximate symmetry, between 0.5 and 1 (in absolute value) moderate skew, and above 1 strong skew.
Kurtosis measures the heaviness of the tails (and the peakedness) of a distribution compared with the normal distribution. STATA reports kurtosis on a scale where the normal distribution has kurtosis 3 (excess kurtosis = kurtosis - 3). Kurtosis above 3 (leptokurtic) means heavy tails and a sharp peak - more extreme values than a normal; below 3 (platykurtic) means light tails and a flatter shape.
For the writing scores: skewness = -0.478, so the distribution is negatively (left) skewed, close to moderate - there is a longer tail of low scores, and most students scored towards the upper end, which agrees with the mean (52.8) being below the median (54). Kurtosis = 2.24, less than 3 (excess kurtosis about -0.76), so the distribution is platykurtic - flatter, with lighter tails than a normal distribution and fewer extreme scores (consistent with the scores being bounded between 31 and 67). The writing scores are therefore not exactly normally distributed, though the departure is moderate."""),
])
Q += case("stat2022", 2, T, C2, items=[
    it("1. What do you understand by the probability weight? Give an example to elaborate on the probability weight. Should the probability weights be equal to the population total?", 15,
       [("Definition: probability (sampling/ design) weight = inverse of the probability of selection, w = 1/π; the number of population units each sampled unit represents", 5), ("Example worked out, e.g. 1 in 50 households selected (π = 0.02) gives w = 50; or stratum with N = 2000 and n = 100 gives w = 20; weights used in estimation (weighted totals, means, proportions)", 5), ("Sum of weights estimates the population size (total number of units); after non-response and calibration/ post-stratification adjustment the final weights are made to add up to the known population total; design weights sum to N in expectation", 5)],
       """A probability weight (sampling or design weight) is the inverse of a unit's probability of being selected into the sample: w = 1/π. It tells us how many units in the population each sampled unit represents. Units with a small chance of selection get large weights and units with a large chance get small weights, so that weighted estimates are unbiased for the whole population even when the design gives unequal chances of selection. In STATA it is declared with pweight (svyset psu [pweight = wt], strata(stratum)).
Example: a survey selects households in two strata. In the urban stratum, 200 of 10 000 households are selected (π = 0.02), so each sampled urban household has weight 50 - it represents 50 urban households. In the rural stratum, 200 of 40 000 households are selected (π = 0.005), weight 200. An unweighted mean would over-represent urban households; the weighted estimate (Σ w y / Σ w) corrects this, and the weighted total Σ w y estimates the population total.
Should the weights equal the population total? The sum of the probability weights estimates the population size (the total number of units): here 200 x 50 + 200 x 200 = 10 000 + 40 000 = 50 000 households. For designs with fixed stratum sample sizes the design weights add up exactly to N; in other designs they add up to N on average. In practice, after adjustments for non-response and calibration (post-stratification) to census or projection totals, the final weights are made to add up to the known population total - which is a useful check on the weights. They need not add up exactly for every design, but a large difference signals a problem with the weights."""),
    it("2. What do you understand by primary sampling unit (PSU)? Give an example.", 10,
       [("PSU: the unit selected at the first stage of a multistage (cluster) sample; each PSU contains secondary units selected at later stages", 5), ("Example: enumeration areas/ census blocks (or villages/ chiwogs) selected first, then households within them (as in national household surveys such as the Bhutan Living Standards Survey or Labour Force Survey); schools then students", 3), ("Importance: PSUs are needed for variance estimation (clustering, design effect); declared in svyset", 2)],
       """A primary sampling unit (PSU) is the unit selected at the first stage of a multistage (cluster) sample. The population is first divided into large groups (PSUs); a sample of PSUs is selected, and then smaller units (secondary sampling units such as households or persons) are selected within the chosen PSUs. In a single-stage sample, the PSU is the element itself.
Example: in a national household survey, census enumeration areas (blocks) are selected first in each dzongkhag (urban and rural), often with probability proportional to size - these are the PSUs; then a fixed number of households (for example 12) is selected from the listing of each selected enumeration area. Similarly, in a school survey, schools may be the PSUs and students the second-stage units.
PSUs matter in analysis: units within the same PSU tend to be alike, so the PSU must be identified (e.g. svyset psu) to estimate standard errors correctly (the design effect); ignoring it usually underestimates the standard errors."""),
    it("3. In the sampling design, there is also a concept on stratification. What is stratification in the sampling? Give an example. What is the purpose of stratification?", 10,
       [("Stratification: dividing the population into mutually exclusive and exhaustive groups (strata) on a known characteristic before sampling, and selecting a sample independently in each stratum", 4), ("Example: dzongkhag x urban/ rural strata in a national survey; or employees by grade/ sex", 2), ("Purpose: more precise estimates (smaller SE when strata are homogeneous), ensures representation of all subgroups, separate estimates for each stratum (domains), administrative convenience/ different methods per stratum, oversampling small groups", 4)],
       """Stratification means dividing the population, before sampling, into non-overlapping groups called strata that together cover the whole population, using information known for every unit (e.g. region, urban/rural, sex), and then selecting a separate, independent sample from each stratum.
Example: a national household survey stratifies by dzongkhag and by urban/rural area (20 dzongkhags x 2 = up to 40 strata) and selects a sample of enumeration areas and households in each stratum; a staff survey might stratify civil servants by position category.
Purpose: (1) precision - when units within a stratum are similar, the sampling error is smaller than for a simple random sample of the same size; (2) representation - every important subgroup is sure to be in the sample (no 'bad' sample that misses a region); (3) separate estimates for each stratum (domain estimates, e.g. urban and rural poverty rates); (4) small groups can be over-sampled to give them enough cases; (5) administrative convenience - fieldwork can be organised by region, and different methods can be used in different strata."""),
    it("4. What is non-response weight? What can be done to improve non-response in survey?", 10,
       [("Non-response weight: adjustment factor applied to respondents' design weights to compensate for units that did not respond, usually the inverse of the response rate within a weighting class (e.g. 80% response, factor 1/0.8 = 1.25); final weight = design weight x non-response adjustment; assumes respondents similar to non-respondents within classes", 5), ("Improving response: advance letters/ publicity, informing local leaders, well-trained interviewers in the local language, repeated call-backs at different times, short clear questionnaire, assurance of confidentiality, incentives, mixed modes (phone/ web), follow-up of refusals, timing outside busy seasons", 5)],
       """Non-response weight: some sampled units (households or persons) do not respond, so the respondents alone would represent too small a population and may be biased. A non-response adjustment factor is applied to the design weights of respondents so that they also represent the non-respondents. It is usually the inverse of the (weighted) response rate within a weighting class - groups with similar characteristics such as region, urban/rural or age-sex. Example: if 80 of 100 sampled households in a class respond, each respondent's weight is multiplied by 100/80 = 1.25. Final weight = design weight x non-response adjustment (then often calibrated to population totals). It assumes that, within each class, respondents are similar to non-respondents.
Ways to improve response: send advance letters and publicise the survey (media, local leaders such as gups and tshogpas); use well-trained, polite interviewers who speak the local language; make repeated call-backs at different times and days, including evenings and weekends; keep the questionnaire short and clear and test it first; assure confidentiality (Statistics Act) and explain the purpose and benefits; offer small incentives where allowed; use mixed modes (phone, web, face to face); have supervisors follow up refusals; and avoid busy farming or festival seasons."""),
    it("5. Explain what do you know about the sampling with and without replacement?", 5,
       [("With replacement: a selected unit is returned to the population before the next draw, so it can be selected more than once; draws independent, selection probability constant; variance formula without FPC (e.g. σ²/n); N^n possible ordered samples", 2.5), ("Without replacement: a unit can be selected only once; draws dependent; more efficient - variance multiplied by FPC (N - n)/(N - 1); used in practice; difference negligible when n/N small (< 5%)", 2.5)],
       """Sampling with replacement (SRSWR): after a unit is selected it is put back into the population before the next draw, so the same unit can be selected more than once. Each draw is independent and every unit has the same chance (1/N) at every draw; the variance of the sample mean is σ²/n. It is simple in theory (e.g. bootstrap, PPS with replacement for variance estimation) but wastes effort when a unit is repeated.
Sampling without replacement (SRSWOR): a selected unit is not put back, so each unit can appear at most once; draws are not independent. It gives more information for the same sample size: the variance of the mean is (σ²/n) x (N - n)/(N - 1), the finite population correction, so it is more precise. Most real surveys sample without replacement. When the sampling fraction n/N is small (below about 5%), the two give almost the same results, so with-replacement formulas are often used as an approximation."""),
])
PATTERN = STANDARD

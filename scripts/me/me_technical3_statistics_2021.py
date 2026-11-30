"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2021 - real paper (PDF sent by the founder,
30 Nov 2026). Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5,
Case I or II x 50. Both cases already total 50 (Case I 5 + 20 + 10 + 15; Case II 20 + 10 + 10 + 10): marks unchanged.
Re-layout: Part II is ONE one-way ANOVA problem printed as four questions marked 3, 2, 10 + 3 and 2. It is re-laid as
4 short answers x 5, each repeating the data: SAQ 1 hypotheses (3) + decision rule (2); SAQ 2 sums of squares (the first
half of the printed 10-mark ANOVA table); SAQ 3 the ANOVA table (df, mean squares; second half); SAQ 4 test statistic
(printed 3 -> 2) + decision on H0 (printed 2 -> 3). The printed lead-in "we can conclude that there is a difference" is
written as a question ("Can we conclude ...?").
Fixes: MCQ 14, 15, 22 and 30 options were formula images (re-typed: AM/GM/HM inequalities; mean/median/mode order;
point estimate x, ±, -, + margin of error; µ = p + q, np, pq, nq); MCQ 12-13 "χ2 (chi square)" and "(k - 1 - m)" were
images (re-typed) and the returns table is written into MCQ 12; MCQ 16 values from the bar graph are written into the
stem; MCQ 3 option d "re" -> "are"; Case I Q2 missing bracket.
Figures cropped from the paper: MCQ 16 bar graph (public/papers/me/tech3-stat-2021-bar-datasets.png) and the Case II
STATA regression output (tech3-stat-2021-stata-regression.png; the output is also typed into the case text).
Repeat (already in the bank; recorded as a 2021 appearance, not loaded again, not padded): MCQ 6 ("NOT the summary of
statistical measures", same options = 2022 MCQ 6). 29 MCQs loaded (23 real + 6 new).
Replaced by new MCQs (marked new): 1 (bias EXCEPT - every option can bias results), 8 (poultry/ egg scatter plot -
"strong" (a) versus "positive but not so strong" (c) cannot be decided from the plot), 13 (goodness-of-fit df k - 1 - m:
m, the number of estimated parameters, is not given; with m = 0 the answer is 3, with mean and SD estimated it is 1,
which is not an option), 17 (CV 9.3% vs 8.9%: "Product x is higher" does not say higher in what), 20 (standard error of
the difference of two means: √(9/8 + 25/7) = 2.17, no option matches), 29 (geometric mean from AM 20 and HM 30: the
harmonic mean can never exceed the arithmetic mean, and √(20 x 30) = 24.49, not the printed 24.94).
Note for an expert: MCQ 12 - the expected frequencies (normal-curve percentages) add to 95.44 while the observed add to
100; the printed answer 6.40 is the χ² value computed from the table as given.
Similar topics already in the bank (kept, different questions): MCQ 15 (negative skew order; 2022 asks symmetric and
right-skewed), MCQ 30 (binomial mean formula; 2022 asks a binomial SD), Case I (correlation; 2022 short answers use a
STATA correlation table), Case II (multiple regression output; 2025 Case II is a simple regression).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2021, batch 1"
GROUP_TAG = "stat2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Statistics", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

MCQ = r"""[
{
"n": 1,
"stem": "All of the following can bring bias to the statistics, EXCEPT",
"opts": [
"Selecting the wrong sample from the population.",
"Designing improper data collection instrument.",
"Collecting data at odd time.",
"Uses the non-random process to select the sample from the population."
]
},
{
"n": 2,
"stem": "What measures the strength and direction of the linear relationship between two quantitative variables?",
"opts": [
"Mean",
"Median",
"Mode",
"Correlation"
]
},
{
"n": 3,
"stem": "Big data concept has recently evolved in Statistical data science. Which of the following statements is NOT TRUE about the Big data?",
"opts": [
"Big data refers to sets of data that are far too massive to handle with traditional hardware.",
"Big data is so big in size that statisticians or analysts can’t even process, analyse and cannot apply any forecasting techniques.",
"Big data is gathered on a massive scale by search engines such as Google and social media sites like Facebook and Twitter.",
"The three characteristics of big data that distinguish from other types of data re volume, velocity and variety."
]
},
{
"n": 4,
"stem": "All of the following are factors associated with the margin of error in statistics, EXCEPT",
"opts": [
"The standard deviation of the population",
"The population size, N",
"The sample size, n",
"The level of confidence"
]
},
{
"n": 5,
"stem": "Before we apply statistical techniques to a dataset, it’s important to examine the data to understand its basic properties. We use a series of techniques that are collectively called as Exploratory Data Analysis (EDA). Which of the following is NOT the graphical EDA techniques?",
"opts": [
"Box plots",
"Histograms",
"Scatter plots",
"Hypothesis testing"
]
},
{
"n": 6,
"stem": "Which of the following is NOT the summary of statistical measures?",
"opts": [
"Measures of central tendency",
"Measures of dispersion",
"Measures of association",
"Measures of hypothesis testing"
]
},
{
"n": 7,
"stem": "A set of observations of a single variable collected over time and its analysis is called",
"opts": [
"Time series analysis",
"Forecasting techniques",
"Regression analysis",
"Data analysis Use the following scatter plot to answer Question 8. It shows the number of poultry (‘000) and egg production (‘000) by 20 dzongkhags in Bhutan from 2018 to 2020."
]
},
{
"n": 8,
"stem": "How do you interpret the relationship between the number of poultry (‘000) and egg production (‘000) in the country?",
"opts": [
"There is a positive and strong relationship between the number of poultry and egg production.",
"There is a negative and weak relationship between the number of poultry and egg production.",
"There is a positive but not so strong relationship between the number of poultry and egg production.",
"There is no relationship between the number of poultry and egg production."
]
},
{
"n": 9,
"stem": "Which of the following is a negatively skewed distribution?",
"opts": [
"Mean=5, median=6, mode=7",
"Mean=6, median=5, mode=7",
"Mean=5, median=5, mode=7",
"Mean=5, median=5, mode=5"
]
},
{
"n": 10,
"stem": "Which of the following statistical measures is the robust statistics?",
"opts": [
"Mean",
"Median",
"Mode",
"Standard deviation"
]
},
{
"n": 11,
"stem": "Which of the following is NOT TRUE about the basic properties of all probability measures?",
"opts": [
"All probabilities are not between 0 and 1",
"The probability of the entire event space is 1",
"The probability of nothing happening is 0",
"If two events do not overlap, then the probability of the one or the other happening is the sum of their individual probabilities. Use the following table to answer Questions 12 and 13. It shows the observed and expected returns of a company. Returns -15% to -5% -5% to +5% +5% to +15% +15% to +25% Observed frequency 22 29 37 12 Expected frequency 13.59 34.13 34.13 13.59"
]
},
{
"n": 12,
"stem": "What is the test statistics if the returns of the company above follows distribution?",
"opts": [
"6.10",
"6.20",
"6.40",
"6.60"
]
},
{
"n": 13,
"stem": "What is the degree of freedom ( ) for the goodness of fit test taken from the distribution above?",
"opts": [
"2",
"3",
"4",
"5"
]
},
{
"n": 14,
"stem": "Which of the following show how the geometric mean, harmonic mean and arithmetic mean are related?",
"opts": [
"b)",
"",
"d)",
""
]
},
{
"n": 15,
"stem": "What is the order of mean, median and mode in a negatively skewed distribution?",
"opts": [
"b)",
"",
"d) Use the bar graph of three datasets given below to answer Question 16.",
""
]
},
{
"n": 16,
"stem": "Based on the information provided in the bar graph, which of the following is TRUE?",
"opts": [
"Dataset 3 is more variable compared to Dataset 1 and Dataset 2.",
"Dataset 1 has more variation compared to Dataset 2 and Dataset 3.",
"Dataset 2 has more variation compared to Dataset 1 and Dataset 3.",
"Dataset 1, Dataset 2 and Dataset 3 have equal variation."
]
},
{
"n": 17,
"stem": "The Co-efficient of Variation (CV) for product x is 9.3% while for the product y is 8.9%. What can you say about the sale of product x and product y?",
"opts": [
"Product x is higher",
"Product y is higher",
"Product x is lower",
"Both the product x and y are lower"
]
},
{
"n": 18,
"stem": "Regardless of difference in the distribution of sample and population, the mean of sampling distribution must be equal to",
"opts": [
"Degrees of freedom",
"Population mean",
"Standard error",
"Statistics error"
]
},
{
"n": 19,
"stem": "All of the following are non-random sampling, EXCEPT",
"opts": [
"Quota sampling",
"Judgement sampling",
"Convenience sampling",
"Stratified sampling"
]
},
{
"n": 20,
"stem": "Population A has a standard deviation of 3 and a sample size of 8 while population B has a standard deviation of 5 and a sample size of 7. What is the standard deviation of sampling distribution?",
"opts": [
"4.044",
"3.044",
"2.044",
"1.044"
]
},
{
"n": 21,
"stem": "What is the confidence interval if the point estimate is 8 and the margin of error is 5?",
"opts": [
"3 to 13",
"4 to 14",
"5 to 15",
"6 to 16"
]
},
{
"n": 22,
"stem": "What is the formula for calculating confidence interval in confidence interval estimation?",
"opts": [
"b)",
"",
"d)",
""
]
},
{
"n": 23,
"stem": "In stem and leaf display diagram used in exploratory analysis, what is the stem considered as?",
"opts": [
"Central digits",
"Trailing digits",
"Leading digits",
"Dispersed digits"
]
},
{
"n": 24,
"stem": "What is the name for cumulative frequency curve?",
"opts": [
"Ogive",
"A-give",
"B-give",
"C-give"
]
},
{
"n": 25,
"stem": "In probability theories, the events which can never occur together is classified as",
"opts": [
"Collectively exclusive event",
"Collectively exhaustive event",
"Mutually exhaustive event",
"Mutually exclusive event"
]
},
{
"n": 26,
"stem": "A person buys a lottery. His chance of winning a Toyota car is 60% while his chances of winning Hyundai car is 70% and the chance of winning both is 40%. What is his chances of winning Toyota or Hyundai?",
"opts": [
"0.50",
"0.60",
"0.80",
"0.90"
]
},
{
"n": 27,
"stem": "What is the branch of statistics called in which the data is collected according to ordinal scale or nominal scale?",
"opts": [
"Distribution statistics",
"Sampling statistics",
"Parametric statistics",
"Non-parametric statistics"
]
},
{
"n": 28,
"stem": "What is the sum of all values if the number of observations is 30 and the value of arithmetic mean is 15?",
"opts": [
"15",
"45",
"200",
"450"
]
},
{
"n": 29,
"stem": "What is the value of geometric mean if the arithmetic mean is 20 and the harmonic mean is 30?",
"opts": [
"14.94",
"24.94",
"34.94",
"44.94"
]
},
{
"n": 30,
"stem": "For Binomial distribution, what is the formula for calculating mean?",
"opts": [
"b)",
"",
"d)",
""
]
}
]"""

KEY = {
    2: ("d", "The correlation coefficient measures the strength and direction of a linear relationship between two quantitative variables."),
    3: ("b", "Big data CAN be processed, analysed and used for forecasting with distributed computing and modern tools; the other statements are true (volume, velocity, variety)."),
    4: ("b", "Margin of error = z x σ/√n depends on the standard deviation, sample size and confidence level; the population size matters only through the finite population correction, which is ignored for large populations."),
    5: ("d", "Hypothesis testing is an inferential method, not a graphical EDA technique; box plots, histograms and scatter plots are."),
    7: ("a", "Observations of one variable recorded over time, and their analysis, are a time series (time series analysis)."),
    9: ("a", "In a negatively (left) skewed distribution mean < median < mode: 5 < 6 < 7."),
    10: ("b", "The median is a robust (resistant) statistic - it is hardly affected by outliers; the mean and standard deviation are not robust."),
    11: ("a", "All probabilities lie between 0 and 1, so the statement that they are NOT between 0 and 1 is false; b, c and d are true axioms/ properties."),
    12: ("c", "χ² = Σ(O - E)²/E = 70.73/13.59 + 26.32/34.13 + 8.24/34.13 + 2.53/13.59 = 5.20 + 0.77 + 0.24 + 0.19 = 6.40."),
    14: ("a", "For positive values that are not all equal, AM > GM > HM (AM ≥ GM ≥ HM in general)."),
    15: ("c", "Negative (left) skew: the long left tail pulls the mean below the median, and the median lies below the mode: mean < median < mode."),
    16: ("a", "Each dataset has mean 6, but the sums of squared deviations are 50 (dataset 1), 64 (dataset 2) and 262 (dataset 3); dataset 3 also has the largest range (19), so it is the most variable."),
    18: ("b", "The mean of the sampling distribution of the sample mean always equals the population mean (the sample mean is unbiased), whatever the shape of the population."),
    19: ("d", "Stratified sampling is a random (probability) method; quota, judgement and convenience sampling are non-random."),
    21: ("a", "Confidence interval = point estimate ± margin of error = 8 ± 5, i.e. 3 to 13."),
    22: ("b", "Confidence interval = point estimate ± margin of error."),
    23: ("c", "In a stem-and-leaf display the stem is the leading digit(s) and the leaf the trailing digit."),
    24: ("a", "A cumulative frequency curve is called an ogive."),
    25: ("d", "Events that cannot occur together are mutually exclusive: P(A and B) = 0."),
    26: ("d", "P(T or H) = P(T) + P(H) - P(T and H) = 0.6 + 0.7 - 0.4 = 0.9."),
    27: ("d", "Data on nominal or ordinal scales are analysed with non-parametric (distribution-free) methods."),
    28: ("d", "Sum = n x mean = 30 x 15 = 450."),
    30: ("b", "The mean of a binomial distribution is µ = np (variance npq)."),
}
FIX = {
    3: {"opts": ["Big data refers to sets of data that are far too massive to handle with traditional hardware.",
                 "Big data is so big in size that statisticians or analysts can’t even process, analyse and cannot apply any forecasting techniques.",
                 "Big data is gathered on a massive scale by search engines such as Google and social media sites like Facebook and Twitter.",
                 "The three characteristics of big data that distinguish it from other types of data are volume, velocity and variety."]},
    12: {"stem": """The table shows the observed and expected returns of a company.
Returns: -15% to -5% | -5% to +5% | +5% to +15% | +15% to +25%
Observed frequency: 22 | 29 | 37 | 12
Expected frequency: 13.59 | 34.13 | 34.13 | 13.59
What is the test statistic if the returns of the company above follow the χ² (chi-square) distribution?"""},
    14: {"opts": ["AM > GM > HM", "AM > GM < HM", "AM < GM > HM", "AM = GM = HM"]},
    15: {"opts": ["Mean < Median > Mode", "Mean > Median > Mode", "Mean < Median < Mode", "Mean = Median = Mode"]},
    16: {"stem": "The bar graph shows three datasets of four values each: Dataset 1 = 3, 4, 5, 12; Dataset 2 = 2, 2, 10, 10; Dataset 3 = 1, 1, 2, 20. Based on the information provided in the bar graph, which of the following is TRUE?",
         "image": "/papers/me/tech3-stat-2021-bar-datasets.png"},
    22: {"opts": ["Point estimate x margin of error", "Point estimate ± margin of error", "Point estimate - margin of error", "Point estimate + margin of error"]},
    30: {"opts": ["µ = p + q", "µ = np", "µ = pq", "µ = nq"]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which of the following is a NON-SAMPLING error rather than a sampling error?", ["Selected households refusing to answer the survey (non-response)", "Chance differences between the sample and the population", "A larger standard error because the sample is small", "Different estimates from two random samples of the same population"], "a",
            "Non-response, poor questionnaires, interviewer and processing errors are non-sampling errors (they bias results even in a census); the other options describe random sampling error, which falls as n increases."),
    new_mcq(2, T, "A scatter plot of fertiliser use (kg) against maize yield for 40 farms shows the points rising from lower left to upper right and lying close to a straight line; the correlation coefficient is r = 0.92. How do you interpret the relationship?", ["Strong positive linear relationship", "Weak negative linear relationship", "Moderate positive linear relationship", "No relationship"], "a",
            "r = 0.92 is close to +1: a strong positive linear relationship (higher fertiliser use goes with higher yield), though correlation alone does not prove causation."),
    new_mcq(3, T, "In a chi-square goodness-of-fit test with 6 categories, the expected frequencies come from a Poisson distribution whose mean was estimated from the sample. How many degrees of freedom does the test have?", ["4", "5", "6", "3"], "a",
            "df = k - 1 - m = 6 - 1 - 1 = 4, where m = 1 parameter (the Poisson mean) was estimated from the data."),
    new_mcq(4, T, "Monthly sales of product X have a mean of Nu 50,000 and a standard deviation of Nu 4,650 (CV = 9.3%); sales of product Y have a mean of Nu 80,000 and a standard deviation of Nu 7,120 (CV = 8.9%). Which statement is correct?", ["Sales of X are relatively more variable (less consistent) than sales of Y", "Sales of Y are relatively more variable than sales of X", "The CV shows that X has higher average sales than Y", "Both products are equally consistent"], "a",
            "CV = SD/mean x 100 compares relative variability: 9.3% > 8.9%, so X's sales are slightly less consistent; the CV says nothing about which product sells more."),
    new_mcq(5, T, "Independent random samples are drawn: 8 observations from population A (σ = 3) and 7 observations from population B (σ = 5). What is the standard error of the difference between the sample means, x̄A - x̄B?", ["About 2.17", "About 4.70", "About 2.95", "About 1.51"], "a",
            "SE = √(σA²/nA + σB²/nB) = √(9/8 + 25/7) = √(1.125 + 3.571) = √4.696 ≈ 2.17 (4.70 is the variance, not the standard error)."),
    new_mcq(6, T, "For two positive numbers, the arithmetic mean is 25 and the harmonic mean is 16. What is their geometric mean?", ["20", "20.5", "41", "9"], "a",
            "For two positive numbers GM² = AM x HM = 25 x 16 = 400, so GM = 20 (the numbers are 40 and 10); note AM ≥ GM ≥ HM."),
]

DATA = """The following data are the semester tuition charges ('000 Nu) for a sample of private colleges in the country, by region:
West ('000 Nu): 10, 11, 12, 10, 12
Central ('000 Nu): 8, 9, 10, 8
East ('000 Nu): 7, 8, 6, 7, 6
Can we conclude, at the 0.05 significance level, that there is a difference in the mean tuition charges by region? (One-way ANOVA; use the F table printed with the paper.)"""
Q += [
    saq(1, T, f"""{DATA}
Using the information provided above, answer the following:
a) State the null and alternative hypotheses. (3 marks)
b) What is the decision rule? (2 marks)""",
        [("a) H0: µWest = µCentral = µEast (mean tuition charges are equal in all three regions); H1: not all three means are equal (at least one differs)", 3),
         ("b) df = (k - 1, n - k) = (2, 11); critical F(0.05; 2, 11) = 3.98; reject H0 if calculated F > 3.98, otherwise do not reject", 2)],
        """a) Null hypothesis H0: µ1 = µ2 = µ3 - the mean semester tuition charges of private colleges are the same in the West, Central and East regions.
Alternative hypothesis H1: not all the population means are equal - at least one region's mean tuition charge differs from the others. (H1 is NOT 'all three are different'.)
b) There are k = 3 regions and n = 14 colleges, so the F statistic has k - 1 = 2 numerator and n - k = 11 denominator degrees of freedom. From the F table at α = 0.05, F(2, 11) = 3.98. Decision rule: reject H0 if the calculated F is greater than 3.98; otherwise do not reject H0."""),
    saq(2, T, f"""{DATA}
Using the information provided above, calculate the group means and the between-group (treatment), within-group (error) and total sums of squares needed for the ANOVA table.""",
        [("Group totals and means: West 55, mean 11 (n = 5); Central 35, mean 8.75 (n = 4); East 34, mean 6.8 (n = 5); grand total 124, n = 14, grand mean 8.857", 1),
         ("Total SS = Σx² - (Σx)²/n = 1152 - 15376/14 = 1152 - 1098.29 = 53.71", 1.5),
         ("Between SS = Σ(Ti²/ni) - CF = 605 + 306.25 + 231.2 - 1098.29 = 44.16", 1.5),
         ("Within SS = Total - Between = 53.71 - 44.16 = 9.55 (check: 4 + 2.75 + 2.8)", 1)],
        """Group totals and means: West: total 55, n = 5, mean 11.0; Central: total 35, n = 4, mean 8.75; East: total 34, n = 5, mean 6.8. Grand total = 124, n = 14, grand mean = 124/14 = 8.857.
Correction factor CF = (Σx)²/n = 124²/14 = 15376/14 = 1098.29.
Σx² = (100 + 121 + 144 + 100 + 144) + (64 + 81 + 100 + 64) + (49 + 64 + 36 + 49 + 36) = 609 + 309 + 234 = 1152.
Total SS = Σx² - CF = 1152 - 1098.29 = 53.71.
Between-group (treatment) SS = Σ(Ti²/ni) - CF = 55²/5 + 35²/4 + 34²/5 - 1098.29 = 605 + 306.25 + 231.20 - 1098.29 = 44.16.
Within-group (error) SS = Total SS - Between SS = 53.71 - 44.16 = 9.55.
Check directly: West deviations from 11 give 1 + 0 + 1 + 1 + 1 = 4; Central deviations from 8.75 give 0.5625 + 0.0625 + 1.5625 + 0.5625 = 2.75; East deviations from 6.8 give 0.04 + 1.44 + 0.64 + 0.04 + 0.64 = 2.8; total 4 + 2.75 + 2.8 = 9.55."""),
    saq(3, T, f"""{DATA}
Using the information provided above, develop the ANOVA table (source of variation, sum of squares, degrees of freedom and mean square). The sums of squares are: between groups 44.16, within groups 9.55, total 53.71.""",
        [("Degrees of freedom: between k - 1 = 2, within n - k = 11, total n - 1 = 13", 2),
         ("Mean squares: MSB = 44.16/2 = 22.08; MSW = 9.55/11 = 0.868", 2),
         ("Table laid out correctly (source, SS, df, MS, F column) with total row", 1)],
        """ANOVA table:
Source of variation | Sum of squares | df | Mean square | F
Between groups (regions) | 44.16 | 3 - 1 = 2 | 44.16/2 = 22.08 | 22.08/0.868 = 25.43
Within groups (error) | 9.55 | 14 - 3 = 11 | 9.55/11 = 0.868 |
Total | 53.71 | 14 - 1 = 13 | |
The degrees of freedom add up (2 + 11 = 13) and so do the sums of squares (44.16 + 9.55 = 53.71)."""),
    saq(4, T, f"""{DATA}
The ANOVA gives: between-groups SS = 44.16 (df 2), within-groups SS = 9.55 (df 11).
a) What is the value of the test statistic? (2 marks)
b) What is the decision regarding the null hypothesis, and what do you conclude? (3 marks)""",
        [("a) F = MSB/MSW = 22.08/0.868 ≈ 25.4 with (2, 11) df", 2),
         ("b) 25.4 > critical F 3.98 (p < 0.001), so reject H0; conclude that mean tuition charges differ by region (West highest, about Nu 11,000; East lowest, about Nu 6,800); a post-hoc test (e.g. Tukey) would show which pairs differ", 3)],
        """a) MSB = 44.16/2 = 22.08 and MSW = 9.55/11 = 0.868, so the test statistic F = MSB/MSW = 22.08/0.868 ≈ 25.4, with 2 and 11 degrees of freedom.
b) The calculated F (25.4) is far greater than the critical value F(0.05; 2, 11) = 3.98 (p-value < 0.001), so we reject the null hypothesis. At the 0.05 significance level there is enough evidence to conclude that the mean semester tuition charges of private colleges differ by region: the sample means are about Nu 11,000 in the West, Nu 8,750 in Central and Nu 6,800 in the East. ANOVA only shows that at least one mean differs; a post-hoc test such as Tukey's HSD would identify which pairs of regions differ."""),
]

C1 = """CASE I
A business owner wants to review the relationship between the advertising expenses and sales revenue. The table below shows the information on sales and advertising expense for the last four months.
Month | Advertising expenses (million Nu) | Sales revenue (million Nu)
July | 2 | 7
August | 1 | 3
September | 3 | 8
October | 4 | 10
Using the information provided in the above table, answer the following questions:"""
C2 = """CASE II
Using the Bhutan Living Standard Survey 2017 data, a researcher wants to study household expenses for energy using the factors like mean household size (hsize) and per capita expense on rent (rent_p). The output of the analysis (STATA) is as follows:
Source | SS | df | MS
Model | 1.0291e+09 | 2 | 514531116
Residual | 9.8897e+09 | 11,657 | 848387.41
Total | 1.0919e+10 | 11,659 | 936505.213
Number of obs = 11,660; F(2, 11657) = 606.48; Prob > F = 0.0000; R-squared = 0.0942; Adj R-squared = 0.0941; Root MSE = 921.08
energy_exp | Coef. | Std. Err. | t | P>|t| | [95% Conf. Interval]
hsize | 82.53735 | 4.636933 | 17.80 | 0.000 | 73.44819 to 91.62652
rent_p | .1873001 | .0055635 | 33.67 | 0.000 | .1763948 to .1982054
_cons | 177.2497 | 23.28338 | 7.61 | 0.000 | 131.6104 to 222.889
Using the information provided in the table above, answer all the questions:"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("stat2021", 1, T, C1, items=[
    it("1. Which variable is dependent and independent variables?", 5,
       [("Dependent (response, Y): sales revenue", 2), ("Independent (explanatory, X): advertising expenses", 2), ("Reason: the owner wants to know how sales respond to advertising - advertising is controlled and is expected to influence sales", 1)],
       """The dependent (response) variable Y is sales revenue (million Nu), and the independent (explanatory) variable X is advertising expenses (million Nu). The business owner controls how much is spent on advertising and wants to know how sales revenue responds to it, so sales depend on advertising and not the other way round."""),
    it("2. Determine the coefficient of correlation.", 20,
       [("Working table: X = 2, 1, 3, 4; Y = 7, 3, 8, 10; XY = 14, 3, 24, 40; X² = 4, 1, 9, 16; Y² = 49, 9, 64, 100", 6),
        ("Sums: n = 4, ΣX = 10, ΣY = 28, ΣXY = 81, ΣX² = 30, ΣY² = 222", 4),
        ("Formula: r = [nΣXY - ΣXΣY] / √{[nΣX² - (ΣX)²][nΣY² - (ΣY)²]}", 3),
        ("Substitution: numerator 4(81) - 10(28) = 44; denominator √[(120 - 100)(888 - 784)] = √(20 x 104) = √2080 = 45.61", 5),
        ("r = 44/45.61 ≈ 0.965", 2)],
       """Working table:
Month | X (advertising) | Y (sales) | XY | X² | Y²
July | 2 | 7 | 14 | 4 | 49
August | 1 | 3 | 3 | 1 | 9
September | 3 | 8 | 24 | 9 | 64
October | 4 | 10 | 40 | 16 | 100
Total | ΣX = 10 | ΣY = 28 | ΣXY = 81 | ΣX² = 30 | ΣY² = 222
Pearson's coefficient of correlation:
r = [nΣXY - ΣXΣY] / √{[nΣX² - (ΣX)²][nΣY² - (ΣY)²]}
Numerator = 4 x 81 - 10 x 28 = 324 - 280 = 44.
Denominator = √[(4 x 30 - 10²)(4 x 222 - 28²)] = √[(120 - 100)(888 - 784)] = √(20 x 104) = √2080 = 45.61.
r = 44/45.61 = 0.965 (to 3 decimal places).
(Check with deviations: Sxy = 81 - 10 x 28/4 = 11, Sxx = 30 - 100/4 = 5, Syy = 222 - 784/4 = 26; r = 11/√(5 x 26) = 11/11.40 = 0.965.)"""),
    it("3. Interpret the strength of the correlation coefficient.", 10,
       [("r = 0.965 is close to +1: very strong positive linear relationship", 3), ("Meaning: months with higher advertising expenses had higher sales revenue; points lie close to an upward line", 3),
        ("Significance: t = r√(n - 2)/√(1 - r²) = 5.19 > t(0.025, 2) = 4.303, significant at 5% (but only 4 observations)", 2),
        ("Caution: correlation is not causation; only 4 months, other factors (season, price, festivals), outliers can change r", 2)],
       """r = 0.965 is very close to +1, so there is a very strong positive linear relationship between advertising expenses and sales revenue (usual guide: 0.0-0.3 weak, 0.3-0.7 moderate, above 0.7 strong). In months when the business spent more on advertising, sales revenue was higher, and the four points lie close to an upward-sloping straight line (fitted line: sales = 1.5 + 2.2 x advertising).
Is it significant? t = r√(n - 2)/√(1 - r²) = 0.965 x √2/√(1 - 0.931) = 1.364/0.263 = 5.19, which is greater than the critical t(0.025, 2 df) = 4.303, so the correlation is significant at the 5% level.
Cautions: (1) the result rests on only four months, so it is not very reliable - one unusual month could change it a lot; (2) correlation does not prove that advertising causes the higher sales - seasons, festivals, prices or competitors may also matter; (3) r measures only a linear relationship."""),
    it("4. Determine the coefficient of determination and interpret.", 15,
       [("Coefficient of determination = r² = 0.965² = 121/130 ≈ 0.931 (93.1%)", 6),
        ("Interpretation: about 93% of the variation in sales revenue is explained by (linearly associated with) variation in advertising expenses", 5),
        ("Remaining about 7% due to other factors/ random variation; high explanatory power but small sample; r² does not prove causation", 4)],
       """Coefficient of determination r² = (0.965)² = 0.931. (Exactly: r² = Sxy²/(Sxx Syy) = 11²/(5 x 26) = 121/130 = 0.931.)
Interpretation: about 93% of the variation (variability) in monthly sales revenue is explained by the linear relationship with advertising expenses - for example by the regression line sales = 1.5 + 2.2 x advertising (each additional Nu 1 million of advertising is associated with about Nu 2.2 million more sales). Only about 7% of the variation is left to other factors (price, season, competition) and random variation.
So advertising expense is a very good predictor of sales in these data. However, with only four months the estimate is not very reliable, and a high r² shows a strong association, not that advertising alone causes the sales; the owner should collect more months of data before making big decisions."""),
])
Q += case("stat2021", 2, T, C2, items=[
    it("1. Which variable is dependent and independent variables? Determine the regression equation and discuss the regression coefficients. What does it indicate if some coefficients are positive and some coefficients are negative?", 20,
       [("Dependent: household energy expense (energy_exp); independent: household size (hsize) and per capita rent expense (rent_p)", 4),
        ("Regression equation: energy_exp = 177.25 + 82.54 hsize + 0.1873 rent_p", 5),
        ("hsize: holding rent constant, each additional household member is associated with about Nu 82.5 more energy expense (95% CI 73.4-91.6), t = 17.8, p < 0.001", 4),
        ("rent_p: holding household size constant, each Nu 1 more per capita rent is associated with about Nu 0.19 more energy expense (Nu 187 per Nu 1,000), t = 33.7, p < 0.001; both significant; model F = 606.5, p < 0.001", 4),
        ("Signs: positive coefficient - Y rises as X rises (direct relationship); negative - Y falls as X rises (inverse), holding other variables constant; here both positive", 3)],
       """Variables: the dependent (response) variable is household expense on energy (energy_exp). The independent (explanatory) variables are household size (hsize) and per capita expense on rent (rent_p).
Regression equation: predicted energy_exp = 177.2497 + 82.53735 x hsize + 0.1873001 x rent_p, i.e. about energy_exp = 177.25 + 82.54 hsize + 0.187 rent_p.
Regression coefficients:
- hsize (82.54): holding rent constant, each additional household member is associated with an increase of about Nu 82.5 in energy expense (95% CI 73.4 to 91.6). t = 17.80, p < 0.001, so it is highly significant - larger households use more cooking fuel, lighting and heating.
- rent_p (0.1873): holding household size constant, each additional Nu 1 of per capita rent is associated with about Nu 0.19 more energy expense (about Nu 187 for every Nu 1,000 of rent; 95% CI 0.176 to 0.198). t = 33.67, p < 0.001, highly significant - rent is a proxy for income, urban living and dwelling quality, so households paying more rent spend more on electricity and fuel.
- The whole model is significant (F(2, 11657) = 606.48, p < 0.001).
Signs of coefficients: a positive coefficient means the dependent variable rises when that explanatory variable rises (a direct relationship), other variables held constant; a negative coefficient means the dependent variable falls when that variable rises (an inverse relationship). A model with some positive and some negative coefficients shows that some factors push energy expense up while others pull it down. In this model both slope coefficients are positive, so both larger households and higher per capita rent go with higher energy expenses."""),
    it("2. What is the intercept value and what does it say in the model above?", 10,
       [("Intercept (_cons) = 177.25 (SE 23.28, t = 7.61, p < 0.001, 95% CI 131.6-222.9)", 4),
        ("Meaning: predicted energy expense when hsize = 0 and rent_p = 0, about Nu 177 - a baseline/ fixed level of energy spending", 4),
        ("Caution: a household of size 0 is impossible, so the intercept is an extrapolation and mainly anchors the regression plane (meaningful only as baseline for zero-rent households)", 2)],
       """The intercept (_cons) is 177.2497 (standard error 23.28, t = 7.61, p < 0.001; 95% CI 131.6 to 222.9).
It is the predicted household energy expense when both explanatory variables are zero - household size 0 and per capita rent 0 - i.e. about Nu 177 (in the same units as energy_exp). It can be read as a baseline or fixed part of energy spending that does not depend on household size or rent (for example a minimum electricity or fuel bill).
However, a household with zero members does not exist, so the intercept is an extrapolation outside the data and has little practical meaning on its own; its main role is to position the regression plane correctly. (Zero rent is realistic - many households, especially rural ones, own their house - but household size can never be zero.)"""),
    it("3. What is the estimated expense for energy at home if the mean household size is four persons and the per capita expense on rent is Nu 10,000 per month?", 10,
       [("Substitution: energy_exp = 177.2497 + 82.53735 x 4 + 0.1873001 x 10,000", 4),
        ("= 177.25 + 330.15 + 1873.00", 3), ("≈ Nu 2,380 (in the units of energy_exp)", 3)],
       """Using the fitted equation with hsize = 4 and rent_p = 10,000:
energy_exp = 177.2497 + 82.53735 x 4 + 0.1873001 x 10,000
= 177.2497 + 330.1494 + 1873.0010
= 2380.40.
The estimated household expense on energy is about Nu 2,380 (in the same time unit as energy_exp in the survey data). Note that Nu 10,000 per capita per month is a high rent, probably near the upper end of the data, so the prediction should be used with caution (possible extrapolation), especially given the low R² of the model."""),
    it("4. Do you think that the model is rightly specified? What could be some other potential factors for explaining household energy consumption? Explain about three other factors in real life that determine the household energy expenses.", 10,
       [("Not well specified: R² = 0.094 - only about 9% of variation explained; important variables omitted (omitted variable bias); possible non-linearity/ heteroscedasticity (Root MSE 921 large); significant coefficients due to large n", 4),
        ("Three other factors explained (2 each), e.g. household income/ consumption, urban/ rural location and access to grid electricity, climate/ altitude (heating needs), type of fuel (electricity, LPG, firewood, kerosene), number and type of appliances, dwelling size/ type, electricity tariff (free lifeline units), education/ occupation of head", 6)],
       """The model is probably NOT well specified. Although both coefficients are highly significant (which is easy with 11,660 observations), R-squared is only 0.0942: household size and per capita rent explain only about 9% of the variation in energy expenses, and the typical prediction error (Root MSE about Nu 921) is large. Important explanatory variables are missing, which can bias the included coefficients (omitted variable bias); the relationship may also be non-linear (e.g. rent or income in logs) and the error variance may differ across households (heteroscedasticity).
Other factors that determine household energy expenses:
1. Household income or total consumption expenditure - richer households own more appliances (refrigerators, heaters, rice cookers, televisions) and use more electricity and LPG.
2. Location (urban/ rural, dzongkhag) and access to grid electricity - urban households pay for electricity and LPG, while many rural households use collected firewood that costs little money, so their cash energy expenses are low.
3. Climate and altitude - households in cold, high-altitude areas need much more energy for space heating in winter (bukhari, electric heaters).
Other factors: type of fuel used for cooking and heating, dwelling size and type, number of rooms, the electricity tariff structure (e.g. subsidised low-consumption blocks), and the education and occupation of the household head. Adding such variables (and dummy variables for region) would improve the model."""),
])
for q in Q:
    if q["key"].startswith("C2"): q["image"] = "/papers/me/tech3-stat-2021-stata-regression.png"
PATTERN = STANDARD

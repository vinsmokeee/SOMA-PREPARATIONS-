"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2010 - real paper (RCSC PDF; exam held 24 November 2010;
the cover reads 'Subject Specialization Paper for Statistical Group'). The PDF has a text layer; the formulas of MCQ 4 (page 2,
pictures in the PDF), the x-bar of MCQ 21 and the STATA regression table (page 7) were read from the page images. All 7 pages are
present (instructions; MCQs pages 2-6; short answers pages 6-7; cases page 7).
Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5, Case 1 or 2 x 50, so it is
ADDED to the pattern. (The cover misprints Part b as '4 short answer questions of 3 marks each (30 marks)'; page 6 prints 'Four
short questions of five marks each (20 marks)', which is used.)
Re-layout: each case was printed as ONE 50-mark question. Case 1 (infant and child mortality survey) is split into its four
printed parts (a) sampling methodology 15, (b) questionnaire design 12, (c) planning the survey 10, (d) tabulation and analysis
plans 13 = 50. Case 2 (STATA regression output with blanks a-k) is split into five questions: blanks (a)-(c) 9, (d)-(e) 8,
(f)-(g) with interpretation 12, (h)-(i) 9, (j)-(k) 12 = 50. Short answers 2 and 3 lettered: 3 a) 2 + b) 3; 1, 2 and 4 are single
5-mark questions.
Tidy-ups: MCQ 4 options typed as √(n(1 - p)), √(p(1 - p)), √(np), √(np(1 - p)); MCQ 5 option c printed '112' typed '1/2'
(a lost slash; it is a wrong option either way); MCQ 10 'µ=l and σ=0' typed with the digit 1; MCQ 21 'P( < 33)' typed P(x̄ < 33);
short answer 2 printed 'a random sample of 16 private school teachers ... true mean salary for public school teachers for the
given state' -> 'private school teachers in the Dzongkhag' throughout; Case 1 'conduct a detailed to study find out' -> 'conduct a
detailed study to find out the survival chances'.
Keys and answers worked out by calculation: MCQ 1 P(X ≤ 1) = 0.9^10 + 10(0.1)(0.9^9) = 0.3487 + 0.3874 = 0.736; MCQ 2
C(15,7)(0.25^7)(0.75^8) = 0.039; MCQ 5 C(5,2)/32 = 5/16; MCQ 6 z = (18 - 15)/3 = 1 -> 0.8413; MCQ 9 0.1587 + 0.0228 = 0.1815;
MCQ 14 z = (10 - 6)/2 = 2 -> 0.9772; MCQ 21 SE = 15/7 = 2.143, z = -1.40 -> 0.0808. Short answer 2: t(15, 0.005) = 2.947,
SE = 1000/4 = 250, 99% CI = 33,000 ± 736.7 = Nu 32,263 to Nu 33,737. Case 2: (a) Model SS = 19507.5 - 9963.77926 = 9543.72;
(b) 4; (c) 195; (d) MS = 2385.93; (e) 51.10; (f) F = 46.69; (g) R² = 0.49 (0.4892; check: adj. R² = 1 - 0.5108 x 199/195 = 0.4788
as printed; Root MSE² = 51.10 as printed); (h) t = 0.3893102/0.0741243 = 5.25; (i) P = 0.000; (j), (k) 0.3893102 ± 1.972 x
0.0741243 = 0.24 to 0.54 (t(195, 0.025) = 1.972). Computed with scipy.
Judgement notes: MCQ 30 key d (sex is a categorical variable, so a correlation with it makes no sense - the standard textbook
answer); MCQ 18 key a (if the population is normal, x̄ is exactly normal for any n); MCQ 11 key d (z-scores always sum to 0).
Replaced by new MCQs (marked new): 22 ('the confidence level will be' with options 2 percent, 2.29, 98 percent, 2.39 - the item
clearly meant the critical value, which is z = 2.33, not among the options; as printed it is trivial) -> N1 (critical z for a
98% interval); 26 (ice cream sales and drownings: 'confounding factor' and 'common cause' (hot weather) are both defensible) ->
N2 (systematic sampling).
Repeats (recorded as 2010 appearances, dropped, not padded): MCQ 3 ('Which of the following is not a property of a binomial
experiment?' - live Statistics stem word for word, same idea); MCQ 23 (confidence level changed from 98 to 95 percent, the
interval will decrease = live 2013 MCQ 'If we change the confidence level from 97 percent to 96 percent ...', the same item with
other numbers and the same answer). Kept although similar: MCQ 6 and 14 (normal probabilities - live
items use other numbers and ask a z-score); MCQ 21 (live 'normal distribution has a mean of 36 ... standard deviation' is a
different calculation); MCQ 28 (hypotheses for waiting time; live waiting-time item is a box plot); Case 1 question 4 (tabulation and analysis plans - the live 2013 part belongs to a different
survey, the MPI case); Case 2 (the same STATA
'hsb2' school data are live as a CORRELATION table and a summarize output; this regression ANOVA table with blanks is a different
question). Part I loads 26 real + 2 new = 28 MCQs.
No figures (the regression table is typed into the case text).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2010, batch 1"
GROUP_TAG = "stat2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Statistics", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

_M = [
    (1, "A statistics instructor (with at least 20 years' experience teaching the same course) has established that 10 percent of all the students who take his course receive a failing grade. If 10 students have enrolled for his course next semester, the probability that at most one of these students will fail is", ["0.387", "0.1", "0.651", "0.736"]),
    (2, "A multiple-choice examination has 15 questions. Each question has four possible answers, of which only one is correct. The probability that, by just guessing, a student will get exactly 7 correct is", ["0.039", "0.727", "0.273", "0.561"]),
    (4, "If n is the number of trials and p is the probability of success for a binomial experiment, the standard deviation of the resulting binomial distribution is", ["√(n(1 - p))", "√(p(1 - p))", "√(np)", "√(np(1 - p))"]),
    (5, "If a fair coin is tossed 5 times and the number of tails is observed, the probability that exactly 2 tails are observed is", ["2/5", "5/16", "1/2", "15/64"]),
    (6, "If X is a normal random variable with a mean of 15 and a variance of 9, then P(X < 18) is", ["0.7486", "0.8413", "0.3413", "0.1587"]),
    (7, "The two z values such that the area bounded by them is equal to the middle 90 percent of the standard normal distribution are", ["±1.640", "±1.650", "±2.000", "±1.645"]),
    (8, "Which of the following does not apply to the normal distribution?", ["The normal curve is unimodal.", "The total probability under the curve is 1.", "The normal curve is symmetrical about its standard deviation.", "The mean, the median and the mode are all equal."]),
    (9, "If z is a standard normal random variable, then the probability that z > 1 or z < -2 is", ["0.1587", "0.0228", "0.8185", "0.1815"]),
    (10, "A standard normal distribution is a normal distribution with", ["µ = 1 and σ = 0", "µ = 0 and σ = 1", "Any mean and σ = 0", "Any mean and any standard deviation"]),
    (11, "For any z distribution, the sum of all the associated z scores will always be", ["Equal to 1", "Less than 1", "Greater than 1", "Equal to 0"]),
    (12, "If the z score associated with a given raw score is equal to 0, this implies that", ["The raw score equals 0.", "The raw score does not exist.", "The raw score is extremely large.", "The raw score is the same as the mean."]),
    (13, "Which of the following is not needed in computing the z score for a normal random variable?", ["The raw score", "The percentile rank of the raw score", "The standard deviation", "The mean score"]),
    (14, "If X is a normally distributed random variable with a mean of 6 and a variance of 4, then the probability that X is less than 10 is", ["0.8413", "0.9772", "0.3413", "0.4772"]),
    (15, "In a normal distribution, the distribution will be less spread out when", ["The mean of the raw scores is small.", "The median of the raw scores is small.", "The mode of the raw scores is small.", "The standard deviation of the raw scores is small."]),
    (16, "As the sample size increases,", ["The population mean decreases.", "The population standard deviation decreases.", "The standard deviation of the distribution of the sample means increases.", "The standard deviation of the distribution of the sample means decreases."]),
    (17, "The concept of a sampling distribution applies to", ["Only discrete probability distributions from which random samples are obtained", "Only continuous probability distributions from which random samples are obtained", "Only the normal probability distribution", "Any probability distribution from which random samples are obtained"]),
    (18, "When we consider sampling distributions, if the sampled population is normally distributed, then the distribution of the sample means", ["Will be exactly normally distributed.", "Will be approximately normally distributed.", "Will have a discrete distribution.", "Will be none of the above."]),
    (19, "The expected value of the sampling distribution of the sample mean is equal to", ["The standard deviation of the sampled population", "The mean of the sampled population", "The mean of the sample", "The population size"]),
    (20, "If repeated random samples of size 40 are taken from an infinite population, the distribution of sample means", ["Will always be normal because we do not know the distribution of the population.", "Will always be normal because the sample mean is always normal.", "Will always be normal because the population is infinite.", "Will be approximately normal because of the Central Limit Theorem."]),
    (21, "Samples of size 49 are drawn from a population with a mean of 36 and a standard deviation of 15. Then P(x̄ < 33) is", ["0.5808", "0.4192", "0.1608", "0.0808"]),
    (24, "Which of the following confidence intervals will be the widest?", ["90 percent", "95 percent", "80 percent", "98 percent"]),
    (25, "When determining the sample size for a confidence interval for the population mean µ, for a fixed maximum error of estimate and level of confidence, the sample size will", ["Increase when the population standard deviation is decreased.", "Increase when the population standard deviation is increased.", "Decrease when the population standard deviation is increased.", "Decrease and then increase when the population standard deviation is increased."]),
    (27, "What value of the population proportion p will maximise p(1 - p)?", ["0.50", "0.25", "0.75", "0.05"]),
    (28, "An advertising agency would like to create an advertisement for a fast food restaurant claiming that the average waiting time from ordering to receiving your order at the restaurant is less than 5 min. The agency measured the time from ordering to delivery of the order for 25 customers and found that the average time was 4.7 min with a standard deviation of 0.6 min. The appropriate set of hypotheses to be tested is",
     ["H0: µ ≤ 4.7 vs. H1: µ > 4.7", "H0: µ ≥ 4.7 vs. H1: µ < 4.7", "H0: µ ≥ 5 vs. H1: µ < 5", "H0: µ ≤ 5 vs. H1: µ > 5"]),
    (29, "In hypothesis testing, β is the probability of committing a Type II error. The power of the test, 1 - β, is then", ["The probability of rejecting H0 when H1 is true", "The probability of failing to reject H0 when H1 is true", "The probability of failing to reject H0 when H0 is true", "The probability of rejecting H0 when H0 is true"]),
    (30, "A study found a correlation of r = -0.61 between the sex of a worker and his or her income. You conclude that", ["Women earn more than men on average.", "Women earn less than men on average.", "An arithmetic mistake was made; this is not a possible value of r.", "This is nonsense because r makes no sense here."]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("d", "Binomial n = 10, p = 0.1: P(X ≤ 1) = 0.9^10 + 10(0.1)(0.9^9) = 0.3487 + 0.3874 = 0.736."),
    2: ("a", "Binomial n = 15, p = 0.25: P(X = 7) = C(15,7)(0.25)^7(0.75)^8 = 6435 x 0.0000610 x 0.1001 ≈ 0.039."),
    4: ("d", "A binomial variable has variance np(1 - p), so its standard deviation is √(np(1 - p))."),
    5: ("b", "P(2 tails) = C(5,2)(1/2)^5 = 10/32 = 5/16."),
    6: ("b", "σ = √9 = 3; z = (18 - 15)/3 = 1; P(Z < 1) = 0.8413."),
    7: ("d", "The middle 90% leaves 5% in each tail; the z value with 0.95 below it is 1.645, so the bounds are ±1.645."),
    8: ("c", "The normal curve is symmetrical about its MEAN, not about its standard deviation; the other statements are true."),
    9: ("d", "P(z > 1) + P(z < -2) = 0.1587 + 0.0228 = 0.1815."),
    10: ("b", "The standard normal distribution has mean 0 and standard deviation 1."),
    11: ("d", "z-scores are deviations from the mean in SD units, and deviations from the mean always sum to zero."),
    12: ("d", "z = (x - µ)/σ = 0 only when x = µ: the raw score equals the mean."),
    13: ("b", "z = (raw score - mean)/standard deviation; the percentile rank is not needed (it is found from z)."),
    14: ("b", "σ = 2; z = (10 - 6)/2 = 2; P(Z < 2) = 0.9772."),
    15: ("d", "Spread is measured by the standard deviation; a smaller SD gives a narrower, taller curve."),
    16: ("d", "The standard error σ/√n of the sample means falls as n increases; population values do not change."),
    17: ("d", "A sampling distribution can be formed for samples from any population distribution, discrete or continuous."),
    18: ("a", "If the population is normal, the sample mean is exactly normal for every sample size."),
    19: ("b", "E(x̄) = µ: the sample mean is an unbiased estimator of the population mean."),
    20: ("d", "With n = 40 (≥ 30) the Central Limit Theorem makes the distribution of x̄ approximately normal whatever the population shape."),
    21: ("d", "SE = 15/√49 = 2.143; z = (33 - 36)/2.143 = -1.40; P(Z < -1.40) = 0.0808."),
    24: ("d", "The higher the confidence level, the larger the critical value and the wider the interval: 98% is widest."),
    25: ("b", "n = (zσ/E)²: for fixed E and confidence, n grows as σ grows."),
    27: ("a", "p(1 - p) = p - p² is largest where its derivative 1 - 2p = 0, i.e. p = 0.5 (value 0.25)."),
    28: ("c", "The claim to be supported (mean below 5 min) is the alternative: H0: µ ≥ 5 vs H1: µ < 5. Hypotheses are about the population value 5, not the sample mean 4.7."),
    29: ("a", "Power = 1 - β = P(reject H0 | H1 true): the chance of detecting a real effect."),
    30: ("d", "Sex is a categorical variable, so a correlation coefficient between sex and income has no meaning (compare mean incomes instead)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The critical value z(α/2) used to construct a 98 percent confidence interval for a population mean (σ known) is about",
            ["1.645", "1.96", "2.33", "2.58"], "c",
            "A 98% interval leaves 1% in each tail; the z value with 0.99 below it is 2.326 ≈ 2.33. (1.645 is for 90%, 1.96 for 95% and 2.58 for 99%.)"),
    new_mcq(2, T, "From a list of 1,000 households, an enumerator picks a random start between 1 and 20 and then takes every 20th household. This is",
            ["Systematic sampling", "Stratified sampling", "Cluster sampling", "Quota sampling"], "a",
            "Choosing every k-th unit (k = N/n = 1000/50 = 20) after a random start is systematic sampling."),
]

Q += [
    saq(1, T, "What are the properties of the chi-square distribution?",
        [("Definition: the distribution of the sum of squares of k independent standard normal variables, with k degrees of freedom", 1),
         ("Takes only non-negative values (0 to ∞); positively (right) skewed, becoming more symmetric and close to normal as df increases", 1.5),
         ("Mean = k (df) and variance = 2k; one parameter (df) - a different curve for each df", 1.5),
         ("Additive property (sum of independent chi-squares is chi-square with df added); used for goodness-of-fit, independence and variance tests", 1)],
        """The chi-square (χ²) distribution with k degrees of freedom is the distribution of the sum of the squares of k independent standard normal variables, χ² = Z1² + Z2² + ... + Zk². Its properties:
1. It has one parameter, the degrees of freedom k; there is a different curve for each k.
2. It takes only non-negative values, from 0 to infinity (it is a sum of squares).
3. It is positively (right) skewed; the skewness falls as k increases, and for large k (about 30 or more) it is approximately normal.
4. Mean = k and variance = 2k; the mode is at k - 2 for k ≥ 2.
5. Additive property: the sum of independent chi-square variables is chi-square with the degrees of freedom added.
6. (n - 1)s²/σ² follows χ² with n - 1 df for samples from a normal population.
Uses: tests of goodness of fit, tests of independence/ association in contingency tables, and tests and confidence intervals for a population variance."""),
    saq(2, T, "A random sample of 16 private school teachers in a particular Dzongkhag has a mean salary of Nu. 33,000 with a standard deviation of Nu. 1,000. Construct a 99 percent confidence interval estimate for the true mean salary of private school teachers in the Dzongkhag.",
        [("Small sample with σ unknown, so the t distribution with n - 1 = 15 df is used (assuming salaries are roughly normal)", 1),
         ("Standard error = s/√n = 1000/√16 = 250", 1),
         ("t(15, 0.005) = 2.947; margin = 2.947 x 250 = 736.7", 1.5),
         ("99% CI = 33,000 ± 736.7 = Nu. 32,263 to Nu. 33,737, with a correct interpretation", 1.5)],
        """n = 16, x̄ = 33,000, s = 1,000. Because the sample is small and the population standard deviation is unknown, use the t distribution with n - 1 = 15 degrees of freedom (assuming salaries are approximately normal).
Standard error = s/√n = 1,000/√16 = 1,000/4 = Nu. 250.
For 99% confidence, t(0.005, 15) = 2.947.
Margin of error = 2.947 x 250 = Nu. 736.75.
99% CI = 33,000 ± 736.75 = Nu. 32,263.25 to Nu. 33,736.75 (about Nu. 32,263 to Nu. 33,737).
Interpretation: we are 99% confident that the true mean salary of private school teachers in the Dzongkhag lies between about Nu. 32,263 and Nu. 33,737. (Using z = 2.576 instead of t gives 33,000 ± 644 = Nu. 32,356 to 33,644 - this method is less correct for n = 16.)"""),
    saq(3, T, """Answer the following on equity and inequality.
a) What is the difference between equity and equality? (2 marks)
b) How do we measure inequality? (3 marks)""",
        [("a) Equality: everyone receives the same share/ treatment; equity: fairness - resources or opportunities given according to need so that outcomes can be fair (with an example)", 2),
         ("b) Lorenz curve and Gini coefficient (0 = perfect equality, 1 = maximum inequality) explained", 1.5),
         ("b) Other measures: ratio of income/ consumption shares of top and bottom quintiles or deciles (e.g. S80/S20, Palma ratio), Theil index, coefficient of variation, range/ percentile ratios", 1.5)],
        """a) Equality means treating everyone the same - every person or group gets the same amount of a resource or the same treatment, regardless of need. Equity means fairness: resources and opportunities are distributed according to need so that people can reach fair outcomes. Example: giving every school the same grant is equality; giving remote schools with poorer facilities a larger grant so that their students have a fair chance is equity.
b) Inequality (e.g. of income or consumption) is measured by:
- The Lorenz curve: the cumulative share of income plotted against the cumulative share of the population (poorest first); the further it bows below the line of equality, the greater the inequality.
- The Gini coefficient: the area between the line of equality and the Lorenz curve divided by the whole area under the line of equality; it ranges from 0 (perfect equality) to 1 (one person has everything). Bhutan's Living Standards Survey reports a Gini for per capita consumption.
- Share ratios: e.g. the share of the richest 20% divided by that of the poorest 20% (quintile ratio S80/S20), or the Palma ratio (top 10% / bottom 40%).
- Other indices: Theil index (decomposable into within- and between-group parts), Atkinson index, coefficient of variation, percentile ratios such as P90/P10."""),
    saq(4, T, "A coin is tossed three times. What is the total number of all possible outcomes?",
        [("Multiplication (counting) rule: each toss has 2 outcomes, so 2 x 2 x 2 = 2³", 2),
         ("Sample space listed: HHH, HHT, HTH, THH, HTT, THT, TTH, TTT", 2),
         ("Answer: 8 possible outcomes", 1)],
        """Each toss has two possible outcomes (head H or tail T). By the multiplication (counting) principle, three tosses give 2 x 2 x 2 = 2³ = 8 outcomes.
Sample space: S = {HHH, HHT, HTH, THH, HTT, THT, TTH, TTT}.
Total number of possible outcomes = 8 (each with probability 1/8 for a fair coin; e.g. P(exactly two heads) = 3/8)."""),
]

C1 = """Case 1: Infant and child mortality survey
Infant and child mortality rates are becoming emerging issues in the developing world. You (as a statistician) have been assigned to conduct a detailed study to find out the survival chances of infants and children. Describe how you would proceed, giving a detailed methodology."""

C2 = """Case 2: Regression of science scores
Below is the STATA regression output for 200 high school students and their scores on various tests, including science, math, reading (read) and social studies (socst). The variable female is a dichotomous variable coded 1 if the student was female and 0 if male. Some statistics are missing and marked (a) to (k).

regress science math female socst read

Source   | SS          df     MS
Model    | (a)         (b)    (d)
Residual | 9963.77926  (c)    (e)
Total    | 19507.5     199    98.0276382

Number of obs = 200; F(4, 195) = (f); Prob > F = 0.0000; R-squared = (g); Adj R-squared = 0.4788; Root MSE = 7.1482

science | Coef.      Std. Err.  t      P>|t|  [95% Conf. Interval]
math    | .3893102   .0741243   (h)    (i)    (j)          (k)
female  | -2.009765  1.022717   -1.97  0.051  -4.026772    .0072428
socst   | .0498443   .062232    0.80   0.424  -.0728899    .1725784
read    | .3352998   .0727788   4.61   0.000  .1917651     .4788345
_cons   | 12.32529   3.193557   3.86   0.000  6.026943     18.62364

Calculate the missing statistics (to 2 decimal places), showing the steps of the calculations."""


def it(q, m, kp, mod): return (q, m, kp, mod)


Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Describe the sampling methodology you would use for the study.", 15,
       [("Objectives and indicators defined: infant (under 1), child (1-4) and under-five mortality rates, survival probabilities by age, differentials (place, wealth, mother's education) (2)", 2),
        ("Target population and units: households; women aged 15-49 with their birth histories (live births, survival, ages at death); sampling frame from the latest census enumeration areas (EAs) with household listing (3)", 3),
        ("Design: stratified (by Dzongkhag/ region and urban/ rural) two-stage cluster sample - EAs selected with probability proportional to size, then a fixed number of households by systematic sampling after a fresh listing (4)", 4),
        ("Sample size: based on the expected rate, desired precision, design effect and non-response, allocated to strata (with a worked example) (4)", 4),
        ("Sampling weights (inverse of selection probabilities, adjusted for non-response) and sampling errors/ confidence intervals (2)", 2)],
       """Objectives: estimate the infant mortality rate (deaths before age 1 per 1,000 live births), child mortality (ages 1-4) and under-five mortality, the probability of survival to each age, and their differences by region, urban/ rural residence, wealth, mother's education and other factors.
Population and units: all households in the country; within them, women aged 15-49 who report a full birth history (each live birth with date of birth, whether alive and, if dead, age at death). Mortality is estimated for the five or ten years before the survey (direct method, as in Demographic and Health Surveys).
Sampling frame: the enumeration areas (EAs) of the latest Population and Housing Census, with their household counts; households in selected EAs are freshly listed before selection.
Design: a stratified two-stage cluster sample. Strata: Dzongkhags (or regions) by urban/ rural. Stage 1: EAs selected in each stratum with probability proportional to size (number of households). Stage 2: a fixed number of households (e.g. 20-25) selected by systematic random sampling from the new listing. All eligible women in selected households are interviewed.
Sample size: infant deaths are relatively rare events, so a large sample is needed. Example: to estimate an IMR of about 30 per 1,000 with a relative error of 20% at 95% confidence, n = z²p(1 - p)/e² = 1.96² x 0.03 x 0.97/(0.006)² ≈ 3,100 births; with a design effect of 1.5 and 10% non-response this is about 5,200 births in the reference period, i.e. roughly 9,000-12,000 households depending on fertility - allocated to strata (with over-sampling of small strata if Dzongkhag estimates are needed).
Weights and errors: compute design weights (the inverse of the selection probabilities) adjusted for non-response; estimate standard errors and confidence intervals taking the clustering and stratification into account (e.g. Taylor linearisation or jackknife)."""),
    it("2. Explain how you would design the questionnaire.", 12,
       [("Separate household questionnaire (members, age, sex, education, assets, housing, water and sanitation - for wealth index) and woman's questionnaire (3)", 3),
        ("Full birth history: every live birth - sex, date of birth, single/ multiple birth, alive or dead, age at death in days/ months/ years; checks with the count of children ever born (3)", 3),
        ("Related modules: maternal background, antenatal care, place of delivery, birth weight, breastfeeding, immunisation, child illness, health-seeking (2)", 2),
        ("Good design: clear wording and skip patterns, coding, translation into Dzongkha and back-translation, consistency checks, pre-test/ pilot, CAPI tablets, consent and confidentiality (4)", 4)],
       """The questionnaire would follow international practice (as in the Demographic and Health Surveys and Multiple Indicator Cluster Surveys) and be adapted to Bhutan:
1. Household questionnaire: list of members with relationship, sex, age, education and residence; housing characteristics, drinking water, sanitation, cooking fuel and assets (for a wealth index); deaths in the household.
2. Woman's questionnaire (women 15-49): background (age, education, marital status, occupation); reproductive history - number of sons and daughters living at home, living elsewhere and who have died (children ever born), followed by a full birth history listing every live birth in order with sex, date of birth (month and year), single or multiple birth, whether still alive, current age, and age at death recorded in days if under one month, months if under two years and years otherwise; pregnancy outcomes.
3. Modules on factors affecting survival: antenatal care, place of delivery and attendant, birth weight and size, breastfeeding, immunisation, childhood illnesses and treatment, birth spacing.
Design principles: simple, unambiguous wording; pre-coded answers; clear skip instructions; consistency checks (e.g. children ever born = sum of the birth history); translation into Dzongkha (and other local languages) with back-translation; interviewer instructions on probing for dates using local events and calendars to reduce age heaping at 12 months; informed consent and confidentiality; preferably computer-assisted interviewing (CAPI) with built-in checks. The questionnaire is pre-tested in a pilot survey and revised."""),
    it("3. Explain how you would plan the survey.", 10,
       [("Organisation: steering/ technical committee, partners (NSB, Ministry of Health, UNICEF/ WHO), budget, timeline/ work plan (3)", 3),
        ("Preparatory work: approvals and ethics clearance, sampling and listing, questionnaire and manuals, pilot test (2)", 2),
        ("Field work: recruit and train interviewers and supervisors, teams and logistics (transport, remote areas, season), advocacy with local leaders, quality control (spot checks, re-interviews, field editing) (3)", 3),
        ("Data processing and reporting schedule, dissemination plan (2)", 2)],
       """1. Organisation: set up a steering committee (e.g. the National Statistics Bureau with the Ministry of Health and development partners) and a technical team; agree on objectives, budget, funding and a work plan (Gantt chart) covering preparation, field work, processing and reporting.
2. Preparation: obtain approval and research ethics clearance; prepare the sample design and household listing; finalise questionnaires, interviewer and supervisor manuals and the data entry/ CAPI program; conduct a pilot survey and revise.
3. Staff and training: recruit interviewers (female interviewers for the woman's questionnaire), supervisors and editors; train them for 2-3 weeks with classroom and field practice, and select the best.
4. Field work: form teams with a supervisor, plan routes and transport for each cluster considering terrain and weather (avoid monsoon and harvest seasons where possible), inform Dzongkhag and gewog administrations and local leaders, and make call-backs for absent respondents.
5. Quality control: field editing, spot checks and re-interviews by supervisors, monitoring of response rates and data quality indicators (age heaping, missing dates) through regular field visits and early data checks.
6. Data processing and reporting: data entry or CAPI transfer, editing and imputation rules, weighting, tabulation, preliminary report, final report and dissemination workshop, and archiving of anonymised data."""),
    it("4. Describe your tabulation and analysis plans.", 13,
       [("Direct estimation from birth histories: synthetic cohort life-table method - age-segment probabilities of dying combined into neonatal, post-neonatal, infant (1q0), child (4q1) and under-five (5q0) mortality for 0-4/ 5-9 years before the survey (4)", 4),
        ("Survival analysis: life tables and Kaplan-Meier survival curves of children; hazard (Cox) or logistic regression for risk factors, with hazard/ odds ratios (4)", 4),
        ("Tables: rates by background characteristics (region, urban/ rural, sex, wealth quintile, mother's education and age, birth order, birth interval) with confidence intervals; weighted, with sampling errors (3)", 3),
        ("Data quality checks (age heaping, omitted births, displacement) and comparison with census/ earlier surveys and indirect (Brass) estimates (2)", 2)],
       """Data preparation: weight the data, check quality (heaping of age at death at 12 months, displacement of birth dates, omission of dead children, sex ratio at birth) and impute incomplete dates by standard rules.
Mortality estimation (direct method): using the birth histories, compute for each period (0-4 and 5-9 years before the survey) the probabilities of dying in age segments (0, 1-2, 3-5, 6-11, 12-23, 24-35, 36-47, 48-59 months) and combine them as a synthetic cohort life table into neonatal mortality (first month), post-neonatal mortality, infant mortality 1q0, child mortality 4q1 and under-five mortality 5q0, per 1,000 live births. Survival chances = 1 - these probabilities (e.g. probability of surviving to age 5 = 1 - 5q0).
Tabulation plan: tables of these rates by sex of child, urban/ rural residence, region/ Dzongkhag, wealth quintile, mother's education, mother's age at birth, birth order, preceding birth interval, place of delivery and birth size, each with standard errors and 95% confidence intervals; trends by period.
Analysis: Kaplan-Meier survival curves for children by key groups with log-rank tests; multivariate analysis with Cox proportional hazards regression (or logistic regression for death before age 1) to identify the independent effect of risk factors, reported as hazard/ odds ratios with confidence intervals; indirect (Brass) estimates from children ever born and surviving as a check; comparison with the census and earlier surveys.
Output: a report with key findings and policy recommendations (e.g. on skilled birth attendance, birth spacing, immunisation), with charts and maps."""),
])

Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Calculate the missing statistics (a), (b) and (c): the model sum of squares and the model and residual degrees of freedom.", 9,
       [("(a) Model SS = Total SS - Residual SS = 19507.5 - 9963.78 = 9543.72 (4)", 4),
        ("(b) Model df = number of predictors k = 4 (math, female, socst, read) (2.5)", 2.5),
        ("(c) Residual df = n - k - 1 = 200 - 4 - 1 = 195 (= 199 - 4; also given in F(4, 195)) (2.5)", 2.5)],
       """(a) Model (regression) SS = Total SS - Residual SS = 19507.5 - 9963.77926 = 9543.72074 ≈ 9543.72.
(b) Model df = number of explanatory variables k = 4 (math, female, socst and read).
(c) Residual df = n - k - 1 = 200 - 4 - 1 = 195. Check: total df = n - 1 = 199 = 4 + 195, and the F statistic is labelled F(4, 195)."""),
    it("2. Calculate the missing statistics (d) and (e): the model and residual mean squares.", 8,
       [("(d) MS model = SS/df = 9543.72/4 = 2385.93 (4)", 4),
        ("(e) MS residual = 9963.78/195 = 51.10; check: Root MSE² = 7.1482² = 51.10 (4)", 4)],
       """(d) Model mean square = Model SS / Model df = 9543.72074/4 = 2385.93.
(e) Residual mean square (MSE) = Residual SS / Residual df = 9963.77926/195 = 51.10.
Check: Root MSE = √51.10 = 7.1482, as printed."""),
    it("3. Calculate the missing statistics (f) and (g): the F statistic and R-squared. Interpret both values.", 12,
       [("(f) F = MS model/ MS residual = 2385.93/51.10 = 46.69 (3)", 3),
        ("Interpretation of F: with Prob > F = 0.0000, reject H0 that all four slopes are zero - the predictors jointly explain science scores (3)", 3),
        ("(g) R² = Model SS/ Total SS = 9543.72/19507.5 = 0.49 (0.4892) (3)", 3),
        ("Interpretation: about 49% of the variation in science scores is explained by math, female, socst and read; adjusted R² 0.4788 consistent (3)", 3)],
       """(f) F = MS(model)/MS(residual) = 2385.93/51.10 = 46.69 (with 4 and 195 df).
Interpretation: F tests H0: β(math) = β(female) = β(socst) = β(read) = 0. Since F = 46.69 is very large and Prob > F = 0.0000 < 0.05, H0 is rejected: taken together, the four variables significantly predict science scores.
(g) R² = Model SS / Total SS = 9543.72/19507.5 = 0.4892 ≈ 0.49.
Interpretation: about 49% of the variation in students' science scores is explained by math, female, socst and read together; the remaining 51% is due to other factors. Check: adjusted R² = 1 - (1 - 0.4892)(199/195) = 0.4788, as printed."""),
    it("4. Calculate the missing statistics (h) and (i) for math: the t value and its p-value. Interpret the result.", 9,
       [("(h) t = Coef/ Std. Err. = 0.3893102/0.0741243 = 5.25 (4)", 4),
        ("(i) P>|t| with 195 df ≈ 0.000 (well below 0.001) (2)", 2),
        ("Interpretation: math is a significant predictor; each extra point in math raises predicted science by about 0.39 points, holding female, socst and read constant (3)", 3)],
       """(h) t = coefficient / standard error = 0.3893102/0.0741243 = 5.25.
(i) For t = 5.25 with 195 degrees of freedom, the two-sided p-value is about 0.0000004, printed by STATA as 0.000.
Interpretation: since p < 0.05 (indeed < 0.001), we reject H0: β(math) = 0. Math score is a significant predictor of science score: holding female, socst and read constant, each additional point in math is associated with an increase of about 0.39 points in the predicted science score."""),
    it("5. Calculate the missing statistics (j) and (k): the 95% confidence interval for the math coefficient. Interpret it.", 12,
       [("Formula: b ± t(0.025, 195) x SE, with t ≈ 1.972 (about 1.96 for large df) (3)", 3),
        ("Margin = 1.972 x 0.0741243 = 0.1462 (3)", 3),
        ("(j) lower = 0.3893 - 0.1462 = 0.24; (k) upper = 0.3893 + 0.1462 = 0.54 (4)", 4),
        ("Interpretation: 95% confident the true effect of one math point lies between 0.24 and 0.54; interval excludes 0, consistent with p = 0.000 (2)", 2)],
       """95% CI = b ± t(0.025, 195) x SE, with t(0.025, 195) = 1.972.
Margin = 1.972 x 0.0741243 = 0.1462.
(j) Lower limit = 0.3893102 - 0.1462 = 0.2431 ≈ 0.24.
(k) Upper limit = 0.3893102 + 0.1462 = 0.5355 ≈ 0.54.
(Using z = 1.96 gives 0.2440 to 0.5346, also 0.24 to 0.53/ 0.54 - accept.)
Interpretation: we are 95% confident that, holding the other variables constant, the true increase in science score for each extra point in math lies between about 0.24 and 0.54 points. The interval does not include 0, which agrees with the significant t test (p = 0.000)."""),
])

PATTERN = STANDARD

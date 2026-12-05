"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2011 - real paper (RCSC PDF; exam held 30 October 2011).
The PDF has a text layer; formulas (MCQs 6, 24, 29), the box plot (MCQ 9) and the chi-square table (page 9) were read from the
page images. All 9 pages are present (instructions; MCQs pages 2-6; short answers and Case 1 page 7; Case 2 page 8; chi-square
table page 9).
Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5, Case 1 or 2 x 50, so it is
ADDED to the pattern.
Re-layout: the paper prints no marks for the case parts. Case 1 (income of 30-year-old men sampled in Thimphu) keeps its eight
printed parts, marked a 6, b 4, c 6, d 6, e 12, f 5, g 6, h 5 (50). Case 2 (chi-square test on vegetarians by age group) keeps its
eight printed parts, marked a 5, b 3, c 4, d 6, e 14, f 6, g 6, h 6 (50). Short answer 2 parts marked a 3, b 2.
Tidy-ups: MCQ 6 formulas typed as Σx/n = 5 and Σx² = 500; MCQ 24 'significance level (α)'; MCQ 29 model typed as
Yi = β0 + β1xi + εi; MCQ 28 option 'Fisher's test' is the F (variance-ratio) test. Short answer 2 b) printed 'If the earnings
were all 1000 units with equal probability of 0.25' (earnings is a slip for expenditures): reworded to 'If the expenditures
were all 1000 units, each with equal probability 0.25' - the model answer gives 1000 and notes the other reading (each of the
four values with probability 0.25 gives 875). The chi-square table on page 9 (Wonnacott and Wonnacott, 1982) is typed into
Case 2 for df 1-10 only (the printed table has misprints in other rows, e.g. df 19 at 0.001 shows 32.8 and df 24 at 0.010 shows
32.0; they are not needed).
Keys worked out by calculation: MCQ 5 z = (20 - 5)/3 = 5; MCQ 6 SD (MLE) = √(500/10 - 5²) = 5; MCQ 30 10!/(4! 2! 4!) = 3,150;
short answer 2 E(X) = 870; Case 1 g) 95% CI = 80,000 ± 1.96 x 2,000 = Nu 76,080 to Nu 83,920; Case 2 expected 21 per group,
df = 6, χ² = 1216/21 = 57.90 > 12.59 (α = 0.05): reject H0.
Judgement notes: MCQ 11 key b (equal SDs, a larger CV means more variability relative to the mean); MCQ 25 key c (the textbook
misuse is ignoring NON-significant results; ignoring significant results is the exception); MCQ 16 key a (the 2013 live MCQ
asks the same idea with formula options - kept as a different question).
Replaced by new MCQs (marked new): 9 (box plot: two options are false - Group A is less variable than B AND the lower quartiles
differ, A about 3 and B about 4 - so no single key; no figure needed), 15 (time-series components 'except': 'stable' and
'non-random' are both odd options, no single defensible key), 27 (non-parametric test: chi-square and Fisher's exact test are
also commonly classed as non-parametric, not only the sign test).
Repeats (recorded as 2011 appearances, dropped, not padded): MCQ 4 (parameter = summary measure of the population; live 2013
MCQ with the same options), MCQ 8 (die, 3 or 6; live 2013 '2 or a 5', same options and answer 1/3), MCQ 20 (covariance zero;
live 2013 word for word). Kept although similar: MCQ 5 (z-score; live items use other numbers and answers), MCQ 12 (continuous
distribution; live asks discrete), MCQ 2 (affected by extreme values; live asks least affected), MCQs 21, 22, 26 (live stems
are similar but options and asks differ). Part I loads 24 real + 3 new = 27 MCQs.
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2011, batch 1"
GROUP_TAG = "stat2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Statistics", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

_M = [
    (1, "A variable that can be ordered or ranked (e.g., excellent, good, fair) is called", ["Nominal", "Ordinal", "Continuous", "Discrete"]),
    (2, "Which of the following measures of central tendency is affected by extreme values?", ["Mean", "Median", "Mode", "All of the above"]),
    (3, "A distribution is left skewed when", ["Mean is equal to median", "Mean is less than median", "Mean is greater than median", "None of the above"]),
    (5, "Z score can be used to determine if a particular value is an outlier. If the mean is 5 and standard deviation is 3, what is the Z score for the value 20?", ["1", "1.3", "3.4", "5"]),
    (6, "From a sample of 10 children, Σx/n = 5 and Σx² = 500. The standard deviation of their age in years (using the maximum likelihood estimator) is", ["25", "5", "10.5", "2.2"]),
    (7, "If P(X = 0) = 1/2 and P(X = 1) = 1/2, what is the expected value of X?", ["0", "1/2", "1", "2/3"]),
    (10, "Which of the following is useful for visually identifying the outlier?", ["Normal (Q-Q) plot", "Box plot", "Histogram", "All of the above"]),
    (11, "Shop A and shop B sell the same good at different prices but their standard deviations are exactly equal. You used a statistic, the coefficient of variation (C.V.), and found that shop A's C.V. = 10 and shop B's C.V. = 5. Which of the following statements is true?",
     ["Shop A and shop B have same variation", "Shop A is more variable than shop B", "Shop A is less variable than shop B", "None of the above"]),
    (12, "Which of the following is an example of a continuous distribution?", ["Binomial", "Exponential", "Geometric", "Poisson"]),
    (13, "An absent-minded person has 10 keys. One of the keys is for the main door. One night when he arrives at his apartment, he selects a key at random. If it doesn't work, he replaces the key and selects at random from the 10 keys until he finally finds the right key. If X = the number of attempts the person makes, what is the probability distribution of X?",
     ["Poisson distribution", "Geometric distribution", "Binomial distribution", "Multinomial distribution"]),
    (14, "In a binomial experiment, there are only two outcomes, either \"success\" or \"failure\". If the probability of \"success\" is 0.6, what is the probability of \"failure\"?", ["0.4", "0.6", "1", "0"]),
    (16, "Which of the following is an unbiased estimator?", ["Expected value of the estimator is equal to the parameter value", "Variance of the estimator is small", "Variance of the estimator is big", "Mean squared error is small"]),
    (17, "Suppose that newspaper A reports the mean working hours of its employees is 10 hours with standard error of 1 hour, while newspaper B reports the mean working hours of its employees is 10 hours with standard error of 2 hours. Which of the following is true?",
     ["Newspaper A's reporting is more precise", "Newspaper B's reporting is more precise", "Both newspapers are equally precise", "None of the above"]),
    (18, "Which of the following is true about sampling error?", ["Selection bias is an example of a sampling error", "Measurement error is an example of a sampling error", "Sampling error is usually not reported in probabilistic terms", "The deviation between the sample estimate and the true parameter value is the sampling error"]),
    (19, "A probability sample in which population units are partitioned, and then a probability sample of units is taken from each partition. This type of probability sampling is", ["Simple random sampling", "Stratified random sampling", "Systematic sampling", "Quota sampling"]),
    (21, "Which of the following is false about the correlation coefficient?", ["Ranges between -1 and 1", "Closer to 1, the stronger the positive linear relationship", "Closer to -1, the stronger the negative linear relationship", "Closer to 0, the weaker the causal effect"]),
    (22, "Which of the following is false about hypothesis tests?", ["Alternative hypothesis is the research hypothesis", "Null hypothesis is the claim that needs to be proved", "Alternative hypothesis is accepted when null hypothesis is rejected", "Failing to reject null hypothesis does not mean that we accept it as true"]),
    (23, "A laboratory test shows that a person has a disease when in fact he does not have it. In this case, the test", ["Makes Type I error", "Makes Type II error", "Increases the power", "Decreases the power"]),
    (24, "If the significance level (α) of the test is fixed at 0.05 and the P-value obtained is 0.03, what decision will you make?", ["Reject the null hypothesis", "Not reject the null hypothesis", "Increase the significance level", "Decrease the significance level"]),
    (25, "Misuses of hypothesis tests are common in practice and should be avoided. All of the following are common misuses, except", ["Equating statistical significance with practical significance", "Hunting for significance", "Ignoring significant results", "Drawing conclusions from nonrandom and observational data"]),
    (26, "Which of the following is false about a confidence interval?", ["Stated in terms of level of confidence", "Provides a point estimate", "Never 100% sure", "Provides information about closeness of point estimate to unknown population parameter"]),
    (28, "An investigator wants to test two samples, one of boys and one of girls. He wants to know whether the results for girls are significantly more variable than for boys. If the sample size for both boys and girls with their variances are given, which test statistic will be appropriate?",
     ["Chi-square test", "Fisher's test", "Student's t-test", "Sign test"]),
    (29, "In a simple linear regression Yi = β0 + β1xi + εi, εi is called a random error. Usually all of the following are assumptions made about the random error, except", ["Independent and identically distributed", "Normally distributed", "Expected value is zero", "Known variance"]),
    (30, "Design of Experiment is an important field in statistics. An experiment was conducted to evaluate 3 treatments (A, B, C). A total of 10 experimental units with nA = 4, nB = 2, nC = 4 are assigned to the 3 treatments. How many different arrangements are possible in assigning the 3 treatments to the 10 experimental units? (Hint: use the combination formula)",
     ["3,150", "225", "12,600", "1,450"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("b", "Categories with a natural order (excellent, good, fair) are measured on an ordinal scale."),
    2: ("a", "The mean uses every value, so an extreme value pulls it; the median and mode are resistant to outliers."),
    3: ("b", "In a left (negatively) skewed distribution the long left tail pulls the mean below the median."),
    5: ("d", "z = (x - mean)/SD = (20 - 5)/3 = 5; a value 5 SDs from the mean is an outlier."),
    6: ("b", "MLE variance = Σx²/n - x̄² = 500/10 - 5² = 50 - 25 = 25, so SD = 5."),
    7: ("b", "E(X) = 0 x 1/2 + 1 x 1/2 = 1/2."),
    10: ("d", "Q-Q plots, box plots and histograms all show values lying far from the rest."),
    11: ("b", "C.V. = SD/mean x 100; with equal SDs, shop A's larger C.V. means more variation relative to its mean (its mean is lower)."),
    12: ("b", "The exponential distribution is continuous; binomial, geometric and Poisson are discrete."),
    13: ("b", "Independent trials with replacement, each with success probability 1/10, counting trials until the first success: geometric distribution."),
    14: ("a", "P(failure) = 1 - P(success) = 1 - 0.6 = 0.4."),
    16: ("a", "An estimator is unbiased when its expected value equals the parameter it estimates, E(θ̂) = θ."),
    17: ("a", "A smaller standard error means a more precise estimate."),
    18: ("d", "Sampling error is the difference between a sample estimate and the true population value caused by studying only a sample; bias and measurement errors are non-sampling errors."),
    19: ("b", "Dividing the population into strata (partitions) and sampling from each is stratified random sampling."),
    21: ("d", "Correlation measures the strength of a linear association, not a causal effect; a value near 0 means a weak linear relationship."),
    22: ("b", "It is the alternative (research) hypothesis that the researcher seeks evidence for; the null hypothesis is assumed true unless the data reject it."),
    23: ("a", "Rejecting a true null hypothesis (declaring disease in a healthy person - a false positive) is a Type I error."),
    24: ("a", "P-value 0.03 < α = 0.05, so reject the null hypothesis."),
    25: ("c", "The common misuses include ignoring NON-significant results, hunting for significance, equating statistical with practical significance and using nonrandom data; ignoring significant results is not one of them."),
    26: ("b", "A confidence interval gives a range of values, not a single point estimate."),
    28: ("b", "Comparing two variances uses the F (Fisher's variance-ratio) test: F = s1²/s2²."),
    29: ("d", "The errors are assumed independent, normal, with mean zero and constant (but unknown) variance σ², which is estimated from the residuals."),
    30: ("a", "Number of arrangements = 10!/(4! 2! 4!) = 3,628,800/1,152 = 3,150."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In a box plot, the length of the box shows the", ["Interquartile range (Q3 - Q1)", "Range (maximum - minimum)", "Standard deviation", "Mean"], "a",
            "The box runs from the lower quartile Q1 to the upper quartile Q3, so its length is the interquartile range; the line inside is the median."),
    new_mcq(2, T, "The component of a time series that shows its long-term upward or downward movement is the", ["Trend", "Seasonal variation", "Cyclical variation", "Irregular variation"], "a",
            "Trend is the long-run movement; seasonal variation repeats within a year, cyclical variation lasts several years and irregular variation is random."),
    new_mcq(3, T, "The Wilcoxon signed-rank test is a non-parametric alternative to the", ["Paired t-test", "One-way analysis of variance", "Chi-square test of independence", "F-test for two variances"], "a",
            "The Wilcoxon signed-rank test compares paired (or one-sample) data using ranks of the differences, without assuming normality - the non-parametric counterpart of the paired t-test."),
    saq(1, T, "Discuss the measures of central tendency. Give examples.",
        [("Meaning: a single value that represents the centre/ typical value of a data set", 1),
         ("Mean (sum/ n) with example; uses all values, affected by extreme values", 1.5),
         ("Median (middle value of ordered data) with example; resistant to outliers, suits skewed data", 1.5),
         ("Mode (most frequent value) with example; works for nominal data; may be none or several; mention of when to use each (or other means: weighted, geometric, harmonic)", 1)],
        """A measure of central tendency is a single value that represents the centre or typical value of a set of data. The three main measures are:
Mean (arithmetic mean): the sum of the values divided by their number, x̄ = Σx/n. Example: the marks 4, 6, 7, 8, 10 have mean 35/5 = 7. It uses every value and is the basis of further analysis, but it is pulled by extreme values (if 10 became 40, the mean would be 13).
Median: the middle value when the data are arranged in order (the average of the two middle values when n is even). Example: for 4, 6, 7, 8, 40 the median is 7. It is not affected by extreme values, so it suits skewed data such as incomes or house rents.
Mode: the value that occurs most often. Example: for shoe sizes 6, 7, 7, 7, 8, 9 the mode is 7. It can be used for nominal data (e.g. the most common blood group) but a data set may have no mode or more than one.
Choice: use the mean for symmetric numeric data, the median for skewed data or data with outliers, and the mode for categorical data. Other means include the weighted, geometric and harmonic means. In a symmetric distribution mean = median = mode; in a right-skewed one mean > median > mode."""),
    saq(2, T, """Suppose the expenditures of a person, denoted by X, are given by the following probability function.
X: 750, 800, 950, 1000
P(X = x): 0.3, 0.2, 0.3, 0.2
a) Find the person's expected expenditure. (3 marks)
b) If the expenditures were all 1000 units, each with equal probability 0.25, what would the person's expected expenditure have been? (2 marks)""",
        [("a) E(X) = Σx P(x) = 750(0.3) + 800(0.2) + 950(0.3) + 1000(0.2) = 225 + 160 + 285 + 200 = 870 units", 3),
         ("b) E(X) = 4 x 1000 x 0.25 = 1000 units (the expected value of a constant is the constant)", 2)],
        """a) E(X) = Σ x P(X = x) = 750 x 0.3 + 800 x 0.2 + 950 x 0.3 + 1000 x 0.2 = 225 + 160 + 285 + 200 = 870 units.
b) If every possible expenditure is 1000 units, E(X) = 1000 x 0.25 + 1000 x 0.25 + 1000 x 0.25 + 1000 x 0.25 = 1000 units: the expected value of a constant is the constant itself. (If the question is read as the four original values each having probability 0.25, E(X) = (750 + 800 + 950 + 1000)/4 = 875 units - accept with working.)"""),
    saq(3, T, "Describe the Central Limit Theorem and its importance.",
        [("Statement: for random samples of size n from any population with mean µ and finite SD σ, the distribution of the sample mean approaches normal as n grows", 1.5),
         ("Mean of x̄ = µ, standard error = σ/√n; n ≥ 30 usually enough (smaller if population near normal)", 1.5),
         ("Importance: justifies normal-based confidence intervals and z/ t tests for means and proportions even when the population is not normal; basis of sampling theory, quality control, survey estimation", 2)],
        """Central Limit Theorem: if random samples of size n are drawn from any population (whatever its shape) with mean µ and finite standard deviation σ, then as n becomes large the sampling distribution of the sample mean x̄ approaches a normal distribution with mean µ and standard deviation (standard error) σ/√n. In practice n ≥ 30 is usually large enough; if the population itself is normal, x̄ is normal for any n. The same applies to sums and to sample proportions (p̂ is approximately normal when np and n(1 - p) are both at least 5-10).
Importance: (1) it lets us use the normal distribution to make inferences about population means and proportions even when the population is not normal (e.g. skewed incomes); (2) it is the basis of confidence intervals (x̄ ± z σ/√n) and of z and t tests; (3) it shows that larger samples give more precise estimates, because the standard error falls as √n grows, which guides sample size decisions in surveys; (4) it underlies control charts in quality control and many survey estimation methods."""),
    saq(4, T, "Describe simple random sampling and cluster sampling.",
        [("Simple random sampling: every unit (and every sample of size n) has an equal chance; needs a complete frame; selection by lottery/ random numbers", 1.5),
         ("SRS pros and cons: unbiased, simple estimation; but needs full frame, sample may be scattered and costly, may miss small groups", 1),
         ("Cluster sampling: population divided into natural groups (villages, EAs, schools); a random sample of clusters selected; all (or a sample of) units in chosen clusters surveyed", 1.5),
         ("Cluster pros and cons: cheaper, frame only of clusters, compact fieldwork; less precise (units in a cluster are alike - design effect), needs larger sample; example", 1)],
        """Simple random sampling (SRS): each unit of the population - and each possible sample of size n - has an equal chance of being selected. A complete list (sampling frame) of the population is needed, and units are chosen by lottery or random numbers (with or without replacement). Advantages: it is unbiased, simple to understand and the estimates and standard errors are easy to compute. Disadvantages: a complete frame is often not available, the selected units may be widely scattered (costly travel in a country like Bhutan), and small groups may be missed by chance.
Cluster sampling: the population is divided into natural groups or clusters (e.g. villages, census enumeration areas, schools); a random sample of clusters is selected and all units in the selected clusters are surveyed (one-stage), or a sample of units within them (two-stage). Advantages: a frame is needed only for clusters, and fieldwork is concentrated, so cost and time are lower. Disadvantage: units within a cluster tend to be similar, so for the same sample size it is less precise than SRS (design effect > 1) and a larger sample is needed. Example: to survey students' health, select 20 schools at random and examine every student in them."""),
]

C1 = """Case 1: Average annual income of 30-year-old men
A researcher desires to study the average annual income of 30-year-old men in Bhutan. He draws a sample from the 30-year-old men in Thimphu to make his study."""
C2 = """Case 2: Are vegetarians younger?
You believe that those who are vegetarians tend to be younger people. To test this theory, you have obtained the following distribution of the number of vegetarians. An appropriate null hypothesis for a statistical test would be that equal numbers in all age groups are vegetarians. Use this theory to answer the questions.
Age group (years): 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49
No. of vegetarians: 40, 35, 32, 10, 13, 13, 4
Chi-square critical values (upper tail areas 0.10, 0.05, 0.025, 0.01, 0.005, 0.001):
df 1: 2.71, 3.84, 5.02, 6.63, 7.88, 10.8
df 2: 4.61, 5.99, 7.38, 9.21, 10.6, 13.8
df 3: 6.25, 7.81, 9.35, 11.3, 12.8, 16.3
df 4: 7.78, 9.49, 11.1, 13.3, 14.9, 18.5
df 5: 9.24, 11.1, 12.8, 15.1, 16.7, 20.5
df 6: 10.6, 12.6, 14.4, 16.8, 18.5, 22.5
df 7: 12.0, 14.1, 16.0, 18.5, 20.3, 24.3
df 8: 13.4, 15.5, 17.5, 20.1, 22.0, 26.1
df 9: 14.7, 16.9, 19.0, 21.7, 23.6, 27.9
df 10: 16.0, 18.3, 20.5, 23.2, 25.2, 29.6"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("a) Describe the sampled and target population.", 6,
       [("Target population: all 30-year-old men in Bhutan (the population about which conclusions are wanted)", 3),
        ("Sampled population: 30-year-old men in Thimphu only (the population from which the sample was actually drawn)", 3)],
       "The target population is all 30-year-old men in Bhutan - the group about whose average annual income the researcher wants to draw conclusions. The sampled population is the group from which the sample was actually drawn: 30-year-old men living in Thimphu. The two differ, because men in the other 19 dzongkhags had no chance of selection."),
    it("b) What kind of sampling does the researcher use?", 4,
       [("Non-probability sampling of one area - convenience (judgement) sampling; the sample comes from a single dzongkhag chosen for ease, not a random sample of the whole country", 4)],
       "He uses a non-probability sample: a convenience (or judgement) sample taken from one easily reached area, Thimphu. Even if the men within Thimphu were picked at random, the sample is not a probability sample of the target population, because men outside Thimphu had zero chance of being selected."),
    it("c) Is the sampling biased? Explain.", 6,
       [("Yes - selection (coverage) bias", 2),
        ("Thimphu men differ systematically from men elsewhere: capital city, more salaried civil service/ corporate/ business jobs, higher cost of living, higher cash incomes than rural farming households", 3),
        ("So the sample mean will tend to overestimate the national average; bias does not shrink with a larger sample", 1)],
       "Yes, the sampling is biased (selection or coverage bias). Thimphu is the capital and the largest urban area: 30-year-old men there are more likely to hold salaried jobs in government, corporations and business and to have higher cash incomes than men in rural dzongkhags, many of whom are farmers with lower cash incomes. Because the sampled population differs systematically from the target population, the sample mean will tend to overestimate the national average income. Taking a larger sample from Thimphu would not remove this bias."),
    it("d) What problems arise in drawing conclusions from the data he collects?", 6,
       [("Results cannot be generalised to all of Bhutan - only to Thimphu (external validity)", 2),
        ("Estimate biased (likely too high); standard error and CI computed from the sample do not reflect the bias, so they give false precision", 2),
        ("Rural/ other dzongkhag differences, urban-rural gaps cannot be studied; policy decisions based on it would be misleading; also income data problems (non-response, under-reporting, migrants in Thimphu)", 2)],
       "1. The conclusions apply only to 30-year-old men in Thimphu; they cannot be generalised to all of Bhutan. 2. The national average will be wrongly estimated (probably overestimated), and the standard error and confidence interval calculated from the sample measure only random sampling error, not this bias, so they give a false impression of precision. 3. Differences between urban and rural areas or between dzongkhags cannot be studied. 4. Policies or plans based on the result (e.g. wage or poverty policies) would be misleading. 5. In addition, income data suffer from non-response and under-reporting, and many men in Thimphu are migrants from other dzongkhags, which further confuses the picture."),
    it("e) If you were an adviser to the researcher, how would you design the survey?", 12,
       [("Clear objective and definitions: target population (all men aged 30 usually resident in Bhutan), income definition (cash and in-kind, annual, reference year)", 2),
        ("Sampling frame: latest Population and Housing Census enumeration areas/ household listing or civil registration (CID) records to identify men aged 30", 2),
        ("Design: stratified (dzongkhag x urban/ rural) multi-stage probability sample - PPS selection of EAs, then random selection of households/ eligible men; or stratified random sample from a register", 3),
        ("Sample size from required precision (n = z²σ²/e²), allowing for design effect and non-response; allocation to strata", 2),
        ("Data collection: pre-tested questionnaire, trained enumerators, face-to-face interviews, confidentiality; weights = inverse selection probability, non-response adjustment; report estimates with SE/ CI", 3)],
       """1. Objective and definitions: estimate the average annual income of men aged 30 usually living in Bhutan; define income clearly (cash wages, business and farm income, and the value of own produce, for a stated 12-month reference period).
2. Sampling frame: use the latest Population and Housing Census enumeration areas (EAs) with an updated household listing, or a list of men born in the relevant year from the civil registration (CID) database with their addresses.
3. Sample design: a stratified probability sample covering the whole country. Strata = dzongkhag x urban/rural. In each stratum select EAs with probability proportional to size, list households in the selected EAs and select the households with a 30-year-old man (or all eligible men) at random. With a register, a stratified simple random sample of eligible men can be drawn directly.
4. Sample size: from the precision required, n = z²σ²/e² (e.g. σ about Nu 40,000 from a pilot, e = Nu 4,000 at 95%: n ≈ 384), increased for the design effect and expected non-response, and allocated to strata (proportional, or more in small strata if separate estimates are needed).
5. Data collection: a pre-tested questionnaire with clear income questions, trained enumerators, face-to-face interviews, call-backs for non-response and assurance of confidentiality.
6. Estimation: weight each respondent by the inverse of his selection probability, adjust for non-response, and report the weighted mean with its standard error and confidence interval, nationally and for urban/rural areas."""),
    it("f) Assuming that the new design is representative of Bhutan, can he claim that the average annual income from the sample is exactly equal to the true average annual income of the target population? Explain.", 5,
       [("No", 1),
        ("A sample gives an estimate; different samples give different means - sampling error (and non-sampling errors such as reporting errors)", 2),
        ("He can only say the true mean lies within a range with stated confidence (estimate ± margin of error, CI); only a complete census (without errors) gives the exact value", 2)],
       "No. Even a well-designed, representative probability sample measures only part of the population, so the sample mean is an estimate of the true mean: a different sample would give a slightly different value (sampling error), and there are also non-sampling errors such as misreporting of income. He can only say that the true average income is likely to lie within a range around the estimate - a confidence interval, e.g. estimate ± 1.96 standard errors at 95% confidence. Only a complete and error-free census would give the exact value."),
    it("g) If the average income obtained is Nu 80,000 and the standard error is Nu 2,000, construct a 95% confidence interval (assume the annual income has a Gaussian/ normal distribution).", 6,
       [("95% CI = x̄ ± 1.96 x SE", 2), ("= 80,000 ± 1.96 x 2,000 = 80,000 ± 3,920", 2), ("= Nu 76,080 to Nu 83,920", 2)],
       "95% CI = x̄ ± z(0.025) x SE = 80,000 ± 1.96 x 2,000 = 80,000 ± 3,920, i.e. from Nu 76,080 to Nu 83,920."),
    it("h) Interpret the 95% confidence interval from part g) so that non-statistical persons can also understand. (If you could not work on part g), simply interpret the 95% CI without using the values.)", 5,
       [("Plain meaning: we are 95% confident that the true average annual income of all 30-year-old men in Bhutan is between about Nu 76,000 and Nu 84,000", 3),
        ("Meaning of 95%: if the survey were repeated many times, about 95 out of 100 such ranges would contain the true average; the method, not this one range, has the 95% success rate; 5% chance of missing", 2)],
       "In simple words: based on the survey, we are 95% confident that the true average annual income of all 30-year-old men in Bhutan lies somewhere between about Nu 76,000 and Nu 84,000. 'Ninety-five per cent confident' means that if the same survey were done again and again with new samples, about 95 out of every 100 ranges worked out this way would contain the true average income, and about 5 would miss it. Our best single guess is Nu 80,000, and the range shows how far off that guess could reasonably be."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("a) Formulate the null and alternative hypotheses.", 5,
       [("H0: the number of vegetarians is the same in all seven age groups (vegetarianism is not related to age; each group has 1/7 of the vegetarians)", 3),
        ("H1: the numbers of vegetarians are not the same in all age groups (at least one group differs)", 2)],
       "H0: vegetarians are equally distributed across the seven age groups (p1 = p2 = ... = p7 = 1/7), i.e. vegetarianism is not related to age.\nH1: vegetarians are not equally distributed across the age groups (at least one proportion differs from 1/7)."),
    it("b) Set a level of significance.", 3,
       [("α = 0.05 (5%) - the probability of rejecting a true H0 that we accept; any stated conventional level (0.01, 0.10) with reason accepted", 3)],
       "Use a 5% level of significance, α = 0.05: we accept a 5% risk of rejecting the null hypothesis when it is actually true (a Type I error)."),
    it("c) If you decide to use the chi-square statistic as the test statistic, calculate the degrees of freedom.", 4,
       [("Goodness-of-fit test with k = 7 categories, no parameters estimated", 2), ("df = k - 1 = 7 - 1 = 6", 2)],
       "This is a chi-square goodness-of-fit test with k = 7 age groups and no parameters estimated from the data, so the degrees of freedom are k - 1 = 7 - 1 = 6."),
    it("d) If the null hypothesis is true, what is the expected number of vegetarians in each group (given that the total number of vegetarians = 147)?", 6,
       [("Under H0 each group has 1/7 of the total", 2), ("E = 147/7 = 21 in each of the 7 age groups", 4)],
       "Under H0 the 147 vegetarians are spread equally over the 7 age groups, so the expected number in each group is E = 147/7 = 21."),
    it("e) Compute the chi-square statistic.", 14,
       [("Formula χ² = Σ (O - E)²/E", 2),
        ("(O - E)²: 361, 196, 121, 121, 64, 64, 289", 4),
        ("Contributions: 17.19, 9.33, 5.76, 5.76, 3.05, 3.05, 13.76", 4),
        ("χ² = 1216/21 ≈ 57.90", 4)],
       """χ² = Σ (O - E)²/E with E = 21 in each group:
15-19: (40 - 21)² / 21 = 361/21 = 17.19
20-24: (35 - 21)² / 21 = 196/21 = 9.33
25-29: (32 - 21)² / 21 = 121/21 = 5.76
30-34: (10 - 21)² / 21 = 121/21 = 5.76
35-39: (13 - 21)² / 21 = 64/21 = 3.05
40-44: (13 - 21)² / 21 = 64/21 = 3.05
45-49: (4 - 21)² / 21 = 289/21 = 13.76
χ² = 1216/21 ≈ 57.90 (check: Σ(O - E) = 0)."""),
    it("f) Do you reject or fail to reject the null hypothesis based on the value obtained in part e)? (If you could not work on part e), assume that the chi-square statistic obtained is less than the critical value.)", 6,
       [("Critical value χ²(0.05, 6) = 12.59 (12.6 in the table)", 2), ("57.90 > 12.59 (P-value far below 0.001)", 2), ("Reject H0 (with the assumed value below the critical value: fail to reject H0)", 2)],
       "The critical value for df = 6 at α = 0.05 is 12.6 (12.59). Since the calculated χ² = 57.90 is much greater than 12.59 (it is even above 22.5, the 0.001 value, so P < 0.001), we reject H0. (If χ² were less than the critical value, we would fail to reject H0.)"),
    it("g) What do you finally conclude?", 6,
       [("At the 5% level there is strong evidence that vegetarians are not equally spread across age groups", 2),
        ("Most vegetarians are in the younger groups (15-29: 107 of 147, 73%); older groups have far fewer than the 21 expected - supports the belief", 2),
        ("Caution: counts only vegetarians, not the number of people in each age group; association, not cause; sample representativeness", 2)],
       "There is strong statistical evidence (χ² = 57.9, df = 6, P < 0.001) that vegetarians are not equally distributed across age groups. The younger groups (15-29 years) have many more vegetarians than expected - 107 of the 147 (73%), against 63 expected - while the groups aged 30 and over have fewer than expected, especially 45-49 (4 against 21). This supports the belief that vegetarians tend to be younger people. Caution: the data give only the number of vegetarians, not the number of people in each age group; if there are more young people in the population (or in the sample), the result may partly reflect that, so a test of vegetarian proportions by age (a contingency table) would be stronger evidence. It also shows association, not cause."),
    it("h) If you change (increase or decrease) the level of significance, will your conclusion differ?", 6,
       [("Critical values for df 6: 10.6 (0.10), 12.6 (0.05), 16.8 (0.01), 22.5 (0.001)", 2),
        ("χ² = 57.90 exceeds all of them - H0 rejected at any usual level; conclusion does not change", 3),
        ("General point: conclusion changes only when the P-value lies between the old and new α", 1)],
       "No. The critical values for 6 degrees of freedom are 10.6 at α = 0.10, 12.6 at 0.05, 16.8 at 0.01 and 22.5 at 0.001. The calculated χ² = 57.90 is far larger than all of them, so H0 is rejected whether the significance level is raised or lowered within the usual range. In general a conclusion changes only when the P-value lies between the old and the new significance level; here the P-value is far below 0.001."),
])
PATTERN = STANDARD

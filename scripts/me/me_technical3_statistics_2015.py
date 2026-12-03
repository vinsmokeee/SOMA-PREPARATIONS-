"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2015 (exam 11 October 2015) - real paper (PDF
sent by the founder). Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5,
Case I or II x 50.
The printed paper numbers its MCQs 1, 2, 4, 5, 6, 7, 9, 10 ... 30: numbers 3 and 8 do not exist, so it has only 28 MCQs.
The printed numbers are kept (the automatic parse was wrong: it lost MCQ 21's fraction options 1/13, 1/26, 1/52, which
are images in the PDF, and shifted the numbering); two new MCQs (N1, N2, marked new) take the place of the missing numbers. MCQ 28 and 29 print the Greek letter alpha as '4' and H0 without the 0 (a font fault): restored as alpha and H0.
Re-layout: none needed. The short answers (3+2 marks each) already total 5 marks and Case 1 (t test) 8 + 12 + 10 + 15 + 5 = 50.
Case 1 parts 1-5 become questions a)-e).
Keys worked out by calculation: MCQ 7 (CV 75% = 15/mean -> mean 20; CV 90% = 20/mean -> mean 22.2), MCQ 27 (E = 1.645
x 96/sqrt(40) = 24.97 = 25 kg), MCQ 28 (z for P = 0.042 is 1.73; a left-tail P is 1 - 0.042 = 0.958, never negative);
SAQ 1 (sum 100, mean 12.5, median 13, mode 14, range 9); SAQ 2 (SD A = 25, SD B = 27, CV A = 0.78%, CV B = 0.96%);
Case 1 (s2 = 99.225/9 = 11.025, SE = sqrt(11.025/10) = 1.05, t = 3/1.05 = 2.857, df 9; two-tailed critical values 2.262 at
5%, 3.250 at 1%).
Judgement notes: MCQ 17 (completely randomised design, 'not true' = suited to a large number of treatments) follows the
usual textbook statement that CRD suits a small number of treatments with homogeneous units; MCQ 29 ('not true' =
rejecting the claim) follows the Triola convention (we reject H0, and the claim may be H0 or H1). Both are marked for a
statistics expert to confirm.
Replaced MCQs: none. Repeats (already live for Statistics, recorded as 2015 appearances, not loaded, not padded): MCQ 1
(primary data methods), 12 (time-series components), 15 (properties of a good estimator), short answer 4 (Type I and
Type II errors; the 2015 version adds level of significance) and the whole of Case 2 (research proposal; the live 2016
Case 1 'Research proposal on alcohol abuse' has the same structure and marks, 6 rows). MCQ 19 and 22 have stems that
already exist live word for word in another paper (a non-parametric tests 'not true' item; a bare 'Which of the
following is NOT TRUE?'), so a short topic tag was added to the stem. So: 25 real MCQs + 2 new (N1, N2) = 27 MCQs, 3 short
answers, Case 1 only.
No figures are needed (the t-table values are given in the case text).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2015, batch 1"
GROUP_TAG = "stat2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Statistics", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

def m(n, stem, *opts): return {"n": n, "stem": stem, "opts": list(opts)}
MCQ = json.dumps([
    m(2, "Which of the following process is involved in the sampling technique?", "Selecting the sample", "Collecting the information", "Making an inference about population", "All of the above"),
    m(4, "Which of the following is not essential in sampling?", "Representativeness", "Adequacy", "Independence", "Heterogeneity"),
    m(5, "Which of the following is not a restricted sampling method?", "Simple random sampling", "Cluster sampling", "Stratified sampling", "Systematic sampling"),
    m(6, "Which of the following is not true while constructing bar diagrams?", "The width of the bars should be uniform throughout the diagram", "The gap between one bar and another should be uniform throughout", "Bars should be always vertical", "Bars may be either vertical or horizontal"),
    m(7, "Coefficients of variation of two series are 75% and 90% and their standard deviations are 15 and 20 respectively. Which of the following is true?", "The mean of the two series is the same", "The mean of the first series is smaller", "The mean of the second series is smaller", "It cannot be determined"),
    m(9, "In case of a symmetrical distribution, the following conditions are satisfied, except", "The values of mean, median and mode coincide", "Data when plotted on a graph give the normal bell-shaped form", "Quartiles are not equidistant from the median", "Frequencies are equally distributed at points of equal deviations from the mode"),
    m(10, "Which of the following is true about correlation?", "The correlation may be due to pure chance, especially in a small sample", "Both the correlated variables may be influenced by other or more other variables", "Both the variables may be mutually influencing each other so that neither can be designated as the cause and the other effect", "All of the above"),
    m(11, "Which of the following methods is used to determine whether two attributes are associated or not?", "Comparison of Observed and Expected Frequencies Methods", "Proportion method", "Coefficient of Contingency", "All of the above"),
    m(13, "Which of the following methods is used in obtaining vital statistics?", "Registration method", "Census enumeration", "Analytical method (estimation of vital rates using census data)", "All of the above"),
    m(14, "Which of the following distributions is not a discrete type?", "Binomial distribution", "Multinomial distribution", "Poisson distribution", "Normal distribution"),
    m(16, "Which of the following is not true about t-distribution?", "It is lower at the mean and higher at the tails than a normal distribution", "It has proportionately smaller areas in its tails than the normal distribution", "It is symmetrical and has a mean zero", "It is equivalent to normal distribution when degrees of freedom are infinitely large"),
    m(17, "Which of the following is not true about completely Randomized Experimental Design?", "It is easy to lay out the design", "It allows for complete flexibility", "Its loss of information due to missing data is smaller than with any other design", "It is usually suited for large number of treatments"),
    m(18, "Which of the following is the advantage of using Statistical Quality Control?", "Reduction in costs", "Early detection of faults", "Greater efficiency", "All of the above"),
    m(19, "Which of the following is not true about non-parametric tests?", "They are distribution free", "Generally they are simple to understand", "They are applicable only to ordinal data", "They make fewer and less stringent assumption than do the classical procedure"),
    m(20, "Which of the following is a non-parametric test?", "Sign test", "Kruskal-Wallis test", "Wilcoxon test", "All of the above"),
    m(21, "A deck of playing cards is thoroughly shuffled and a card is drawn from the deck. What is the probability that the card drawn is the ace of diamonds?", "1/13", "1/26", "1/52", "None of the above"),
    m(22, "Which of the following is not true?", "Statistics deals with aggregates of facts", "The use of statistics has permeated almost every fact of our life", "The notion of 'statistics' was originally derived from the word 'state'", "Statistics cannot be misused"),
    m(23, "Sampling errors are present only in", "Complete enumeration survey", "Sample survey", "Both census and sample surveys", "Neither census nor sample survey"),
    m(24, "Which of the following assumptions is true about Analysis of Variance (ANOVA)?", "Normality", "Homogeneity", "Independence of error", "All of the above"),
    m(25, "Which of the following is true about regression analysis?", "It reveals average relationship between two variables", "The regression lines cut each other at the point of average of X and Y", "If standard error of estimate is zero, there is no variation about the regression line and correlation will be perfect.", "All of the above"),
    m(26, "According to the empirical rule, approximately what percentage of normally distributed data lies within one standard deviation of the mean?", "59%", "68%", "72%", "95%"),
    m(27, "A sample of 40 cows is drawn to estimate the mean weight of a large herd of cattle. If the standard deviation of the sample is 96 kg, what is the maximum error in a 90% confidence interval estimate?", "25 kg", "158 kg", "58 kg", "30 kg"),
    m(28, "The P-value for a right-tailed test is P = 0.042. Which of the following is not true?", "The P-value for a two-tailed test based on the same sample would be P = 0.084", "The P-value for a left-tailed test based on the same sample would be P = -0.042", "The z-score test statistic is approximately z = 1.73", "We would reject H0 at α = 0.05, but not at α = 0.01"),
    m(29, "Which of the following statements about hypothesis tests is not true?", "H0 must always include equality", "In a one-tailed test, H1 involves either \">\" or \"<\", but not \"≠\"", "If the test statistic lies in the rejection region, we reject the claim", "The claim can be either H0 or H1."),
    m(30, "A sample of 400 Thimphu households is selected and several variables are recorded. Which of the following statements is correct?", "Total household income (in Nu.) is interval level data", "Socioeconomic status (recorded as \"low income\", \"middle income\", or \"high income\") is nominal level data", "The number of people living in a household is a discrete variable", "None of the above"),
], ensure_ascii=False)

KEY = {
    2: ("d", "Sampling involves selecting the sample, collecting the information from it and inferring about the population."),
    4: ("d", "A sample must be representative, adequate and independent (random); heterogeneity is not required (a sample need not be heterogeneous)."),
    5: ("a", "Simple random sampling is unrestricted (unrestricted random); stratified, cluster and systematic sampling are restricted sampling methods."),
    6: ("c", "Bars may be vertical or horizontal; they need not always be vertical."),
    7: ("b", "Mean = SD/CV: first series 15/0.75 = 20, second 20/0.90 = 22.2, so the first mean is smaller."),
    9: ("c", "In a symmetrical distribution the quartiles are equidistant from the median."),
    10: ("d", "Correlation can arise by chance, from a common third variable, or from mutual influence, so correlation alone does not prove cause."),
    11: ("d", "Association of attributes is studied by comparing observed and expected frequencies, by the proportion method and by the coefficient of contingency."),
    13: ("d", "Vital statistics come from registration, census enumeration and analytical estimation from census data."),
    14: ("d", "The normal distribution is continuous; binomial, multinomial and Poisson are discrete."),
    16: ("b", "The t distribution has fatter tails than the normal (larger tail areas) and a lower peak; it approaches the normal as df becomes large."),
    17: ("d", "A completely randomised design is simple, flexible and loses little information when data are missing, but it suits a small number of treatments with homogeneous units; it is not suited to a large number of treatments."),
    18: ("d", "Statistical quality control cuts cost, detects faults early and raises efficiency."),
    19: ("c", "Non-parametric tests can be used with ordinal, nominal and even interval/ ratio data (converted to ranks), not only ordinal data."),
    20: ("d", "The sign test, Kruskal-Wallis test and Wilcoxon test are all non-parametric."),
    21: ("c", "There is exactly one ace of diamonds in 52 cards: 1/52."),
    22: ("d", "Statistics can be (and often is) misused; the other statements are true."),
    23: ("b", "Sampling error arises only because a sample, not the whole population, is observed; a census has none (it may have non-sampling errors)."),
    24: ("d", "ANOVA assumes normality, homogeneity (equal variances) and independence of errors."),
    25: ("d", "All three statements are true of regression."),
    26: ("b", "About 68% of values lie within 1 SD, 95% within 2 SD and 99.7% within 3 SD of the mean."),
    27: ("a", "E = z x s/sqrt(n) = 1.645 x 96/sqrt(40) = 1.645 x 15.18 = 24.97, about 25 kg."),
    28: ("b", "A left-tailed P-value is 1 - 0.042 = 0.958; a P-value can never be negative. The other statements are true (z of about 1.73 gives 0.042; two-tailed 0.084; reject at 0.05, not at 0.01)."),
    29: ("c", "A test statistic in the rejection region means we reject H0, but if the claim is H1 we then support (not reject) the claim; the other statements are true."),
    30: ("c", "The household size is a count, so it is discrete. Income in Nu. is ratio-level and the three income groups are ordinal, not nominal."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix={19: {"stem": "Statistics: which of the following is not true about non-parametric tests?"}, 22: {"stem": "General statistics: which of the following is not true?"}}) + [
    new_mcq(1, T, "The values 4, 8, 6, 5 and 7 have a mean of 6. Their population standard deviation is", ["1.41", "2.00", "2.50", "1.58"], "a",
            "Deviations -2, 2, 0, -1, 1; squares 4 + 4 + 0 + 1 + 1 = 10; variance = 10/5 = 2; SD = sqrt(2) = 1.41 (the sample SD, dividing by 4, would be 1.58)."),
    new_mcq(2, T, "If the correlation coefficient between X and Y is -0.8, the coefficient of determination r squared is", ["0.64", "-0.64", "0.80", "0.89"], "a",
            "r squared = (-0.8)^2 = 0.64: 64% of the variation in Y is explained by its linear relationship with X (r squared is never negative)."),
]
for q in Q:
    if q["key"] in ("M17", "M29"):
        q["issues"] = ["Textbook-convention key (see module notes); a statistics expert should confirm."]

Q += [
    saq(1, T, """A family has eight children. The ages are 9, 11, 8, 15, 14, 12, 17, 14.
a) Find the measures of central tendency for the data. (3 marks)
b) Find the range of the data. Explain its importance. (2 marks)""",
        [("a) Mean = 100/8 = 12.5 years (1); median = 13 (sorted 8, 9, 11, 12, 14, 14, 15, 17: average of 12 and 14) (1); mode = 14 (1)", 3),
         ("b) Range = 17 - 8 = 9 years (1); importance: simplest measure of dispersion, shows the spread/ extremes quickly, easy to compare, but depends only on the two extreme values (1)", 2)],
        """a) Sorted ages: 8, 9, 11, 12, 14, 14, 15, 17. Mean = (9 + 11 + 8 + 15 + 14 + 12 + 17 + 14)/8 = 100/8 = 12.5 years. Median: with 8 values it is the average of the 4th and 5th, (12 + 14)/2 = 13 years. Mode: 14 years, the value that occurs most often (twice).
b) Range = largest - smallest = 17 - 8 = 9 years. Importance: the range is the simplest and quickest measure of dispersion and shows the total spread of the data; it is useful for a first look (for example, the age gap in the family) and for quality control charts. Its weakness is that it uses only the two extreme values and ignores the rest, so one outlier changes it greatly."""),
    saq(2, T, """The number of employees, average wage per employee per month and the variance of the wages per employee for two hotels are given below.
Hotel A: 100 employees, average wage Nu. 3,200, variance 625.
Hotel B: 150 employees, average wage Nu. 2,800, variance 729.
a) Does Hotel A have a greater variation in the distribution of wages per employee? (3 marks)
b) Describe the importance of variance. (2 marks)""",
        [("a) SD A = sqrt(625) = 25, SD B = sqrt(729) = 27; CV = SD/mean x 100: CV A = 25/3,200 x 100 = 0.78%, CV B = 27/2,800 x 100 = 0.96%; conclusion: no - Hotel B has the greater variation (absolute and relative), Hotel A's wages are more uniform", 3),
         ("b) Variance measures the average squared spread about the mean (larger = less consistency/ more risk) and is the basis of the SD, ANOVA, regression and testing; uses: comparing consistency, quality control, standard error and sample size", 2)],
        """a) Standard deviation = square root of the variance: Hotel A = sqrt(625) = 25; Hotel B = sqrt(729) = 27. Because the average wages differ (3,200 and 2,800), compare the coefficients of variation: CV = (SD/mean) x 100. Hotel A: 25/3,200 x 100 = 0.78%. Hotel B: 27/2,800 x 100 = 0.96%. Hotel B has the larger variation, in absolute (27 against 25) and in relative terms (0.96% against 0.78%). So Hotel A does not have the greater variation; its wages are slightly more uniform.
b) Variance is the mean of the squared deviations from the mean. It shows how widely the values are spread: a small variance means values cluster near the mean (consistent), a large one means they are scattered (risky or unequal). It is the basis of the standard deviation, of analysis of variance, regression and the standard error, and is used to compare the consistency of groups, in quality control, and in working out confidence intervals and sample sizes."""),
    saq(3, T, """Sampling.
a) What are the reasons for sampling? (3 marks)
b) Under what conditions can cluster sampling be more efficient than other types of random sampling? (2 marks)""",
        [("a) Any three reasons with a line each: lower cost; saves time (faster results); a census is impossible or impractical (large or infinite population); destructive testing; often more accurate because fewer, better-trained field staff and less non-sampling error; can study more variables in depth", 3),
         ("b) No complete list (frame) of individual units but a list of clusters exists; the population is widely spread so travel cost is high; units within a cluster are heterogeneous (small intraclass correlation) and clusters are similar to each other; cost saving outweighs the loss of precision", 2)],
        """a) Reasons for sampling: (1) Cost - studying a part of the population is far cheaper than a complete census. (2) Time - results are available quickly, which matters for planning and policy. (3) Feasibility - when the population is very large or infinite, or when testing destroys the item (for example, testing the life of bulbs), a census is impossible. (4) Accuracy - a small sample can be handled by better-trained staff with more careful measurement, so non-sampling errors may be lower than in a census. (5) It allows more detailed information on more variables to be collected.
b) Cluster sampling (selecting whole groups such as villages, households or schools, then observing all or some units in them) is more efficient when: (1) a list of all individual units is not available but a list of clusters is; (2) the units are widely scattered so that travel and listing costs are high - clusters bring the units together and cut cost; (3) each cluster is internally varied (like a small copy of the whole population) and the clusters are similar to each other, so that precision is not lost; and (4) the saving in cost is larger than the loss in precision, so that the variance per unit cost is lower than in simple random sampling."""),
]

C1 = """Case 1
Suppose you have a sample with n = 10 and sample mean 50. We wish to test H0: mu = 47 against H1: mu not equal to 47. You would like to know the probability, given mu = 47, of observing a random sample from the population with sample mean 50. You will reject H0 if the probability is less than alpha = 0.05 that H0 is true when the sample mean is 50. (For 9 degrees of freedom, t.01 = 2.821 and t.005 = 3.250.)"""
def it(q, mk, kp, mod): return (q, mk, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("a) Calculate the estimated population variance, assuming that the sum of squared deviations from the sample mean is 99.225.", 8,
       [("Formula s2 = sum of squared deviations/(n - 1) (3)", 3), ("n - 1 = 9 (2)", 2), ("s2 = 99.225/9 = 11.025 (3)", 3)],
       "The unbiased estimate of the population variance divides the sum of squared deviations by the degrees of freedom: s2 = sum (Y - Ybar)^2 / (n - 1) = 99.225 / (10 - 1) = 99.225 / 9 = 11.025 (so s = 3.32)."),
    it("b) Calculate the estimated standard error of the mean.", 12,
       [("Formula SE = s/sqrt(n) = sqrt(s2/n) (4)", 4), ("Substitution sqrt(11.025/10) (4)", 4), ("SE = sqrt(1.1025) = 1.05 (4)", 4)],
       "Estimated standard error of the mean = s / sqrt(n) = sqrt(s2 / n) = sqrt(11.025 / 10) = sqrt(1.1025) = 1.05."),
    it("c) Calculate the t-statistic. (If you have not solved the previous question, assume the estimated standard error of the mean is 2.)", 10,
       [("Formula t = (Ybar - mu0)/SE (4)", 4), ("Numerator 50 - 47 = 3 (2)", 2), ("t = 3/1.05 = 2.857 (about 2.86); with SE = 2 given, t = 1.5 (4)", 4)],
       "t = (sample mean - hypothesised mean) / SE = (50 - 47) / 1.05 = 3 / 1.05 = 2.857, with n - 1 = 9 degrees of freedom. (If the given value SE = 2 is used, t = 3/2 = 1.5.)"),
    it("d) Determine whether H0 can be rejected. Explain with the help of a diagram.", 15,
       [("Two-tailed test, alpha = 0.05 each tail 0.025, df = 9: critical value t(0.025, 9) = 2.262 (4)", 4), ("Compare: |t| = 2.857 > 2.262, so it lies in the rejection region: reject H0 (5)", 5), ("Diagram: t curve with the central acceptance region between -2.262 and +2.262, shaded tails of 0.025 each, and the calculated t = 2.857 marked in the right tail (4)", 4), ("Conclusion in words; p-value between 0.01 and 0.02 (using t.01 = 2.821 and t.005 = 3.250, the two-tailed p is between 0.01 and 0.02) (2)", 2)],
       """Because H1 is mu not equal to 47, the test is two-tailed. With alpha = 0.05, 0.025 lies in each tail; for 9 degrees of freedom the critical value is t(0.025, 9) = 2.262 (from the t table). The rejection regions are t < -2.262 and t > 2.262.
Diagram (described): draw a symmetric bell-shaped t curve centred on 0; mark -2.262 and +2.262 on the axis; shade the two tails beyond them (area 0.025 each, total 0.05) as the rejection regions and label the middle part as the non-rejection region; mark the calculated t = 2.857 in the right-hand shaded tail.
Decision: the calculated t = 2.857 is larger than 2.262, so it falls in the rejection region: reject H0. The sample mean of 50 is significantly different from 47 at the 5% level. Check with the given values: 2.857 is greater than t.01 = 2.821 (one-tail 0.01, two-tail 0.02) but less than t.005 = 3.250 (two-tail 0.01), so the two-tailed p-value is between 0.01 and 0.02, which is below 0.05."""),
    it("e) If alpha = 0.01, will H0 be rejected?", 5,
       [("Two-tailed critical value t(0.005, 9) = 3.250 (given) (2)", 2), ("2.857 < 3.250: t is not in the rejection region, so do not reject H0 at 1% (2)", 2), ("Statement: evidence significant at 5% but not at 1% (1)", 1)],
       "With alpha = 0.01 and a two-tailed test, 0.005 is in each tail, so the critical value is t(0.005, 9) = 3.250 (given). The calculated t = 2.857 is smaller than 3.250, so it is not in the rejection region and H0 is not rejected at the 1% level. The result is significant at 5% but not at 1%."),
])
PATTERN = STANDARD

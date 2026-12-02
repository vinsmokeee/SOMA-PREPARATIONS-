"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2016 (exam 2 October 2016) - real paper (PDF
sent by the founder). The PDF is a scanned image with no text layer: every question, option and value was typed from
the page images (rendered at 200 dpi and read visually); all values were legible, none is uncertain.
Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5, Case I or II x 50.
Re-layout: Case 1 (research proposal on alcohol abuse) already totals 50 (3 + 10 + 8 + 20 + 4 + 5): each heading is one
case question with its printed marks. Case 2 is ONE 50-mark question (two-sample t-test on IQ scores, "show all the
steps"): it is split into its five working steps, re-marked 8 + 12 + 10 + 8 + 12 = 50 (hypotheses and assumptions;
pooled variance and standard error; t statistic; degrees of freedom and critical value; decision and conclusion).
The four short answers are single 5-mark questions, as printed.
Replaced by a new MCQ (marked new): MCQ 29 (null hypothesis of the sign test - every option speaks of "ranks", but the
sign test uses only the signs of the differences, so no option is correct as printed).
Keys worked out by calculation: MCQ 2 (mean 23 < median 24 < mode 25 -> negative skew), MCQ 13 (CV = 5/25 = 20%);
SAQ 2 (SS = 34); Case 2 (pooled sp² = 83.29, SE = 3.34, t = -2.40, df 28, critical 2.048 -> reject H0; Welch check
t = -2.43, same decision).
Figure: the t table printed with the paper (page 8) is cropped for Case 2: public/papers/me/tech3-statistics-2016-t-table.png.
Case 1 model answer names Bhutan bodies (Ministry of Health, Research Ethics Board of Health, National Statistics Bureau)
but no Bhutan figures: students should quote current figures from the latest Annual Health Bulletin (flagged for an
expert).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import json, os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2016, batch 1"
GROUP_TAG = "stat2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Statistics", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

MCQ = json.dumps([
    {"n": 1, "stem": "Which of the following is not a method applied in collecting primary data?", "opts": ["Direct personal interviews", "Information from correspondents", "Mailed questionnaire method", "Information from published sources"]},
    {"n": 2, "stem": "The mean of a distribution is 23, the median is 24 and the mode is 25. It is most likely that the distribution is", "opts": ["Positively skewed", "Symmetric", "Asymptotic", "Negatively skewed"]},
    {"n": 3, "stem": "A chance variation in an observation process is", "opts": ["Dispersion", "Measurement error", "Random error", "Instrument error"]},
    {"n": 4, "stem": "Which of the following would be most likely to produce selection bias in a survey?", "opts": ["Using questions with biased wording.", "Only receiving responses from half of the people in the sample.", "Conducting interviews by telephone instead of in person.", "Using a random sample of students at a college to estimate the proportion of people who think the legal drinking age should be lowered."]},
    {"n": 5, "stem": "A chi-square test involves a set of counts called \"expected counts\". What are the expected counts?", "opts": ["Hypothetical counts that would occur if the alternative hypothesis were true.", "Hypothetical counts that would occur if the null hypothesis were true.", "The actual counts that did occur in the observed data.", "The long-run counts that would be expected if the observed counts are representative."]},
    {"n": 6, "stem": "Which of the following is not a component of a time series?", "opts": ["Secular trend", "Seasonal variations", "Cyclical variations", "Regular variations"]},
    {"n": 7, "stem": "Which of the following is not a property of a good estimator?", "opts": ["Biasedness", "Consistency", "Efficiency", "Sufficiency"]},
    {"n": 8, "stem": "Which of the following statement(s) is or are true?\nI. All variables can be classified as quantitative or categorical variables.\nII. Categorical variables can be continuous variables.\nIII. Quantitative variables can be discrete variables.", "opts": ["I only", "II only", "III only", "I and III"]},
    {"n": 9, "stem": "Which of the following statement(s) is or are true?\nI. The mean of a population is denoted by x.\nII. Sample size is never bigger than population size.\nIII. The population mean is a statistic.", "opts": ["I only", "II only", "III only", "None of the above"]},
    {"n": 10, "stem": "In hypothesis testing, which of the following statements is always true?", "opts": ["The p-value is greater than the significance level.", "The p-value is computed from the significance level.", "The p-value is a probability.", "The p-value is a test statistic."]},
    {"n": 11, "stem": "Which of the following is not true about probability?", "opts": ["Two events are mutually exclusive or disjoint if they cannot occur at the same time.", "The probability that event A occurs, given that event B has occurred, is called a conditional probability.", "The probability that events A and B both occur is the probability of the union of A and B.", "If the occurrence of event A changes the probability of event B, then events A and B are dependent."]},
    {"n": 12, "stem": "Which of the following is not true about the standard error?", "opts": ["It is used to measure the spread of values of a statistic about the expected value of that statistic.", "It is used to construct confidence intervals.", "It is used to test the null hypothesis about the population parameter(s).", "It is identical to the standard deviation, except that it uses parameters while the standard deviation uses statistics."]},
    {"n": 13, "stem": "If the mean is 25 and the standard deviation is 5, then the C.V. (coefficient of variation) is", "opts": ["5%", "20%", "25%", "500%"]},
    {"n": 14, "stem": "The second moment about the mean is the", "opts": ["Mean", "Standard deviation", "Coefficient of variation", "Variance"]},
    {"n": 15, "stem": "Whenever using the t distribution in estimation, we must assume that", "opts": ["the sample size is at least 30.", "the sampling distribution is approximately normal.", "the population is approximately normal.", "the finite population correction factor is necessary."]},
    {"n": 16, "stem": "The ANOVA procedure is a statistical approach for determining whether or not", "opts": ["the means of two samples are equal.", "the means of two or more samples are equal.", "the means of more than two samples are equal.", "the means of two or more populations are equal."]},
    {"n": 17, "stem": "Which of the following is not a property of a binomial experiment?", "opts": ["The experiment consists of a sequence of n identical trials.", "Each outcome can be referred to as a success or a failure.", "The probabilities of the two outcomes can change from one trial to the next.", "The trials are independent."]},
    {"n": 18, "stem": "Convenience sampling is an example of", "opts": ["Probabilistic sampling", "Stratified sampling", "Non-probabilistic sampling", "Cluster sampling"]},
    {"n": 19, "stem": "The level of significance is the", "opts": ["maximum allowable probability of Type II error.", "maximum allowable probability of Type I error.", "same as the confidence coefficient.", "same as the p-value."]},
    {"n": 20, "stem": "What is the distinction between a population parameter and a sample statistic?", "opts": ["A population parameter is only based on conceptual measurements, but a sample statistic is based on a combination of real and conceptual measurements.", "A sample statistic changes each time you try to measure it, but a population parameter remains fixed.", "A population parameter changes each time you try to measure it, but a sample statistic remains fixed across samples.", "The true value of a sample statistic can never be known but the true value of a population parameter can be known."]},
    {"n": 21, "stem": "Two types of errors associated with hypothesis testing are Type I and Type II. A Type II error is committed when", "opts": ["we reject the null hypothesis whilst the alternative hypothesis is true.", "we fail to reject a null hypothesis when it is not true.", "we reject a null hypothesis when it is true.", "None of the above."]},
    {"n": 22, "stem": "Parametric tests, unlike non-parametric tests, make certain assumptions about", "opts": ["The population size", "The underlying distribution", "The sample size", "All of the above"]},
    {"n": 23, "stem": "The Consumer Price Index (CPI) falls in the category of", "opts": ["A simple index", "An aggregate index", "An inflationary index", "None of the above"]},
    {"n": 24, "stem": "In forecasting, another name for the regression method is the", "opts": ["Linear method", "Univariate method", "Time series method", "Causal method"]},
    {"n": 25, "stem": "Two events are mutually exclusive if", "opts": ["they are exclusively connected.", "they cannot occur together.", "they exclusively include mutuality.", "they occur simultaneously."]},
    {"n": 26, "stem": "The mean of the sample means is", "opts": ["a biased estimator of the population.", "an unbiased estimator of the population mean.", "an unbiased estimator of the population variance.", "All of the above"]},
    {"n": 27, "stem": "The most commonly used formula to describe a linear relationship is", "opts": ["ŷ = b0 + b1x + b2x²", "ŷ = b0 + b1x", "ŷ = b0 + b1x + b2x³", "ŷ = b0 + b1x²"]},
    {"n": 28, "stem": "For the chi-square test to be effective, the expected value for each cell in the contingency table has to be at least", "opts": ["3", "5", "10", "30"]},
    {"n": 29, "stem": "The null hypothesis of the sign test is that", "opts": ["Half the ranks are less than the median and half greater than the median.", "Half the ranks are less than the mean and half greater than the mean.", "The lower half of the ranks has the same mean as the upper half.", "The lower half of the ranks has the same standard deviation as the upper half."]},
    {"n": 30, "stem": "Ten pairs of piglets were selected to test the effect of a vitamin supplement on early growth. The piglets in each pair were siblings of high birth weight. One piglet in each pair was given the supplement and the other was not. After two months, the weight of each piglet was recorded. The researcher would like to test the research hypothesis that the supplement increases the growth rate of piglets against the null hypothesis that it has no effect. The most appropriate test would be", "opts": ["The normal test", "The paired-sample Student t-test", "The Student t-test for two independent samples", "The chi-squared test of homogeneity"]},
], ensure_ascii=False)

KEY = {
    1: ("d", "Published sources give secondary data; interviews, correspondents and mailed questionnaires collect primary data."),
    2: ("d", "Mean (23) < median (24) < mode (25): the long tail is to the left, so the distribution is negatively skewed."),
    3: ("c", "Chance (unpredictable) variation in observations is random error; measurement and instrument errors can be systematic."),
    4: ("d", "Sampling only college students leaves out most of the population of interest (undercoverage), a selection bias; a is response (wording) bias and b is non-response."),
    5: ("b", "Expected counts are the counts we would expect if the null hypothesis were true."),
    6: ("d", "The components are secular trend, seasonal, cyclical and irregular (random) variations; 'regular variations' is not one."),
    7: ("a", "A good estimator is unbiased, consistent, efficient and sufficient; biasedness is not a desirable property."),
    8: ("d", "Every variable is quantitative or categorical (I true); categorical variables are not continuous (II false); quantitative variables can be discrete, e.g. counts (III true)."),
    9: ("b", "The population mean is μ, not x (I false); a sample is part of the population so it cannot be larger (II true); the population mean is a parameter (III false)."),
    10: ("c", "The p-value is the probability, under H0, of a result at least as extreme as the one observed; it may be above or below alpha."),
    11: ("c", "P(A and B both occur) is the probability of the intersection, not the union."),
    12: ("d", "The standard error is the standard deviation of a sampling distribution and is estimated from sample statistics; d reverses this, so it is not true."),
    13: ("b", "CV = SD / mean x 100 = 5/25 x 100 = 20%."),
    14: ("d", "The second central moment E(X - μ)² is the variance."),
    15: ("c", "The t distribution for a mean assumes the population is (approximately) normal, with σ unknown."),
    16: ("d", "ANOVA tests whether the means of two or more populations (treatments) are equal, using sample data."),
    17: ("c", "In a binomial experiment the probability of success stays the same on every trial."),
    18: ("c", "Convenience sampling does not give every unit a known chance of selection: it is non-probability sampling."),
    19: ("b", "The significance level α is the maximum probability of a Type I error the researcher accepts."),
    20: ("b", "A statistic varies from sample to sample; the parameter is a fixed (usually unknown) value."),
    21: ("b", "A Type II error is failing to reject H0 when H0 is false."),
    22: ("b", "Parametric tests assume a form for the population distribution (e.g. normality); non-parametric tests do not."),
    23: ("b", "The CPI is a weighted aggregate index of the prices of a basket of many goods and services, not a simple (single-item) index."),
    24: ("d", "Regression forecasting explains the variable by other (causal/ associative) variables, so it is called the causal method."),
    25: ("b", "Mutually exclusive events cannot occur together: P(A and B) = 0."),
    26: ("b", "E(X̄) = μ: the mean of the sampling distribution of the mean equals the population mean (unbiased)."),
    27: ("b", "A straight line ŷ = b0 + b1x; the others contain squared or cubed terms (curvilinear)."),
    28: ("b", "The usual rule is an expected count of at least 5 in each cell."),
    30: ("b", "The piglets are matched sibling pairs, so the differences within pairs are analysed with a paired t-test (one-sided here)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In a sign test for a single median, the null hypothesis is that", ["the population median equals the hypothesised value, so each observation is equally likely to fall above or below it", "the population mean equals the hypothesised value", "the ranks of the positive and negative differences have equal sums", "the population variance equals the hypothesised value"], "a",
            "The sign test uses only the signs (+ or -) of the differences from the hypothesised median: under H0, P(+) = P(-) = 0.5. The signed-rank sums belong to the Wilcoxon test."),
    saq(1, T, "Consider the data set {52, 55, 58, 59, 63, 66, 68, 70, 74, 83, 87, 88, 89, 90, 91, 92, 93, 95, 99}. Draw a stem-and-leaf plot of this data set.",
        [("Stems 5 to 9 (tens) with leaves (units) in order: 5 | 2 5 8 9; 6 | 3 6 8; 7 | 0 4; 8 | 3 7 8 9; 9 | 0 1 2 3 5 9", 3), ("Key/legend (e.g. 5 | 2 = 52) and all 19 values shown, leaves aligned", 1), ("Brief comment on shape (most values in the 80s and 90s, left-skewed)", 1)],
        """Stem (tens) | Leaf (units)
5 | 2 5 8 9
6 | 3 6 8
7 | 0 4
8 | 3 7 8 9
9 | 0 1 2 3 5 9
Key: 5 | 2 means 52. All 19 values appear (4 + 3 + 2 + 4 + 6 = 19), leaves in increasing order and evenly spaced so the plot works like a histogram on its side. Shape: the 90s row is the longest; the data bunch in the 80s and 90s with a tail towards the lower values (left-skewed); median = 10th value = 83."""),
    saq(2, T, "Consider the data set {5, 6, 7, 10, 12}. Compute the sum of squares of this data set. [Hint: SS = Σx² = Σ(X - X̄)², where x = X - X̄]",
        [("Mean X̄ = 40/5 = 8", 1), ("Deviations -3, -2, -1, 2, 4 (sum 0)", 1.5), ("Squares 9, 4, 1, 4, 16", 1.5), ("SS = 34 (check: ΣX² - (ΣX)²/n = 354 - 320 = 34)", 1)],
        """Mean X̄ = (5 + 6 + 7 + 10 + 12)/5 = 40/5 = 8.
Deviations x = X - X̄: -3, -2, -1, 2, 4 (they sum to 0).
Squared deviations: 9, 4, 1, 4, 16.
SS = Σ(X - X̄)² = 9 + 4 + 1 + 4 + 16 = 34.
Check with the computational formula: ΣX² = 25 + 36 + 49 + 100 + 144 = 354; SS = ΣX² - (ΣX)²/n = 354 - 1600/5 = 354 - 320 = 34."""),
    saq(3, T, "What is a Completely Randomized Design? Explain with an example.",
        [("Definition: treatments allocated to experimental units entirely at random (each unit equally likely to get any treatment); no blocking", 2), ("Features/conditions: homogeneous units, any number of treatments and replications (equal or unequal), analysed by one-way ANOVA; error df = N - t", 1), ("A suitable worked example (e.g. 4 fertilisers on 20 similar plots, 5 plots each by lottery, compare mean yields by one-way ANOVA)", 2)],
        """A Completely Randomized Design (CRD) is the simplest experimental design: the treatments are allocated to the experimental units completely at random, so that every unit has an equal chance of receiving any treatment. There is no blocking or grouping of units, so it is used when the experimental units are homogeneous (e.g. in a laboratory or greenhouse). It allows any number of treatments and equal or unequal replications, and the data are analysed by one-way ANOVA (total variation = between treatments + error; error df = N - t). It is simple and flexible but less precise when units vary.
Example: to compare four rice fertilisers A, B, C and D, a researcher takes 20 similar pots, numbers them 1-20 and uses random numbers (or a lottery) to assign each fertiliser to 5 pots. Yields are recorded and a one-way ANOVA F-test (with 3 and 16 df) checks whether the mean yields of the four fertilisers differ."""),
    saq(4, T, "Explain Type I and Type II errors in testing of a hypothesis.",
        [("Type I error: rejecting H0 when it is true; probability α (level of significance)", 2), ("Type II error: failing to reject (accepting) H0 when it is false; probability β; power = 1 - β", 2), ("Example or table of decisions, and trade-off (lowering α raises β for fixed n; larger n reduces both)", 1)],
        """In a test we decide either to reject H0 or not to reject it, and H0 is either true or false, so two kinds of wrong decision are possible.
Type I error: rejecting the null hypothesis when it is actually true (a 'false alarm'). Its probability is α, the level of significance, fixed by the researcher (e.g. 0.05).
Type II error: failing to reject (accepting) the null hypothesis when it is actually false (a 'missed effect'). Its probability is β; 1 - β is the power of the test.
Example: H0 'the new drug is no better than the old one'. A Type I error is concluding the drug works when it does not; a Type II error is concluding it does not work when it does.
For a fixed sample size, reducing α increases β; both can be reduced only by increasing the sample size (or a more efficient design)."""),
]

C1 = """Case 1: Research proposal on alcohol abuse
Assume that there is a fund available to conduct a study on alcohol abuse. Your task is to come up with a good proposal. You may use the following structure when writing your proposal: Title [3 marks]; Background information/ brief summary of existing literature [10 marks]; The hypothesis and the objectives [8 marks]; Methodology (e.g. techniques, sample size, target population and data analysis) [20 marks]; Ethical considerations [4 marks]; Dissemination plan [5 marks]."""
C2 = """Case 2: Comparing two groups of IQ scores
From appropriately selected samples, two sets of IQ scores are obtained. For group 1, X̄ = 104, S = 10 and n = 16; for group 2, X̄ = 112, S = 8 and n = 14. At the 5% significance level, is there a significant difference between the two groups? Show all the steps to support your answer. (A t table is given with the case.)"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("a) Write a suitable title for your proposal.", 3,
       [("Clear, specific title naming the topic (alcohol use/ abuse), population, place and time (and design)", 3)],
       "Example: \"Prevalence and determinants of harmful alcohol use among adults aged 18-69 years in Bhutan, 2017: a nationwide cross-sectional household survey\". A good title is short and specific: it names the outcome (harmful alcohol use), the population (adults 18-69), the place (Bhutan, or a named dzongkhag) and the design/ time."),
    it("b) Write the background information and a brief summary of existing literature.", 10,
       [("Problem statement: alcohol as a public health and social problem (liver disease, injuries, road accidents, violence, poverty, productivity); cultural acceptance of home-brewed alcohol (ara, bangchang)", 4), ("What is already known: national surveys/ health reports (e.g. Annual Health Bulletin, WHO STEPS survey), policies (e.g. alcohol control policy, taxes, licensing) and international evidence (WHO)", 3), ("Gap and rationale: what is not known (e.g. drinking patterns by age/ region, determinants, effect of policy), why this study is needed and how results will be used", 3)],
       """Alcohol is one of the leading public health and social problems. Harmful drinking causes liver disease (alcohol-related liver disease is regularly reported among the leading causes of death in Ministry of Health reports), injuries and road accidents, domestic violence, family breakdown, school drop-out, poverty and lost productivity. In Bhutan alcohol is socially and culturally accepted: home-brewed ara and bangchang are offered at rituals and festivals, and drinking often starts young.
Existing evidence: national surveys such as the WHO STEPS survey of non-communicable disease risk factors and the Ministry of Health's Annual Health Bulletin report the share of current and heavy drinkers and the alcohol-related disease burden (quote the latest figures); the government has responded with alcohol control measures (taxes, licensing and sale hours, drink-driving rules). International literature (WHO Global status report on alcohol and health) links harmful use to age, sex, income, occupation, peer influence and availability, and shows that price, availability and marketing controls work.
Gap and rationale: up-to-date, representative data on patterns of harmful drinking by age, sex, region and occupation, and on its determinants, are limited. This study will provide them so that the Ministry of Health and other agencies can target prevention and treatment services."""),
    it("c) State the hypotheses and the objectives of the study.", 8,
       [("General objective: e.g. to estimate the prevalence and identify determinants of harmful alcohol use", 2), ("Specific objectives (at least 3, SMART): prevalence by age/ sex/ region; associated factors; consequences/ health-seeking; awareness of policy", 3), ("Testable hypotheses written as H0/ H1 (e.g. H0: no association between sex/ income/ place of residence and harmful drinking; H1: there is an association)", 3)],
       """General objective: to estimate the prevalence of harmful alcohol use among adults (18-69 years) in Bhutan and identify the factors associated with it.
Specific objectives: 1. To estimate the prevalence of current drinking, heavy episodic (binge) drinking and alcohol use disorders (e.g. by AUDIT score) by sex, age group, urban/ rural residence and dzongkhag. 2. To identify socio-demographic and economic factors (age, sex, education, income, occupation, marital status) associated with harmful drinking. 3. To describe the health and social consequences reported by drinkers and their use of treatment services. 4. To assess awareness of and attitudes towards alcohol control measures.
Hypotheses: H0: there is no association between sex and harmful alcohol use; H1: harmful alcohol use differs between men and women. H0: the prevalence of harmful use is the same in urban and rural areas; H1: it differs. H0: income is not associated with harmful use; H1: it is."""),
    it("d) Describe the methodology: techniques, sample size, target population and data analysis.", 20,
       [("Study design: cross-sectional household survey (quantitative), possibly with qualitative interviews/ FGDs", 3), ("Target population, sampling frame (e.g. NSB census enumeration areas/ households), inclusion/ exclusion criteria", 3), ("Sampling technique: multi-stage stratified cluster sampling (strata dzongkhag x urban/rural; PPS selection of EAs; systematic selection of households; one adult per household by Kish grid)", 4), ("Sample size with formula and working: n = z²p(1-p)/e² = 384 (p = 0.5, e = 0.05), x design effect (e.g. 2) and non-response (e.g. 10%) ≈ 850", 4), ("Data collection: structured questionnaire (e.g. WHO AUDIT/ STEPS items), pre-test, trained enumerators, tablets/ CAPI, quality control", 3), ("Data analysis: weighting, descriptive statistics and prevalence with 95% CI, chi-square tests, logistic regression (odds ratios), software (SPSS/ Stata/ R)", 3)],
       """Design: a nationwide cross-sectional household survey (quantitative), with a small qualitative part (in-depth interviews/ focus groups with drinkers, families and health workers) to explain the numbers.
Target population: Bhutanese adults aged 18-69 years living in private households; excluded: people in institutions and those too ill to answer. Sampling frame: the latest census enumeration areas (EAs) and household listings from the National Statistics Bureau.
Sampling: multi-stage stratified cluster sampling - strata = dzongkhag x urban/ rural; stage 1: EAs selected with probability proportional to size; stage 2: a fixed number of households (e.g. 15) selected by systematic random sampling from a fresh listing; stage 3: one eligible adult per household chosen at random (Kish grid). This gives a representative, roughly self-weighting sample at manageable cost.
Sample size: n0 = z²p(1 - p)/e² = 1.96² x 0.5 x 0.5 / 0.05² = 384 (p = 0.5 gives the largest n when prevalence is unknown; e = 5 percentage points). Allowing a design effect of 2 for clustering gives 768, and 10% non-response gives 768/0.9 ≈ 854, about 860 adults (more if separate estimates by sex or region are needed: n per domain).
Data collection: a structured, pre-tested questionnaire in Dzongkha/ English using standard tools (WHO AUDIT for alcohol use disorders, STEPS alcohol module, background questions); trained enumerators using tablets (CAPI), with supervision, back-checks and range/ consistency checks.
Analysis: data cleaned and weighted (design weights adjusted for non-response); descriptive statistics and prevalence with 95% confidence intervals allowing for the survey design; chi-square tests for associations; multiple logistic regression for the determinants of harmful use (adjusted odds ratios, 95% CI, p < 0.05); qualitative data analysed thematically; software SPSS, Stata or R."""),
    it("e) Explain the ethical considerations.", 4,
       [("Ethical approval (e.g. Research Ethics Board of Health) and administrative permission", 1), ("Informed, voluntary consent; right to withdraw; assent/ parental consent for minors if included", 1), ("Privacy and confidentiality: private interview, anonymised data, secure storage", 1), ("Do no harm: sensitive topic, referral of people with alcohol problems to counselling/ treatment, no stigma", 1)],
       "1. Obtain ethical approval from the national health research ethics board (Research Ethics Board of Health) and permission from local authorities before fieldwork. 2. Informed consent: explain the purpose, risks and benefits; participation is voluntary and people may stop at any time. 3. Privacy and confidentiality: interview in private, use ID codes instead of names, store data securely and report only grouped results. 4. Do no harm: alcohol use is sensitive and stigmatised, so ask questions respectfully and give information on, or refer to, counselling and treatment services for respondents with drinking problems."),
    it("f) Describe the dissemination plan.", 5,
       [("Report and policy brief to the funder, Ministry of Health and policy makers", 2), ("Validation/ dissemination workshop with stakeholders", 1), ("Public and community dissemination: media, plain-language summaries, website", 1), ("Scientific dissemination: journal article, conferences; anonymised data archived", 1)],
       "1. Submit the full report and a short policy brief with key findings and recommendations to the funder, the Ministry of Health and other agencies working on alcohol (e.g. police, local governments). 2. Hold a national dissemination/ validation workshop with stakeholders. 3. Reach the public through plain-language summaries, infographics, newspapers, radio/ TV and social media, and share results with participating communities. 4. Publish in a peer-reviewed journal and present at conferences; archive the anonymised data set for further research."),
])
STEP = "Answer this step of the test."
Q += case(GROUP_TAG, 2, T, C2, image="/papers/me/tech3-statistics-2016-t-table.png", items=[
    it("a) " + STEP + " State the null and alternative hypotheses, the test to be used and its assumptions.", 8,
       [("H0: μ1 = μ2; H1: μ1 ≠ μ2 (two-tailed, α = 0.05)", 3), ("Test: two independent samples t-test (σ unknown, small samples)", 2), ("Assumptions: independent random samples, populations approximately normal, equal population variances (S² 100 and 64, ratio 1.56 - reasonable; F-test not significant)", 3)],
       """H0: μ1 = μ2 (no difference between the mean IQ of the two groups); H1: μ1 ≠ μ2 (the means differ). Two-tailed test at α = 0.05, since the question asks only whether there is a difference.
Test: the two-independent-samples (pooled-variance) Student t-test, because the population standard deviations are unknown and the samples are small (16 and 14).
Assumptions: the two samples are independent random samples; IQ scores are approximately normally distributed in each population; the two population variances are equal (sample variances 100 and 64, ratio 1.56 - well below the critical F(15, 13) ≈ 3.05 at the 5% level, so the assumption is reasonable)."""),
    it("b) " + STEP + " Calculate the pooled variance and the standard error of the difference between the means.", 12,
       [("Pooled variance formula sp² = [(n1-1)S1² + (n2-1)S2²]/(n1+n2-2)", 3), ("sp² = (15 x 100 + 13 x 64)/28 = 2332/28 = 83.29; sp = 9.13", 4), ("SE = sp √(1/n1 + 1/n2) = 9.13 x √(1/16 + 1/14) = 9.13 x 0.366 = 3.34", 5)],
       """Pooled variance: sp² = [(n1 - 1)S1² + (n2 - 1)S2²] / (n1 + n2 - 2) = (15 x 10² + 13 x 8²) / (16 + 14 - 2) = (1500 + 832)/28 = 2332/28 = 83.29, so sp = √83.29 = 9.13.
Standard error of (X̄1 - X̄2): SE = sp √(1/n1 + 1/n2) = 9.13 x √(1/16 + 1/14) = 9.13 x √(0.0625 + 0.0714) = 9.13 x √0.1339 = 9.13 x 0.366 = 3.34."""),
    it("c) " + STEP + " Calculate the test statistic.", 10,
       [("Formula t = (X̄1 - X̄2) / SE (difference under H0 = 0)", 3), ("Difference X̄1 - X̄2 = 104 - 112 = -8", 2), ("t = -8/3.34 = -2.40 (|t| = 2.40)", 5)],
       "t = [(X̄1 - X̄2) - (μ1 - μ2)] / SE, with μ1 - μ2 = 0 under H0. X̄1 - X̄2 = 104 - 112 = -8. t = -8 / 3.34 = -2.40 (|t| ≈ 2.40)."),
    it("d) " + STEP + " State the degrees of freedom and find the critical value from the t table.", 8,
       [("df = n1 + n2 - 2 = 16 + 14 - 2 = 28", 3), ("Two-tailed α = 0.05 (t.975 column): critical value 2.048", 3), ("Rejection region: |t| > 2.048 (t < -2.048 or t > 2.048)", 2)],
       "Degrees of freedom = n1 + n2 - 2 = 16 + 14 - 2 = 28. For a two-tailed test at α = 0.05 (0.025 in each tail, column t.975), the t table gives t(0.025, 28) = 2.048. Rejection region: reject H0 if t < -2.048 or t > 2.048."),
    it("e) " + STEP + " Make the decision and state the conclusion in plain words. Comment on the p-value and on what would change if the variances were not assumed equal.", 12,
       [("Decision: |t| = 2.40 > 2.048, t falls in the rejection region: reject H0", 3), ("p-value: between 0.02 and 0.05 (≈ 0.024; table: 2.40 lies between 2.048 and 2.467 for df 28) < 0.05", 3), ("Conclusion in plain words: significant difference; group 2's mean IQ (112) is higher than group 1's (104) by about 8 points", 3), ("Welch (unequal variances) check: SE = √(100/16 + 64/14) = 3.29, t = -2.43, df ≈ 28 - same decision; 95% CI for difference -8 ± 2.048 x 3.34 = (-14.8, -1.2) excludes 0", 3)],
       """Decision: the calculated |t| = 2.40 is greater than the critical value 2.048 (t = -2.40 lies in the lower rejection region), so we reject H0 at the 5% level.
p-value: for df = 28, 2.40 lies between 2.048 (two-tailed 0.05) and 2.467 (two-tailed 0.02), so 0.02 < p < 0.05 (exact p ≈ 0.024), less than 0.05.
Conclusion: there is a statistically significant difference between the mean IQ scores of the two groups; group 2 (mean 112) scores on average about 8 points higher than group 1 (mean 104). A 95% confidence interval for μ1 - μ2 is -8 ± 2.048 x 3.34 = -8 ± 6.84 = (-14.8, -1.2), which does not contain 0 - consistent with rejecting H0.
Unequal variances (Welch test): SE = √(100/16 + 64/14) = √(6.25 + 4.57) = 3.29, t = -8/3.29 = -2.43 with about 28 df, so the decision is the same; the conclusion does not depend on the equal-variance assumption."""),
])
PATTERN = STANDARD

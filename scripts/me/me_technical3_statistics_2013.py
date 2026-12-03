"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2013 (14 October 2013) - real paper (PDF sent by
the founder). Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5, Case I
or II x 50, so it is ADDED to the pattern.
MCQ text checked against the PDF: the automatic parse broke the fraction options of MCQs 10, 11, 12 and 28 and the
symbols of MCQs 17 and 26 (theta, y-hat): restored from the page images.
Re-layout: the paper prints no marks for the short answers or case parts. Each short answer is a single calculation and
is marked out of 5 (formula, substitution, answer, interpretation). Case 1 (MPI survey design) parts (a)-(e) become five
case questions of 10 marks each (50). Case 2 (hypothesis test on attitudes to smoking) has three printed parts; part (c)
asks three things, so it is split into (c)(i), (c)(ii), (c)(iii); marks 10 + 8 + 10 + 10 + 12 = 50.
Corrections: short answer 3 prints 'two roads between towns A and B, three roads between towns A and C ... routes between
A and C' - as printed the answer would simply be 3; the intended (standard) question is three roads between B and C, so
routes from A to C through B = 2 x 3 = 6. The stem is corrected and flagged. Case 2 (c) prints 'will he reject H1?'; the
source problem (and the logic of the test) asks about the null hypothesis H0: written as H0 and noted in the answer.
Keys worked out by calculation: MCQ 2 (sorted 3, 4, 6, 7, 8, 9: median (6 + 7)/2 = 6.5), MCQ 4 (midrange (426 + 740)/2 =
583), MCQ 9 (3! = 6), MCQ 11 (2/6 = 1/3), MCQ 12 (6 men, 3 of them DPT: 3/6 = 1/2), MCQ 16 (sigma = SE x
sqrt(n) = 2 x 8 = 16); SAQ 1 (z = (115 - 118)/11 = -0.27), SAQ 2 (z = (19 - 15)/2 = 2), SAQ 3 (6 routes), SAQ 4
(E(X) = 21/6 = 3.5).
Judgement notes: MCQ 23 key 'None of the above' (zero covariance means uncorrelated, which does not imply independence);
MCQ 18 key 'ordinal' (attitude and prestige scales rank people; they are sometimes treated as interval in practice);
MCQ 30 key 'expenditure' (Bhutan's poverty line uses per capita household consumption expenditure from the Bhutan Living
Standards Survey - NSB Poverty Analysis Report; https://www.nsb.gov.bt/).
Replaced by new MCQs (marked new): 5 (sample variance of 2, 5, 7, 9, 12 is 58/4 = 14.5 and the population variance 11.6;
the option '11.16' looks like a misprint of 11.6, so the key depends on reading the misprint: flawed), 6 (SD = 0: all
values equal the mean, which also makes them 'equally distant from the mean', so 'Both' is defensible: ambiguous), 27
('which is determined first' in a survey - order of stratification, sample size, allocation and domains is a matter of
opinion; no single key).
Repeats (dropped, not padded): MCQ 10 (ace of diamonds, 1/52) is word for word the live BCSE 2015 Statistics MCQ 21;
MCQ 15 (percentage of a normal distribution within one standard deviation) asks the same as the live 2015 MCQ 26
('According to the empirical rule ...'). MCQ 21 'A parameter is' already exists live word for word in another paper, so
the stem reads 'In statistics, a parameter is'. Part I therefore has 25 real + 3 new = 28 MCQs.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2013, batch 1"
GROUP_TAG = "stat2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Statistics", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

MCQ = r"""[
 {
  "n": 1,
  "stem": "The weights of students in a class are an example of",
  "opts": [
   "Discrete variables",
   "Continuous variables",
   "None of the above",
   "Both the above"
  ]
 },
 {
  "n": 2,
  "stem": "Given the age of 6 children as 3, 6, 4, 7, 9 and 8. The median age is",
  "opts": [
   "4",
   "7",
   "6.5",
   "7.5"
  ]
 },
 {
  "n": 3,
  "stem": "The measure which is most affected by addition of extreme measurements is",
  "opts": [
   "Mean",
   "Median",
   "Mode",
   "None of the above"
  ]
 },
 {
  "n": 4,
  "stem": "Find the midrange of this sample of scores in class X exams. The sample had the smallest observation of 426 and largest at 740.",
  "opts": [
   "314",
   "583",
   "740",
   "426"
  ]
 },
 {
  "n": 5,
  "stem": "Find the variance of the sample of observations 2, 5, 7, 9, 12?",
  "opts": [
   "11.16",
   "10",
   "8",
   "None of the above"
  ]
 },
 {
  "n": 6,
  "stem": "What can be said about a sample of observations whose standard deviation is zero?",
  "opts": [
   "The n observations are equally distant from the mean",
   "The n observations are equal to the mean",
   "None of the above",
   "Both the above"
  ]
 },
 {
  "n": 7,
  "stem": "When analyzing sample surveys weights are used. This is done to",
  "opts": [
   "Make indicators representative at domain level",
   "Make sample data more error free",
   "None of the above",
   "Both the above"
  ]
 },
 {
  "n": 8,
  "stem": "Negatively skewed data means",
  "opts": [
   "Data is evenly spread",
   "Extreme values in the upper half of the curve",
   "Extreme values in the lower half of the curve",
   "None of the above"
  ]
 },
 {
  "n": 9,
  "stem": "In how many ways may 3 books be placed next to each other on a shelf?",
  "opts": [
   "9 different ways",
   "7 different ways",
   "6 different ways",
   "3 different ways"
  ]
 },
 {
  "n": 10,
  "stem": "A deck of playing cards is thoroughly shuffled and a card is drawn from the deck. What is the probability that the card drawn is the ace of diamond? 1",
  "opts": [
   "13 1",
   "4 1",
   "52",
   "None of the above"
  ]
 },
 {
  "n": 11,
  "stem": "In a single throw of a single dice, find the probability of obtaining either a 2 or a 5. 1",
  "opts": [
   "2 1",
   "6 1",
   "3",
   "None of the above"
  ]
 },
 {
  "n": 12,
  "stem": "A committee is composed of six PDP and five DPT NA members. Three of the PDP members are men and 3 of DPT members are men. If a man is chosen for chairman, what is the probability that he is a DPT member? 5",
  "opts": [
   "11 6",
   "11 1",
   "2",
   "None of the above"
  ]
 },
 {
  "n": 13,
  "stem": "For nationwide studies, the usual sampling methodology adopted is",
  "opts": [
   "Simple Random Sampling",
   "Multi-stage sampling",
   "Circular Systematic Sampling",
   "None of the above"
  ]
 },
 {
  "n": 14,
  "stem": "The total of all probabilities in a sampling distribution is always",
  "opts": [
   "100",
   "1",
   "None of the above",
   "Both the above"
  ]
 },
 {
  "n": 15,
  "stem": "Any normal distribution has what percent of the distribution within one standard deviation of the mean?",
  "opts": [
   "95.44%",
   "68.26%",
   "None of the above",
   "Both the above"
  ]
 },
 {
  "n": 16,
  "stem": "A psychologist wishes to determine the variation in I.Q.s of the population in his city. He takes many random samples of size 64. The standard error of the mean is found to be equal to 2. What is the population standard deviation?",
  "opts": [
   "14",
   "15",
   "16",
   "17"
  ]
 },
 {
  "n": 17,
  "stem": "The term unbiased estimator means ",
  "opts": [
   "E    n 1",
   "E    ",
   "None of the above",
   "Both the above"
  ]
 },
 {
  "n": 18,
  "stem": "Many types of variables in the social sciences such as scales measuring prestige, political efficacy, prejudice or political orientation are",
  "opts": [
   "Nominal level variables",
   "Ordinal level variables",
   "Interval level variables",
   "None of the above"
  ]
 },
 {
  "n": 19,
  "stem": "A magazine printed a survey in its monthly issue and asked readers to fill it out and send it in. Over 1000 readers did so. This type of sample is called",
  "opts": [
   "A cluster sample",
   "A self-selected sample",
   "A stratified sample",
   "A simple random sample"
  ]
 },
 {
  "n": 20,
  "stem": "Principal component analysis is used to transform a given set of observed variables into another set of variables whose",
  "opts": [
   "Variance can be more easily explained",
   "Mean can be more easily explained",
   "None of the above",
   "Both the above"
  ]
 },
 {
  "n": 21,
  "stem": "A parameter is",
  "opts": [
   "Summary measure to describe a characteristic of the population",
   "Summery measure to describe a characteristic of the sample",
   "Totality of things under consideration",
   "Proportion of population selected for analysis"
  ]
 },
 {
  "n": 22,
  "stem": "Which of the following is an example of a discrete distribution?",
  "opts": [
   "Poisson density function",
   "Exponential density function",
   "Normal; density function",
   "None of the above"
  ]
 },
 {
  "n": 23,
  "stem": "If the covariance between two random variables X and Y is zero, then",
  "opts": [
   "X and Y are dependent",
   "X and Y are independent",
   "X and Y move in the same direction",
   "None of the above"
  ]
 },
 {
  "n": 24,
  "stem": "If we change the confidence level from 97 percent to 96 percent when constructing a confidence interval for the population mean, we can expect the size of the interval to",
  "opts": [
   "Decrease",
   "Increase",
   "Stay the same",
   "None of the above"
  ]
 },
 {
  "n": 25,
  "stem": "The variability is maximum for proportions when the value of p is",
  "opts": [
   "0.05",
   "0.25",
   "0.5",
   "0.75"
  ]
 },
 {
  "n": 26,
  "stem": "The following equation is provided: ŷ  b0  b1 x . Here b1 refers to",
  "opts": [
   "Dependent variable",
   "Independent variable",
   "Intercept",
   "Slope"
  ]
 },
 {
  "n": 27,
  "stem": "In conducting surveys, which statement given below is true?",
  "opts": [
   "Stratification is determined first",
   "Sample size is determined first",
   "Sample allocation is determined first",
   "Domain identification is determined first"
  ]
 },
 {
  "n": 28,
  "stem": "Coefficient of variation is defined as s",
  "opts": [
   "n s",
   "x x",
   "s",
   "None of the above"
  ]
 },
 {
  "n": 29,
  "stem": "The GDP of a country can be estimated by which of the following method?",
  "opts": [
   "Expenditure approach",
   "Income approach",
   "Production approach",
   "All the above"
  ]
 },
 {
  "n": 30,
  "stem": "Poverty determination in Bhutan follows the World Bank’s methodology of Cost of Basic Needs Approach. Currently Bhutan bases it on",
  "opts": [
   "Income",
   "Expenditure",
   "None of the above",
   "Both the above"
  ]
 }
]"""
FIX = {
    11: {"stem": "In a single throw of a single die, find the probability of obtaining either a 2 or a 5.", "opts": ["1/2", "1/6", "1/3", "None of the above"]},
    12: {"stem": "A committee is composed of six PDP and five DPT National Assembly members. Three of the PDP members are men and 3 of the DPT members are men. If a man is chosen for chairman, what is the probability that he is a DPT member?", "opts": ["5/11", "6/11", "1/2", "None of the above"]},
    17: {"stem": "The term unbiased estimator (of a parameter θ, estimated by θ̂) means", "opts": ["E(θ̂) = θ/(n − 1)", "E(θ̂) = θ", "None of the above", "Both the above"]},
    21: {"stem": "In statistics, a parameter is", "opts": ["Summary measure to describe a characteristic of the population", "Summary measure to describe a characteristic of the sample", "Totality of things under consideration", "Proportion of population selected for analysis"]},
    22: {"opts": ["Poisson distribution", "Exponential density function", "Normal density function", "None of the above"]},
    26: {"stem": "The following equation is provided: ŷ = b0 + b1x. Here b1 refers to the"},
    28: {"opts": ["s/√n", "s/x̄", "x̄/s", "None of the above"]},
}
KEY = {
    1: ("b", "Weight can take any value in a range (e.g. 52.35 kg), so it is a continuous variable."),
    2: ("c", "Sorted: 3, 4, 6, 7, 8, 9. With 6 values the median is the mean of the 3rd and 4th: (6 + 7)/2 = 6.5."),
    3: ("a", "The mean uses every value, so an extreme value pulls it strongly; the median and mode are resistant."),
    4: ("b", "Midrange = (smallest + largest)/2 = (426 + 740)/2 = 583."),
    7: ("a", "Sampling weights (inverse of the selection probability, adjusted for non-response) make estimates represent the population and its domains; they do not remove errors from the data."),
    8: ("c", "In negatively (left) skewed data the long tail and extreme values are at the lower end; mean < median < mode."),
    9: ("c", "3 books can be arranged in 3! = 3 x 2 x 1 = 6 ways."),
    11: ("c", "Two favourable faces (2 and 5) out of six: P = 2/6 = 1/3."),
    12: ("c", "There are 3 + 3 = 6 men, of whom 3 are DPT members: P(DPT | man) = 3/6 = 1/2."),
    13: ("b", "Nationwide surveys (e.g. household and living standards surveys) usually use multi-stage (stratified, clustered) sampling: areas first, then households."),
    14: ("b", "Probabilities in any probability distribution, including a sampling distribution, add up to 1."),
    16: ("c", "SE = sigma/sqrt(n), so sigma = SE x sqrt(n) = 2 x sqrt(64) = 2 x 8 = 16."),
    17: ("b", "An estimator is unbiased when its expected value equals the parameter: E(θ̂) = θ."),
    18: ("b", "Scales of prestige, efficacy, prejudice or political orientation rank people in order but the gaps between scores are not known to be equal: ordinal level."),
    19: ("b", "Readers chose themselves whether to respond, so it is a self-selected (voluntary response) sample, which is likely to be biased."),
    20: ("a", "PCA turns correlated variables into uncorrelated components ordered by the share of total variance they explain, so the variance is explained by fewer variables."),
    21: ("a", "A parameter is a numerical summary of a population characteristic (e.g. population mean); a statistic describes a sample."),
    22: ("a", "The Poisson distribution is defined on counts 0, 1, 2, ..., so it is discrete; the exponential and normal are continuous."),
    23: ("d", "Zero covariance means no linear relationship (uncorrelated); X and Y may still be dependent in a non-linear way, so none of the statements must hold."),
    24: ("a", "A lower confidence level uses a smaller critical value (z for 96% < z for 97%), so the interval becomes narrower."),
    25: ("c", "The variance of a proportion, p(1 - p), is greatest when p = 0.5 (0.25)."),
    26: ("d", "In ŷ = b0 + b1x, b0 is the intercept and b1 is the slope (the change in ŷ for a one-unit change in x)."),
    28: ("b", "Coefficient of variation = s / x̄ (often x 100%); s/√n is the standard error of the mean."),
    29: ("d", "GDP can be measured by the production (value added), income and expenditure approaches; in theory all give the same total."),
    30: ("b", "Bhutan's official poverty line (cost of basic needs) is based on per capita household consumption expenditure measured in the Bhutan Living Standards Survey."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The sample variance (dividing by n - 1) of the observations 2, 4, 6, 8, 10 is",
            ["10", "8", "40", "3.16"], "a",
            "Mean = 6; squared deviations 16 + 4 + 0 + 4 + 16 = 40; sample variance = 40/(5 - 1) = 10 (the population variance, 40/5, is 8)."),
    new_mcq(2, T, "If the same constant 5 is added to every observation in a data set, the standard deviation",
            ["Stays the same", "Increases by 5", "Increases by 25", "Is multiplied by 5"], "a",
            "Adding a constant shifts every value and the mean by the same amount, so the deviations and the standard deviation do not change."),
    new_mcq(3, T, "In stratified random sampling, allocating the sample to strata in proportion to the number of units in each stratum is called",
            ["Proportional allocation", "Neyman (optimum) allocation", "Equal allocation", "Cluster allocation"], "a",
            "Proportional allocation sets n_h = n x N_h/N; Neyman allocation also takes the stratum standard deviations into account."),
]
Q += [
    saq(1, T, "If a random variable X is normally distributed with a mean of 118 and a standard deviation of 11, what z-score corresponds to a raw score of 115?",
        [("Formula z = (x - mu)/sigma", 2), ("Substitution (115 - 118)/11 = -3/11", 1), ("z = -0.27 (to 2 decimals; -0.273)", 1), ("Interpretation: the score is 0.27 standard deviations below the mean", 1)],
        "The z-score shows how many standard deviations a value lies from the mean: z = (x - mu)/sigma = (115 - 118)/11 = -3/11 = -0.27. The raw score of 115 is about 0.27 standard deviations below the mean of 118 (negative z = below the mean)."),
    saq(2, T, "If a distribution has a mean of 15 and a standard deviation of 2, what z-score corresponds to a raw score of 19?",
        [("Formula z = (x - mean)/SD", 2), ("Substitution (19 - 15)/2 = 4/2", 1), ("z = 2", 1), ("Interpretation: 2 standard deviations above the mean (in a normal distribution about 97.7% of values lie below it)", 1)],
        "z = (x - mean)/SD = (19 - 15)/2 = 4/2 = 2. The raw score of 19 is two standard deviations above the mean; if the distribution is normal, about 97.7% of values lie below it."),
    saq(3, T, "There are two roads between towns A and B and three roads between towns B and C. How many different routes may one travel from town A to town C through town B?",
        [("Fundamental (multiplication) principle of counting: if one task can be done in m ways and the next in n ways, both can be done in m x n ways", 2), ("Number of routes = 2 x 3", 1), ("= 6 routes", 1), ("Listing or tree diagram (A-B roads 1, 2 each with B-C roads a, b, c: 1a, 1b, 1c, 2a, 2b, 2c)", 1)],
        "By the fundamental principle of counting, choosing a road from A to B (2 ways) and then a road from B to C (3 ways) gives 2 x 3 = 6 different routes. Listing them with A-B roads 1, 2 and B-C roads a, b, c: 1a, 1b, 1c, 2a, 2b, 2c.",
        issues=["The paper prints 'three roads between towns A and C'; read as B and C (the standard counting question). As printed the answer would be 3 direct roads."]),
    saq(4, T, "Let X be the random variable defined as the number of dots observed on the upturned face of a fair die after a single toss. Find the expected value of X.",
        [("X takes values 1, 2, 3, 4, 5, 6, each with probability 1/6", 1), ("Formula E(X) = sum of x P(x)", 1.5), ("= (1 + 2 + 3 + 4 + 5 + 6)/6 = 21/6", 1.5), ("E(X) = 3.5 (a long-run average; not itself a possible outcome)", 1)],
        "For a fair die X = 1, 2, 3, 4, 5 or 6, each with probability 1/6. E(X) = sum of x P(X = x) = 1(1/6) + 2(1/6) + 3(1/6) + 4(1/6) + 5(1/6) + 6(1/6) = 21/6 = 3.5. Over many tosses the average number of dots approaches 3.5, although 3.5 cannot occur on a single toss."),
]
C1 = """Case 1: Survey to measure the Multidimensional Poverty Index (MPI)
The new government has said that it will look at poverty not only from the income point of view but also measure the Multidimensional Poverty Index (MPI). You are asked to design a survey to measure the MPI. Describe in detail how you will proceed."""
def it(q, mk, kp, mod): return (q, mk, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("a) Describe the survey plan.", 10,
       [("Objectives and scope: national and dzongkhag (urban/rural) MPI estimates; reference period; coverage of all private households", 2),
        ("Organisation: lead agency (NSB) with GNHC/ ministries, steering and technical committees, OPHI/ UNDP technical support; budget; timeline (preparation, pretest, fieldwork, processing, report)", 3),
        ("Frame and sampling plan, questionnaire, manuals; recruitment and training of enumerators and supervisors; pilot/ pretest", 3),
        ("Fieldwork logistics, quality control (supervision, back-checks, CAPI checks), data processing, analysis, dissemination", 2)],
       """1. Objectives: produce a reliable MPI (headcount H, intensity A and MPI = H x A) at national, urban/rural and dzongkhag level, with indicator-wise deprivations, to target policies and monitor progress.
2. Scope and coverage: all private households in all 20 dzongkhags; a fixed reference period; the household and all its members as units of analysis.
3. Institutional set-up: the National Statistics Bureau as implementing agency, a steering committee (GNHC, ministries of health, education, agriculture, works, finance) and a technical committee; technical support from OPHI/ UNDP for the MPI method.
4. Budget and timeline: preparation (3 months), questionnaire design and pretest, listing and sample selection, training (2 weeks), fieldwork (2-3 months), data processing and analysis, report and dissemination.
5. Tools: sampling frame from the latest Population and Housing Census, questionnaires, enumerator and supervisor manuals, CAPI tablets.
6. Field operations: recruitment and training of enumerators and supervisors, pilot survey, field teams by dzongkhag, transport and communication, publicity and informed consent.
7. Quality control: supervision, spot checks and re-interviews, consistency checks built into CAPI, monitoring of response rates.
8. Data processing, weighting, analysis, report writing, dissemination workshop and release of anonymised micro-data."""),
    it("b) List the indicators you would need to generate the MPI.", 10,
       [("Three dimensions with equal weights (1/3 each): health, education, living standards (Alkire-Foster method)", 2),
        ("Health: nutrition (any undernourished member), child mortality", 2),
        ("Education: years of schooling (no member has completed 6 years), school attendance (child of school age not attending)", 2),
        ("Living standards: cooking fuel, sanitation, drinking water, electricity, housing (floor/ roof/ walls), assets", 3),
        ("Deprivation cut-offs; poor if deprived in 1/3 or more of weighted indicators; national MPI may add Bhutan-relevant indicators (e.g. road access, land, livestock) chosen with stakeholders", 1)],
       """The global MPI (Alkire-Foster method, OPHI/ UNDP) uses 3 equally weighted dimensions and 10 indicators:
Health (1/3): (1) nutrition - any adult or child in the household undernourished (1/6); (2) child mortality - any child death in the household in the recent reference period (1/6).
Education (1/3): (3) years of schooling - no household member aged 10+ has completed six years of schooling (1/6); (4) school attendance - any school-age child not attending school up to class 8 (1/6).
Living standards (1/3, 1/18 each): (5) cooking fuel (dung, wood, charcoal); (6) sanitation (unimproved or shared toilet); (7) drinking water (unimproved source or more than 30 minutes' round trip); (8) electricity (no access); (9) housing (inadequate floor, roof or walls); (10) assets (owns no more than one of radio, TV, telephone, computer, animal cart, bicycle, motorbike or refrigerator, and no car).
A household is multidimensionally poor if its weighted deprivation score is 1/3 or more. A national MPI can adapt or add indicators relevant to Bhutan (for example distance to road or health facility, land or livestock ownership), agreed with stakeholders, with clear deprivation cut-offs and weights."""),
    it("c) Describe the questionnaire design.", 10,
       [("Base on the indicator list: every indicator and its cut-off is covered by clear questions; household and individual modules", 3),
        ("Modules: identification/ cover page; household roster (age, sex, relationship); education; health (child deaths - birth history, anthropometry - height/ weight of children and women, BMI); housing and amenities (water, sanitation, fuel, electricity, floor/ roof/ walls); assets; consumption/ income module (to compare with money poverty)", 4),
        ("Good practice: simple, neutral, closed questions with codes, skip patterns, standard definitions, translation into Dzongkha and back-translation, pretest, CAPI programming, consent and confidentiality", 3)],
       """1. Start from the indicator list and cut-offs: each indicator must be measured by one or more clear questions, and nothing unnecessary should be added (to keep the interview short).
2. Structure (modules): cover page (identification, dzongkhag, gewog, urban/rural, interviewer, date, consent); household roster (name, age, sex, relationship, marital status); education (highest class completed, current attendance of children); health (births and deaths of children - birth history; height and weight of children under five and women, to assess nutrition; disability, illness); housing (floor, roof, wall materials, rooms); water, sanitation, cooking fuel and electricity; household assets and land/ livestock; and optionally a consumption/ income module to compare MPI with income poverty.
3. Question design: short, simple and neutral wording; closed questions with pre-coded answers; standard definitions (e.g. improved water source) as in international surveys so results are comparable; logical order with filters and skip instructions; translation into Dzongkha (and other local languages) with back-translation.
4. Testing: pretest and pilot in rural and urban areas, revise; prepare the interviewer manual; programme into CAPI with range and consistency checks; ensure confidentiality."""),
    it("d) Describe the sampling methodology.", 10,
       [("Sampling frame: latest Population and Housing Census enumeration areas/ blocks with household counts, updated by listing", 2),
        ("Design: stratified two-stage cluster sampling - strata = dzongkhag x urban/rural; first stage PSUs (blocks/ EAs) selected with probability proportional to size; second stage a fixed number of households (e.g. 10-15) by systematic random sampling after listing", 4),
        ("Sample size: for the key estimate (MPI headcount) at the level needed, with the expected proportion, margin of error, confidence level, design effect and non-response: n = z^2 p(1 - p) deff / e^2 / response rate; allocation to strata (proportional or power allocation)", 3),
        ("Weights = inverse of selection probabilities, adjusted for non-response; standard errors from the design", 1)],
       """1. Sampling frame: the enumeration areas (blocks) of the latest Population and Housing Census with their household counts, updated by a fresh household listing in the selected areas.
2. Design: stratified two-stage cluster sampling. Strata: each dzongkhag divided into urban and rural (about 40 strata) so that estimates are possible for each domain. First stage: primary sampling units (blocks/ enumeration areas) selected in each stratum with probability proportional to size (number of households). Second stage: after listing, a fixed number of households (e.g. 12) selected in each PSU by systematic random sampling.
3. Sample size: worked out for the main indicator (the MPI headcount) at the domain level: n = z^2 x p(1 - p) x deff / e^2, increased for non-response. For example, with p = 0.2, a relative margin of error of 20% (e = 0.04), z = 1.96 and deff = 2, n = 1.96^2 x 0.16 x 2 / 0.0016 = about 770 households per domain, adjusted for non-response and available budget; allocation to strata may be proportional or a compromise (power) allocation so that small dzongkhags get enough households.
4. Weights: design weight = 1 / (probability of selecting the PSU x probability of selecting the household), adjusted for non-response and calibrated to census projections. Standard errors and confidence intervals are estimated taking strata and clusters into account."""),
    it("e) Describe the tabulation and analysis plans.", 10,
       [("Data processing: editing, coding, cleaning, weighting; compute deprivation for each indicator per household, weighted score c_i", 2),
        ("Identification: poor if c_i >= 1/3 (also vulnerable 20-33%, severe 50%+)", 2),
        ("Aggregation: H = q/n, A = average share of deprivations among the poor, MPI = H x A; with standard errors/ confidence intervals", 3),
        ("Tables/ maps: MPI, H, A by dzongkhag, urban/rural, sex/ age of head; censored headcount of each indicator; contribution of each indicator/ dimension; comparison with income poverty; robustness checks; dissemination", 3)],
       """1. Processing: data entry/ CAPI export, editing and consistency checks, coding, imputation rules for missing data, and applying the sampling weights.
2. Deprivation analysis: for each person (household), compare each indicator with its cut-off (deprived = 1, not deprived = 0) and compute the weighted deprivation score c_i = sum of weights of the indicators in which the household is deprived.
3. Identification: a person is multidimensionally poor if c_i is 1/3 or more; also report 'vulnerable to poverty' (20-33%) and 'severe poverty' (50% or more).
4. Aggregation (Alkire-Foster): headcount ratio H = number of poor / total population; intensity A = average deprivation score among the poor; MPI = H x A (adjusted headcount ratio), with standard errors and 95% confidence intervals.
5. Tabulation plan: MPI, H and A for Bhutan, urban/rural and each dzongkhag (and by sex and age of household head, household size); uncensored and censored headcount ratios for each indicator; percentage contribution of each indicator and dimension to the MPI; overlap with income (consumption) poverty; poverty maps.
6. Robustness checks with different cut-offs and weights; comparison with earlier MPI estimates; report, policy brief and dissemination to government and the public; anonymised data for researchers."""),
])
C2 = """Case 2: Attitudes towards smoking before and after a film
An experimenter tested for differences in attitudes towards smoking before and after a film on lung cancer was shown. He found a difference which was significant between the 0.05 and 0.02 levels (that is, 0.02 < p < 0.05)."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("(a) What is the assumed (null) hypothesis, in words? State the alternative hypothesis as well.", 10,
       [("H0: there is no difference in attitudes towards smoking before and after the film (the film has no effect; mean difference = 0)", 6),
        ("H1: there is a difference in attitudes before and after the film (mean difference not equal to 0; two-sided)", 4)],
       "The assumed hypothesis is the null hypothesis H0: the film on lung cancer has no effect - there is no difference between the attitudes towards smoking before and after the film (the population mean difference is zero). The alternative hypothesis H1: there is a difference in attitudes before and after the film (mean difference not equal to zero). The test would be a paired (before-after) test on the same people."),
    it("(b) Which level of significance indicates the greater degree of significance, 0.05 or 0.02? Explain.", 8,
       [("0.02", 4),
        ("A smaller alpha needs stronger evidence: a result significant at 0.02 has at most a 2% chance of a type I error (rejecting a true H0), compared with 5%", 4)],
       "The 0.02 level indicates the greater degree of significance. The significance level is the largest probability of rejecting H0 when it is true (type I error) that we accept. A result significant at 0.02 would happen by chance at most 2 times in 100 if H0 were true, against 5 in 100 at the 0.05 level, so it gives stronger evidence against H0."),
    it("(c)(i) If his alpha level is 0.05, will he reject the null hypothesis H0? Explain. (The paper prints 'H1'; the test decision is about H0.)", 10,
       [("p < 0.05 (the result is significant at 0.05)", 4), ("So he rejects H0 (and accepts H1): the film changed attitudes", 6)],
       "Yes. The difference is significant at the 0.05 level, i.e. the p-value is less than 0.05 (it lies between 0.02 and 0.05). At alpha = 0.05 the test statistic falls in the rejection region, so he rejects H0 and concludes that attitudes after the film differ from those before. (He does not reject H1; the decision in a test is always about H0.)"),
    it("(c)(ii) Will he reject H0 if he uses the 0.02 level? Explain.", 10,
       [("p > 0.02 (the difference was not significant at 0.02)", 4), ("So he does not reject (fails to reject) H0 at alpha = 0.02: not enough evidence at this stricter level", 6)],
       "No. The p-value is larger than 0.02, so at alpha = 0.02 the test statistic is not in the (smaller) rejection region and he fails to reject H0: at this stricter level the evidence of a change in attitudes is not strong enough. The same data lead to different decisions at different levels, which is why the level should be chosen before the test."),
    it("(c)(iii) In choosing alpha = 0.02 instead of alpha = 0.05, he increases the risk of making one of the two types of error. Which type? Explain.", 12,
       [("Type II error (beta)", 4),
        ("Definition: failing to reject H0 when it is false (missing a real effect); type I = rejecting a true H0", 4),
        ("Reason: lowering alpha shrinks the rejection region, so the risk of type I error falls but beta rises (power 1 - beta falls) for a fixed sample size; here, if the film really changed attitudes, at 0.02 he would wrongly conclude no effect", 4)],
       "He increases the risk of a type II error. A type I error is rejecting H0 when it is true (probability alpha); a type II error is failing to reject H0 when it is false (probability beta). Lowering alpha from 0.05 to 0.02 makes the rejection region smaller, so a true H0 is rejected less often (type I risk falls), but a false H0 is also more likely to be kept: beta rises and the power of the test (1 - beta) falls, for the same sample size. In this case, if the film really did change attitudes, at the 0.02 level he would wrongly conclude that it had no effect. Only a larger sample reduces both errors together."),
])
PATTERN = STANDARD

"""ME Technical Paper III (Subject Specialisation Paper), Statistics, BCSE 2012 - real paper (RCSC PDF; exam held 14 October 2012).
The PDF is a scanned image with no text layer: every question, option, formula and the fertilizer table were typed from the page
images. All 7 pages are present (instruction page, MCQs on pages 2-6, short answers on page 6, cases on page 7).
Standard pattern, the same as the 2025 Statistics paper (the latest): 30 MCQs, 4 short answers x 5, Case 1 or 2 x 50, so it is
ADDED to the pattern.
Re-layout: the paper prints no marks for the case parts. Case 1 (design a national happiness survey) lists twelve phases (a)-(l);
they are grouped into five 10-mark questions: target population, scope and domains; sampling strategy and stratification; sample
size; questionnaire design and data collection; tabulation plan, analysis, publication and dissemination (50). Case 2 (least
squares line for fertilizer and corn yield) keeps its four printed parts, marked a 10, b 25, c 5, d 10 (50).
MCQ tidy-ups: 7 'Poison Distribution' -> 'Poisson distribution' (the formula's u is the mean, written µ); 1 the formulas are typed
in plain text (x̄w = Σ wi xi / Σ wi and x̄ = Σ xi / n).
Keys worked out by calculation: short answer 1 (mean 14.875, s² = 534.875/7 = 76.41, s = 8.74, CV = 58.8%); Case 2 (n = 8,
Σx = 10.8, Σy = 240, Σxy = 385.5, Σx² = 18.36; Sxy = 61.5, Sxx = 3.78; b = 16.27, a = 8.04; Y = 8.04 + 16.27X; at X = 3.0,
Y ≈ 56.8; r = 0.88).
Judgement notes: MCQ 15 key 'survey data' (small area estimation is needed because a sample survey has too few cases in small
areas; census or register data are used only as auxiliary information); MCQ 16 key 'both' (personal interviews give high
response and work where many respondents cannot read or write); MCQ 18 key 'convenience sampling' (an SMS poll takes whoever
chooses to reply - a self-selected, non-probability sample); MCQ 29 key 'all of the above' (statistical offices release micro
data as public use files, under licence/ contract and by processing users' requests - IHSN/ World Bank micro data access
guidance); MCQ 1 key b (weights give each value its relative importance); MCQ 4 key d (the CV has no unit and may be given as
a ratio or a percentage).
Replaced by new MCQs (marked new): 3 ('which is determined first' in a survey - the order of domains, stratification, sample
size and allocation is a matter of design choice, no single key; the same item was replaced in the 2013 paper), 10 ('format
of responses can be of how many types' - open/closed (2) or several formats (dichotomous, multiple choice, scale, open):
ambiguous), 26 ('a pre-test of the survey is conducted as' - mock interview, field practice and 'correct the questionnaire of
flaws' are all partly right; flawed options).
Repeats (recorded as 2012 appearances, dropped, not padded): MCQ 11 (GDP estimated by production, income and expenditure
approaches = live 2013 MCQ 29),
MCQ 23 ('Which of the following is not a measure of central tendency?') is word for word a live Paper II Statistics stem, so
it carries the short tag 'Descriptive statistics:'. MCQ 20 (positively skewed: mean larger than median = live 2022 'For a right skewed
distribution, what is the relationship between the mean and median?'), short answer 2 (3 books on a shelf = live 2013 short
answer, word for word), short answer 4 (mean 118, SD 11, z-score of a raw score: the live 2013 short answer asks the same with
115; here 99). Kept although similar: MCQ 6 (mean > median means positive skew - the converse question), MCQ 5 (99.7% within
three SD; live items ask the 68% within one SD), Case 1 (happiness survey phases; the live 2013 case designs an MPI survey
with different asks), Case 2 (live least-squares MCQ uses other data). Part I loads 25 real + 3 new = 28 MCQs; Part II loads
2 short answers.
No figures (the fertilizer table is typed in the case text).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Statistics): BCSE 2012, batch 1"
GROUP_TAG = "stat2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "statistics"
ADDS_TO_PAPER = True  # 2025 is the latest Statistics paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Statistics", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Statistics"

_M = [
    (1, "Consider the weighted mean and the mean, written as: weighted mean x̄w = Σ wi xi / Σ wi (i = 1 to n) and mean x̄ = Σ xi / n (i = 1 to n). Which statement is true?",
     ["Mean takes into account of observed values according to their relative importance", "Weighted mean takes into account of observed values according to their relative importance", "Both take into account observed values according to their relative importance", "None of them take account of observed values according to their relative importance"]),
    (2, "Measure of the height of a person is an example of", ["Discrete variable", "Continuous variable", "Ordinal variable", "Categorical variable"]),
    (3, "In conducting surveys which of the following statement is true?", ["Sample size is determined first", "Domain identification is determined first", "Sample allocation is determined first", "Stratification is determined first"]),
    (4, "Coefficient of Variation", ["Has a unit of measurement", "Is expressed always as a percent", "Both of the above are true", "None of the above are true"]),
    (5, "For a bell-shaped distribution the following statement is true", ["68% of the observations lie within three standard deviations of the mean", "95% of the observations lie within three standard deviations of the mean", "99.7% of the observations lie within three standard deviations of the mean", "None of the above"]),
    (6, "If the mean is greater than the median, the distribution is said to be", ["Normally distributed", "Negatively skewed", "Positively skewed", "None of the above"]),
    (7, "p(x) = e^(-µ) µ^x / x! is the distribution function of", ["Binomial distribution", "Hypergeometric distribution", "Trinomial distribution", "Poisson distribution"]),
    (8, "In the design of questionnaire, the following statement is true", ["Use simple and direct language", "Make items as brief as possible", "Do not use uncommon words or long sentences", "All of the above"]),
    (9, "The question \"How old is Sangay as of last birthday and what is his marital status\" is an example of", ["Leading question", "Double-barreled question", "None of the above", "Both the above"]),
    (10, "Format of responses to a survey question can be of how many types?", ["1 type", "2 types", "More than two types", "None of the above"]),
    (11, "The GDP of a country can be estimated by which of the following?", ["Production approach", "Income approach", "Expenditure approach", "All of the above"]),
    (12, "The budget of a survey depends largely on", ["Survey design", "Precision required", "Geographical coverage", "All of the above"]),
    (13, "Cost consideration in a survey arise at which level?", ["Planning phase", "Monitoring of survey costs", "Reallocation of resources", "All of the above"]),
    (14, "Which of the following is not an advantage of household surveys compared to censuses?", ["Lower cost", "Greater scope and flexibility", "Large number of questions can be accommodated", "Unaffected by sampling error"]),
    (15, "Small area estimation has to be carried out usually for", ["Census data", "Survey data", "Both of above", "None of the above"]),
    (16, "Personal interview method is commonly used in developing countries in data collection due to", ["High response rates", "High illiteracy rates", "Both of the above", "None of the above"]),
    (17, "In the conduct of a survey, the tabulation plan should be ideally made", ["Before field work", "After field work", "Before analysis", "None of the above"]),
    (18, "BBS conducts instant polls during its shows through SMS. This is an example of", ["Probability sampling", "Judgmental sampling", "Quota sampling", "Convenience sampling"]),
    (19, "Which of the following is a property of a sampling frame?", ["Complete", "Accurate", "Up-to-date", "All of the above"]),
    (20, "In a positively skewed distribution", ["The mean, median and mode are all equal", "The mean is larger than the median", "The median is larger than the mean", "None of the above"]),
    (21, "A random sample refers to", ["A sample drawn in such a way that each element of the population have equal chance of being selected", "A sample drawn randomly from the population based on the researchers judgment", "A sample drawn based on a quota system", "None of the above"]),
    (22, "The difference between model error term ε and the residual e is", ["Residual error term is known", "Model error term is known", "Residual error term is unknown", "None of the above"]),
    (23, "Descriptive statistics: which of the following is not a measure of central tendency?", ["Mode", "Variance", "Median", "Mean"]),
    (24, "Which of the following is not a possible value of the correlation coefficient?", ["-1", "+1", "0.01", "1.1"]),
    (25, "An enumerator's manual contains", ["Detailed instructions for filling-up the questionnaires", "Concepts and definitions of terms used", "Both the above", "None of the above"]),
    (26, "A pre-test of the survey is conducted as", ["Mock interview", "Field practice", "Correct the questionnaire of flaws", "Enumerator recruitment"]),
    (27, "Problems encountered during enumeration are", ["Accidents and injuries", "Lack of forms", "Non-response", "All of the above"]),
    (28, "Post enumeration activities include", ["General screening", "Editing and coding", "General review", "All of the above"]),
    (29, "Micro data can be accessed through", ["Public Use Files", "Contract", "Request processing", "All of the above"]),
    (30, "Population in statistics refers to", ["All people whose characteristics are being studied", "All elements whose characteristics are being studied", "A sample of elements whose characteristics are being studied", "None of the above"]),
]
import json as _json
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("b", "The weighted mean multiplies each value by its weight, so values count according to their relative importance; the simple mean gives every value equal weight."),
    2: ("b", "Height can take any value in a range (limited only by the measuring instrument), so it is a continuous variable."),
    4: ("d", "CV = SD / mean has no unit (the units cancel), and it may be written as a ratio or as a percentage, so neither statement is true."),
    5: ("c", "Empirical rule: about 68% within 1 SD, 95% within 2 SD and 99.7% within 3 SD of the mean."),
    6: ("c", "A long right tail pulls the mean above the median: positive (right) skew."),
    7: ("d", "p(x) = e^(-µ) µ^x / x!, x = 0, 1, 2, ... is the Poisson distribution with mean µ."),
    8: ("d", "Good questionnaire wording is simple, direct and brief, avoiding uncommon words and long sentences - all three apply."),
    9: ("b", "It asks two things (age and marital status) in one question, so it is double-barrelled."),
    12: ("d", "Survey cost depends on the design (e.g. clustering), the sample size needed for the required precision and the area to be covered."),
    13: ("d", "Costs are considered when planning the budget, monitored during the survey and resources reallocated when needed."),
    14: ("d", "A survey studies only a sample, so it has sampling error; a census has none. Lower cost, wider scope and more questions are advantages."),
    15: ("b", "Small area estimation is needed because a sample survey has too few cases in small areas for direct estimates; census/ register data serve only as auxiliary information."),
    16: ("c", "Face-to-face interviews give high response rates and also work where many respondents cannot read or write a self-completed form."),
    17: ("a", "The tabulation plan is drawn up before fieldwork so that the questionnaire collects every item the planned tables need."),
    18: ("d", "Viewers choose themselves whether to reply, so the sample is a non-probability (self-selected, convenience) sample."),
    19: ("d", "A good sampling frame is complete (covers the whole population), accurate (no duplicates or errors) and up to date."),
    21: ("a", "In a (simple) random sample every element of the population has an equal (known, non-zero) chance of selection."),
    22: ("a", "The model error ε is unobservable (it depends on the unknown true parameters); the residual e = y - ŷ is computed from the fitted model, so it is known."),
    23: ("b", "Variance is a measure of dispersion; mean, median and mode are measures of central tendency."),
    24: ("d", "A correlation coefficient lies between -1 and +1, so 1.1 is impossible."),
    25: ("c", "The enumerator's manual gives instructions for filling in each question and the concepts and definitions used."),
    27: ("d", "Field problems include accidents and injuries, shortage of forms and non-response (refusals, not-at-home)."),
    28: ("d", "After enumeration the forms are screened, reviewed, edited and coded before data entry."),
    29: ("d", "Statistical offices give access to micro data through public use files, licensed (contract) files and processing of users' requests."),
    30: ("b", "A statistical population is all the elements (people, households, farms, items) whose characteristics are studied, not only people."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "When planning a sample survey, which of the following should be done first?", ["Define the objectives of the survey", "Draw the sample of households", "Train the enumerators", "Prepare the data entry programme"], "a",
            "Everything else - population, domains, questionnaire, sample design and budget - follows from clearly stated objectives."),
    new_mcq(2, T, "A survey question that lets respondents answer freely in their own words is called", ["An open-ended question", "A closed-ended question", "A dichotomous question", "A rating-scale question"], "a",
            "Open-ended questions have no answer categories; closed-ended (dichotomous, multiple choice, rating scale) questions give fixed choices."),
    new_mcq(3, T, "The main purpose of pre-testing a survey questionnaire is to", ["Find and correct problems in wording, order and coding before the main survey", "Estimate the population parameters", "Replace the training of enumerators", "Select the final sample of households"], "a",
            "A pre-test tries the questionnaire on a small group like the target population to find unclear questions, poor flow, missing codes and interview length, so they are fixed before fieldwork."),
    saq(1, T, "Find the Coefficient of Variation of the sample of measurements 3, 10, 10, 11, 15, 15, 25 and 30.",
        [("Mean = 119/8 = 14.875", 1), ("Sum of squared deviations = 534.875; sample variance s² = 534.875/7 = 76.41", 2), ("s = 8.74", 1), ("CV = s/x̄ x 100 = 8.74/14.875 x 100 ≈ 58.8%", 1)],
        """n = 8; Σx = 3 + 10 + 10 + 11 + 15 + 15 + 25 + 30 = 119; mean x̄ = 119/8 = 14.875.
Deviations squared: (3 - 14.875)² = 141.02, (10 - 14.875)² = 23.77 (twice), (11 - 14.875)² = 15.02, (15 - 14.875)² = 0.02 (twice), (25 - 14.875)² = 102.52, (30 - 14.875)² = 228.77; total = 534.875.
Sample variance s² = 534.875 / (8 - 1) = 76.41; s = √76.41 = 8.74.
CV = s / x̄ x 100 = 8.74 / 14.875 x 100 ≈ 58.8%. (Using the population SD, 8.18, the CV is about 55.0% - accept with the formula shown.) The SD is more than half the mean, so the measurements vary a lot relative to their average."""),
    saq(3, T, "Explain in your own words the difference between a point estimate and an interval estimate.",
        [("Point estimate: a single value from the sample used as the best guess of the parameter (e.g. x̄ for µ, p̂ for p)", 2), ("Interval estimate: a range of values (estimate ± margin of error) believed to contain the parameter with a stated confidence level, e.g. 95% CI", 2), ("Difference/ example: point gives no idea of precision; interval shows precision and uncertainty; example with numbers", 1)],
        """A point estimate is a single number calculated from the sample and used as the best guess of an unknown population parameter - for example, the sample mean x̄ = 52 kg as the estimate of the population mean weight µ, or the sample proportion p̂ = 0.35 for the population proportion p. It is simple, but on its own it says nothing about how close it is likely to be to the true value.
An interval estimate is a range of values, usually point estimate ± margin of error, that is expected to contain the parameter with a stated level of confidence - for example, a 95% confidence interval for µ of 50 to 54 kg (x̄ ± 1.96 SE). If the sampling were repeated many times, about 95% of such intervals would contain the true µ.
So the point estimate gives one best value, while the interval estimate also shows the precision (width) and the uncertainty of the estimate; a larger sample gives a narrower interval."""),
]

C1 = """Case 1: Designing a survey on happiness in Bhutan
On 28 June 2012 the United Nations declared 20 March the International Day of Happiness. This declaration was because of the effort and input by the Royal Government of Bhutan. You are asked to design a survey on happiness to reflect the state of happiness of the Bhutanese populace. How would you go about designing the survey? Discuss all the phases: (a) target population, (b) domains, (c) sampling strategy, (d) sample size, (e) stratification, (f) scope, (g) questionnaire design, (h) data collection, (i) tabulation plan, (j) analysis, (k) publication and (l) dissemination, in detail."""
C2 = """Case 2: Fertilizer and corn yield
The following data are provided on fertilizer (X) and corn yield (Y):
X (fertilizer): 0.3, 0.6, 0.9, 1.2, 1.5, 1.8, 2.1, 2.4
Y (corn yield): 10, 15, 30, 35, 25, 30, 50, 45
Hint: the general equation of any line is Y = a + bX."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Describe the target population, the scope and the domains of the survey (phases a, b and f).", 10,
       [("Target population: all persons (e.g. aged 15 years and above) usually living in private households in Bhutan; exclusions stated (institutions, monks/ nuns in institutions, non-nationals, very remote areas if any) and reference period", 3),
        ("Scope: subject coverage - the domains/ dimensions of happiness and wellbeing (e.g. psychological wellbeing, health, time use, education, culture, good governance, community vitality, ecological diversity, living standards), plus background characteristics; geographic coverage - all 20 dzongkhags, urban and rural", 4),
        ("Domains (reporting levels): national, urban/ rural, dzongkhag, and sex/ age groups; each domain needs its own adequate sample", 3)],
       """Target population: all persons aged 15 years and above who usually live in private households in Bhutan at the time of the survey (people in institutions such as barracks, hospitals, monastic institutions and prisons, and non-Bhutanese, are usually excluded and the exclusions stated). The reference period (e.g. the last 12 months or the last month for time use) is fixed.
Scope (what and where): the survey covers the whole country - all 20 dzongkhags, urban and rural areas. Its subject scope is the different dimensions of happiness and wellbeing, for example psychological wellbeing (life satisfaction, emotions, spirituality), health, time use, education, cultural diversity and resilience, good governance, community vitality, ecological diversity and living standards, plus background variables (age, sex, education, occupation, income) needed for analysis.
Domains: the levels for which separate, reliable estimates are needed - national, urban and rural, each dzongkhag, and perhaps sex and age groups. The choice of domains drives the sample size and allocation, because each domain must have enough sample for its own estimates."""),
    it("2. Describe the sampling strategy and the stratification you would use (phases c and e).", 10,
       [("Frame: Population and Housing Census enumeration areas (blocks) with household listing, updated", 2),
        ("Design: stratified multi-stage (two-stage) cluster sampling - EAs selected with probability proportional to size, then a fixed number of households by systematic random sampling; one eligible person selected per household (e.g. Kish grid)", 4),
        ("Stratification: dzongkhag x urban/ rural (explicit strata), with implicit stratification by geography; reasons - precision, representation, domain estimates, administration", 3),
        ("Weights: design weights = inverse of selection probabilities, adjusted for non-response", 1)],
       """Sampling frame: the enumeration areas (EAs) of the latest Population and Housing Census, with their household counts, updated by a fresh listing of households in the selected EAs.
Sampling strategy: a stratified two-stage cluster sample. Stage 1 - in each stratum, select EAs with probability proportional to size (number of households). Stage 2 - in each selected EA, list all households and select a fixed number (e.g. 12-15) by systematic random sampling. In each selected household, one eligible person aged 15+ is chosen at random (e.g. Kish grid or the person with the next birthday), so that individual happiness is measured without the bias of always interviewing the head.
Stratification: explicit strata are formed by dzongkhag and urban/rural (40 strata), with implicit stratification by gewog/ town within strata. This makes sure every dzongkhag and both urban and rural areas are represented, gives separate dzongkhag estimates, increases precision because units within a stratum are more alike, and makes fieldwork easier to organise.
Weights: each respondent gets a design weight equal to the inverse of the overall selection probability (EA x household x person), adjusted for non-response and calibrated to census population totals."""),
    it("3. How would you determine the sample size and allocate it (phase d)? Show the main formula.", 10,
       [("Formula for a proportion: n0 = z² p(1 - p) / e², e.g. z = 1.96, p = 0.5, e = 0.05 -> 384", 3),
        ("Adjust for design effect (e.g. 1.5-2), non-response (e.g. 10%) and finite population if needed: n = n0 x deff / response rate", 3),
        ("Multiply by number of domains needing separate estimates (e.g. 20 dzongkhags x about 400-600) - total several thousand households; balance with budget and time", 2),
        ("Allocation: equal/ square-root or proportional allocation to strata; number of clusters = n / households per cluster", 2)],
       """The sample size depends on the precision required for the key indicator (e.g. the proportion of people who are 'happy'), the design effect, the expected response rate and the number of domains.
1. Basic size for one domain (proportion): n0 = z² p(1 - p) / e². With 95% confidence (z = 1.96), p = 0.5 (most conservative) and margin of error e = 0.05: n0 = 1.96² x 0.25 / 0.0025 ≈ 384. (For a small population, apply the finite population correction n = n0 / (1 + n0/N).)
2. Design effect: cluster sampling loses precision; with deff = 1.5, n = 384 x 1.5 ≈ 576.
3. Non-response: with an expected 90% response, n = 576 / 0.9 ≈ 640 persons per domain.
4. Domains: if reliable estimates are needed for each of the 20 dzongkhags, a margin of about ±7-8% per dzongkhag (about 250-350 per dzongkhag) may be accepted to keep the total within budget, giving a national sample of roughly 6,000-8,000 households; national and urban/rural estimates will be much more precise.
5. Allocation: allocate to strata by a compromise (e.g. square-root of size, or equal per dzongkhag with proportional split between urban and rural), then number of EAs = stratum sample / households per EA (e.g. 600 / 12 = 50 EAs). The final size is checked against the budget, staff and time available."""),
    it("4. Describe how you would design the questionnaire and organise data collection (phases g and h).", 10,
       [("Questionnaire: based on objectives/ tabulation plan; sections (household roster, background, each happiness domain, subjective wellbeing scales, time use diary); clear, simple, neutral wording; standard concepts; translation into Dzongkha/ local languages with back-translation; closed questions with codes and skips", 4),
        ("Pre-test and pilot; manual for enumerators; CAPI (tablets) with checks", 2),
        ("Data collection: recruitment and training of enumerators and supervisors; face-to-face interviews; fieldwork plan by dzongkhag and season; call-backs for non-response; supervision, spot checks and back-checks; informed consent and confidentiality", 4)],
       """Questionnaire design: start from the objectives and the tabulation plan so that every indicator needed is covered and nothing unnecessary is asked. Sections: household roster and characteristics; individual background (age, sex, education, work, income); then modules for each happiness dimension - psychological wellbeing (life satisfaction on a 0-10 scale, positive and negative emotions, spirituality), health, time use (24-hour recall diary), education and knowledge, culture, governance, community vitality, ecology and living standards. Use simple, clear, neutral wording, one idea per question (no double-barrelled or leading questions), standard concepts and definitions, mostly closed questions with pre-coded answers, clear skip patterns and consistent scales. Translate into Dzongkha and local languages and back-translate; pre-test on a small group and run a pilot survey; prepare the enumerator's manual.
Data collection: personal (face-to-face) interviews, preferably with tablets (CAPI) that have built-in range and consistency checks. Recruit and train enumerators and supervisors (concepts, interviewing, mock interviews, field practice). Plan fieldwork by dzongkhag, avoiding peak farming seasons and festivals, with transport and logistics. Obtain informed consent and keep answers confidential; interview the selected person privately; make call-backs (at least three) for people not at home. Supervisors do spot checks, re-interviews (back-checks) and daily data review to control quality and response rates."""),
    it("5. Describe the tabulation plan, the analysis, and the publication and dissemination of the results (phases i, j, k and l).", 10,
       [("Tabulation plan: dummy tables prepared before fieldwork - indicators by domain (national, urban/ rural, dzongkhag, sex, age, education, income), with weighted estimates and standard errors/ CIs", 3),
        ("Analysis: data processing (editing, coding, imputation, weighting); index construction (e.g. sufficiency cut-offs and a happiness index, headcount and breadth), descriptive and multivariate analysis of factors linked to happiness; sampling errors", 3),
        ("Publication: main report with methodology, key findings, tables, sampling errors; summary/ highlights; dzongkhag profiles; release calendar", 2),
        ("Dissemination: national launch/ workshop with policy makers (GNH Commission), media, website, Dzongkha summaries; anonymised micro data for researchers; feedback to users", 2)],
       """Tabulation plan: prepared before fieldwork as a set of dummy tables showing each indicator (e.g. percentage happy, mean life satisfaction, sufficiency in each dimension, happiness index) by national, urban/rural, dzongkhag, sex, age group, education, occupation and income group, with the weighted estimate, standard error or confidence interval and unweighted sample size.
Analysis: after data editing, coding, consistency checks and imputation, apply the survey weights. Construct the indicators and a composite happiness index (e.g. set a sufficiency threshold for each indicator, identify who is happy or deeply happy and in which dimensions they lack sufficiency - headcount and breadth). Describe distributions and differences between groups, estimate sampling errors (taking account of strata and clusters), and use multivariate analysis (e.g. regression) to find factors linked to happiness. Document limitations (non-response, subjective measures).
Publication: a main report with the background, methodology, questionnaire, key findings, detailed tables and sampling error tables; a short highlights/ summary report; and dzongkhag profiles, released on a pre-announced date.
Dissemination: a national launch and workshops for policy makers (GNH Commission, ministries, local governments), press release and media briefings, the report and tables on the statistics office website, summaries in Dzongkha and simple charts/ infographics for the public, presentations at international forums, and anonymised micro data for researchers on request - with feedback collected from users for the next round."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("a) Plot the dependent variable against the independent variable.", 10,
       [("Correct axes: X (fertilizer, independent) on the horizontal axis, Y (corn yield, dependent) on the vertical axis, labelled with scales", 3),
        ("All 8 points plotted correctly: (0.3, 10), (0.6, 15), (0.9, 30), (1.2, 35), (1.5, 25), (1.8, 30), (2.1, 50), (2.4, 45)", 5),
        ("Comment: points rise from lower left to upper right - positive, roughly linear relationship with some scatter (e.g. 1.5, 25)", 2)],
       """Draw a scatter plot with fertilizer (X, the independent variable) on the horizontal axis from 0 to 2.5 and corn yield (Y, the dependent variable) on the vertical axis from 0 to 55, both labelled. Plot the eight points: (0.3, 10), (0.6, 15), (0.9, 30), (1.2, 35), (1.5, 25), (1.8, 30), (2.1, 50), (2.4, 45).
The points rise from the lower left to the upper right: yield tends to increase with fertilizer, and the pattern is roughly a straight line with some scatter (for example 1.5 gives only 25), so a linear model Y = a + bX is reasonable (r ≈ 0.88)."""),
    it("b) Find the least squares line for these data.", 25,
       [("Sums: n = 8, Σx = 10.8, Σy = 240, Σxy = 385.5, Σx² = 18.36; x̄ = 1.35, ȳ = 30", 7),
        ("Sxy = Σxy - ΣxΣy/n = 385.5 - 324 = 61.5; Sxx = Σx² - (Σx)²/n = 18.36 - 14.58 = 3.78", 6),
        ("b = Sxy/Sxx = 61.5/3.78 ≈ 16.27", 5),
        ("a = ȳ - b x̄ = 30 - 16.27 x 1.35 ≈ 8.04", 4),
        ("Line: Ŷ = 8.04 + 16.27X (yield rises about 16.3 units per unit of fertilizer)", 3)],
       """Working table: n = 8.
Σx = 0.3 + 0.6 + 0.9 + 1.2 + 1.5 + 1.8 + 2.1 + 2.4 = 10.8; x̄ = 1.35.
Σy = 10 + 15 + 30 + 35 + 25 + 30 + 50 + 45 = 240; ȳ = 30.
Σxy = 3 + 9 + 27 + 42 + 37.5 + 54 + 105 + 108 = 385.5.
Σx² = 0.09 + 0.36 + 0.81 + 1.44 + 2.25 + 3.24 + 4.41 + 5.76 = 18.36.
Sxy = Σxy - (Σx)(Σy)/n = 385.5 - (10.8 x 240)/8 = 385.5 - 324 = 61.5.
Sxx = Σx² - (Σx)²/n = 18.36 - 116.64/8 = 18.36 - 14.58 = 3.78.
Slope b = Sxy / Sxx = 61.5 / 3.78 = 16.27.
Intercept a = ȳ - b x̄ = 30 - 16.27 x 1.35 = 30 - 21.96 = 8.04.
Least squares line: Ŷ = 8.04 + 16.27X. Each extra unit of fertilizer is associated with about 16.3 more units of corn yield. (Check: the line passes through (x̄, ȳ) = (1.35, 30).)"""),
    it("c) What is the Y-intercept?", 5,
       [("a ≈ 8.04", 3), ("Meaning: predicted yield with no fertilizer (X = 0); an extrapolation slightly below the data range (smallest X = 0.3)", 2)],
       "The Y-intercept is a ≈ 8.04: the predicted corn yield when no fertilizer is used (X = 0). It is an extrapolation just outside the observed range (the smallest X is 0.3), so it should be interpreted with care."),
    it("d) If 3.0 units of fertilizer were used, what would be a good guess as to the resultant corn yield?", 10,
       [("Ŷ = 8.04 + 16.27 x 3.0", 3), ("≈ 56.8 units of corn yield", 4), ("Caution: X = 3.0 is outside the observed range (0.3-2.4) - extrapolation; yield response to fertilizer usually levels off, so the estimate is uncertain", 3)],
       "Ŷ = 8.04 + 16.27 x 3.0 = 8.04 + 48.81 ≈ 56.8. A good guess is a corn yield of about 57 units. However, 3.0 is beyond the largest fertilizer level in the data (2.4), so this is an extrapolation: the straight-line relationship may not hold (yield response to fertilizer usually levels off or even falls at high rates), so the prediction is less reliable than one inside the range."),
])
PATTERN = STANDARD

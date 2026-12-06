"""ME Technical Paper II (General Subject Knowledge), STATISTICS group: NEW questions, batch 1.
Written by Claude (not from a real paper) so the Statistics Paper II bank has enough fresh questions for 10 fresh mocks.
210 MCQs (1 mark each) for Part I, spread over: descriptive statistics, probability, distributions, sampling, estimation,
hypothesis testing, correlation and regression, ANOVA, non-parametric tests, time series and index numbers, demography,
survey methodology, official statistics (Bhutan), statistical software and data handling, data interpretation, quantitative aptitude.
Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year None). Everything is in Claude's
own words. Numeric answers are computed in this file (standard library only) from the numbers in the stem; critical values come from
standard tables (checked with scipy). Bhutan facts carry the official source in ai_review.issues. Please have a Statistics editor check the keys.
Each row of _M: (stem, correct option, wrong 1, wrong 2, wrong 3, explanation, source key). The correct option is moved to a varied
position by mk() (seeded by the question number).
"""
import os, random, runpy, math, statistics as st
from statistics import NormalDist
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]
Z = NormalDist()

BATCH = "ME Paper II (Technical, Statistics): new questions, batch 1"
GROUP_TAG = "statsnew1"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "statistics"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 90, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Statistics: general subject knowledge"
PATTERN = [
    {"title": "Part I: Multiple choice questions", "type": "mcq", "count": 70, "marks_each": 1, "answer_any": None},
    {"title": "Part II: Short answer questions", "type": "short_answer", "count": 6, "marks_each": 5, "answer_any": None},
]

SRC = {
 "calc": "Checked by calculation (Python standard library) from the numbers in the stem; standard statistics textbook result.",
 "std": "Standard textbook result in introductory statistics (definitions and formulas); written in own words.",
 "tab": "Critical value from the standard t / chi-square / F tables, confirmed with scipy.stats.",
 "census": "Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017 (national report) https://www.nsb.gov.bt/ ; Kuensel 'Bhutan's population is 735,553' https://www.kuenselonline.com/bhutans-population-is-735553/",
 "gnh": "Source: Centre for Bhutan and GNH Studies / OPHI, GNH Index 2022 https://ophi.org.uk/node/3258 ; OECD, Bhutan's GNH Index https://www.oecd.org/en/publications/well-being-knowledge-exchange-platform-kep_93d45d63-en/bhutan-s-gross-national-happiness-gnh-index_ff75e0a9-en.html",
 "blss": "Source: National Statistics Bureau, Metadata on 2022 Bhutan Living Standards Survey https://www.nsb.gov.bt/wp-content/uploads/dlm_uploads/2023/01/METADATA-ON-2022-BLSS.pdf",
}

def f(x, d=2):
    return f"{x:.{d}f}"
def p(x, d=4):
    return f"{x:.{d}f}"
_M = []
def A(*a): _M.append(a)

# ---- Descriptive statistics (16)
d = [12, 15, 15, 18, 20, 22, 25, 40]
A(f"The marks of eight candidates are {d}. The mean mark is", f(st.mean(d)), f(st.mean(d)+3), f(st.mean(d)-4), "20.00", f"Sum = {sum(d)}, divided by 8 gives {f(st.mean(d))}.", "calc")
A(f"For the data {d}, the median is", "19.00", "18.00", "20.00", f(st.mean(d)), "With 8 values the median is the mean of the 4th and 5th ordered values: (18 + 20)/2 = 19.", "calc")
d2 = [4, 8, 6, 5, 3, 7, 9, 5, 6, 6]
ss = sum((x-st.mean(d2))**2 for x in d2)
A(f"The population variance (divisor n) of {d2} is", f(st.pvariance(d2)), f(st.variance(d2)), f(st.pstdev(d2)), f(st.mean(d2)), f"Mean = {st.mean(d2)}; sum of squared deviations = {ss:.0f}; divide by n = 10.", "calc")
A(f"For the data {d2}, the sample standard deviation (divisor n - 1) is", f(st.stdev(d2)), f(st.pstdev(d2)), f(st.variance(d2)), f(st.stdev(d2)+0.5), f"s = sqrt({ss:.0f}/9) = {f(st.stdev(d2))}.", "calc")
A("A data set has mean 50 and standard deviation 8. Each value is multiplied by 2 and then 10 is added. The new mean and standard deviation are", "110 and 16", "110 and 26", "60 and 16", "100 and 8", "Mean: 2 x 50 + 10 = 110. Adding a constant does not change spread; multiplying by 2 doubles the SD: 16.", "std")
A("The coefficient of variation of a data set with mean 40 and standard deviation 6 is", "15%", "6.67%", "24%", "0.15%", "CV = SD/mean x 100 = 6/40 x 100 = 15%.", "calc")
A("For one data set the mean is 25, the median 22 and the mode 18. This suggests that the distribution is", "positively skewed", "negatively skewed", "symmetric", "uniform", "Mean > median > mode indicates a long right tail (positive skew).", "std")
d3 = [3, 5, 7, 8, 10, 12, 14, 15, 18, 20, 22]
A(f"For the ordered data {d3} (n = 11), the interquartile range found by the median-of-halves method (the overall median excluded from both halves) is", "11", "7", "15", "19", "Lower half 3,5,7,8,10 has median 7; upper half 14,15,18,20,22 has median 18; IQR = 18 - 7 = 11.", "calc")
A("A value is regarded as an outlier by the 1.5 x IQR rule when it lies beyond", "Q1 - 1.5 x IQR or Q3 + 1.5 x IQR", "the mean plus or minus one SD", "the median plus or minus 1.5", "Q1 or Q3 by 3 x IQR only", "The box plot fences are Q1 - 1.5 IQR and Q3 + 1.5 IQR; points outside are flagged.", "std")
A("The geometric mean of 2, 8 and 4 is", "4", "4.67", "5", "3.2", "GM = (2 x 8 x 4)^(1/3) = 64^(1/3) = 4.", "calc")
A("A vehicle covers a 30 km stretch at 40 km/h and the same stretch back at 60 km/h. The average speed for the whole trip is", "48 km/h", "50 km/h", "52 km/h", "45 km/h", "Harmonic mean = 2 x 40 x 60/(40 + 60) = 48 km/h.", "calc")
A("In a frequency distribution, class intervals 0-10, 10-20, 20-30, 30-40 have frequencies 5, 12, 20, 13. The modal class is", "20-30", "10-20", "30-40", "0-10", "The modal class has the highest frequency, 20.", "std")
fr = [(5,5),(15,12),(25,20),(35,13)]
mn = sum(m*c for m,c in fr)/sum(c for m,c in fr)
A("Class mid-points 5, 15, 25, 35 have frequencies 5, 12, 20, 13. The mean of the grouped data is", f(mn), f(mn+2), f(25.0), f(mn-3), f"Sum(fx) = {sum(m*c for m,c in fr)}, N = 50, mean = {f(mn)}.", "calc")
A("A statistician wants a measure of spread that stays stable when a few very large values are added to the data. Which should she use?", "Interquartile range", "Range", "Standard deviation", "Variance", "The IQR uses only the middle 50% of the data.", "std")
A("The scores 10, 10, 12, 14, 14 are changed by adding 3 to each. Which statistic does NOT change?", "Variance", "Mean", "Median", "Mode", "Adding a constant shifts location measures but leaves variance and range unchanged.", "std")
A("A frequency distribution with a single peak and a long tail to the left is called", "negatively skewed", "positively skewed", "symmetric", "J-shaped", "A long left tail is negative skew.", "std")

# ---- Probability (14)
A("A card is drawn from a standard deck of 52 cards. The probability that it is a king or a heart is", "16/52", "17/52", "4/52", "13/52", "P(K) + P(H) - P(K and H) = 4/52 + 13/52 - 1/52 = 16/52.", "calc")
A("A pair of fair dice is rolled and the two scores are multiplied. The probability that the result is 12 is", "1/9", "1/6", "5/36", "1/12", "Ways: (2,6),(6,2),(3,4),(4,3) = 4 out of 36 = 1/9.", "calc")
A("A bag has 5 red and 3 blue balls. Two are drawn without replacement. The probability that both are red is", "5/14", "25/64", "10/28 x 2", "3/8", "(5/8)(4/7) = 20/56 = 5/14.", "calc")
A("P(A) = 0.5, P(B) = 0.4 and A and B are independent. P(A or B) is", "0.70", "0.90", "0.20", "0.45", "0.5 + 0.4 - 0.5 x 0.4 = 0.70.", "calc")
A("In a district, 60% of households own a TV and 40% own a mobile phone with internet. If the two are independent, the probability a household owns neither is", "0.24", "0.16", "0.36", "0.40", "(1 - 0.6)(1 - 0.4) = 0.4 x 0.6 = 0.24.", "calc")
A("Given P(A) = 0.6, P(B) = 0.5 and P(A and B) = 0.2, the conditional probability P(A | B) is", "0.4", "0.33", "0.2", "0.6", "P(A|B) = 0.2/0.5 = 0.4.", "calc")
A("A test detects a disease in 95% of sick people and wrongly flags 10% of healthy people. If 2% of people are sick, the probability that a person flagged by the test is actually sick is about", f(0.95*0.02/(0.95*0.02+0.10*0.98)), "0.95", "0.02", "0.90", "Bayes: 0.019 / (0.019 + 0.098) = 0.162.", "calc")
A("The number of arrangements of the letters of the word BHUTAN is", "720", "360", "120", "5040", "6 distinct letters: 6! = 720.", "calc")
A("A team of 4 is chosen from 6 men and 4 women. The number of teams with exactly 2 women is", str(math.comb(6,2)*math.comb(4,2)), str(math.comb(10,4)), str(math.comb(6,2)+math.comb(4,2)), "24", "C(4,2) x C(6,2) = 6 x 15 = 90.", "calc")
A("The number of ways to arrange 5 people in a row when two particular people must sit together is", "48", "24", "120", "60", "Treat the pair as one block: 4! arrangements x 2 orders inside = 48.", "calc")
A("Events E and F can never occur together. If P(E) = 0.2 and P(F) = 0.55, the probability that at least one of them occurs is", "0.75", "0.11", "0.35", "0.55", "For events that cannot occur together the probabilities add: 0.2 + 0.55 = 0.75.", "std")
A("A random variable X takes values 1, 2, 3 with probabilities 0.2, 0.5, 0.3. Its expected value is", "2.1", "2.0", "1.9", "2.3", "E(X) = 0.2 + 1.0 + 0.9 = 2.1.", "calc")
A("For the same X (values 1, 2, 3 with probabilities 0.2, 0.5, 0.3), the variance is", f(0.2*1+0.5*4+0.3*9-2.1**2), "0.69", "0.70", "4.41", "E(X^2) = 0.2 + 2.0 + 2.7 = 4.9; Var = 4.9 - 2.1^2 = 0.49.", "calc")
A("The probability of at least one head in 3 tosses of a fair coin is", "7/8", "1/8", "3/8", "1/2", "1 - P(no heads) = 1 - 1/8 = 7/8.", "calc")
# ---- Binomial, Poisson, normal, other distributions (16)
def binom(n,k,pp): return math.comb(n,k)*pp**k*(1-pp)**(n-k)
def pois(k,l): return math.exp(-l)*l**k/math.factorial(k)
A("A test has 8 items, each with two choices. A candidate guesses every item. The probability of exactly 6 correct answers is", p(binom(8,6,.5)), p(binom(8,5,.5)), p(binom(8,4,.5)), p(binom(8,6,.5)+binom(8,7,.5)+binom(8,8,.5)), "C(8,6)/256 = 28/256 = 0.1094.", "calc")
A("A binomial random variable has n = 15 and p = 0.4. Its mean and variance are", "6 and 3.6", "6 and 6", "3.6 and 6", "6 and 2.4", "Mean = np = 6; variance = npq = 15 x 0.4 x 0.6 = 3.6.", "calc")
A("A student guesses all 5 questions of a true-false quiz. The probability of getting at least 4 correct is", p(binom(5,4,.5)+binom(5,5,.5)), p(binom(5,4,.5)), p(binom(5,3,.5)+binom(5,4,.5)+binom(5,5,.5)), "0.2500", "(5 + 1)/32 = 0.1875.", "calc")
A("Which condition is NOT required for a binomial experiment?", "The probability of success changes from trial to trial", "A fixed number of trials", "Two possible outcomes on each trial", "Independent trials", "The probability of success must stay constant.", "std")
A("Calls reach a helpline at an average of 2 per minute (Poisson). The probability of exactly 3 calls in a given minute is", p(pois(3,2)), p(pois(2,2)), p(pois(3,3)), p(1-pois(0,2)), "e^-2 x 2^3/3! = 0.1804.", "calc")
A("For the same helpline (mean 2 calls per minute), the probability of no call in a minute is", p(pois(0,2)), p(pois(1,2)), "0.5000", "0.3679", "e^-2 = 0.1353.", "calc")
A("Defects on a roll of cloth occur at a mean of 1.5 per metre (Poisson). The expected number of defects in 4 metres is", "6", "1.5", "4", "0.375", "The mean scales with length: 1.5 x 4 = 6.", "calc")
A("Which pair of distributions has mean equal to variance?", "Poisson", "Binomial", "Normal", "Uniform", "For a Poisson distribution mean = variance = lambda.", "std")
A("Heights of men are normal with mean 168 cm and SD 6 cm. The proportion of men taller than 180 cm is about", p(1-Z.cdf(2),4), p(Z.cdf(2),4), p(1-Z.cdf(1),4), p(1-Z.cdf(3),4), "z = (180 - 168)/6 = 2; P(Z > 2) = 0.0228.", "calc")
A("Weights of packets are normal with mean 500 g and SD 10 g. The probability that a packet weighs between 490 g and 510 g is about", p(Z.cdf(1)-Z.cdf(-1),4), p(Z.cdf(2)-Z.cdf(-2),4), "0.5000", p(Z.cdf(1),4), "z from -1 to +1 covers 68.27% of a normal distribution.", "calc")
A("For a normal distribution with mean 100 and SD 15, the value that cuts off the top 5% is about", f(100+15*Z.inv_cdf(.95)), f(100+15*1.96), f(100+15*2.33), f(100+15*1.28), "z = 1.645; 100 + 15 x 1.645 = 124.7.", "calc")
A("If X is normal with mean 20 and variance 16, then P(X < 20) is", "0.5", "0.16", "0.25", "0.84", "20 is the mean; a normal distribution is symmetric, so half the area lies below it.", "std")
A("Scores are normal with mean 60 and SD 8. A score of 76 has the z-score", "2", "1.5", "16", "0.5", "(76 - 60)/8 = 2.", "calc")
A("The continuous uniform distribution on [4, 10] has variance", "3", "2", "6", "9", "(b - a)^2/12 = 36/12 = 3.", "calc")
A("The time between arrivals of buses with a constant average rate is usually modelled by the", "exponential distribution", "binomial distribution", "uniform distribution", "hypergeometric distribution", "Waiting times between Poisson events are exponential.", "std")
A("The mean of an exponential distribution with rate 0.25 per minute is", "4 minutes", "0.25 minutes", "16 minutes", "2 minutes", "Mean = 1/rate = 4.", "calc")

# ---- t, chi-square, F distributions (10)
A("The Student t distribution approaches the standard normal distribution as", "the degrees of freedom increase", "the mean increases", "the variance decreases to 0", "the sample is stratified", "With large df the t curve becomes nearly normal.", "std")
A("The upper 2.5% critical value of t with 14 degrees of freedom is", "2.145", "1.761", "1.960", "2.624", "From the t table: t(0.025, 14) = 2.145.", "tab")
A("For a sample of n = 20, a one-sample t test has how many degrees of freedom?", "19", "20", "18", "21", "df = n - 1 = 19.", "std")
A("The chi-square distribution is", "positively skewed and takes only non-negative values", "symmetric about 0", "negatively skewed", "defined only for integer values", "A sum of squared standard normals is non-negative with a right tail.", "std")
A("The critical chi-square value at the 5% level with 4 degrees of freedom is", "9.488", "7.815", "11.070", "5.991", "From the chi-square table: 9.488.", "tab")
A("The mean of a chi-square distribution with 8 degrees of freedom is", "8", "16", "4", "64", "Mean = df; variance = 2 df = 16.", "calc")
A("The F distribution is the ratio of", "two independent chi-square variables, each divided by its degrees of freedom", "two normal variables", "two t variables", "a mean and a variance", "F = (chi1/df1)/(chi2/df2).", "std")
A("If F has (4, 20) degrees of freedom, the numerator degrees of freedom are", "4", "20", "24", "16", "The first number is the numerator df.", "std")
A("For an F test with 3 and 12 degrees of freedom, the 5% right-tail critical value is", "3.49", "2.61", "4.75", "5.95", "From the F table: F(0.05; 3, 12) = 3.49.", "tab")
A("Which test statistic follows the t distribution?", "(sample mean - mu)/(s/sqrt n) when the population variance is unknown and the population is normal", "(sample mean - mu)/(sigma/sqrt n) with sigma known", "sum of (O - E)^2/E", "ratio of two sample variances", "Using s in place of sigma gives a t statistic.", "std")
# ---- Sampling and sampling distributions (14)
A("A population has mean 80 and SD 12. For random samples of size 36, the standard error of the sample mean is", "2", "12", "0.33", "6", "SE = 12/sqrt(36) = 2.", "calc")
A("The Central Limit Theorem says that for large n the distribution of the sample mean is approximately", "normal, whatever the shape of the population (with finite variance)", "uniform", "the same as the population", "binomial", "CLT: sample means become approximately normal as n grows.", "std")
A("If the sample size is multiplied by 4, the standard error of the mean is", "halved", "doubled", "quartered", "unchanged", "SE is proportional to 1/sqrt(n).", "std")
A("A population has mean 50 and SD 10. For samples of 25, P(sample mean > 53) is about", p(1-Z.cdf(1.5),4), p(1-Z.cdf(0.3),4), p(1-Z.cdf(3),4), p(Z.cdf(1.5),4), "SE = 2; z = 3/2 = 1.5; P(Z > 1.5) = 0.0668.", "calc")
A("A district has 4 blocks of very different sizes. A sample is made by taking a proportionate random sample from each block. This is", "stratified sampling", "cluster sampling", "quota sampling", "convenience sampling", "Random samples from each sub-group (stratum) form a stratified sample.", "std")
A("Choosing every 10th household from an ordered list after a random start between 1 and 10 is", "systematic sampling", "simple random sampling", "stratified sampling", "snowball sampling", "Selecting at a fixed interval is systematic sampling.", "std")
A("Selecting 5 villages at random and surveying all households in them is", "cluster sampling", "stratified sampling", "systematic sampling", "quota sampling", "Whole groups (clusters) are selected at random.", "std")
A("A list has 2,400 households and the sampling interval is 40. The sample size is", "60", "40", "96", "2,360", "2,400/40 = 60.", "calc")
A("An interviewer is told to find 20 men and 20 women in a town and stops when the counts are filled. This is", "quota sampling", "stratified random sampling", "systematic sampling", "cluster sampling", "Quota sampling leaves selection to the interviewer, so selection probabilities are unknown.", "std")
A("A researcher interviews only the people who happen to be at a market on one Sunday. The main concern is", "selection bias, because the sample may not represent the population", "non-sampling error caused by rounding", "that the sample size is too large", "that the population is infinite", "Convenience samples can systematically exclude parts of the population.", "std")
A("The finite population correction factor for n = 100 drawn from N = 500 is about", f(math.sqrt((500-100)/(500-1))), "0.80", "0.20", "1.00", "sqrt((N - n)/(N - 1)) = sqrt(400/499) = 0.895.", "calc")
A("The sampling distribution of a statistic is", "the distribution of the statistic over all possible samples of the same size", "the distribution of values in one sample", "the distribution of the population", "the list of sampled units", "Definition of a sampling distribution.", "std")
A("In sampling with proportional allocation, the sample size for a stratum is proportional to", "the stratum's population size", "the stratum's standard deviation only", "an equal share for all strata", "the cost of a call", "n_h = n x N_h/N.", "std")
A("A population of 12,000 is split into strata of 6,000, 4,000 and 2,000. A proportional sample of 300 gives the smallest stratum", "50", "100", "75", "25", "300 x 2,000/12,000 = 50.", "calc")

# ---- Estimation and confidence intervals (14)
A("A survey of 81 farms finds a mean yield of 75 kg with a known population SD of 18 kg. The 95% confidence interval for the mean yield is", f"({f(75-1.96*2)}, {f(75+1.96*2)})", f"({f(75-1.96*18)}, {f(75+1.96*18)})", f"({f(75-2.58*2)}, {f(75+2.58*2)})", f"({f(75-1.96*0.22)}, {f(75+1.96*0.22)})", "SE = 18/9 = 2; margin = 1.96 x 2 = 3.92.", "calc")
A("Keeping everything else the same, a 99% confidence interval is, compared with a 95% interval,", "wider", "narrower", "the same width", "centred elsewhere", "A higher confidence level needs a larger critical value.", "std")
A("To halve the margin of error of a mean (same confidence, same SD), the sample size must be multiplied by", "4", "2", "8", "1/2", "Margin is proportional to 1/sqrt(n).", "std")
A("In a poll of 400 people, 240 support a proposal. The sample proportion is", "0.60", "0.40", "0.24", "0.06", "240/400 = 0.60.", "calc")
sep = math.sqrt(.6*.4/400)
A("For a sample proportion of 0.60 with n = 400, the standard error is about", p(sep), p(.6*.4), p(math.sqrt(.6*.4)), p(sep*2), "sqrt(0.6 x 0.4/400) = 0.0245.", "calc")
A("The 95% confidence interval for that proportion (0.60, n = 400) is about", f"({f(.6-1.96*sep,3)}, {f(.6+1.96*sep,3)})", f"({f(.6-1.96*2*sep,3)}, {f(.6+1.96*2*sep,3)})", f"({f(.6-2.58*sep,3)}, {f(.6+2.58*sep,3)})", f"({f(.6-sep,3)}, {f(.6+sep,3)})", "0.60 +/- 1.96 x 0.0245 = 0.60 +/- 0.048.", "calc")
A("The sample size needed to estimate a mean within 2 units at 95% confidence when sigma = 10 is about", str(math.ceil((1.96*10/2)**2)), "25", "49", "385", "n = (1.96 x 10/2)^2 = 96.04, rounded up to 97.", "calc")
A("A 95% confidence interval for a mean is (42, 58). The sample mean and margin of error are", "50 and 8", "42 and 16", "58 and 8", "50 and 16", "Centre = (42 + 58)/2 = 50; margin = (58 - 42)/2 = 8.", "calc")
A("A 95% confidence interval for a population mean means that", "about 95% of intervals built this way from repeated samples would contain the true mean", "there is a 95% chance the sample mean lies in the interval", "95% of the observations lie in the interval", "the true mean changes in 5% of samples", "The 95% refers to the long-run coverage of the method.", "std")
A("Which estimator is unbiased for the population variance?", "The sample variance with divisor n - 1", "The sample variance with divisor n", "The sample range", "The sample median", "E[s^2] = sigma^2 when the divisor is n - 1.", "std")
A("An estimator is consistent if", "it gets closer to the true value as the sample size increases", "it is always equal to the parameter", "it has zero variance in small samples", "it is the median", "Consistency: convergence to the parameter as n grows.", "std")
A("A sample of 16 from a normal population gives mean 30 and s = 8. The 95% confidence interval using t (2.131) is", f"({f(30-2.131*2)}, {f(30+2.131*2)})", f"({f(30-1.96*2)}, {f(30+1.96*2)})", f"({f(30-2.131*8)}, {f(30+2.131*8)})", f"({f(30-2.947*2)}, {f(30+2.947*2)})", "SE = 8/4 = 2; margin = 2.131 x 2 = 4.26.", "calc")
A("A point estimate differs from an interval estimate in that the point estimate", "is a single value", "always equals the parameter", "gives a range of values", "needs no sample", "A point estimate is one number; an interval gives a range.", "std")
A("The maximum margin of error for a sample proportion at 95% confidence, n = 1,000, is about", p(1.96*math.sqrt(.25/1000),3), "0.100", "0.062", "0.003", "Worst case p = 0.5: 1.96 x sqrt(0.25/1000) = 0.031.", "calc")
# ---- Hypothesis testing (16)
A("The level of significance (alpha) of a test is the probability of", "rejecting a true null hypothesis", "accepting a false null hypothesis", "rejecting a false null hypothesis", "accepting a true null hypothesis", "Alpha = P(Type I error).", "std")
A("The power of a test is", "the probability of rejecting the null hypothesis when it is false", "the probability of a Type I error", "the probability of a Type II error", "the significance level", "Power = 1 - beta.", "std")
A("If the sample size increases while alpha and the true effect stay the same, the power of the test", "increases", "decreases", "stays the same", "becomes zero", "Larger samples reduce the standard error, making true effects easier to detect.", "std")
A("A one-sample z test uses H0: mu = 70, sigma = 10, n = 25 and a sample mean of 74. The test statistic is", "2.0", "0.4", "4.0", "1.0", "z = (74 - 70)/(10/5) = 2.0.", "calc")
A("For a two-tailed z test at the 5% level, the critical values are", "-1.96 and +1.96", "-1.645 and +1.645", "-2.58 and +2.58", "-1.28 and +1.28", "Each tail holds 2.5%.", "std")
A("For z = 2.0 in a two-tailed test, the p-value is about", p(2*(1-Z.cdf(2)),4), p(1-Z.cdf(2),4), "0.5000", "0.0500", "2 x 0.0228 = 0.0455.", "calc")
A("A p-value of 0.03 and alpha = 0.01 leads to", "failing to reject H0", "rejecting H0", "accepting H1 with certainty", "doubling alpha", "0.03 > 0.01, so the result is not significant at the 1% level.", "std")
A("A hypothesis test returns p = 0.20. The correct conclusion at the 5% level is", "there is not enough evidence against H0", "H0 is proved true", "H1 is proved true", "the sample is biased", "A large p-value does not prove H0; it only shows insufficient evidence.", "std")
A("A sample of 9 from a normal population has mean 52 and s = 6. To test H0: mu = 50, the t statistic is", "1.0", "0.33", "3.0", "2.0", "t = (52 - 50)/(6/3) = 1.0 with 8 df.", "calc")
A("A 5% two-tailed t test with 8 degrees of freedom has critical values of", "+/- 2.306", "+/- 1.860", "+/- 2.262", "+/- 1.960", "From the t table, t(0.025, 8) = 2.306.", "tab")
A("A claim that the mean delivery time is more than 30 minutes is tested with the alternative hypothesis", "mu > 30", "mu = 30", "mu < 30", "mu not equal to 30", "The claim of 'more than' is the one-sided alternative.", "std")
A("In a test of H0: p = 0.5 with n = 100 and 60 successes, the z statistic is", "2.0", "1.0", "0.2", "6.0", "z = (0.60 - 0.50)/sqrt(0.25/100) = 0.1/0.05 = 2.0.", "calc")
A("Rejecting H0 when it is actually true is a", "Type I error", "Type II error", "correct decision", "sampling frame error", "That is the definition of a Type I error.", "std")
A("A chi-square test of independence is applied to a 3 x 4 contingency table. The degrees of freedom are", "6", "12", "7", "11", "(3 - 1)(4 - 1) = 6.", "calc")
obs = [30, 20, 10, 40]
A("In a 2 x 2 table the observed counts are 30, 20 (row 1) and 10, 40 (row 2). The expected count for the first cell, under independence, is", "20", "30", "25", "15", "Row 1 total 50, column 1 total 40, N = 100: 50 x 40/100 = 20.", "calc")
chi = sum((o-e)**2/e for o,e in zip([30,20,10,40],[20,30,30,20]))
A("For those observed counts (30, 20, 10, 40) the expected counts are 20, 30, 30, 20. The chi-square statistic is", f(chi), "16.67", "25.00", "10.00", "Sum of (O - E)^2/E = 100/20 + 100/30 + 400/30 + 400/20 = 5 + 3.33 + 13.33 + 20 = 41.67.", "calc")

# ---- Correlation and regression (16)
A("The values of the correlation coefficient r lie between", "-1 and +1", "0 and 1", "-infinity and +infinity", "-100 and +100", "r is always between -1 and +1.", "std")
A("If r = -0.9 between hours of television and exam marks, the relationship is", "strong and negative", "weak and negative", "strong and positive", "absent", "A value near -1 is a strong negative relationship.", "std")
A("If r = 0.5, the coefficient of determination is", "0.25", "0.50", "0.05", "0.75", "r^2 = 0.25.", "calc")
A("The slope of a fitted line is 2.5 and the intercept is 10. The predicted y for x = 8 is", "30", "20", "12.5", "25", "10 + 2.5 x 8 = 30.", "calc")
xs = [1, 2, 3, 4, 5]; ys = [2, 4, 5, 4, 5]
mx, my = st.mean(xs), st.mean(ys)
b = sum((x-mx)*(y-my) for x,y in zip(xs,ys))/sum((x-mx)**2 for x in xs)
a0 = my-b*mx
A(f"A least-squares line is fitted to x = {xs}, y = {ys}. The slope is", f(b,1), "0.8", "2.0", "0.5", f"Sxy = 6, Sxx = 10, slope = {b}.", "calc")
A(f"The intercept of the least-squares line through the points with x = {xs} and y = {ys} is", f(a0,1), "3.6", "1.8", "0.6", f"Intercept = mean y - slope x mean x = {my} - {b} x {mx} = {a0}.", "calc")
r = st.correlation(xs, ys)
A(f"For the data x = {xs}, y = {ys}, the Pearson r is about", f(r), "0.60", "0.90", "0.45", f"r = Sxy/sqrt(Sxx Syy) = 6/sqrt(10 x 6) = {f(r)}.", "calc")
A("In the model y = a + bx, the least-squares estimates minimise", "the sum of squared vertical deviations of the points from the line", "the sum of the deviations", "the largest deviation", "the number of points off the line", "Least squares minimises the residual sum of squares.", "std")
A("The residuals of a least-squares regression with an intercept always have", "a sum equal to zero", "a sum equal to 1", "a product equal to zero", "equal variances at every x", "The normal equations force the residuals to sum to zero.", "std")
A("A scatter plot of residuals against fitted values shows a funnel shape. This suggests", "heteroscedasticity (non-constant variance)", "perfect fit", "independence of errors", "normality of errors", "A widening spread of residuals indicates unequal variance.", "std")
A("Spearman's rank correlation is most suitable when", "data are ordinal or the relationship is monotonic but not linear", "both variables are nominal", "there is only one variable", "the relationship is perfectly linear", "It works on ranks.", "std")
rk = [1, 2, 3, 4, 5]; rl = [2, 1, 4, 3, 5]
dd = sum((a-b2)**2 for a,b2 in zip(rk, rl))
rho = 1-6*dd/(5*24)
A("Two judges rank five dishes as (1,2,3,4,5) and (2,1,4,3,5). The Spearman rank correlation is", f(rho,1), "0.6", "0.9", "1.0", f"Sum d^2 = {dd}; rho = 1 - 6 x {dd}/(5 x 24) = {rho}.", "calc")
A("A correlation of 0.8 between ice-cream sales and drowning incidents is best explained by", "a lurking variable such as hot weather", "ice cream causing drowning", "drowning causing ice-cream purchases", "a sampling error only", "Correlation does not imply causation; a common cause is likely.", "std")
A("In multiple regression, an adjusted R-squared is preferred to R-squared because", "R-squared never decreases when predictors are added, whereas adjusted R-squared penalises useless ones", "adjusted R-squared is always larger", "R-squared cannot be computed", "it removes the intercept", "Adjusted R-squared accounts for the number of predictors.", "std")
A("A regression of y on x gives the slope 0.5. The slope of the regression of x on y would be 1/0.5 = 2 only if", "the correlation is perfect (|r| = 1)", "the intercept is zero", "x and y are independent", "n is odd", "The product of the two slopes equals r^2.", "std")
A("The standard error of the estimate in regression measures", "the typical size of the residuals around the regression line", "the sample size", "the slope", "the correlation", "It is the root mean squared residual (with n - 2 df).", "std")
# ---- ANOVA (8)
g1=[5,6,7]; g2=[8,9,10]; g3=[11,12,13]
allv=g1+g2+g3; gm=st.mean(allv)
ssb=sum(3*(st.mean(g)-gm)**2 for g in (g1,g2,g3)); ssw=sum(sum((x-st.mean(g))**2 for x in g) for g in (g1,g2,g3))
A("One-way ANOVA is used to test whether", "the means of three or more groups are equal", "two variances are equal", "a correlation is zero", "a proportion equals 0.5", "ANOVA compares several group means using an F test.", "std")
A("Three groups of 3 observations (5,6,7), (8,9,10) and (11,12,13) have overall mean 9. The between-group sum of squares is", f"{ssb:.0f}", "18", "6", "78", "3 x [(6-9)^2 + (9-9)^2 + (12-9)^2] = 3 x 18 = 54.", "calc")
A("For the same three groups the within-group sum of squares is", f"{ssw:.0f}", "54", "18", "9", "Each group has deviations -1, 0, 1: SS = 2 per group; total 6.", "calc")
F = (ssb/2)/(ssw/6)
A("For those data (SSB = 54, SSW = 6, k = 3 groups, N = 9) the F ratio is", f(F,0), "9", "3", "18", "F = (54/2)/(6/6) = 27 with (2, 6) df.", "calc")
A("In a one-way ANOVA with k groups and N observations in total, the error (within) degrees of freedom are", "N - k", "k - 1", "N - 1", "k(N - 1)", "Total df N - 1 splits into k - 1 (between) and N - k (within).", "std")
A("Which is an assumption of one-way ANOVA?", "Observations in each group are drawn from populations with equal variances", "All groups must have the same mean", "The data must be nominal", "The sample size must be 30", "Homogeneity of variance, normality and independence are the standard assumptions.", "std")
A("A significant F in ANOVA tells us that", "at least one group mean differs from the others", "all means differ", "no mean differs", "the variances are unequal", "A post-hoc test is needed to find which means differ.", "std")
A("In a randomised block design the blocks are used to", "remove variation due to a known nuisance factor", "increase the number of treatments", "avoid randomisation", "replace the F test", "Blocking removes variation from a nuisance variable, giving a more precise comparison.", "std")

# ---- Non-parametric tests (10)
A("Which test is the non-parametric alternative to the one-sample t test?", "Wilcoxon signed-rank test", "Kruskal-Wallis test", "Chi-square test of independence", "Mann-Whitney U test", "The signed-rank test applies to a single sample (or paired differences) of ranks.", "std")
A("The Mann-Whitney U test is the non-parametric alternative to the", "independent samples t test", "paired t test", "one-way ANOVA", "chi-square test", "It compares two independent groups using ranks.", "std")
A("The Kruskal-Wallis test is used to compare", "three or more independent groups using ranks", "two paired groups", "a mean with a given value", "two proportions", "It is the rank-based counterpart of one-way ANOVA.", "std")
A("The sign test for a median uses the", "binomial distribution with p = 0.5", "t distribution", "F distribution", "exponential distribution", "Under H0 the number of values above the median is Binomial(n, 0.5).", "std")
A("In a sign test, 12 of 15 non-zero differences are positive. Under H0 (p = 0.5) the mean number of positive signs is", "7.5", "12", "15", "5", "Mean = np = 15 x 0.5 = 7.5.", "calc")
A("A non-parametric test is preferred when", "the data are ordinal or the normality assumption clearly fails in a small sample", "the sample is very large and normal", "the variable is a perfect interval variable with normal errors", "the population variance is known", "These tests make fewer distributional assumptions.", "std")
A("Compared with a parametric test, when its assumptions hold, a non-parametric test is generally", "less powerful", "more powerful", "equally powerful always", "unable to give p-values", "Using ranks discards some information.", "std")
A("The chi-square goodness-of-fit test checks whether", "observed frequencies agree with those expected under a stated distribution", "two means are equal", "a slope is zero", "two medians are equal", "It compares O and E counts.", "std")
A("A die is rolled 60 times. For a fair die the expected count for each face is 10. The goodness-of-fit test has how many degrees of freedom?", "5", "6", "59", "10", "k - 1 = 5.", "calc")
A("The Wilcoxon signed-rank test ranks", "the absolute values of the paired differences", "the original raw values only", "the group means", "the variances", "Differences are ranked by absolute size, then signs are restored.", "std")

# ---- Time series and index numbers (14)
A("A pattern that repeats every year in monthly data is called", "seasonal variation", "secular trend", "irregular variation", "cyclical variation of unfixed length", "Fixed-period repeating movement is seasonality.", "std")
sales = [10, 12, 14, 16, 18]
A("The 3-point simple moving averages of the series 10, 12, 14, 16, 18 are", "12, 14, 16", "11, 13, 15, 17", "10, 12, 14", "14, 14, 14", "(10+12+14)/3 = 12, (12+14+16)/3 = 14, (14+16+18)/3 = 16.", "calc")
A("In the additive model of a time series, an observation is", "trend + seasonal + cyclical + irregular", "trend x seasonal x cyclical x irregular", "trend - seasonal", "seasonal only", "Additive: Y = T + S + C + I.", "std")
A("Quarterly seasonal indices (multiplicative model) must have an average of", "1 (or 100%)", "0", "4", "0.25", "Seasonal indices average to 1 (100%) over the cycle.", "std")
A("In exponential smoothing with alpha = 0.3, the previous forecast is 100 and the latest actual value is 110. The new forecast is", "103", "107", "110", "100", "F = 100 + 0.3 x (110 - 100) = 103.", "calc")
A("The Laspeyres price index uses", "base-year quantities as weights", "current-year quantities as weights", "equal weights", "the geometric mean of quantities", "Laspeyres: sum(p1 q0)/sum(p0 q0) x 100.", "std")
p0=[10,20,5]; q0=[4,2,10]; p1=[12,25,6]; q1=[5,3,6]
las = sum(a*b for a,b in zip(p1,q0))/sum(a*b for a,b in zip(p0,q0))*100
paa = sum(a*b for a,b in zip(p1,q1))/sum(a*b for a,b in zip(p0,q1))*100
A("Prices (base, current): rice 10, 12; oil 20, 25; salt 5, 6. Base quantities are 4, 2, 10. The Laspeyres price index is about", f(las,1), "120.0", "125.0", "118.0", f"Numerator 12x4 + 25x2 + 6x10 = {sum(a*b for a,b in zip(p1,q0))}; denominator 40 + 40 + 50 = 130; ratio = {f(las,1)}.", "calc")
A("For the same items, with current quantities 5, 3, 6 the Paasche price index is about", f(paa,1), "124.0", "119.0", "126.0", f"Numerator 12x5 + 25x3 + 6x6 = {sum(a*b for a,b in zip(p1,q1))}; denominator 10x5 + 20x3 + 5x6 = {sum(a*b for a,b in zip(p0,q1))}; ratio = {f(paa,1)}.", "calc")
A("The consumer price index is NOT used to", "measure the volume of industrial output", "measure inflation", "adjust wages for price changes", "convert nominal into real values", "CPI tracks consumer prices; output volume is measured by production indices.", "std")
A("If the CPI rose from 120 to 132, the percentage inflation is", "10%", "12%", "9.1%", "1.1%", "(132 - 120)/120 x 100 = 10%.", "calc")
A("Nominal GDP is Nu 600 billion and the GDP deflator is 120 (base = 100). Real GDP is", "Nu 500 billion", "Nu 720 billion", "Nu 480 billion", "Nu 600 billion", "Real = nominal/deflator x 100 = 500.", "calc")
A("A wage of Nu 15,000 in a year when the CPI is 125 (base year = 100) has a real value in base-year prices of", "Nu 12,000", "Nu 18,750", "Nu 15,000", "Nu 11,250", "15,000/125 x 100 = 12,000.", "calc")
A("An index number with value 80 for 2024 on base 2020 = 100 means", "a 20% fall since 2020", "an 80% rise", "a 20% rise", "no change", "80 is 20 points below 100.", "std")
A("When the trend of a time series is fitted by least squares as y = 50 + 4t (t = 0 in 2020), the forecast for 2026 is", "74", "54", "70", "78", "50 + 4 x 6 = 74.", "calc")
# ---- Demography and vital statistics (12)
A("In a year a district with a mid-year population of 40,000 records 800 live births. The crude birth rate per 1,000 is", "20", "2", "200", "8", "800/40,000 x 1,000 = 20.", "calc")
A("A population of 25,000 has 150 deaths in a year. The crude death rate per 1,000 is", "6", "1.5", "60", "16.7", "150/25,000 x 1,000 = 6.", "calc")
A("With a crude birth rate of 22 and a crude death rate of 7 per 1,000 (no migration), the annual growth rate is", "1.5%", "15%", "0.15%", "29%", "(22 - 7)/1,000 = 1.5%.", "calc")
A("Infant mortality rate is defined as deaths of children under one year per", "1,000 live births", "1,000 population", "100,000 live births", "1,000 children aged 0-4", "IMR = infant deaths/live births x 1,000.", "std")
A("In a year there are 60 infant deaths and 4,000 live births. The infant mortality rate is", "15 per 1,000 live births", "1.5 per 1,000", "150 per 1,000", "6.7 per 1,000", "60/4,000 x 1,000 = 15.", "calc")
A("The total fertility rate is", "the average number of children a woman would have if she experienced the current age-specific fertility rates throughout her reproductive years", "the number of births per 1,000 population", "the number of live births in a year", "the births per 1,000 women aged 15-49", "That is the TFR definition.", "std")
A("Age-specific fertility rates (per woman) for 5-year groups 15-19, 20-24, 25-29, 30-34, 35-39, 40-44, 45-49 are 0.03, 0.12, 0.15, 0.10, 0.06, 0.02, 0.005. The total fertility rate is", "2.4", "4.85", "0.485", "12.1", "5 x 0.485 = 2.425, about 2.4 children per woman.", "calc")
A("In a population of 600,000 there are 180,000 people aged below 15, 390,000 aged 15-64 and 30,000 aged 65 and over. The total dependency ratio is", f(210000/390000*100,1), "58.3", "35.0", "46.2", "(180,000 + 30,000)/390,000 x 100 = 53.8.", "calc")
A("The sex ratio of a district is 96 males per 100 females. If there are 49,000 females, the number of males is", "47,040", "51,042", "49,000", "4,704", "0.96 x 49,000 = 47,040.", "calc")
A("A population grows at a constant 3.5% a year. Using the rule of 70, it doubles in about", "20 years", "35 years", "7 years", "70 years", "70/3.5 = 20.", "calc")
A("Which source gives the complete count of births and deaths continuously, rather than once every ten years?", "A civil registration (vital registration) system", "A population census", "A one-off sample survey", "A land survey", "Civil registration records vital events as they happen.", "std")
A("A population pyramid with a broad base and a narrow top suggests", "high fertility and a young population", "a very old population", "a stationary population", "no mortality", "Many children and fewer older people give a wide base.", "std")

# ---- Survey methodology and questionnaire design (12)
A("A question such as 'Do you agree that the excellent new service is good?' is poor because it is", "leading", "too short", "closed", "numeric", "It pushes the respondent toward an answer.", "std")
A("A question 'How satisfied are you with the roads and the water supply?' is a problem because it is", "double-barrelled", "open-ended", "too precise", "a filter question", "It asks about two things at once.", "std")
A("Non-response bias arises when", "the people who do not respond differ systematically from those who do", "the sample is too large", "the questionnaire has too many pages", "all selected units respond", "Differences between respondents and non-respondents bias estimates.", "std")
A("A pilot survey is carried out mainly to", "test the questionnaire, the procedures and the field logistics before the main survey", "replace the main survey", "reduce the population", "avoid training interviewers", "Pretesting finds problems early.", "std")
A("A sampling frame for a household survey should ideally be", "a complete and up-to-date list of the units in the target population", "a list of those most willing to respond", "the questionnaire", "the sample itself", "Frame errors cause coverage bias.", "std")
A("In a survey of 3,000 households, 2,550 complete the interview. The response rate is", "85%", "15%", "82%", "75%", "2,550/3,000 = 0.85.", "calc")
A("The Likert scale is typically used to measure", "attitudes or opinions on an ordered agreement scale", "age", "income in Nu", "blood group", "Likert items range from strongly disagree to strongly agree.", "std")
A("Interviewer bias can be reduced by", "standard training and a fixed script", "allowing interviewers to rephrase questions freely", "paying by speed", "choosing respondents by convenience", "Standardisation reduces differences between interviewers.", "std")
A("Which is a sampling error rather than a non-sampling error?", "The difference between a sample estimate and the population value due to observing only a part of the population", "A data-entry mistake", "A misunderstood question", "An incomplete frame", "Sampling error is due to chance in selecting the sample.", "std")
A("A design effect (deff) of 2 means that, compared with a simple random sample of the same size, the variance of the estimate is", "twice as large", "half as large", "the same", "four times as large", "Deff = variance of the design/variance under SRS.", "std")
A("Computer-assisted personal interviewing (CAPI) mainly helps to", "reduce data-entry and skip-pattern errors", "remove all sampling errors", "avoid interviews", "increase the population", "Built-in checks catch mistakes at the time of entry.", "std")
A("Respondents give a more favourable answer than the truth in order to look good. This is", "social desirability bias", "selection bias", "sampling bias", "recall bias", "Responses are shaped by what seems socially acceptable.", "std")

# ---- Official statistics (Bhutan and general) (8)
A("According to the Population and Housing Census of Bhutan 2017, the total population enumerated was", "735,553", "634,982", "810,000", "682,321", "The 2017 PHCB counted 735,553 people as at 30 May 2017.", "census")
A("The Population and Housing Census of Bhutan 2017 covered how many dzongkhags?", "20", "15", "18", "22", "The count covered all 20 dzongkhags.", "census")
A("Of the 735,553 people counted in the 2017 census, 681,720 were Bhutanese. The number of non-Bhutanese was", "53,833", "63,833", "43,833", "73,553", "735,553 - 681,720 = 53,833.", "census")
A("The Gross National Happiness Index (2022) of Bhutan is built from how many domains and indicators?", "9 domains and 33 indicators", "4 pillars and 33 indicators", "9 domains and 124 indicators", "12 domains and 33 indicators", "The GNH Index has nine domains with 33 indicators, which unpack into 124 variables.", "gnh")
A("The 2022 Bhutan Living Standards Survey (BLSS) had a sample of 13,416 households, of which 13,340 responded. The response rate is about", "99.4%", "94.4%", "89.9%", "99.9%", "13,340/13,416 = 0.9943.", "blss")
A("Under the UN Fundamental Principles of Official Statistics, individual data collected for statistical compilation must be", "strictly confidential and used only for statistical purposes", "published with names for transparency", "passed to tax authorities", "sold to researchers", "Principle 6 requires confidentiality and statistical use only.", "std")
A("Official statistics are best described as", "statistics produced by national statistical agencies and government bodies for public use", "estimates made by private firms only", "opinions of experts", "company sales figures", "Official statistics are produced by the national statistical system.", "std")
A("Which data source is a by-product of the routine work of a government office?", "School enrolment records kept by a ministry", "A one-off sample survey", "A decennial population census", "A pilot survey", "Administrative data arise from routine administration, not from a statistical enquiry.", "std")

# ---- Statistical software and data handling (8)
A("Which of the following is a common way to handle a few missing values in a numerical variable?", "Impute with the mean or median, or use a model-based method", "Replace them with 9999", "Delete the variable name", "Multiply the other values by 2", "Imputation or careful deletion keeps the data usable.", "std")
A("In a spreadsheet, the function that gives the average of cells A1:A10 is", "AVERAGE(A1:A10)", "MEAN(A1;A10)", "SUMAVG(A1:A10)", "AVG(A1,A10)", "Excel's mean function is AVERAGE.", "std")
A("In Python, which library is most commonly used for data frames and data cleaning?", "pandas", "matplotlib", "tkinter", "turtle", "pandas provides DataFrame structures.", "std")
A("In R, the command to see the mean of a vector x is", "mean(x)", "avg.x()", "x.mean[]", "average x", "mean(x) returns the arithmetic mean.", "std")
A("Which of the following is a data-validation check?", "A range check that flags ages above 120", "Adding a column of ones", "Sorting alphabetically", "Rounding all values", "Range and consistency checks find impossible values.", "std")
A("A variable coded 1 = male, 2 = female should be treated as", "a categorical (nominal) variable", "a ratio variable", "a continuous variable", "an interval variable", "The numbers are labels.", "std")
A("Which chart is the most suitable for the distribution of a continuous variable?", "Histogram", "Pie chart", "Line chart across categories", "Pictogram", "A histogram shows the frequency of continuous classes.", "std")
A("Duplicate records in a data file are best dealt with by", "identifying and removing the duplicates after checking them", "doubling the weights", "ignoring them", "changing the variable names", "Duplicates inflate counts.", "std")
# ---- Data interpretation (12): data written into the stem
A("A dzongkhag's school enrolment (in hundreds) over four years is 12, 15, 18, 21. The average yearly increase is", "300 students", "3 students", "1,500 students", "600 students", "Each year adds 3 hundred = 300.", "calc")
A("Monthly rainfall (mm) at a station in five months: 20, 35, 120, 210, 95. The median rainfall is", "95 mm", "120 mm", "96 mm", "210 mm", "Ordered: 20, 35, 95, 120, 210; the middle value is 95.", "calc")
A("Exports (Nu million) in four quarters were 120, 150, 90 and 140. The percentage share of the second quarter is about", f(150/500*100,0)+"%", "25%", "35%", "18%", "150/500 x 100 = 30%.", "calc")
A("A pie chart shows household spending: food 40%, housing 25%, transport 15%, others 20%. The angle of the sector for housing is", "90 degrees", "144 degrees", "54 degrees", "72 degrees", "25% of 360 = 90.", "calc")
A("In the same pie chart (food 40%, housing 25%, transport 15%, others 20%), the angle for transport is", "54 degrees", "90 degrees", "72 degrees", "36 degrees", "15% of 360 = 54.", "calc")
A("The production of potatoes (tonnes) in 2021 was 8,000 and in 2023 it was 9,680. The percentage increase over the two years is", "21%", "20%", "16.8%", "1,680%", "(9,680 - 8,000)/8,000 = 0.21.", "calc")
A("The population of a town grew from 40,000 to 44,100 in two years at a constant yearly percentage rate. The rate is", "5%", "5.25%", "10.25%", "2.5%", "40,000 x 1.05^2 = 44,100.", "calc")
A("A table shows the number of patients by age group: 0-14: 120, 15-44: 260, 45-64: 140, 65+: 80. The percentage aged 45 or above is", "36.7%", "26.7%", "46.7%", "23.3%", "(140 + 80)/600 = 36.7%.", "calc")
A("Literacy rates (%) in five dzongkhags are 62, 70, 81, 75, 62. The mode and the range are", "62 and 19", "62 and 81", "70 and 19", "75 and 19", "62 occurs twice; range = 81 - 62 = 19.", "calc")
A("A histogram has equal class widths. The tallest bar represents the", "class with the greatest frequency", "class with the highest mean", "class containing the median always", "smallest class", "With equal widths, height is proportional to frequency.", "std")
A("In a line chart, the enrolment in 2020 was 5,000 and in 2021 was 4,500 (a fall). The percentage fall is", "10%", "11.1%", "5%", "50%", "(5,000 - 4,500)/5,000 = 10%.", "calc")
A("A student scores 72, 65, 80 and 71 in four tests. The score needed in the fifth test to bring the mean to 75 is", "87", "75", "90", "82", "Total needed = 375; so far 288; 375 - 288 = 87.", "calc")

# ---- Quantitative aptitude and basics (10)
A("A shopkeeper marks an article 25% above cost and gives a 10% discount. The profit percentage is", "12.5%", "15%", "10%", "35%", "1.25 x 0.9 = 1.125.", "calc")
A("A sum of Nu 8,000 at 5% simple interest per annum gives interest over 3 years of", "Nu 1,200", "Nu 400", "Nu 1,261", "Nu 2,000", "8,000 x 0.05 x 3 = 1,200.", "calc")
A("The compound interest on Nu 10,000 at 10% per annum for 2 years, compounded yearly, is", "Nu 2,100", "Nu 2,000", "Nu 1,000", "Nu 2,200", "10,000 x (1.1^2 - 1) = 2,100.", "calc")
A("The ratio of two numbers is 3 : 5 and their sum is 96. The larger number is", "60", "36", "48", "40", "5/8 x 96 = 60.", "calc")
A("If 12 workers finish a task in 15 days, then 20 workers (same rate) will finish it in", "9 days", "25 days", "12 days", "6 days", "Work = 180 worker-days; 180/20 = 9.", "calc")
A("The average of 5 numbers is 18. If one number is removed the average becomes 16. The number removed is", "26", "34", "2", "20", "Total 90 minus 4 x 16 = 64 gives 26.", "calc")
A("A train 150 m long passes a pole in 10 seconds. Its speed is", "54 km/h", "15 km/h", "36 km/h", "90 km/h", "15 m/s x 3.6 = 54 km/h.", "calc")
A("If 3x + 5 = 20, then the value of x is", "5", "7", "3", "15", "3x = 15, so x = 5.", "calc")
A("What is 15% of 480?", "72", "64", "96", "48", "0.15 x 480 = 72.", "calc")
A("The next number in the series 2, 6, 12, 20, 30, ... is", "42", "40", "36", "44", "The differences 4, 6, 8, 10 increase by 2; next difference 12, so 42.", "calc")

# ---------------------------------------------------------------------------------------------
def mk():
    out = []
    for i, (stem, ok, w1, w2, w3, exp, src) in enumerate(_M):
        opts = [ok, w1, w2, w3]
        assert len(set(opts)) == 4, (i, stem[:60], opts)
        random.Random(2000 + i).shuffle(opts)
        out.append(dict(key=f"N{i + 1}", new=True, type="mcq", topic=TOPIC, stem=stem, opts=opts, ans=opts.index(ok), exp=exp,
                        issues=[SRC[src]]))
    return out

Q = mk()

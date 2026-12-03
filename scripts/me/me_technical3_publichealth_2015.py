"""ME Technical Paper III (Subject Specialisation Paper), Public Health, BCSE 2015 (11 October 2015) - real paper (PDF sent
by the founder).
Standard pattern, same as the 2025 Public Health paper (the latest), so it is ADDED to the pattern. The 2015 paper already
has the 2025 layout (30 MCQs, four 5-mark short answers, Case 1 or 2 x 50; Case 1 totals 50 (2+3+1+2+12+3+5+2+2+13+5) and
Case 2 totals 50 (2+3+5+2+4+4+3+4+4+5+1+6+7)), so no re-lay-out was needed. Each short answer is written as one question
with parts a) to e) of 1 mark (or as printed): Q1 true/false (5 statements), Q2 matching exposures to effects (5), Q3
matching measures to formulas (5, figure), Q4 Winslow (1), HPV prevention (2), Figure 2 prevalence (1) and incidence (1).
Short answer lead-in lines were added before part a).
Repeats (dropped, not padded): MCQ 20 ('Oral contraceptive use causes ovarian cancer': the contraceptive is the exposure) is the same question as a live Public Health MCQ ('The hypothesis \'Oral contraceptive pill use causes ovarian cancer\'...'). Part I therefore has 29 MCQs.
Replaced by new MCQs (marked new): 6 (51,373 cases over 765,735 population: a count divided by the population can be called a
proportion, a rate (incidence over a year) or prevalence - no single key), 7 (chain of infection: options a-c each describe
a valid control point), 13 (smallpox vaccine is live vaccinia virus, not an attenuated variola, but is often listed as live
attenuated: two defensible keys), 15 (Ramchand et al. 2007 - study design could not be confirmed from the stem; options
cohort/ prospective cohort overlap), 18 (hazardous air pollutants: factories and cottage industries are both valid
sources), 19 ('nitrogen oxide (PM10)' - PM10 is particulate matter, not nitrogen oxide: flawed), 23 (greatest impact of
family planning - opinion, no single key), 24 (CSDH 2008 'structural determinants' - the options mix structural and
intermediary determinants), 28 (why rubella is notifiable in Bhutan - Bhutan-specific list and reasons not confirmed).
Part I therefore has 20 real + 9 new MCQs (29 in all).
MCQ keys checked: 2 (the index case is the first case to come to the attention of the investigator; the primary case is the
first case that introduced the disease), 3 (quarantine = restriction of movement of well people exposed to a disease;
isolation = ill people), 14 (food-specific attack rate = 60/120 = 50%, assuming all ill guests ate dal), 21 (WHO: late
maternal death = more than 42 days but less than one year after the end of pregnancy), 30 (P < 0.05: conventional answer
is a chance below 5% that the result is a false positive; strictly it is the chance of such data if the null hypothesis
is true - flagged for the expert).
Facts checked: MCQ 21, WHO, 'Maternal mortality: definitions', https://www.who.int/news-room/fact-sheets/detail/maternal-mortality.
Case 1: attack rate 21/250 = 8.4% (hypothetical population from the case); CFR 2/21 = 9.5%. 'Diarrhoea outbreak' facts
(Tsamang, Mongar, 2015) are from the paper's own newspaper extract and are not checked. Case 2: the passage says women
were 'observed' (sounds like a cohort), but the questions (cases, controls, odds of exposure) treat it as a case-control
study with 1,565 cases (PID) and 1,485 controls; the model answers follow the questions and note this. Case 2 Q11 answer:
restriction to women aged 18-44. Flag for the expert: Case 2 Q4 and Q13 (open answers, Bhutan context).
Printed typos fixed in the text: 'Nuber'/'poultaion' in the figure table are kept in the image and corrected in the text list.
Figures: SAQ 3 formula table (page 8) /papers/me/tech3-publichealth-2015-formulas.png (formulas also written in the
stem); SAQ 4 Figure 2 (page 9) /papers/me/tech3-publichealth-2015-figure2.png. Reading of Figure 2: case 1 and 2 start
before A and end after B (ill at A and B); cases 3, 4, 5 start between A and B (new cases) and are ill at B.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Public Health): BCSE 2015, batch 1"
GROUP_TAG = "ph2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "public-health"
ADDS_TO_PAPER = True  # 2025 is the latest Public Health paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Public Health", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Public Health"

MCQ = r"""[
{
"n": 1,
"stem": "The recent outbreak of Ebola in West Africa sent scares around the world. From public health perspective Ebola as an epidemic is best classified as a",
"opts": [
"Common- source epidemics",
"Mixed epidemic.",
"Propagated epidemics.",
"Pandemic."
]
},
{
"n": 2,
"stem": "Disease X was reported for the first time in a population and was notified to an epidemiologist. In epidemiological concept disease X becomes the",
"opts": [
"Index case.",
"Primary case.",
"Secondary case.",
"Suspect case."
]
},
{
"n": 3,
"stem": "Quarantine include",
"opts": [
"Screening and separation of healthy individuals.",
"Separation of individuals who exhibits symptoms from healthy individuals.",
"Separation of people who have been exposed to an illness.",
"Separation and treatment of actively ill individuals."
]
},
{
"n": 4,
"stem": "Careful arraying of data and sequential assessment of risk and benefit in public health upholds the ethics of",
"opts": [
"Beneficence.",
"Deontology.",
"Respect of person.",
"Social justice."
]
},
{
"n": 5,
"stem": "As per Annual Health Bulletin (AHB) of Bhutan, 2014 diarrheal diseases is reported to be the number one cause of morbidity in and hospitalization of population, especially in summer season. As per descriptive epidemiology the above case best answers the factor of",
"opts": [
"Why.",
"Who.",
"When.",
"Where. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)"
]
},
{
"n": 6,
"stem": "As per AHB, 2014 morbidity attributed to diarrheal diseases was 51373 (in 2013). If a denominator of 765, 735 (total population of Bhutan) is added to the cases, we would get the epidemiological measure called",
"opts": [
"Count.",
"Proportion.",
"Rate.",
"Ratio."
]
},
{
"n": 7,
"stem": "The knowledge of chain of infection helps public health personnel to direct the intervention strategy at",
"opts": [
"Controlling agents at the source of transmission.",
"Eliminating agents at the source of transmission.",
"Protecting portals of entry.",
"Rehabilitating the host post-exposure only."
]
},
{
"n": 8,
"stem": "As a public health personal your main job responsibility would be to",
"opts": [
"Advocate rigorously the ministry of health strategies.",
"Bridge the gap between the ministry of health and the local health care workers.",
"Prevent diseases and promote health.",
"Provide curative measures to the clients."
]
},
{
"n": 9,
"stem": "Gender is a variable.",
"opts": [
"Continuous",
"Nominal",
"Ordinal",
"Quantitative"
]
},
{
"n": 10,
"stem": "\"Impact of Social support during grieving on life and job satisfaction\" . In this proposed study topic the independent variable is",
"opts": [
"Impact.",
"Social support.",
"Grieving.",
"Life and job satisfaction."
]
},
{
"n": 11,
"stem": "The first contact with the pregnant women and instituting antenatal care in Bhutan follows drawing up a table with each row typically representing one pregnant women, and each column representing variables such as Identity, age, education level etc. This type of method of drawing up data is called",
"opts": [
"Simple data collection.",
"Basic information of all pregnant women.",
"Line listing.",
"Antenatal booking. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)"
]
},
{
"n": 12,
"stem": "The importance of pharmacoepidemiology in public health sphere is to",
"opts": [
"Ensure steady drug supply chain.",
"Predict and explain the interaction of drugs to patient’s health.",
"Provide an autonomy to the treating physician.",
"Study the effectiveness of drugs in a health setup."
]
},
{
"n": 13,
"stem": "An example of live attenuated vaccine is",
"opts": [
"Smallpox vaccine.",
"Chickenpox vaccine.",
"Human papillomavirus (HPV) vaccine.",
"Haemophilus influenza."
]
},
{
"n": 14,
"stem": "A total of 140 guests was invited to a birthday party. Following day 60 guests developed symptoms of food poisoning. An investigation by a health officer found that the source of infection was the Dal that was served to the guests. It was reported that out of 140 guests only 120 of them consumed dal. Specific attack rate would be then",
"opts": [
"30%",
"40%",
"50%",
"60%"
]
},
{
"n": 15,
"stem": "Topic: “The Effect of working for pay on adolescent Tobacco use” by Ramchand et al. (2007), reported that adolescents who work for pay have higher risk of initiating tobacco use. This is a typical example of",
"opts": [
"Cohort studies.",
"Prospective cohort studies.",
"Retrospective cohort studies.",
"Experimental cohort studies."
]
},
{
"n": 16,
"stem": "An odds ratio (and the lower and upper bound of its 95%CI) of less than 1 suggests",
"opts": [
"Harmful effect.",
"No effect.",
"Protective effect.",
"The need to repeat the study."
]
},
{
"n": 17,
"stem": "Following are the essential environmental public health services EXCEPT",
"opts": [
"Assure.",
"Link.",
"Mobilize.",
"Treat. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)"
]
},
{
"n": 18,
"stem": "Hazardous air pollution (HAPs) is known to cause cancer or other serious ill health effects. One of the contributing factors to HAPs is",
"opts": [
"Existent of functional mega factories.",
"Increase in small-medium cottage industries.",
"Rearing of cattle on large scale.",
"Deforestation."
]
},
{
"n": 19,
"stem": "Presence of nitrogen oxide (PM10) in the air causes",
"opts": [
"Adverse impact on intellectual development.",
"Enhanced risk of respiratory problems.",
"Hypoxia.",
"Skin cancers."
]
},
{
"n": 20,
"stem": "Hypothesis: “Oral contraceptive use cause ovarian cancer”. In this study Oral contraceptive is the",
"opts": [
"Case.",
"Control.",
"Exposure.",
"Outcome."
]
},
{
"n": 21,
"stem": "Late maternal death in community can be defined as death of women",
"opts": [
"While pregnant or within 24 hrs of termination of pregnancy.",
"From direct or indirect causes within 42 days of termination of pregnancy.",
"From direct or indirect cause, more than 42 days but less than one year after termination of pregnancy.",
"From indirect cause, more than one year but less than 24 months."
]
},
{
"n": 22,
"stem": "Reproductive-age mortality studies (RAMOS) requires all data sources EXCEPT",
"opts": [
"Family members interviews.",
"Health facility records.",
"Interviewing a representative respondent about the survival of their siblings.",
"Vital registration."
]
},
{
"n": 23,
"stem": "Perhaps the greatest impact of instituting family planning rigorously is",
"opts": [
"Aging world.",
"Alleviation of poverty.",
"Disparity in wealth distribution.",
"Proper birth-spacing. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)"
]
},
{
"n": 24,
"stem": "The structural social determinants commissioned by WHO in 2008 reflects",
"opts": [
"Inequalities in income.",
"Access to education.",
"Heath care and leisure",
"Condition of work."
]
},
{
"n": 25,
"stem": "Identify viral Sexually transmitted infection (STIs)",
"opts": [
"Gonorrhea.",
"Genital warts and cervical cancer.",
"Syphilis.",
"Chancroid."
]
},
{
"n": 26,
"stem": "If the formula Ro=β x c x D measure the rate of spread of STIs where β - Mean probability of transmission per exposure C- Mean rate of sexual partner change within the population D- mean duration of infectiousness of the newly infected person Then Ro <1 from the above equation would imply that the infection will",
"opts": [
"Eventually disappears from the population.",
"Increase in population.",
"Not require any rigorous screening and treatment.",
"Enhance the rate of spread of STIs."
]
},
{
"n": 27,
"stem": "In a community with high incidence of Malaria, surveillance is carried out to recognize person with disease and ensure that adequate treatment is given. To achieve this objective the data collection should be:",
"opts": [
"More Frequently.",
"Sensitive.",
"Validated.",
"With minimum bias."
]
},
{
"n": 28,
"stem": "Rubella is one of the notifiable disease in Bhutan because of",
"opts": [
"Likelihood of producing immediate and increased threats to public health.",
"Increased risk of congenital rubella syndrome.",
"Low incidence of rubella.",
"It being vaccine preventable disease."
]
},
{
"n": 29,
"stem": "Which of the following is a statistical artifice that always predicts the absence of a relationship between the variable?",
"opts": [
"Hypothesis.",
"Null hypothesis.",
"Theory.",
"Power. APER III: SUBJECT SPECIALIZATION PAPER for PUBLIC HEALTH (Technical Category)"
]
},
{
"n": 30,
"stem": "If the P value is <0.05 then one can state that there is",
"opts": [
"Less than 5 chances in 100 that the result is a false positive.",
"Less than 5 chances in 100 that the result is false negative.",
"More than 5 chances in 100 that the result is a false positive.",
"More than 5 chances in 100 that the result is false negative. ----------------------------------------------------------------------------------------------------"
]
}
]"""
FIX = {
    1: {"stem": "The recent outbreak of Ebola in West Africa sent scares around the world. From a public health perspective, Ebola as an epidemic is best classified as a", "opts": ["Common-source epidemic", "Mixed epidemic", "Propagated epidemic", "Pandemic"]},
    3: {"stem": "Quarantine includes"},
    8: {"stem": "As a public health worker, your main job responsibility would be to"},
    9: {"stem": "Gender is a ____________ variable."},
    11: {"stem": "The first contact with a pregnant woman and instituting antenatal care in Bhutan is followed by drawing up a table with each row representing one pregnant woman and each column representing variables such as identity, age, education level, etc. This method of arranging data is called"},
    17: {"stem": "The following are essential environmental public health services EXCEPT"},
}
KEY = {
    1: ("c", "Ebola spreads person to person, so it behaves as a propagated epidemic; a common-source epidemic comes from one exposure (e.g. contaminated water)."),
    2: ("a", "The index case is the first case that comes to the attention of the investigator; the primary case is the first case that introduced the disease into the population."),
    3: ("c", "Quarantine restricts the movement of healthy people who have been exposed to a disease; isolation separates people who are ill."),
    4: ("a", "Beneficence means maximising benefit and minimising harm, which needs a careful, sequential assessment of risks and benefits."),
    5: ("c", "Diarrhoea being most common in the summer season describes the time pattern ('when') of disease in descriptive epidemiology."),
    8: ("c", "The core role of the public health worker is to prevent disease and promote health."),
    9: ("b", "Gender (male/ female) is a nominal (categorical) variable: categories with no order."),
    10: ("b", "The independent (exposure) variable is the one thought to affect the outcome: social support. Life and job satisfaction is the dependent variable."),
    11: ("c", "A line list is a table with one row per case/person and one column per variable."),
    12: ("d", "Pharmacoepidemiology studies the use and effects (effectiveness and safety) of drugs in large populations."),
    14: ("c", "Food-specific attack rate = ill among those who ate dal / all who ate dal = 60/120 = 50%."),
    16: ("c", "An odds ratio below 1, with the whole 95% confidence interval below 1, means the exposure is associated with lower odds of the outcome: protective."),
    17: ("d", "The essential environmental public health services are assessment and policy functions (assess, assure, link, mobilise); treating patients is clinical care, not one of them."),
    21: ("c", "WHO: a late maternal death is from direct or indirect obstetric causes more than 42 days but less than one year after the end of pregnancy."),
    22: ("c", "RAMOS combines vital registration, facility records and interviews with family members and informants; the sisterhood (siblings' survival) method is a separate indirect survey method."),
    25: ("b", "Genital warts and cervical cancer are caused by human papillomavirus (HPV), a virus; gonorrhoea, syphilis and chancroid are bacterial."),
    26: ("a", "If R0 is below 1, each case infects fewer than one other person on average, so the infection dies out in time."),
    27: ("b", "To find as many ill people as possible and treat them, case detection must be sensitive (few cases missed)."),
    29: ("b", "The null hypothesis states there is no relationship or difference between the variables."),
    30: ("a", "By convention, p < 0.05 means a less than 5% probability (5 in 100) that the observed result arose by chance, i.e. of a false-positive (type I) finding."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In a village, 30 new cases of dengue occurred in a year among 6,000 people who were free of the disease at the start of the year. The incidence rate (risk) per 1,000 is",
            ["5 per 1,000", "20 per 1,000", "0.5 per 1,000", "50 per 1,000"], "a",
            "30 / 6,000 x 1,000 = 5 per 1,000 population per year."),
    new_mcq(2, T, "Which of the following is a live attenuated vaccine?",
            ["Measles-mumps-rubella (MMR) vaccine", "Hepatitis B vaccine", "Tetanus toxoid", "Inactivated polio vaccine"], "a",
            "MMR contains weakened live viruses; hepatitis B is a recombinant protein vaccine, tetanus is a toxoid and IPV is inactivated."),
    new_mcq(3, T, "A study follows a group of smokers and a group of non-smokers for 10 years and compares how many in each group develop lung cancer. This is a",
            ["Cohort study", "Case-control study", "Cross-sectional study", "Case report"], "a",
            "Groups selected by exposure and followed forward in time to see the outcome form a cohort study."),
    new_mcq(4, T, "Which of the following is a measure of particulate air pollution that can be breathed deep into the lungs?",
            ["PM2.5", "BOD", "pH", "TDS"], "a",
            "PM2.5 (particles under 2.5 micrometres) penetrates deep into the lungs; BOD, pH and TDS are water-quality measures."),
    new_mcq(5, T, "The chain of infection is broken at the 'mode of transmission' link by",
            ["Hand washing and safe drinking water", "Immunising the susceptible host", "Treating the reservoir only", "Registering births"], "a",
            "Hand washing, safe water, food hygiene, vector control and masks interrupt the way an agent travels from the reservoir to the host; immunisation acts on the susceptible host."),
    new_mcq(6, T, "The infant mortality rate is the number of deaths of children under one year of age per",
            ["1,000 live births", "100,000 live births", "1,000 population", "100 children under five"], "a",
            "IMR = deaths under 1 year / live births in the same year x 1,000."),
    new_mcq(7, T, "The Alma-Ata Declaration (1978) set the goal of 'Health for All' through",
            ["Primary health care", "Hospital expansion", "Tertiary care", "Private insurance"], "a",
            "The Declaration of Alma-Ata identified primary health care as the key to achieving Health for All."),
    new_mcq(8, T, "A confounder in an epidemiological study is a factor that is",
            ["Associated with both the exposure and the outcome and not on the causal pathway", "Associated only with the outcome", "Always the same in cases and controls", "Another name for the outcome"], "a",
            "A confounder is linked to both exposure and outcome, is not an effect of the exposure, and can distort the apparent association."),
    new_mcq(9, T, "The sensitivity of a screening test is the proportion of",
            ["People with the disease who test positive", "People without the disease who test negative", "Positive tests that are true", "All people tested who are healthy"], "a",
            "Sensitivity = true positives / all with disease; specificity is the proportion of people without disease who test negative."),
]
SA = [
    saq(1, T, """Part II, question 1. Alternative response: write True or False for each of the following statements.
a) When calculating the attack rate for measles, people who have been vaccinated against it are included in the denominator. (1 mark)
b) Risk of contracting gonorrhoea, syphilis and HPV is higher among circumcised men than among uncircumcised ones. (1 mark)
c) In epidemiology, ratios are used as descriptive measures and as analytical tools. (1 mark)
d) Stratified random sampling increases the precision of the sample by guarding against the chance of under- or over-representation of certain groups in the population. (1 mark)
e) Analytical epidemiology is usually associated with statistical analysis using multiple logistic regression. (1 mark)""",
        [("a) True: the attack rate is cases among the whole population at risk (the exposed, including vaccinated people who could still be affected); the denominator is everyone at risk", 1),
         ("b) False: circumcision is associated with lower, not higher, risk of HPV, herpes and some other STIs (and HIV)", 1),
         ("c) True: ratios (e.g. sex ratio, odds ratio, risk ratio) describe and also compare groups analytically", 1),
         ("d) True: stratification ensures every subgroup (stratum) is represented, so estimates are more precise", 1),
         ("e) True: analytical studies assess associations and adjust for confounders, often with multiple logistic regression", 1)],
        """a) True. The attack rate is the number of new cases divided by the population at risk during the outbreak; vaccinated people are part of the population at risk (vaccine failure is possible), so they stay in the denominator.
b) False. Male circumcision is associated with a lower risk of HIV, HPV and genital herpes (and some other STIs), not a higher risk; the evidence for gonorrhoea and syphilis is weaker but there is no higher risk.
c) True. Ratios such as the sex ratio describe a population, while risk ratio and odds ratio compare groups analytically.
d) True. Stratified random sampling divides the population into groups (strata) and samples from each, so that no group is under- or over-represented, which increases precision.
e) True. Analytical epidemiology tests hypotheses about associations and uses multivariable methods such as multiple logistic regression to adjust for confounders."""),
    saq(2, T, """Part II, question 2. Match each environmental exposure with its adverse effect. Choose from the list of adverse effects (each letter may be used once; there are more effects than exposures).
Adverse effects: A. Neurological damage; B. Cancers; C. Scrotal cancer; D. Carcinogen; E. Learning disabilities; F. Vaginal cancer; G. Mental retardation; H. Phocomelia.
a) Thalidomide for morning sickness (1 mark)
b) Diethylstilbestrol (DES) to prevent miscarriage (1 mark)
c) Radon gas: everyday living (1 mark)
d) Lead-based paint, plumbing, lead-tainted toys (1 mark)
e) Aflatoxins: fungal toxins found in foods (1 mark)""",
        [("a) H - Phocomelia (limb malformation after thalidomide in pregnancy)", 1),
         ("b) F - Vaginal cancer (clear-cell adenocarcinoma in daughters exposed in utero)", 1),
         ("c) B - Cancers (radon is a lung-cancer risk)", 1),
         ("d) E - Learning disabilities (lead damages the developing brain)", 1),
         ("e) D - Carcinogen (aflatoxin causes liver cancer)", 1)],
        """a) H - Phocomelia: thalidomide taken in early pregnancy caused severe limb malformations in babies.
b) F - Vaginal cancer: daughters of women who took DES in pregnancy developed clear-cell vaginal cancer.
c) B - Cancers: radon, a radioactive gas seeping from soil and rock into homes, causes lung cancer, especially with smoking.
d) E - Learning disabilities: lead damages the developing nervous system of children and lowers intelligence and learning.
e) D - Carcinogen: aflatoxins from Aspergillus moulds on stored grain and nuts are carcinogens (liver cancer).
(Scrotal cancer was Percival Pott's finding in chimney sweeps (soot); neurological damage and mental retardation are not the best match for any exposure here.)""",
        issues=["Matching key (a-e) is the intended one; options A, C and G are distractors. Check lead: E vs G."]),
    saq(3, T, """Part II, question 3. Column A lists measures used in public health and epidemiology; the figure shows the formulas (Column B, A to H). Match each measure with its formula.
Formulas: A. mortality (frequency of a given disease) / population size at midpoint of the time period x 100,000; B. number of persons ill during a time period / average population; C. number of persons ill at a time point / total number in the group; D. deaths among those aged 5-14 years / persons aged 5-14 years (during the time period) x 100,000; E. number of live births within a given period / population size at the middle of the period x 1,000; F. deaths assigned to causes related to childbirth / number of live births x 100,000 live births (during a year); G. live births within a year / number of women aged 15-44 years at the midpoint of the year x 1,000 women aged 15-44; H. number of deaths in a given year / reference population (at the midpoint of the year) x 100,000.
a) Crude death rate (1 mark)
b) Crude birth rate (1 mark)
c) General fertility rate (1 mark)
d) Age-specific rate (1 mark)
e) Period prevalence (1 mark)""",
        [("a) H - deaths in a year / midyear population x 100,000", 1),
         ("b) E - live births in the period / midperiod population x 1,000", 1),
         ("c) G - live births in a year / women aged 15-44 x 1,000", 1),
         ("d) D - deaths among those aged 5-14 / persons aged 5-14 x 100,000", 1),
         ("e) B - persons ill during a time period / average population", 1)],
        """a) Crude death rate = H: total deaths in a given year divided by the midyear population, times a constant (here 100,000 as printed; usually 1,000).
b) Crude birth rate = E: live births in the period divided by the midperiod population, times 1,000.
c) General fertility rate = G: live births in a year divided by the number of women aged 15-44, times 1,000.
d) Age-specific rate = D: deaths (or cases) in one age group divided by the population of that age group, e.g. deaths at 5-14 years per 100,000 persons aged 5-14.
e) Period prevalence = B: all persons ill (old and new cases) during a time period divided by the average population; point prevalence is C. (A is a cause-specific mortality rate and F is the maternal mortality ratio.)""",
        image="/papers/me/tech3-publichealth-2015-formulas.png",
        issues=["Formulas are as printed in the paper's figure (the printed 'Nuber' and 'poultaion' are corrected in the text list). H is printed per 100,000 although crude death rates are usually per 1,000."]),
    saq(4, T, """Part II, question 4. Answer the following questions. Figure 2 shows disease X observed over time; A and B are two points in time, and each line is one case (arrow down = first contact with the disease, + = died, arrow up = survived).
a) Define public health as defined by Charles Edward Amory Winslow. (1 mark)
b) A major cause of cervical cancer is infection with human papillomavirus (HPV), a sexually transmitted infection. Mention at least one prevention effort at each of the three levels of prevention. (2 marks)
c) What is the prevalence of disease X at point of time A and at B? (1 mark)
d) What is the incidence of disease X over the time period between A and B? (1 mark)""",
        [("a) Winslow (1920): the science and art of preventing disease, prolonging life and promoting health and efficiency through organised community effort (sanitation, control of infections, health education, services for diagnosis and treatment, social machinery for a standard of living adequate for health)", 1),
         ("b) Primary: HPV vaccination of girls, health education, condoms, delaying sexual debut; secondary: cervical screening (VIA/ Pap smear/ HPV test) and early treatment of pre-cancer; tertiary: treatment of invasive cancer (surgery, radiotherapy, chemotherapy), palliative care and rehabilitation (one example per level: 2 marks)", 2),
         ("c) Point prevalence at A = 2 cases (cases 1 and 2 are ill at A); at B = 5 cases (all five are ill at B); the denominator (population at risk) is not given", 1),
         ("d) Incidence between A and B = 3 new cases (cases 3, 4 and 5 first fall ill after A and before B); cases 1 and 2 are existing cases", 1)],
        """a) Winslow (1920) defined public health as the science and art of preventing disease, prolonging life and promoting physical health and efficiency through organised community efforts for the sanitation of the environment, the control of community infections, the education of individuals in personal hygiene, the organisation of medical and nursing services for early diagnosis and preventive treatment of disease, and the development of the social machinery to ensure everyone a standard of living adequate for the maintenance of health.
b) Primary prevention: HPV vaccination of girls (before sexual activity), health education, promoting condom use. Secondary prevention: screening of women (visual inspection with acetic acid, Pap smear, HPV DNA test) and treatment of pre-cancerous lesions. Tertiary prevention: treatment of invasive cervical cancer (surgery, radiotherapy, chemotherapy), palliative care and rehabilitation.
c) Prevalence counts all existing cases (old and new) at a point in time. At A, cases 1 and 2 are ill, so 2 cases (prevalence = 2 / population at risk). At B, all five cases are ill, so 5 cases (5 / population at risk).
d) Incidence counts only new cases in a period. Between A and B, cases 3, 4 and 5 begin their illness, so the incidence is 3 new cases (3 / population at risk during the period); cases 1 and 2 began before A.""",
        image="/papers/me/tech3-publichealth-2015-figure2.png",
        issues=["Figure 2 read from the printed picture: cases 1-2 start before A, cases 3-5 start between A and B; all five are still ill at B. Populations are not given, so answers are counts."]),
]
Q += SA
C1 = """Case 1: Outbreak of diarrhoea in Tokari village, Mongar
Tashi Phuntsho reported the following case in Kuensel, the national daily newspaper of Bhutan, on 23 July 2015.
"... The first case was reported in a three-year-old boy on June 14. After seeing similar cases over the days, Tsamang basic health unit's health assistant reported the outbreak to the dzongkhag health officer and Mongar regional referral hospital on June 17. ..."
During this outbreak of diarrhoea, 21 residents of Tokari village in Tsamang, Mongar, reported being sick on June 14, of whom 12 were children. People reported being sick to the BHU the day after the village's kharphu festival. By 22 July 2015 the outbreak appeared to have subsided. Hypothetical consideration: 250 people attended the village festival, of whom 50 were children (below 18 years). Two deaths were reported among the cases referred to Mongar hospital."""
C2 = """Case 2: Intrauterine device (IUD) and pelvic inflammatory disease (PID)
A total of 3,050 women in the age group 18-44 years were studied for the association between the intrauterine device (IUD) and pelvic inflammatory disease (PID). The table gives the data.

                  PID: Yes   PID: No   Total
Exposed (IUD)       841        518      1,359
Non-exposed         724        967      1,691
Total             1,565      1,485      3,050"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What is diarrhoea? What do you understand by an infectious disease?", 2,
       [("Diarrhoea: passage of three or more loose or watery stools in 24 hours (WHO); acute (< 14 days), persistent, chronic; risk of dehydration", 1),
        ("Infectious disease: illness caused by a pathogen (bacteria, virus, parasite, fungus) or its toxin that enters and multiplies in a host; may be communicable (spreads person to person or through the environment)", 1)],
       "Diarrhoea is the passage of three or more loose or watery stools in 24 hours (or more often than normal for the person). It can be acute, persistent or chronic, and the main danger is dehydration. An infectious disease is an illness caused by a specific infectious agent (bacterium, virus, parasite or fungus) or its toxins, which enters the host, multiplies and causes disease; communicable infectious diseases can be passed from an infected person, animal or reservoir to a susceptible host, directly or indirectly."),
    it("2. What are the common causes of diarrhoeal disease?", 3,
       [("Infectious: viruses (rotavirus, norovirus), bacteria (E. coli, Salmonella, Shigella, Vibrio cholerae, Campylobacter), parasites (Giardia, Entamoeba, Cryptosporidium)", 1.5),
        ("Environmental/ behavioural: unsafe water, poor sanitation and hygiene, contaminated food, no hand washing, malnutrition, not breastfeeding", 1),
        ("Non-infectious: food intolerance, drugs (antibiotics), toxins, bowel disease", 0.5)],
       "Infectious causes (the commonest): viruses such as rotavirus and norovirus; bacteria such as Escherichia coli, Salmonella, Shigella, Campylobacter and Vibrio cholerae; and parasites such as Giardia, Entamoeba histolytica and Cryptosporidium. Contributing factors: unsafe drinking water, poor sanitation and hygiene, contaminated food, lack of hand washing, malnutrition, absence of breastfeeding and measles. Non-infectious causes: food intolerance and allergy, some drugs (antibiotics, laxatives), toxins and chronic bowel disease."),
    it("3. What could be the sources of infection in the above case study? Mention two.", 1,
       [("Any two: contaminated drinking water; food at the kharphu festival (contaminated/ poorly handled); an infected person or food handler; flies/ poor sanitation", 1)],
       "(1) Contaminated drinking water of the village (the later laboratory result confirmed this); (2) food prepared and served at the festival, contaminated by an infected food handler or by unsafe water or poor hygiene. Other possibilities: an infected person (carrier) and flies."),
    it("4. When is an outbreak of disease declared and why?", 2,
       [("When the number of cases is clearly more than the expected (usual) number for that place and time, or a single case of a rare/ serious disease (e.g. cholera, measles) or a cluster linked by time and place", 1),
        ("Why: to trigger investigation and control action, inform authorities and the public, mobilise resources and prevent spread", 1)],
       "An outbreak is declared when the number of cases of a disease in a place and time is clearly higher than expected (above the usual or threshold level), or when even one case of a disease that is normally absent or very serious (cholera, measles, plague) occurs, or a cluster of related cases appears. It is declared to start an investigation and control measures quickly, alert higher authorities and the community, mobilise resources and prevent further spread and deaths."),
    it("5. In general, explain the mechanism by which an infectious agent is spread from a source or reservoir to a person, with an example of an epidemiologically significant infectious disease.", 12,
       [("Chain of infection: agent, reservoir, portal of exit, mode of transmission, portal of entry, susceptible host (1 mark each, brief)", 3),
        ("Direct transmission: person to person contact (touching, kissing, sexual), droplet spread (influenza, TB with close contact), transplacental, bite: examples", 3),
        ("Indirect transmission: vehicle-borne (water, food, fomites - cholera, typhoid, hepatitis A), airborne (measles, TB), vector-borne (mosquito - malaria, dengue; mechanical/ biological), parenteral: examples", 4),
        ("Application to the case: faecal-oral transmission through water/ food; control at each link", 2)],
       """An infection spreads along the chain of infection: infectious agent -> reservoir (human, animal or environment) -> portal of exit (stool, respiratory secretions, blood) -> mode of transmission -> portal of entry (mouth, respiratory tract, skin, mucosa) -> susceptible host.
Modes of transmission:
1. Direct transmission - immediate transfer from the source to the host: direct contact (touching, kissing, sexual contact: STIs, scabies), droplet spread over a short distance (influenza, meningococcal infection, close-contact TB), transplacental or breastfeeding transmission (HIV, rubella, syphilis), and animal bites (rabies).
2. Indirect transmission - through an intermediate: (i) vehicle-borne through contaminated water, food, milk, blood, instruments or fomites (cholera, typhoid, hepatitis A and the diarrhoeal diseases by the faecal-oral route); (ii) airborne by droplet nuclei or dust (measles, tuberculosis); (iii) vector-borne by arthropods - mechanical (house flies carrying Shigella) or biological, where the agent multiplies or develops in the vector (malaria and dengue by mosquitoes); (iv) parenteral through injections and transfusion (hepatitis B, HIV).
Example: cholera - Vibrio cholerae in the stool of a case (reservoir) leaves through the faeces, contaminates water or food (vehicle), is swallowed (portal of entry) and infects a susceptible person; hand washing, safe water and sanitation break the chain. Control is aimed at the weakest link: the reservoir (treatment, isolation), transmission (sanitation, vector control) or the host (vaccination, nutrition)."""),
    it("6. What is inapparent infection? Give at least two examples. Explain its epidemiological importance.", 3,
       [("Definition: infection with no recognisable clinical signs (subclinical); detected only by laboratory tests (antibody rise) or skin tests", 1),
        ("Examples: polio (most infections), hepatitis A in children, latent TB, hepatitis B, HIV early stage, cholera, typhoid carriers", 0.5),
        ("Importance: hidden source and carriers spread infection; underestimate of true burden (iceberg); immunity/ herd immunity; hard to control and detect; screening needed", 1.5)],
       "An inapparent (subclinical) infection is one where the agent infects the host and multiplies, but no recognisable signs or symptoms develop; it is found only by laboratory tests (e.g. a rise in antibody) or skin tests. Examples: most poliovirus infections (more than 90%), hepatitis A in young children, latent tuberculosis, and many cholera or meningococcal infections. Importance: (1) infected people feel well and unknowingly spread the infection (carriers), so they are important sources that are hard to control; (2) they hide the true size of the problem (the iceberg of disease, so surveillance of clinical cases underestimates it); (3) they can produce immunity and contribute to herd immunity; (4) they need serological surveys or screening to be detected."),
    it("7. Discuss host response to infectious disease agents.", 5,
       [("First line: innate defences - skin, mucous membranes, cilia, gastric acid, normal flora, inflammation, phagocytes, fever, complement, interferon", 1.5),
        ("Adaptive immunity: humoral (B cells, antibodies) and cell-mediated (T cells); memory; active (natural/ vaccine) and passive (maternal antibody, immunoglobulin) immunity", 1.5),
        ("Outcomes: no infection, inapparent infection, clinical disease (mild to severe), carrier state, latency, death; depends on dose, virulence, host factors (age, nutrition, immune status, genetics)", 2)],
       "The host responds in two ways. Innate (non-specific) defences act at once: intact skin and mucous membranes, cilia, gastric acid, normal flora, inflammation, fever, phagocytes, complement and interferons. Adaptive (specific) immunity takes days and has memory: humoral immunity (B cells and antibodies) and cell-mediated immunity (T cells); it can be active (after infection or vaccination) or passive (maternal antibodies, immunoglobulins). The outcome depends on the dose and virulence of the agent and on host factors (age, nutrition, immune status, genetics, co-infection): it may be no infection, an inapparent infection, clinical disease from mild to severe, recovery with immunity, a carrier state, latent infection (e.g. TB), chronic disease or death."),
    it("8. Calculate the attack rate and determine the severity of the outbreak from the case presented.", 2,
       [("Attack rate = 21 / 250 x 100 = 8.4% (children 12/50 = 24%; adults 9/200 = 4.5%)", 1),
        ("Severity: attack rate is modest overall but high in children; 2 deaths (CFR 9.5%) make it a severe outbreak for diarrhoea", 1)],
       "Attack rate = number of new cases / population at risk x 100 = 21 / 250 x 100 = 8.4%. By age: children 12 / 50 = 24%; adults 9 / 200 = 4.5%, so children are far more affected. Severity: the overall attack rate is moderate, but two deaths among 21 cases (case fatality 9.5%) and the high attack rate in children show that it is a serious outbreak for a diarrhoeal disease, which normally has a very low fatality, so it needs urgent investigation and control."),
    it("9. Define and calculate the case fatality rate (CFR) per 100.", 2,
       [("CFR = deaths from a disease among diagnosed cases / total number of cases x 100 (the proportion of cases that die)", 1),
        ("CFR = 2 / 21 x 100 = 9.5%", 1)],
       "The case fatality rate is the proportion of people diagnosed with a disease who die of it, within a stated time: CFR = (number of deaths from the disease / number of cases of the disease) x 100. Here CFR = 2 / 21 x 100 = 9.5 per 100 cases."),
    it("10. To investigate this outbreak, what steps should be followed? Prioritise and explain your actions briefly as a public health worker.", 13,
       [("Prepare, verify the diagnosis and confirm the outbreak (compare with expected cases; lab confirmation, stool/ water samples)", 3),
        ("Define a case, find cases and make a line list; describe by time (epidemic curve), place (map) and person (age, sex, food/ water)", 3),
        ("Develop hypotheses (water, festival food), test them (attack rates by food/ water source, case-control study), environmental and laboratory studies", 3),
        ("Implement control measures early (treat cases, ORS, safe water, chlorination, hygiene, food handlers) and prevent further spread", 2),
        ("Communicate (report to dzongkhag/ MoH, community) and write a report; follow-up surveillance", 2)],
       """Steps (CDC) in order of priority, acting on control early in parallel:
1. Prepare and organise a team (health assistant, health officer, laboratory, sanitarian), with supplies (ORS, zinc, sample kits) and the authority to act.
2. Verify the diagnosis and confirm the outbreak: examine cases, collect stool (and water) samples for laboratory confirmation, compare the number of cases with the usual number for the village.
3. Start treatment and immediate control for the ill (ORS, zinc, referral of severe cases) and emergency measures (safe water by boiling or chlorination, hand washing, stop common food or water source) without waiting for the investigation to finish.
4. Define a case and find cases actively (house-to-house search); make a line list with name, age, sex, address, onset date, symptoms and exposures.
5. Describe the outbreak by time (epidemic curve from dates of onset), place (spot map of cases, water sources) and person (attack rates by age and sex).
6. Develop hypotheses (drinking water, festival food) from the description and test them by comparing attack rates among those exposed and not exposed or by a case-control study; environmental inspection of the water source, kitchen and toilets, and laboratory tests of water samples.
7. Implement and refine control measures: chlorination or repair of the water supply, sanitation and hygiene promotion, food-handler control, health education, treatment of cases.
8. Communicate findings to the dzongkhag health officer, hospital, MoH, the local government and the community, and write a report with recommendations.
9. Continue surveillance until the outbreak is over (two incubation periods without new cases) and follow up prevention."""),
    it("11. 'Laboratory tests yesterday confirmed that the contaminated village drinking water had caused diarrhoea in 21 residents of Tokari village in Tsamang, Mongar on June 14.' What strategy would you suggest to address this issue? Give the rationale.", 5,
       [("Immediate: stop use of the contaminated source, boil/ chlorinate/ provide safe water, treat cases", 1.5),
        ("Long term: protect and maintain the water source and pipes, regular chlorination and water quality testing, water safety plan, community water committee, sanitation (toilets) away from source", 2),
        ("Education and rationale: hand washing, safe water storage, health education; the faecal-oral route is broken at the water link; prevention is cheaper than treatment and protects all", 1.5)],
       "Strategy: (1) immediately stop the use of the contaminated source and supply safe water (boiling, chlorine tablets or bleaching powder, water from a safe source) and treat cases with ORS and zinc; (2) disinfect (shock-chlorinate) the water tank and pipes, repair damaged or leaking pipes, fence and protect the source from animals and latrines, and test the water for chlorine residual and bacteria regularly; (3) improve sanitation - toilets built away from the source - and form a village water and sanitation committee trained to maintain the supply (a water safety plan); (4) health education on boiling or chlorinating water, safe storage, hand washing with soap and food hygiene, using local leaders, schools and the BHU. Rationale: the outbreak is waterborne, spread by the faecal-oral route, so the most effective and lasting way to stop it and prevent a repeat is to break the chain at the water link; safe water protects the whole community at lower cost than treating repeated outbreaks."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What kind of epidemiological study is it?", 2,
       [("Case-control study (analytical, observational, retrospective): women with PID (cases) compared with women without PID (controls) for past IUD use", 2)],
       "The questions treat it as a case-control study: it is an analytical, observational and retrospective study that starts from the outcome - 1,565 women with PID (cases) and 1,485 without (controls) - and looks back at past exposure to an IUD, estimated by the odds ratio. (The passage says the women were 'observed'; if the 1,359 IUD users and 1,691 non-users had been followed forward, it would be a cohort study and the relative risk would be used.)"),
    it("2. Who are the cases? Mention the source to select the cases.", 3,
       [("Cases: women aged 18-44 years with pelvic inflammatory disease (PID), confirmed by clinical criteria/ laparoscopy/ lab (n = 1,565)", 1.5),
        ("Sources: hospital/ clinic records, gynaecology outpatient clinics, disease registers, community surveys", 1.5)],
       "The cases are the women aged 18-44 years who have pelvic inflammatory disease (1,565 in the table), diagnosed by agreed clinical criteria (and laparoscopy or laboratory tests where available). They can be selected from hospital and health centre records, gynaecology and family-planning clinics, disease registers or by community surveys."),
    it("3. Who should have been the control in the study? How should the controls be selected?", 5,
       [("Controls: women of the same age group (18-44 years) and population who do not have PID but could have developed it (same source population as the cases)", 2),
        ("Selection: random selection from the same source population or hospital/ community; matching on age, parity etc.; same inclusion/ exclusion criteria; right number (1:1 to 1:4); avoid selection bias; interviewed in the same way", 3)],
       "Controls are women aged 18-44 years who do not have PID but come from the same source population as the cases, so that they would have been included as cases had they developed PID (the 1,485 in the table). They should be selected independently of exposure (IUD use), preferably by random sampling from the same population (population or neighbourhood controls) or from the same hospital or clinic (with other conditions not related to IUD use); they may be matched to cases on age and other factors, one to four controls per case, applying the same eligibility criteria, and the exposure should be measured in the same way for both groups."),
    it("4. Mention at least two sources to identify the controls.", 2,
       [("Any two: general population/ neighbourhood (random sample from census or health records); hospital or clinic patients without PID; friends or relatives of cases; women attending family planning/ ANC clinics", 2)],
       "Sources of controls: (1) the general population or neighbourhood of the cases (a random sample from the village or household list, or health records); (2) patients in the same hospital or health centre with other conditions unrelated to IUD use; (3) women attending the same family planning or antenatal clinics; (4) friends or relatives of the cases."),
    it("5. What are the exposure and the outcome in the study?", 4,
       [("Exposure: use of an intrauterine device (IUD)", 2),
        ("Outcome: pelvic inflammatory disease (PID)", 2)],
       "The exposure is the use of an intrauterine device (IUD) - 'exposed' means IUD users and 'non-exposed' means non-users. The outcome is pelvic inflammatory disease (PID)."),
    it("6. From the data table, calculate the odds of exposure for controls and for cases.", 4,
       [("Odds of exposure in cases = 841 / 724 = 1.16", 2),
        ("Odds of exposure in controls = 518 / 967 = 0.54", 2)],
       "Odds of exposure = exposed / non-exposed within the group. Cases (PID yes): exposed 841, not exposed 724, so odds = 841 / 724 = 1.16. Controls (PID no): exposed 518, not exposed 967, so odds = 518 / 967 = 0.54."),
    it("7. Calculate the odds ratio from the data presented in the table.", 3,
       [("OR = (841 x 967) / (518 x 724) or 1.16 / 0.54", 1.5),
        ("= 813,247 / 375,032 = about 2.17", 1.5)],
       "Odds ratio = odds of exposure in cases / odds of exposure in controls = (841 / 724) / (518 / 967) = (841 x 967) / (518 x 724) = 813,247 / 375,032 = 2.17 (about 2.2)."),
    it("8. Why is the odds ratio used? Draw a conclusion from the odds ratio.", 4,
       [("Why: in a case-control study the incidence (risk) cannot be measured, as the numbers of cases and controls are fixed by the investigator, so relative risk cannot be calculated; the OR estimates the relative risk when the disease is rare; also used in logistic regression", 2),
        ("Conclusion: OR 2.17 > 1: the odds of PID are about 2.2 times higher in IUD users - a positive association (risk factor); need the 95% CI, p-value, and control of confounding and bias; association is not proof of cause", 2)],
       "Why: in a case-control study the investigator chooses the numbers of cases and controls, so incidence and relative risk cannot be calculated directly; the odds ratio is the valid measure of association and approximates the relative risk when the disease is rare. It is also the natural output of logistic regression. Conclusion: the OR of about 2.2 (greater than 1) means that women with PID had about 2.2 times the odds of having used an IUD than women without PID - a positive association, so IUD use appears to be a risk factor for PID. To be sure, the 95% confidence interval (it should exclude 1) and p-value must be checked, and confounding and bias considered; an association does not by itself prove cause."),
    it("9. Define a confounder. Mention at least two confounders in the above study.", 4,
       [("Definition: a factor associated with both the exposure and the outcome, not on the causal pathway, that distorts the association", 2),
        ("Any two: age, number of sexual partners/ sexual behaviour, previous sexually transmitted infection (chlamydia, gonorrhoea), parity, smoking, douching, socio-economic status, use of condoms", 2)],
       "A confounder is a variable that is associated with both the exposure and the outcome, is not an effect of the exposure (not on the causal pathway) and so can distort (exaggerate, hide or reverse) the true association. In this study: a history of sexually transmitted infection (chlamydia, gonorrhoea) and number of sexual partners (they raise PID risk and influence who gets an IUD), age, parity, smoking and vaginal douching, condom use and socio-economic status."),
    it("10. How can bias be reduced?", 5,
       [("Selection bias: clear case definition and eligibility criteria, random selection of controls from the same source population, high participation/ response", 1.5),
        ("Information bias (recall and interviewer bias): standard validated questionnaire, trained interviewers blinded to case status, use of records, same method for cases and controls", 1.5),
        ("Confounding: restriction, matching, stratification, multivariable analysis; larger sample; pilot test; standard procedures; randomisation in trials", 2)],
       "1. Selection bias: define cases and controls clearly, use the same eligibility criteria, select controls at random from the same source population as the cases, and keep non-response and loss to follow-up low.\n2. Information bias: use a standard, pretested questionnaire, train interviewers, blind interviewers and (where possible) respondents to the case-control status and the hypothesis, collect exposure from medical records, and measure exposure in the same way in both groups; reduce recall bias by using objective records.\n3. Confounding: restriction (e.g. one age group), matching of controls to cases, stratified analysis and multivariable (logistic regression) analysis; a large enough sample.\n4. Pilot testing, quality control of data and (in trials) randomisation and blinding."),
    it("11. Identify one aspect that the author used to deal with confounders.", 1,
       [("Restriction: only women aged 18-44 years were studied (limits confounding by age)", 1)],
       "Restriction: the study was limited to women aged 18-44 years, which removes confounding by age and by very different reproductive stages."),
    it("12. Discuss the advantages and disadvantages of this type of study design.", 6,
       [("Advantages (any three): quick and cheap; good for rare diseases; small sample; many exposures can be studied for one outcome; suited to diseases with a long latent period; no loss to follow-up; ethical (no exposure assigned)", 3),
        ("Disadvantages (any three): recall bias and selection bias; difficult to select controls; cannot calculate incidence or relative risk (only OR); cannot study several outcomes; temporal relationship unclear; not good for rare exposures; confounding", 3)],
       "Advantages: relatively quick, cheap and easy to do; needs a small number of subjects; the best design for rare diseases and for diseases with a long latent period; many possible exposures can be examined for one outcome; there is no follow-up, so no loss to follow-up; it is ethical because nobody is exposed on purpose.\nDisadvantages: prone to recall (information) bias and selection bias, especially in choosing suitable controls; it cannot measure incidence or relative risk directly (only the odds ratio); the time order of exposure and disease may be unclear; it is not suitable for rare exposures or for studying more than one outcome; and confounding may be present."),
    it("13. If the study suggests that women who use an IUD are at greater risk of developing PID, discuss the impact on public health and how you and other players of public health can address this problem.", 7,
       [("Impact: PID leads to infertility, ectopic pregnancy, chronic pelvic pain, health costs; IUD is a widely used, effective, long-acting contraceptive, so loss of confidence may increase unintended pregnancy and abortion; affects reproductive health programmes", 2.5),
        ("Actions: screen and treat STIs (chlamydia, gonorrhoea) before insertion, aseptic insertion by trained providers, counselling, follow-up and early treatment of PID, condom use (dual protection), choose suitable clients, offer other methods, health education, surveillance", 3),
        ("Players: MoH/ reproductive health programme, doctors, nurses, community health workers, RENEW/ women's groups, researchers (further studies), policy and guidelines, media; balanced communication of benefits and risks", 1.5)],
       """Impact: PID can cause infertility, ectopic pregnancy, chronic pelvic pain and costly hospital care, so a higher risk among IUD users matters because the IUD is a very effective, long-acting and widely used contraceptive. Fear of the IUD could reduce use and increase unintended pregnancies, unsafe abortions and maternal deaths, and damage the family planning programme. (Note: current WHO evidence shows the extra risk is small and mostly in the first 20 days after insertion, mainly when an STI is already present.)
Actions by me and other players:
1. Provider level: screen for and treat STIs (chlamydia, gonorrhoea) before insertion, use strict aseptic technique by trained providers, choose suitable clients, counsel on warning signs (lower abdominal pain, discharge, fever) and follow up, treat PID early.
2. Prevention: promote condom use with the IUD (dual protection), safer sex, a limited number of partners and early STI treatment, and offer other methods when risk is high.
3. Health system: guidelines and training for providers, infection-control supplies, surveillance and reporting of PID, and further good studies.
4. Community: health education and balanced communication of benefits and risks.
Players: the Ministry of Health (reproductive health and STI programmes), hospitals and BHUs, doctors, nurses and health assistants, village health workers, women's organisations, schools, media and researchers."""),
])
PATTERN = STANDARD

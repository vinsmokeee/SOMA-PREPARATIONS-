"""ME Technical Paper III (Subject Specialisation Paper), Public Health, BCSE 2020 - real paper (exam held early 2021; PDF
sent by the founder, 1 Dec 2026).
Standard pattern, same as the 2025 Public Health paper (the latest), so it is ADDED to the pattern. The 2020 paper already
has the 2025 layout and marks (30 MCQs, four 5-mark short answers, Case I or II x 50), so nothing was re-marked.
No repeats of live Public Health questions were found. Similar topics kept as different questions: short answer 2 (2x2
table: a/b, c/d, odds ratio and its meaning - 2022 has a one-line 'write the formula for the odds ratio' part); Case I Q2
(risk factor definition, behavioural and biological risk factors, 9 marks) and Q6 (socio-economic impacts of NCDs,
3 marks) beside 2025 Case II a) and b) (behavioural, metabolic and environmental risk factors of five named NCDs; NCDs
and the SDGs, 10 marks each); Case I Q7 (salt reduction plan) beside the MCQ on the WHO salt limit; Case II Q2 (case
definitions and contact tracing flowchart) beside the short answer on the concept of contact tracing; Case II Q4 (types
of immunity, herd immunity and COVID-19) beside the MCQ 'What is herd immunity?'.
Replaced by new MCQs (marked new): 5 (level of prevention once symptoms are present: tertiary in some textbooks,
secondary (early diagnosis and treatment) in others - no single answer), 10 (comparing two diabetes drugs: a randomised
controlled trial, a cross-over trial and an intervention study all fit), 17 (influenza INCORRECT: option d (antibiotics)
and option b (contagious '4-5 days after resolution' of symptoms - it is about 5-7 days after onset) are both incorrect),
20 (prevalence of diabetes in Bhutanese aged 15-69 - Bhutan figure not confirmable), 24 (schedule of the Medicines Act of
Bhutan for narcotic drugs - not confirmable), 27 (Covishield efficacy '62-90%' was the November 2020 interim figure - out
of date), 28 (improved sanitation coverage, 2019 household survey - Bhutan figure not confirmable).
MCQ 2 keeps key c (the standard spelling 'dichloro-diphenyl-trichloroethane'; option d is a misspelling with 'Dichlor').
MCQ tidy-up: 30 data lines put on separate lines.
Case II text: 'COVID-19 - a severe acute respiratory syndrome (SARS) caused by a novel coronavirus' -> '... caused by a novel
coronavirus (SARS-CoV-2)' (COVID-19 is not SARS); Q8 wording lightly tidied (meaning unchanged).
Short answer 1 and Case I use the Bhutan figures printed in the paper (TB cases 2019 and 2020, NCD share of deaths, STEPS
2019 alcohol, tobacco and salt figures) as given; no other Bhutan statistics were added. Short answer 1 c): the model
answer gives Xpert MTB/RIF (GeneXpert) as the initial test for presumptive MDR-TB, as in WHO guidance - expert to confirm
it matches the national TB guideline of the time.
Case II Q2: the model answer gives the WHO COVID-19 case definitions of 2020 and a general contact-tracing flowchart
(rapid response team, contact listing, quarantine, 14-day follow-up); Bhutan's exact procedure under its National
Preparedness and Response Plan is not given in detail - expert to check.
Figure: Case II Q3 graph (COVID-19 gene, antigen and antibody tests by days after infection) extracted from the paper to
public/papers/me/tech3-ph-2020-covid-tests.png; labels read clearly (bars: 'Patient with Symptom (including suspected)',
'Asymptomatic Patient', 'Reinfection'). The graph is a schematic (manufacturer-style) chart; the model answer reads it as
drawn and notes where real-world test performance differs.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Public Health): BCSE 2020, batch 1"
GROUP_TAG = "ph2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "public-health"
ADDS_TO_PAPER = True  # 2025 is the latest Public Health paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Public Health", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Public Health"

MCQ = r"""[
{
"n": 1,
"stem": "The term “baseline” refers to the",
"opts": [
"ideal level of health before a disaster occurs.",
"existing level of health before a disaster occurred.",
"lowest level of acceptable health in a disaster situation.",
"highest level of acceptable health in a disaster situation."
]
},
{
"n": 2,
"stem": "The ‘DDT’ chemical used in malaria control activities stands for",
"opts": [
"Dichloro Diphenyl Trichlorethylene",
"Dichloro Diphenyl Trichloromethylmethane",
"Dichloro-Diphenyl-Trichloroethane",
"Dichlor-Diphenyl-Trichlorethane"
]
},
{
"n": 3,
"stem": "A stakeholder of a project is anyone who",
"opts": [
"is positively or negatively impacted by the project.",
"can impact/be impacted positively or negatively by the project.",
"is involved in the project.",
"can influence the direction of the project."
]
},
{
"n": 4,
"stem": "Which one of the following best defines an epidemiologic transition?",
"opts": [
"Describes changing patterns of individual age distributions, mortality, fertility, life expectancy and cause of death.",
"Describes changing patterns of population age distributions, mortality, fertility, life expectancy and cause of death.",
"Describes the distribution of health outcomes, risk factors and exposures in communities.",
"Describes a transition from high mortality to lower mortality."
]
},
{
"n": 5,
"stem": "What level of public health prevention occurs when the person already has symptoms of the disease?",
"opts": [
"Primary",
"Secondary",
"Tertiary",
"Quaternary"
]
},
{
"n": 6,
"stem": "Which one of the following is NOT an epidemiologic measure of a person?",
"opts": [
"Physical location",
"Living condition",
"Education level",
"Genetic factors"
]
},
{
"n": 7,
"stem": "All of the following steps must be taken to calculate a risk EXCEPT",
"opts": [
"Define the at-risk study population.",
"Define a case definition for the health outcome understudy.",
"Determine the number of new cases of the outcome understudy.",
"Determine how many people in the study were exposed or unexposed to the exposure under study."
]
},
{
"n": 8,
"stem": "Which one of the following measures is sometimes used because of its convenient mathematical properties?",
"opts": [
"Rate",
"Risk",
"Odds",
"Prevalence"
]
},
{
"n": 9,
"stem": "In December 2020, there were 20 students sick with flu and 80 healthy students in Class X of a Middle Secondary School. What is the prevalence of flu among these students?",
"opts": [
"2%",
"4%",
"25%",
"20%"
]
},
{
"n": 10,
"stem": "Which one of the following studies best described the statement “A study where the effectiveness of 2 different diabetes drugs is compared.\"",
"opts": [
"Case-control study",
"Cross-over clinical trial",
"Randomized controlled trial",
"Intervention study"
]
},
{
"n": 11,
"stem": "Which among the four influenza virus causes epidemics and pandemics?",
"opts": [
"Influenza A virus",
"Influenza B virus",
"Influenza C virus",
"Influenza D virus"
]
},
{
"n": 12,
"stem": "Two-by-Two Table is also known as",
"opts": [
"measurement of an association table.",
"contingency table.",
"study table.",
"square table."
]
},
{
"n": 13,
"stem": "You are seeing a 36-year-old woman with newly diagnosed metastatic breast cancer who complains of difficulty sleeping and anxiety about the future. What would you do?",
"opts": [
"Refer her immediately to a psychiatrist.",
"Prescribe haloperidol to help her sleep.",
"Prescribe diazepam immediately for her anxiety.",
"Perform a psychological, social and spiritual assessment."
]
},
{
"n": 14,
"stem": "The four standard principles of medical ethics include",
"opts": [
"beneficence, non-maleficence, justice and autonomy.",
"beneficence, maleficence, dignity and human rights.",
"beneficence, justice, independence and non-maleficence.",
"human rights, autonomy, freedom and justice."
]
},
{
"n": 15,
"stem": "A 50-year-old nurse has been working in a cancer unit of JDWNR hospital for the past 10 years. She has not had a vacation for the last two years. She has lately been experiencing fatigue, inefficiency at work, and lack of interest in her patient’s stories, and she is thinking about quitting her job. Which of the following best describes what she is experiencing?",
"opts": [
"Adjustment disorder",
"Anxiety neurosis",
"Menopause",
"Burnout"
]
},
{
"n": 16,
"stem": "Choose the best definition of a crisis from the following statements:",
"opts": [
"A sad person who needs immediate medical attention.",
"A time when people experience disappointments and setbacks.",
"A large crowd of people gathered after a serious accident occurs.",
"A distressing event during which a person experiences fear and possibly injury and loss."
]
},
{
"n": 17,
"stem": "Which statement regarding the influenza symptoms or their management is INCORRECT?",
"opts": [
"Respiratory complaints such as cough, headache, muscle and joint pain, fatigue, fever, sore throat, runny nose are common.",
"The incubation period usually ranges from 1-5 days; an infectious person may be contagious 1-2 days before the onset of symptoms and for 4-5 days after their resolution.",
"Generally, it is a self-limiting condition, but complications may include lower respiratory tract infections, myocarditis, encephalitis, myositis, and even death.",
"Antibiotics are the preferred drugs of choice to reduce severity and duration of illness and are recommended at the onset of symptoms."
]
},
{
"n": 18,
"stem": "Which one of the following is NOT a greenhouse gas?",
"opts": [
"Carbon dioxide",
"Carbon monoxide",
"Methane",
"Chlorofluorocarbon"
]
},
{
"n": 19,
"stem": "Which one is odd one from the list of diseases below?",
"opts": [
"Ascariasis",
"Japanese encephalitis",
"Plague",
"Rabies"
]
},
{
"n": 20,
"stem": "The prevalence of diabetes among the Bhutanese population aged 15-69 years is",
"opts": [
"2%",
"3%",
"4%",
"5%"
]
},
{
"n": 21,
"stem": "A measure taken beforehand to minimize the impact of a disaster is called",
"opts": [
"Prevention",
"Mitigation",
"Protection",
"Preparedness"
]
},
{
"n": 22,
"stem": "Structural interventions for HIV prevention include all of the following EXCEPT",
"opts": [
"Social",
"Legal-Political",
"Cultural",
"Delaying sexual debut among adolescents"
]
},
{
"n": 23,
"stem": "The most appropriate graphic representation to show components of a whole is",
"opts": [
"Bar chart",
"Pie chart",
"Gantt chart",
"Histogram"
]
},
{
"n": 24,
"stem": "The classified controlled narcotic drugs and psychotropic substances fall under which Schedule of the Medicines Act of the Kingdom of Bhutan?",
"opts": [
"Schedule A",
"Schedule B",
"Schedule C",
"Schedule D"
]
},
{
"n": 25,
"stem": "Which one of the following is TRUE about the epidemiological overlap between HIV and TB?",
"opts": [
"Without proper treatment, 90% of those living with HIV/AIDS die within months of contracting TB.",
"People who are HIV infected and also infected with TB are 2 times more likely to develop active TB in any given year compared to people who are not infected with HIV.",
"ART reduces the individual risk of TB by 100% among people living with HIV/AIDS.",
"ART reduces the population-based risk by 10% among people living with HIV/AIDS."
]
},
{
"n": 26,
"stem": "All of the following are “building blocks” of healthcare systems EXCEPT",
"opts": [
"Health workforce",
"Health research and innovation",
"Access to essential medicines",
"Leadership & governance"
]
},
{
"n": 27,
"stem": "Results from the clinical trials show that Covishield vaccine manufactured by Serum Institute of India has an efficacy of",
"opts": [
"52-90%",
"62-90%",
"72-90%",
"82-90%"
]
},
{
"n": 28,
"stem": "As per the 2019 annual household survey, the improved sanitation coverage in Bhutan is",
"opts": [
"94%",
"95%",
"96%",
"97%"
]
},
{
"n": 29,
"stem": "All of the following are qualitative variables EXCEPT",
"opts": [
"Categorical",
"Ordinal",
"Discrete",
"Nominal"
]
},
{
"n": 30,
"stem": "The Researchers at the Institute of Health Partners followed 3 patients in a 5-year study. Begin by calculating the person-time for each patient. Then, calculate the total person-time by adding up the three individual person-times. What is the total person-time in this study? Patient A: Year 1: follow-up, Year 2: lost to follow-up at the end of the year Patient B: Year 1: follow-up, Year 2: follow-up, Year 3: follow-up, Year 4: a disease at the end of the year Patient C: Year 1: no observation, Year 2: follow-up, Year 3: follow-up, Year 4: follow-up, Year 5: death at the end of the year",
"opts": [
"7 years",
"9 years",
"10 years",
"11 years"
]
}
]"""

KEY = {
    1: ("b", "A baseline is the existing level of health (or of any indicator) before the disaster or intervention, used for later comparison."),
    2: ("c", "DDT = dichloro-diphenyl-trichloroethane, an organochlorine insecticide used for indoor residual spraying."),
    3: ("b", "A stakeholder is anyone who can affect, or be affected by, the project - positively or negatively."),
    4: ("b", "The epidemiologic transition describes changing patterns of population age distribution, mortality, fertility, life expectancy and causes of death (from infectious to chronic diseases)."),
    6: ("a", "Physical location is a 'place' characteristic; living conditions, education and genetic factors describe the person."),
    7: ("d", "Risk = new cases / population at risk over a period; counting exposed and unexposed is needed only to compare risks (relative risk)."),
    8: ("c", "Odds are used, e.g. in case-control studies and logistic regression, because of their convenient mathematical properties."),
    9: ("d", "Prevalence = 20 sick / 100 students = 20%."),
    11: ("a", "Influenza A (with animal reservoirs and antigenic shift) causes epidemics and pandemics; B causes epidemics only."),
    12: ("b", "A 2 x 2 table is a contingency table cross-classifying two variables."),
    13: ("d", "Insomnia and anxiety after a new cancer diagnosis call first for a holistic psychological, social and spiritual assessment."),
    14: ("a", "The four principles (Beauchamp and Childress): beneficence, non-maleficence, justice and respect for autonomy."),
    15: ("d", "Long-term work stress with exhaustion, reduced efficiency and detachment from patients is burnout."),
    16: ("d", "A crisis is a distressing event in which a person experiences fear and possibly injury and loss, overwhelming usual coping."),
    18: ("b", "Carbon monoxide is not a direct greenhouse gas; carbon dioxide, methane and CFCs are."),
    19: ("a", "Japanese encephalitis, plague and rabies are zoonoses (viral/ bacterial); ascariasis is a human helminth infection, not a zoonosis."),
    21: ("b", "Mitigation is action taken beforehand to reduce the impact of a disaster; preparedness is readiness to respond."),
    22: ("d", "Structural interventions change social, legal-political, economic and cultural conditions; delaying sexual debut is a behavioural intervention."),
    23: ("b", "A pie chart shows the parts (components) of a whole."),
    25: ("a", "WHO: without proper treatment about 90% of people living with HIV die within months of getting TB; HIV raises the risk of active TB many times (not 2)."),
    26: ("b", "WHO's six building blocks: service delivery, health workforce, information, medical products/ vaccines/ technologies, financing, leadership/ governance."),
    29: ("c", "Discrete variables (counts) are quantitative; categorical, nominal and ordinal variables are qualitative."),
    30: ("c", "Person-time: A 2 years + B 4 years + C 4 years (years 2-5) = 10 person-years."),
}
FIX = {
    30: {"stem": """The researchers at the Institute of Health Partners followed 3 patients in a 5-year study. Begin by calculating the person-time for each patient. Then calculate the total person-time by adding up the three individual person-times. What is the total person-time in this study?
Patient A: Year 1: follow-up; Year 2: lost to follow-up at the end of the year.
Patient B: Year 1: follow-up; Year 2: follow-up; Year 3: follow-up; Year 4: a disease at the end of the year.
Patient C: Year 1: no observation; Year 2: follow-up; Year 3: follow-up; Year 4: follow-up; Year 5: death at the end of the year."""},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Rehabilitation of a person who has had a stroke, to restore function and limit disability, is an example of",
            ["primordial prevention", "primary prevention", "secondary prevention", "tertiary prevention"], "d",
            "Tertiary prevention reduces the impact of established disease through disability limitation and rehabilitation."),
    new_mcq(2, T, "In a trial, each participant receives drug A for 8 weeks and then, after a washout period, drug B for 8 weeks, so that each person acts as his or her own control. This design is a",
            ["case-control study", "cross-over trial", "cohort study", "cross-sectional survey"], "b",
            "In a cross-over trial participants receive both treatments in sequence, separated by a washout period."),
    new_mcq(3, T, "Which antiviral drug is recommended for treating influenza, ideally started within 48 hours of the onset of symptoms?",
            ["Amoxicillin", "Oseltamivir", "Acyclovir", "Zidovudine"], "b",
            "Oseltamivir (a neuraminidase inhibitor) works best within 48 hours; antibiotics do not act on influenza viruses."),
    new_mcq(4, T, "According to WHO criteria, diabetes is diagnosed when the fasting plasma glucose is",
            ["5.6 mmol/L (100 mg/dL) or more", "6.1 mmol/L (110 mg/dL) or more", "7.0 mmol/L (126 mg/dL) or more", "11.1 mmol/L (200 mg/dL) or more"], "c",
            "Fasting plasma glucose of 7.0 mmol/L (126 mg/dL) or more; 11.1 mmol/L is the 2-hour OGTT or random glucose threshold."),
    new_mcq(5, T, "Which international treaty is the main instrument for controlling narcotic drugs such as opium, morphine, cocaine and cannabis?",
            ["The Single Convention on Narcotic Drugs, 1961", "The WHO Framework Convention on Tobacco Control, 2003", "The Basel Convention, 1989", "The Minamata Convention, 2013"], "a",
            "The Single Convention on Narcotic Drugs (1961) controls narcotics; psychotropic substances are covered by the 1971 Convention."),
    new_mcq(6, T, "In a vaccine trial the attack rate of the disease was 10% among unvaccinated people and 2% among vaccinated people. The vaccine efficacy is",
            ["8%", "20%", "80%", "98%"], "c",
            "Vaccine efficacy = (ARU - ARV) / ARU x 100 = (10 - 2) / 10 x 100 = 80%."),
    new_mcq(7, T, "Under the WHO/UNICEF Joint Monitoring Programme definitions, which of the following is an UNIMPROVED sanitation facility?",
            ["Flush toilet to a septic tank", "Pit latrine with a slab", "Composting toilet", "Bucket latrine"], "d",
            "Bucket latrines, hanging latrines and pit latrines without a slab are unimproved; the other three separate excreta from human contact."),
    saq(1, T, """Tuberculosis (TB) continues to be a major public health problem in the country, with the disease affecting close to 1,000 Bhutanese people every year. In 2019 there were a total of 1005 cases of all forms of TB, against a WHO estimated incidence of 1300 cases. Similarly, as of November 2020, there were a total of 781 TB cases (all forms of TB), of which 54 were RR/MDR-TB. Bhutan today has one of the highest incidences of MDR-TB in the South Asia region.
a) What is the TB case detection gap in 2019? (1 mark)
b) In what way do you think you can close the case detection gap, to help the National TB Control Programme achieve the national target to end TB by 2030? (1 mark)
c) Apart from conventional sputum microscopy and culture, what is the latest technology used in Bhutan as the initial diagnostic test in adults suspected of having MDR-TB? (1 mark)
d) In addition to modern allopathic medicine and traditional indigenous medicine, a third branch of healing, acupuncture, has emerged as one of the most popular forms of complementary medicine in Bhutan since 2016. If you were asked by the Ministry of Health to draft the infection prevention and control guideline for acupuncture practice, what components would you include in the guideline? (2 marks)""",
        [("a) Gap = estimated incidence - notified cases = 1300 - 1005 = 295 cases (about 23% of estimated cases missed; case detection about 77%)", 1),
         ("b) Active case finding in high-risk groups (household and close contacts, people living with HIV, diabetics, elderly, prisons, crowded settings, migrant workers), contact tracing, screening with chest X-ray/ symptoms, wider access to rapid molecular tests, engaging private and traditional medicine providers for referral, community awareness and reducing stigma, better notification and reporting", 1),
         ("c) Rapid molecular test - Xpert MTB/RIF (GeneXpert), a cartridge-based nucleic acid amplification test detecting M. tuberculosis and rifampicin resistance in about 2 hours", 1),
         ("d) Standard precautions; hand hygiene before and after each patient; single-use sterile disposable needles, never reused; skin preparation (clean/ alcohol swab) and clean needle technique; safe sharps disposal in puncture-proof containers at the point of use, no recapping; needle-stick injury management and PEP, hepatitis B vaccination of practitioners; PPE (gloves when contact with blood/ broken skin); cleaning and disinfection of surfaces, linen change; sterilisation/ reprocessing of reusable items (cups, guide tubes); health-care waste segregation; screening of patients for contraindications/ skin infection; facility standards (hand-wash sink, ventilation); training, licensing, audit, adverse-event (infection) reporting and records", 2)],
        """a) The case detection gap is the difference between the estimated number of new TB cases and the number notified: 1300 - 1005 = 295 cases in 2019. About 23% of the estimated cases were not detected or not notified (a case detection rate of about 77%).
b) To close the gap: active case finding among high-risk groups - household and close contacts of TB patients, people living with HIV, people with diabetes, the elderly, people in prisons, monastic institutions and other crowded settings, and migrant workers; systematic screening with symptom questionnaires and chest X-ray; wider access to rapid molecular testing at district level; engaging private clinics, pharmacies and traditional medicine practitioners to refer people with presumptive TB; community awareness to reduce delay and stigma; and better notification, recording and reporting so that all diagnosed cases are counted.
c) The rapid molecular test Xpert MTB/RIF (GeneXpert) - a cartridge-based nucleic acid amplification test that detects Mycobacterium tuberculosis and rifampicin resistance (a marker of MDR-TB) in about 2 hours, and is recommended by WHO as the initial test in people suspected of having drug-resistant TB.
d) Components of an infection prevention and control guideline for acupuncture: (1) standard precautions and hand hygiene before and after each patient; (2) use of single-use, sterile, disposable needles only - never reused or shared; (3) skin preparation (clean skin, 70% alcohol swab where indicated) and a clean-needle technique, not touching the needle shaft; (4) safe handling and disposal of sharps in puncture-proof containers at the point of use, with no recapping; (5) management of needle-stick injuries and post-exposure prophylaxis, and hepatitis B vaccination of practitioners; (6) personal protective equipment, e.g. gloves when there is contact with blood or broken skin; (7) cleaning and disinfection of couches and surfaces, changing linen between patients; (8) sterilisation or high-level disinfection of reusable items (cups, guide tubes, moxibustion tools); (9) segregation and disposal of health-care waste; (10) screening patients for contraindications (local skin infection, bleeding disorders) and recording consent; (11) standards for the treatment room (hand-washing sink, ventilation); (12) training, licensing, regular audit and reporting of adverse events such as infections."""),
    saq(2, T, """The following is a classic 2 x 2 table:
              Case    Control
Exposed        a         b
Unexposed      c         d
a) What does a/b signify? (1 mark)
b) What does c/d signify? (1 mark)
c) What is the formula, using this table, for calculating an odds ratio? (1 mark)
d) Based on this table and the formula from (c), what would an odds ratio of 0.5, 1.0 and 3.5 mean? (2 marks)""",
        [("a) a/b = odds of being a case (having the disease) among the exposed (exposed cases : exposed controls)", 1),
         ("b) c/d = odds of being a case among the unexposed (unexposed cases : unexposed controls)", 1),
         ("c) OR = (a/b) / (c/d) = ad/bc (cross-product ratio; equals the exposure odds ratio (a/c)/(b/d))", 1),
         ("d) OR 0.5: exposure associated with half the odds of disease - protective; OR 1.0: no association; OR 3.5: odds of disease 3.5 times higher in the exposed - exposure is a risk factor (check the 95% CI and p-value for chance)", 2)],
        """a) a/b is the number of exposed cases divided by the number of exposed controls - the odds of being a case (having the disease) among those who were exposed.
b) c/d is the number of unexposed cases divided by the number of unexposed controls - the odds of being a case among those who were not exposed.
c) Odds ratio = (a/b) / (c/d) = ad / bc (the cross-product ratio). It equals the odds of exposure among cases divided by the odds of exposure among controls, (a/c) / (b/d).
d) OR = 0.5: the exposed have half the odds of disease of the unexposed - the exposure is associated with lower odds (a protective factor). OR = 1.0: the odds are the same in both groups - no association between exposure and disease. OR = 3.5: the exposed have 3.5 times the odds of disease of the unexposed - a positive association, so the exposure is a possible risk factor. In each case the 95% confidence interval and p-value show whether the result could be due to chance (an interval that includes 1 means no statistically significant association), and bias and confounding must be considered."""),
    saq(3, T, """While the terms equity and equality may sound similar, implementing one rather than the other can lead to dramatically different outcomes for marginalised people.
a) What is the difference between health equality and health equity? (2 marks)
b) What do you understand by the term health literacy? (1 mark)
c) What are the three 'levels' of health literacy? (2 marks)""",
        [("a) Equality: everyone receives the same resources/ services/ treatment regardless of need; equity: fairness - resources distributed according to need so that everyone has a fair chance to attain their full health potential; health inequities are avoidable, unfair and unjust differences (WHO); example - same health budget per person vs more outreach to remote or poor communities", 2),
         ("b) Health literacy: the cognitive and social skills that determine the motivation and ability of individuals to gain access to, understand, appraise and use information in ways that promote and maintain good health (WHO/ Nutbeam)", 1),
         ("c) Nutbeam's three levels: functional (basic reading and writing to understand health information, e.g. medicine labels); interactive/ communicative (more advanced skills to extract and discuss information, apply it to changing circumstances, communicate with health workers); critical (critically analyse information and use it to take greater control over life events and act on social and economic determinants, individually and collectively)", 2)],
        """a) Health equality means treating everyone the same - every person or group receives the same resources, services or opportunities, regardless of their needs. Health equity means fairness - resources and services are distributed according to need, so that everyone has a fair opportunity to attain their full health potential; WHO describes health inequities as differences in health that are avoidable, unfair and unjust. For example, giving every district the same number of health workers per person is equality, while sending extra outreach clinics, mobile teams and transport support to remote or poor communities with greater needs is equity. Equality can leave marginalised people behind; equity aims to close the gap.
b) Health literacy is the set of cognitive and social skills that determine the motivation and ability of individuals to gain access to, understand, appraise and use information in ways that promote and maintain good health (WHO; Nutbeam). It includes being able to read a medicine label, follow advice, navigate the health system and make informed decisions.
c) Nutbeam (2000) described three levels: (1) functional health literacy - basic reading and writing skills to understand everyday health information, such as instructions on a medicine label or an appointment card; (2) interactive (communicative) health literacy - more advanced cognitive and social skills to extract information, derive meaning from different forms of communication, apply new information to changing circumstances and discuss it with health workers; (3) critical health literacy - the ability to critically analyse information and use it to exert greater control over life events and situations, including acting on the social, economic and environmental determinants of health individually and collectively."""),
    saq(4, T, """In public health programme evaluations, the terms confidence interval (CI) and p-value are used in almost all studies and research.
a) What do you understand by confidence interval (CI)? (1 mark)
b) What is a p-value? (1 mark)
c) What do the p-value and the 95% CI tell us? (1 mark)
d) How do you interpret a bias in statistics? Name two types of commonly occurring statistical bias. (2 marks)""",
        [("a) CI: a range of values, calculated from the sample, that is likely to contain the true population value with a stated level of confidence (e.g. 95%: if the study were repeated many times, 95% of such intervals would contain the true value); its width shows the precision of the estimate", 1),
         ("b) p-value: the probability of getting a result as extreme as (or more extreme than) the one observed if the null hypothesis (no difference/ no association) were true; p below 0.05 is conventionally called statistically significant", 1),
         ("c) p-value: whether the result is likely to be due to chance (statistical significance), not its size or importance; 95% CI: the size and precision of the effect and the range of plausible values; significance if the CI excludes the null value (1 for ratios, 0 for differences); clinical/ public health importance judged from the effect size", 1),
         ("d) Bias: a systematic (not random) error in design, data collection, analysis or reporting that makes results deviate from the truth in one direction; not reduced by a larger sample. Any two types: selection bias (incl. sampling, non-response, survivorship), information/ measurement bias (recall, interviewer/ observer, misclassification), confounding, publication bias, reporting bias", 2)],
        """a) A confidence interval is a range of values, calculated from sample data, within which the true population value (e.g. a mean, proportion, odds ratio) is likely to lie, with a stated level of confidence. A 95% CI means that if the study were repeated many times, 95% of the intervals calculated in this way would contain the true value. A narrow interval shows a precise estimate (usually from a large sample); a wide interval shows uncertainty.
b) A p-value is the probability of obtaining a result at least as extreme as the one observed if the null hypothesis (no difference or no association) were true. A small p-value (conventionally below 0.05) means the result is unlikely to be due to chance alone and is called statistically significant.
c) The p-value tells us whether an observed difference or association is likely to be due to chance, but not how big or important it is. The 95% CI tells us the likely size of the effect and how precise the estimate is, and also shows significance: if the 95% CI of a ratio (OR, RR) excludes 1, or of a difference excludes 0, then p is below 0.05. Together they help judge both statistical significance and practical (public health) importance.
d) Bias is a systematic error - in the design, conduct, data collection, analysis or reporting of a study - that makes the results differ from the truth in one direction. Unlike random error, it is not reduced by increasing the sample size, so results must be interpreted with caution and bias controlled by good design. Common types: (1) selection bias - the people studied are not representative of the target population (e.g. sampling bias, non-response bias, loss to follow-up); (2) information (measurement) bias - errors in measuring exposure or outcome (e.g. recall bias, interviewer or observer bias, misclassification). Confounding, publication bias and reporting bias are other examples."""),
]

C1 = """Case I
Non-communicable diseases (NCDs) have in the recent past become a serious cause of concern for the health and well-being of the people of Bhutan. They account for 69% of all deaths in the country and place a huge burden on individuals, families and societies. The 2019 STEPS survey reported that two out of five Bhutanese are current alcohol drinkers. Similarly, one out of five Bhutanese still uses some kind of tobacco product. The results of this survey not only revealed the trends in the NCD risk factors but also give a good assessment of the programmatic interventions and control strategies in the fight against non-communicable diseases. The survey findings suggest that action is required at several levels to achieve key NCD indicators and targets. The results of the 2019 survey will be instrumental in evaluating the performance of Bhutan's multi-sectoral action plan (2015-2020) and will provide a baseline for its next multi-sectoral action plan."""
C2 = """Case II
On 30 January 2020, WHO declared COVID-19 - a severe acute respiratory syndrome caused by a novel coronavirus (SARS-CoV-2) - a public health emergency of international concern. COVID-19 was unknown before the outbreak in Wuhan, China in December 2019, but it is now a pandemic affecting most countries in the world, including Bhutan."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What do you understand by the STEPS survey? Explain it in your own words.", 3,
       [("WHO STEPwise approach to NCD risk factor surveillance: a standardised, simple method for countries to collect, analyse and share comparable data on the main NCD risk factors in adults (household, nationally representative sample)", 1),
        ("Three steps: Step 1 - questionnaire (socio-demographic, tobacco, alcohol, diet - fruit/ vegetables, salt - physical activity, history of raised BP/ glucose/ cholesterol); Step 2 - physical measurements (height, weight, BMI, waist circumference, blood pressure, heart rate); Step 3 - biochemical measurements (fasting blood glucose, cholesterol/ lipids, urinary sodium)", 1.5),
        ("Use: track trends, compare over time and between countries, monitor national/ global NCD targets and evaluate programmes (as for the 2015-2020 action plan)", 0.5)],
       """The STEPS survey is the WHO STEPwise approach to non-communicable disease risk factor surveillance. It is a standardised but flexible method that countries use to collect, analyse and share data on the main NCD risk factors in adults, from a nationally representative household sample, so that the results are comparable over time and between countries.
It has three steps: Step 1 - a questionnaire on socio-demographic information and behavioural risk factors (tobacco use, alcohol use, diet including fruit, vegetables and salt, physical activity) and history of raised blood pressure, blood glucose and cholesterol; Step 2 - physical measurements (height, weight and body mass index, waist circumference, blood pressure and heart rate); Step 3 - biochemical measurements (fasting blood glucose, total cholesterol and lipids, and in some surveys urinary sodium).
Repeated surveys show trends in risk factors, help to monitor national and global NCD targets and to evaluate programmes, such as Bhutan's multi-sectoral action plan for 2015-2020."""),
    it("2. What is a risk factor? List and explain the major behavioural risk factors and biological risk factors for NCDs.", 9,
       [("Risk factor: an attribute, characteristic or exposure that increases the likelihood (probability) of developing a disease or injury; may be modifiable or non-modifiable", 1),
        ("Behavioural (modifiable): tobacco use (smoking and smokeless - cancers, CVD, COPD); harmful use of alcohol (liver cirrhosis, cancers, hypertension, injuries); unhealthy diet (high salt, sugar, saturated/ trans fat, low fruit and vegetables - hypertension, obesity, diabetes, CVD); physical inactivity (obesity, diabetes, CVD, some cancers) - each with explanation", 4),
        ("Biological/ metabolic (intermediate): raised blood pressure (hypertension - stroke, heart and kidney disease); overweight and obesity (BMI 25 or more/ 30 or more - diabetes, CVD, cancers); raised blood glucose (diabetes - CVD, kidney, eye, nerve damage); raised blood lipids/ cholesterol (atherosclerosis, heart attack, stroke) - each with explanation", 4)],
       """A risk factor is any attribute, characteristic or exposure of an individual that increases the likelihood of developing a disease or injury. Risk factors may be modifiable (behaviours and metabolic factors) or non-modifiable (age, sex, genetics).
Major behavioural risk factors (modifiable):
1. Tobacco use - smoking and smokeless tobacco cause cancers (lung, mouth, stomach), cardiovascular disease and chronic obstructive pulmonary disease; second-hand smoke harms others.
2. Harmful use of alcohol - causes liver cirrhosis, cancers (liver, oesophagus, breast), hypertension, cardiomyopathy and injuries; a major concern in Bhutan, where two in five adults are current drinkers.
3. Unhealthy diet - high salt (hypertension, stroke), high sugar and saturated or trans fats (obesity, diabetes, heart disease) and too few fruits and vegetables.
4. Physical inactivity - leads to obesity, diabetes, cardiovascular disease and some cancers; WHO recommends at least 150 minutes of moderate activity a week for adults.
Major biological (metabolic) risk factors - these result from the behaviours and lead directly to disease:
1. Raised blood pressure (hypertension) - the leading cause of stroke, heart attack, heart failure and kidney disease.
2. Overweight and obesity (BMI of 25 or more, and 30 or more) - increase the risk of diabetes, cardiovascular disease and several cancers.
3. Raised blood glucose (diabetes) - leads to heart disease, stroke, kidney failure, blindness and amputation.
4. Raised blood lipids (cholesterol) - cause atherosclerosis, heart attack and stroke."""),
    it("3. What are the characteristic features of non-communicable diseases? Name the major NCDs that contribute to the overall national NCD burden in the country.", 4,
       [("Features: not transmitted from person to person; long duration (chronic) and slow progression; long latency and indefinite onset; multifactorial causation with shared risk factors (behavioural, metabolic, environmental, genetic); often no cure - need long-term care and cause disability; largely preventable by risk-factor control; rising with ageing and urbanisation", 2),
        ("Major NCDs in Bhutan: cardiovascular diseases (hypertension, ischaemic heart disease, stroke); cancers (e.g. stomach, liver, cervical); chronic respiratory diseases (COPD, asthma); diabetes; also alcohol-related liver disease (cirrhosis), chronic kidney disease and mental disorders", 2)],
       """Characteristic features of NCDs: (1) they are not caused by an infectious agent and are not transmitted from person to person; (2) they are of long duration (chronic) and usually progress slowly; (3) they have a long latent period and an indefinite onset, so they are often detected late; (4) they have multiple causes, with shared risk factors - tobacco, alcohol, unhealthy diet, physical inactivity, raised blood pressure, glucose and lipids, environmental and genetic factors; (5) most cannot be cured, so they need long-term care and cause disability and loss of quality of life; (6) they are largely preventable by controlling the risk factors; (7) they increase with population ageing, urbanisation and changing lifestyles.
The major NCDs contributing to the national burden are the four main groups - cardiovascular diseases (hypertension, ischaemic heart disease and stroke), cancers (such as stomach, liver and cervical cancer), chronic respiratory diseases (chronic obstructive pulmonary disease and asthma) and diabetes - together with alcohol-related liver disease (cirrhosis), which is a leading cause of death in Bhutan, chronic kidney disease and mental health disorders."""),
    it("4. What are the factors that lead to the development of NCDs? Who is at risk of such diseases?", 4,
       [("Factors: modifiable behavioural (tobacco, alcohol, unhealthy diet, inactivity) and metabolic risk factors (raised BP, glucose, lipids, obesity); non-modifiable (age, sex, genetics/ family history); underlying social determinants - rapid unplanned urbanisation, globalisation and marketing of unhealthy products (processed food, alcohol, tobacco), population ageing, poverty and low education; environmental - air pollution, indoor smoke from biomass fuel", 2),
        ("At risk: people of all ages and regions - older people but also children and working-age adults (most premature NCD deaths at 30-69 years); people exposed to the risk factors (smokers, drinkers, inactive, obese); those with a family history; poor and vulnerable groups (less access to healthy choices and care); people in low- and middle-income countries", 2)],
       """Factors leading to NCDs: (1) modifiable behavioural risk factors - tobacco use, harmful alcohol use, unhealthy diet (high salt, sugar and fat, low fruit and vegetables) and physical inactivity; (2) metabolic risk factors that result from them - raised blood pressure, raised blood glucose, raised blood lipids and overweight or obesity; (3) non-modifiable factors - increasing age, sex and genetic predisposition or family history; (4) underlying determinants - rapid unplanned urbanisation, globalisation and the marketing of tobacco, alcohol and processed foods, sedentary jobs and motorised transport, population ageing, poverty and low education; (5) environmental factors - outdoor air pollution and indoor smoke from cooking and heating with biomass fuel.
Who is at risk: people of all ages and in all regions. Older people are most affected, but most premature NCD deaths occur in working-age adults (30-69 years), and children are exposed to unhealthy diets, tobacco and alcohol marketing. The risk is greatest in people who use tobacco or alcohol, are physically inactive, eat unhealthy diets or are overweight, and in those with a family history. Poor and vulnerable people are at higher risk because they have less access to healthy choices and health services, and they suffer most from the costs of treatment."""),
    it("5. What are the objectives of surveillance of NCD risk factors?", 2,
       [("Measure the prevalence (burden) and monitor trends of NCD risk factors over time; identify high-risk population groups and geographic areas", 1),
        ("Provide evidence for policy, planning, priority setting and resource allocation; monitor progress towards national and global targets and evaluate interventions/ action plans; allow comparison with other countries; advocacy and early warning of emerging risks", 1)],
       """Objectives of NCD risk factor surveillance: (1) to measure the prevalence of the main risk factors (tobacco, alcohol, diet, physical inactivity, raised blood pressure, glucose, lipids, obesity) and monitor their trends over time; (2) to identify the population groups and areas at highest risk; (3) to give evidence for policy, planning, setting priorities and allocating resources; (4) to monitor progress towards national and global NCD targets and evaluate the impact of programmes and action plans; (5) to allow comparison with other countries; and (6) to support advocacy and give early warning of emerging risks."""),
    it("6. What are the socio-economic impacts of NCDs?", 3,
       [("Individual/ household: high and long-term costs of treatment, catastrophic and out-of-pocket spending (travel, medicines, referral), loss of income and jobs, poverty, burden on carers (often women, children leaving school)", 1),
        ("National/ economic: premature death and disability in working-age adults - loss of productivity and labour force, absenteeism; reduced economic growth (GDP)", 1),
        ("Health system: rising cost of long-term care, expensive treatment (dialysis, cancer care, referrals abroad), strain on free health services; diverts resources; slows achievement of SDGs and poverty reduction", 1)],
       """Socio-economic impacts of NCDs:
At the individual and household level: NCDs need long-term and often expensive treatment, so families face out-of-pocket costs (travel, medicines, special diets, referrals) and sometimes catastrophic spending; patients lose income or jobs through illness and disability; family members, often women, give up work or school to care for them; this can push households into poverty, and poverty in turn increases NCD risk.
At the national level: premature deaths and disability among working-age adults reduce the labour force and productivity (absenteeism and presenteeism), lowering economic growth.
For the health system: the cost of long-term care, dialysis, cancer treatment and referrals abroad keeps rising, putting pressure on free public health services and diverting resources from other priorities; NCDs therefore slow progress towards the Sustainable Development Goals and poverty reduction."""),
    it("7. The STEPS survey reported that the mean population salt intake was 8.3 grams per day, against the WHO recommended level of less than 5 grams of salt per day. Design a plan of action to help the Bhutanese population reduce salt intake.", 5,
       [("Goal and targets: reduce mean salt intake towards below 5 g/day (e.g. 30% relative reduction, WHO target); baseline 8.3 g/day (STEPS 2019); timeline; lead agency (Ministry of Health) with multi-sectoral partners", 1),
        ("Know the sources: surveillance of salt intake (24-hour urinary sodium in STEPS) and main sources - salt added in cooking and in tea (suja), processed and packaged foods, snacks, instant noodles, pickles, restaurant food", 1),
        ("Interventions (WHO SHAKE): Harness industry - reformulate processed foods, set sodium limits; Adopt standards - front-of-pack labelling, limit marketing to children, procurement policies; Knowledge - mass media and community education (cook with less salt, use spices, low-salt suja), counselling in health centres; Environment - salt reduction in schools, monastic institutions, hospitals, workplaces, canteens and restaurants", 2),
        ("Monitoring and evaluation: indicators (mean salt intake, blood pressure, sodium content of foods, awareness), repeat surveys, review and adjust; budget and responsibilities", 1)],
       """Plan of action to reduce salt intake:
1. Goal and targets: reduce the mean population salt intake from 8.3 g/day (STEPS 2019) towards below 5 g/day - for example a 30% relative reduction (the WHO global target) within the plan period. The Ministry of Health leads, with a multi-sectoral committee (food regulatory authority, education, agriculture, trade and industry, local governments, media, the monastic body and civil society).
2. Situation analysis: measure salt intake (24-hour urinary sodium in STEPS surveys) and identify the main sources - salt added during cooking and to tea (suja), processed and packaged foods (instant noodles, chips, snacks, pickles, dried and preserved foods) and food from restaurants and canteens.
3. Interventions (WHO SHAKE package): Surveillance of intake and food sodium; Harness industry - work with food producers and importers to reformulate products and set maximum sodium levels; Adopt standards - front-of-pack labelling of salt content, restrictions on marketing salty foods to children, and salt standards in public food procurement; Knowledge - a national behaviour-change campaign through television, radio, social media and community leaders (cook with less salt, use spices, herbs and chillies for taste, reduce salt in suja, read labels), plus counselling by health workers in hospitals and BHUs, especially for people with hypertension; Environment - salt-reduction policies in schools, monastic institutions, hospitals, workplaces, canteens and restaurants (low-salt menus, no salt shakers on tables).
4. Resources and timeline: assign responsible agencies, budget and an implementation schedule.
5. Monitoring and evaluation: indicators such as mean salt intake, prevalence of raised blood pressure, sodium content of key foods, awareness and practices; repeat surveys and review the plan regularly to adjust activities."""),
    it("8. The multi-sectoral national action plan for the prevention and control of non-communicable diseases (2015-2020) expired in December 2020. You are asked to evaluate the impact of the action plan on the NCD programme. Explain how you will proceed to evaluate the NCD programme.", 8,
       [("Plan the evaluation: purpose and evaluation questions, terms of reference; engage stakeholders (MoH, other sectors, partners, communities); describe the programme - objectives, strategies, activities and a logic model (inputs, activities, outputs, outcomes, impact); use a framework (e.g. CDC six steps)", 2),
        ("Design and indicators: types - process (implementation of planned activities, coverage, fidelity), outcome (changes in risk factors and services) and impact (NCD mortality and morbidity); indicators from the plan and the WHO global monitoring framework (premature NCD mortality, tobacco, alcohol, salt, inactivity, raised BP/ glucose, obesity; service coverage e.g. screening, drug availability; policies); compare baseline and targets (pre-post, trends)", 2),
        ("Data collection: STEPS 2019 compared with the earlier baseline survey, routine health information/ annual health bulletin, cause-of-death data, cancer registry, programme and financial reports; desk review; key informant interviews and focus group discussions; facility assessments; costs", 2),
        ("Analysis and use: analyse achievement against targets, strengths, gaps and reasons (enablers, barriers), efficiency and equity; validate findings with stakeholders; write report with recommendations and disseminate; use results for the next action plan", 2)],
       """1. Plan the evaluation: define its purpose and key questions (Was the plan implemented as intended? Were its targets achieved? What worked and what did not?), prepare terms of reference, form an evaluation team and engage stakeholders - the Ministry of Health, other sectors in the multi-sectoral plan, development partners, health workers and communities. A recognised framework, such as the CDC's six steps (engage stakeholders, describe the programme, focus the design, gather credible evidence, justify conclusions, ensure use and share lessons), guides the work.
2. Describe the programme: review the action plan's objectives, strategies, activities, budget and targets, and build a logic model linking inputs, activities, outputs, outcomes and impact.
3. Choose the design and indicators: a process evaluation (were activities carried out, with what coverage and quality?), an outcome evaluation (changes in risk factors, services and policies) and an impact evaluation (changes in NCD illness and deaths). Use the plan's own indicators and the WHO global monitoring framework - premature mortality from the four main NCDs; prevalence of tobacco and alcohol use, salt intake, physical inactivity, raised blood pressure, raised glucose and obesity; coverage of screening and treatment and availability of essential NCD medicines and technologies; and policies adopted. Compare results with the baseline and the targets (before-after and trend analysis).
4. Collect data: compare the 2019 STEPS survey with the earlier national baseline survey; use routine health information and the annual health bulletin, hospital and cause-of-death data, the cancer registry, programme, training and financial reports; carry out a desk review, key informant interviews with managers and partners, focus group discussions with communities and patients, and facility assessments.
5. Analyse and judge: assess achievement against each target, effectiveness, efficiency (use of funds), equity (which groups and dzongkhags benefited) and sustainability, and explain the reasons for successes and gaps (enablers and barriers, including multi-sectoral coordination).
6. Report and use: validate the findings with stakeholders, write a report with clear recommendations, disseminate it, and use the lessons and the 2019 results as the baseline for the next multi-sectoral action plan."""),
    it("9. While drafting a strategic action plan, one needs to be very clear about setting goals, objectives and strategies. Explain in your own words, with examples, the following terms: goals, targets, indicators, objectives, vision and mission.", 8,
       [("Vision: long-term, inspiring statement of the ideal future the organisation wants (e.g. 'a healthy nation free from the avoidable burden of NCDs'); Mission: statement of the organisation's purpose - what it does, for whom and how (e.g. 'to prevent and control NCDs through multi-sectoral action, health promotion and quality care')", 2),
        ("Goal: broad, long-term desired result that contributes to the vision (e.g. 'reduce premature mortality from NCDs'); Objective: specific, SMART step towards the goal (e.g. 'to increase hypertension screening coverage among adults aged 40 and above to 80% by 2025')", 3),
        ("Target: the measurable level to be reached by a set time (e.g. '25% relative reduction in premature NCD mortality by 2025'; 'mean salt intake below 5 g/day'); Indicator: a measurable variable that shows progress or change (e.g. prevalence of raised blood pressure, % of adults using tobacco, premature NCD mortality rate)", 3)],
       """Vision: a short, inspiring statement of the long-term ideal future that the organisation or programme wants to achieve. Example: 'A healthy and happy nation free from the avoidable burden of non-communicable diseases.'
Mission: a statement of the organisation's purpose - what it does, for whom and how - to move towards the vision. Example: 'To prevent and control NCDs through multi-sectoral action, health promotion and accessible, quality health care for all.'
Goal: a broad, long-term statement of the desired result, which contributes to the vision but is not itself precisely measurable. Example: 'To reduce premature illness and death from NCDs.'
Objectives: specific, measurable steps that must be achieved to reach the goal, written to be SMART (specific, measurable, achievable, relevant and time-bound). Example: 'To increase the proportion of adults aged 40 years and above screened for hypertension and diabetes to 80% by 2025.'
Targets: the quantified level of achievement to be reached by a set date, against which progress is judged. Example: 'A 25% relative reduction in premature mortality from the four main NCDs by 2025' or 'mean salt intake below 5 g a day'.
Indicators: measurable variables that show whether progress is being made towards the objectives and targets. Examples: prevalence of current tobacco use, mean salt intake, prevalence of raised blood pressure, percentage of health centres with essential NCD medicines, premature NCD mortality rate.
In a plan these fit together: the vision and mission give direction; goals and objectives state what will be achieved; strategies say how; and targets and indicators show whether it has been achieved."""),
    it("10. How do emergencies and disasters affect persons with NCDs?", 4,
       [("Interruption of care: damaged or closed facilities, loss of access to essential medicines (insulin, antihypertensives, inhalers), dialysis, chemotherapy, oxygen; lost medical records and prescriptions; health services diverted to acute needs", 2),
        ("Worsening of disease: acute complications (diabetic emergencies, heart attack, stroke, asthma/ COPD attacks) from missed treatment, stress, cold, poor diet, unsafe water; higher risk of severe infection and death (e.g. COVID-19); mobility and disability problems in evacuation; mental distress; financial hardship; need for NCDs in emergency preparedness (medicine stocks, patient lists, continuity plans)", 2)],
       """Emergencies and disasters (earthquakes, floods, landslides, epidemics such as COVID-19, conflict) affect people with NCDs in several ways: (1) interruption of care - health facilities may be damaged, closed or overwhelmed, roads cut off and supply chains broken, so patients lose access to essential medicines (insulin, antihypertensives, inhalers), dialysis, chemotherapy and oxygen, and their records and prescriptions may be lost; health services also shift to acute, life-saving needs; (2) worsening of disease - missed treatment, stress, cold, poor nutrition and unsafe water lead to acute complications such as diabetic ketoacidosis or hypoglycaemia, heart attack, stroke and attacks of asthma or COPD; (3) higher risk of severe illness and death from infections - during COVID-19, people with diabetes, hypertension, heart, lung and kidney disease and cancer had more severe disease and deaths, while lockdowns disrupted their routine care; (4) people with disability or limited mobility find it harder to evacuate and reach shelters; (5) mental distress, loss of income and higher costs worsen their condition. This is why emergency preparedness plans must include NCDs: lists of vulnerable patients, buffer stocks of essential medicines, patient-held treatment cards, continuity of dialysis and cancer care, and NCD services in emergency health kits and shelters."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What is the difference between a pandemic, an epidemic and an outbreak?", 3,
       [("Outbreak: occurrence of more cases than expected in a limited geographic area, group or institution over a short time (often a localised epidemic; even 1-2 cases of a rare/ new disease)", 1),
        ("Epidemic: occurrence in a community or region of cases of an illness clearly in excess of normal expectancy, usually spreading over a larger area/ population", 1),
        ("Pandemic: an epidemic that spreads across several countries or continents, usually affecting a large number of people worldwide (e.g. COVID-19, declared a pandemic by WHO on 11 March 2020)", 1)],
       """An outbreak is the occurrence of more cases of a disease than expected in a particular, limited area, group or institution (a village, school or hospital) over a short period; it is often used for a localised epidemic, and even one or two cases of a rare or new disease can be an outbreak.
An epidemic is the occurrence in a community or region of cases of an illness clearly in excess of what is normally expected; it usually involves a larger area and population than an outbreak (e.g. a dengue epidemic in a country).
A pandemic is an epidemic that has spread across several countries or continents, usually affecting a large number of people - for example COVID-19, which WHO characterised as a pandemic on 11 March 2020."""),
    it("""2. While investigating a COVID-19 outbreak in the community, you need to interview potential cases to determine whether they meet the WHO definition of a suspected, probable or confirmed case, to obtain epidemiological information.
Explain in your own words the definitions of the different cases. Explain, with the help of a flowchart, how COVID-19 contact tracing is done in Bhutan under the guidance of the National Preparedness and Response Plan for the Outbreak of Novel Coronavirus.""", 10,
       [("Suspected case (WHO 2020): acute onset of fever and cough, or of any three or more of fever, cough, weakness/ fatigue, headache, myalgia, sore throat, coryza, dyspnoea, anorexia/ nausea/ vomiting, diarrhoea, altered mental status, AND an epidemiological link (living/ working/ travelling in an area with community transmission, or working in a health setting, within 14 days); OR severe acute respiratory illness (fever 38 C or more and cough, onset within 10 days, needing hospital admission)", 2),
        ("Probable case: a suspected case who is a contact of a probable/ confirmed case or linked to a cluster; or a suspected case with chest imaging suggestive of COVID-19; or recent loss of smell or taste with no other cause; or unexplained death in an adult with respiratory distress who was a contact", 1.5),
        ("Confirmed case: a person with a positive nucleic acid amplification test (RT-PCR) for SARS-CoV-2, irrespective of symptoms (or a positive antigen test with probable/ suspected criteria); contact: a person exposed from 2 days before to 14 days after the case's onset (face-to-face within 1 metre for 15 minutes or more, direct physical contact, care without PPE)", 1.5),
        ("Flowchart: case detected and confirmed (RT-PCR) -> notification to the surveillance unit/ rapid response team -> case investigation interview (movements and contacts from 2 days before onset or test) -> identify and list contacts (high-risk/ close and low-risk) -> inform contacts, quarantine (14 days) and test -> daily monitoring of symptoms -> symptomatic or positive contact: isolate, test, treat and start tracing their contacts (repeat cycle) -> negative and symptom-free at the end of quarantine: release; data entered in the database and reported daily", 5)],
       """Case definitions (WHO, 2020):
Suspected case: (A) a person with acute onset of fever and cough, or acute onset of any three or more of fever, cough, general weakness or fatigue, headache, muscle pain, sore throat, runny nose, breathlessness, loss of appetite, nausea or vomiting, diarrhoea or altered mental status, AND who in the 14 days before onset lived, worked or travelled in an area with community transmission, or worked in a health setting; or (B) a patient with severe acute respiratory illness (history of fever of 38 C or more and cough, onset within the last 10 days, needing hospital admission).
Probable case: a suspected case who is a contact of a probable or confirmed case or is linked to a cluster; or a suspected case with chest imaging suggestive of COVID-19; or a person with recent loss of smell or taste with no other cause; or an unexplained death in an adult with respiratory distress before death who was a contact of a case.
Confirmed case: a person with a positive nucleic acid amplification test (RT-PCR) for SARS-CoV-2, whatever the symptoms (later WHO definitions also accept a positive antigen test in a person meeting the probable or suspected criteria).
Contact: a person who, from 2 days before to 14 days after the onset of symptoms in a probable or confirmed case (or the date of the test in an asymptomatic case), had face-to-face contact within 1 metre for 15 minutes or more, direct physical contact, or cared for the case without proper protective equipment.
Contact tracing (flowchart, following the national preparedness and response plan and WHO guidance):
Case detected (screening, flu clinic, or testing of travellers and contacts) -> sample tested by RT-PCR -> positive: case isolated and notified at once to the national surveillance unit and the rapid response team (RRT) ->
RRT carries out the case investigation interview: symptoms, date of onset, travel and movements, places visited and people met from 2 days before onset (or the test) ->
Contacts identified and listed, and classified as high-risk (close: household members, people within 1 metre for 15 minutes or more, health workers without PPE) or low-risk ->
Contacts informed and placed in quarantine (facility or home, for 14 days from last exposure) and tested ->
Daily follow-up of each contact for symptoms (fever, cough, breathlessness) ->
If a contact develops symptoms or tests positive -> isolate, treat and begin tracing his or her contacts (the cycle repeats) ->
If the contact remains well and tests negative at the end of quarantine -> released, with advice ->
Throughout: line lists and data entered in the database, reported daily to the national incident management system, and the public informed."""),
    it("3. Below is a graph showing the different tests done for COVID-19. Interpret the graph.", 10,
       [("What the graph shows: detection accuracy (0-100%) of three types of test plotted against days after infection (0 to 39 days) - the SARS-CoV-2 gene test (RT-PCR), the antigen test and the antibody (IgG/ IgM) test; bars below show which test suits which patient group", 1),
        ("Gene test (RT-PCR, black): detects viral RNA earliest - rises from about day 2-3, near 100% around day 5-7 (around symptom onset), then falls, low by about day 17-19; best test for diagnosing symptomatic and suspected patients early in infection (dark bar, about day 0-15); gold standard", 2.5),
        ("Antigen test (blue): detects viral protein; rises a few days after the gene test, peaks about day 9-11, falls to near zero by about day 21-22; rapid, cheap test for active infection, shown for asymptomatic people/ screening in the middle period (blue bar, about day 2-19)", 2.5),
        ("Antibody test (IgG/ IgM, red): shows the immune response, not the virus - positive from about day 7-8, about 50% by day 11-12, near 100% after about day 14 and stays positive to day 39 and beyond; for past/ recent infection, late diagnosis of asymptomatic people (red bar about day 13-25), reinfection/ previous infection and sero-surveys (red bar about day 16-39); not for early diagnosis", 2.5),
        ("Conclusions: choice of test depends on time since infection; a negative antibody test early or a negative PCR late does not exclude infection; tests can be combined (all three may be positive around days 7-14); caveats - schematic chart; in practice antigen tests are less sensitive than RT-PCR and peak at the same time as the viral load; antibodies show exposure (or vaccination), not infectiousness or certain protection", 1.5)],
       """The graph plots the detection accuracy (sensitivity, 0-100%) of three types of COVID-19 test against the number of days after infection (from day 0 to 39), with bars below showing which test suits which group of patients.
1. Gene test (RT-PCR - the black curve): it detects the viral RNA (genetic material) and becomes positive earliest. Its accuracy rises from about day 2-3, reaches nearly 100% around day 5-7 (around the time symptoms begin), and then falls, becoming low by about day 17-19 as the virus is cleared. It is therefore the best test (the gold standard) for diagnosing patients with symptoms and suspected cases early in the infection - the dark bar covers about day 0 to 15.
2. Antigen test (the blue curve): it detects viral proteins (antigens). In this chart its accuracy rises a few days after the gene test, peaks at about day 9-11 and falls to almost zero by about day 21-22. It is a rapid, cheap test for active infection and is shown for screening asymptomatic people in the middle period of infection - the blue bar covers about day 2 to 19.
3. Antibody test (IgG/IgM - the red curve): it detects the body's antibodies, not the virus. It becomes positive only from about day 7-8, reaches about 50% by day 11-12 and nearly 100% after about day 14, and stays positive up to day 39 and beyond (the arrow). It shows recent or past infection, so it is useful for late diagnosis in asymptomatic people (red bar about day 13-25), for identifying previous infection or reinfection (red bar about day 16-39) and for sero-surveys of population immunity; it is not useful for early diagnosis.
Interpretation and conclusions: the right test depends on the time since infection. Early in infection only the gene test is reliable, so a negative antibody test does not exclude early infection; late in infection the gene and antigen tests may be negative while antibodies are positive. Between about day 7 and 14 all three may be positive, and combining tests increases detection. A positive antibody test does not mean that the person is infectious.
Limitations: this is a schematic chart. In practice antigen tests are less sensitive than RT-PCR and are most accurate at the same time as the viral load peaks (around symptom onset, in the first week); IgM usually appears before IgG; and antibodies can also come from vaccination and do not guarantee protection."""),
    it("4. What are the different types of immunity? Explain whether herd immunity against coronavirus disease (COVID-19) might slow the spread of the disease.", 5,
       [("Types: innate (natural, non-specific - skin, mucosa, phagocytes, complement, NK cells) and acquired (adaptive, specific - humoral/ antibody and cell-mediated); acquired: active natural (after infection), active artificial (vaccination), passive natural (maternal antibodies through placenta/ breast milk), passive artificial (immunoglobulin, antitoxin, monoclonal antibodies)", 2.5),
        ("Herd immunity: indirect protection of a population when a large enough proportion is immune, so transmission chains break; threshold = 1 - 1/R0 (R0 about 2.5-3 gives about 60-70%; higher with more transmissible variants)", 1),
        ("COVID-19: yes, it can slow spread if reached safely through vaccination (fewer susceptible people, lower effective R); limitations - waning immunity, new variants escaping immunity, vaccines protect better against severe disease than infection, uneven coverage; reaching it through natural infection would cause many deaths and overwhelm health services - WHO does not support it; so combine vaccination with public health measures", 1.5)],
       """Types of immunity: (1) innate (natural, non-specific) immunity - present from birth: skin and mucous membranes, phagocytes, complement, natural killer cells, fever and inflammation; (2) acquired (adaptive, specific) immunity - developed after exposure to an antigen, through antibodies (humoral) and T cells (cell-mediated), with memory. Acquired immunity can be: active natural - after infection; active artificial - after vaccination; passive natural - maternal antibodies passing through the placenta or breast milk; passive artificial - ready-made antibodies given as immunoglobulin, antitoxin or monoclonal antibodies (short-lived).
Herd immunity is the indirect protection of a whole population that occurs when a large enough proportion of people is immune, so that the virus cannot find enough susceptible people and chains of transmission break, protecting those who are not immune. The threshold is about 1 - 1/R0; with an R0 of about 2.5-3 for the original SARS-CoV-2, roughly 60-70% of people would need to be immune, and more for more transmissible variants.
Would it slow the spread of COVID-19? Yes - as more people become immune, especially through vaccination, the effective reproduction number falls and transmission slows. However, there are limits: immunity after infection or vaccination wanes; new variants can partly escape immunity; vaccines protect better against severe disease and death than against infection; and coverage is uneven between and within countries. Trying to reach herd immunity by letting the virus spread would cause many severe cases and deaths and overwhelm health services, so WHO does not support it. Herd immunity should be pursued through vaccination, together with public health measures."""),
    it("5. What is a vaccine? How does a vaccine help build immunity in the body?", 2,
       [("Vaccine: a biological preparation containing an antigen (killed or weakened organism, toxoid, protein subunit, or genetic material - mRNA/ viral vector - coding for an antigen) that stimulates active immunity against a specific disease without causing the disease", 1),
        ("How: the antigen is taken up by antigen-presenting cells, activating helper T cells, B cells (antibodies) and cytotoxic T cells; memory B and T cells form; on later exposure the memory cells give a rapid, strong secondary response that prevents or reduces disease", 1)],
       """A vaccine is a biological preparation that contains an antigen - a killed or weakened (attenuated) organism, an inactivated toxin (toxoid), a protein subunit, or genetic material (mRNA or a viral vector) that instructs the body's cells to make the antigen - and that stimulates active, specific immunity against a disease without causing the disease.
How it builds immunity: after vaccination, antigen-presenting cells take up the antigen and present it to helper T cells; these activate B cells, which produce antibodies, and cytotoxic T cells, which kill infected cells. Long-lived memory B and T cells are formed. When the person is later exposed to the real pathogen, the memory cells produce a rapid and strong secondary response that prevents infection or reduces its severity."""),
    it("6. Under 'Emergency Use Authorization', some vaccines against COVID-19 have been allowed for use in adults. Name one mRNA vaccine and one vector vaccine.", 3,
       [("mRNA vaccine: Pfizer-BioNTech BNT162b2 (Comirnaty) or Moderna mRNA-1273 (Spikevax)", 1.5),
        ("Viral vector vaccine: Oxford-AstraZeneca ChAdOx1 nCoV-19 (Covishield/ Vaxzevria), Janssen (Johnson & Johnson) Ad26.COV2.S, or Gamaleya Sputnik V (Gam-COVID-Vac)", 1.5)],
       """mRNA vaccine: the Pfizer-BioNTech vaccine BNT162b2 (Comirnaty) - or the Moderna vaccine mRNA-1273 (Spikevax). These deliver messenger RNA, in lipid nanoparticles, coding for the SARS-CoV-2 spike protein.
Viral vector vaccine: the Oxford-AstraZeneca vaccine ChAdOx1 nCoV-19 (made in India by the Serum Institute as Covishield) - or the Janssen (Johnson & Johnson) Ad26.COV2.S vaccine or Sputnik V (Gam-COVID-Vac). These use a harmless, non-replicating adenovirus to carry the gene for the spike protein into the body's cells."""),
    it("7. How was a COVID-19 vaccine developed very fast, while vaccines for AIDS and cancers could not be developed?", 7,
       [("Why fast: years of earlier research on coronaviruses (SARS 2003, MERS 2012) showing the spike protein as the target, with stabilised spike designs; ready vaccine platforms (mRNA, viral vector) - genome shared in January 2020 and vaccine designed within days; huge funding and global collaboration (CEPI, governments), manufacturing 'at risk' in parallel with trials; overlapping trial phases (no phase skipped) and very large trials; high transmission so efficacy results came quickly; rolling regulatory reviews and emergency use authorisation", 4),
        ("Why not HIV: very high mutation rate and diversity, heavily glycosylated envelope hiding targets, integrates into host DNA (latent reservoir), attacks the immune system (CD4 cells), no one clears it naturally - no known correlate of protection; Why not cancer: cancer cells are the body's own cells (immune tolerance), many different diseases with great variation between and within tumours, immunosuppressive tumour environment; preventive vaccines exist only for virus-caused cancers (HPV, hepatitis B); COVID-19 - most people clear the virus, neutralising antibodies to spike protect", 3)],
       """Why the COVID-19 vaccine was developed so fast:
1. Earlier research: years of work on the related SARS (2003) and MERS (2012) coronaviruses had shown that the spike protein is the right target and how to stabilise it in its prefusion form.
2. Ready platforms: mRNA and viral-vector vaccine technologies had been developed for over a decade; once Chinese scientists shared the genome sequence in January 2020, vaccines were designed within days.
3. Money and collaboration: governments, CEPI and companies invested billions, so manufacturing began 'at risk' at the same time as the trials, and scientists, regulators and countries shared data.
4. Faster trials, not fewer steps: trial phases overlapped instead of following one after another, tens of thousands of volunteers enrolled quickly, and because transmission was very high, enough cases occurred to show efficacy within months.
5. Regulators used rolling reviews and emergency use authorisation, while safety monitoring continued.
6. The biology was favourable: most people clear SARS-CoV-2 naturally, and neutralising antibodies to the spike protein protect, so the immune response needed was known.
Why vaccines for HIV/AIDS and cancers have not been developed:
HIV mutates very rapidly and exists in many subtypes; its envelope protein is covered with sugars that hide its targets; it integrates into the host's DNA and forms latent reservoirs within days; it attacks the immune system itself (CD4 cells); and almost nobody clears HIV naturally, so there is no known immune response (correlate of protection) to copy.
Cancers are made of the body's own cells, which the immune system tolerates; they are many different diseases, varying between patients and even within one tumour; and tumours create an immunosuppressive environment. Preventive vaccines exist only for cancers caused by viruses - HPV (cervical cancer) and hepatitis B (liver cancer); therapeutic cancer vaccines are still largely experimental."""),
    it("""8. Against the backdrop of surging infections and hospitalisations that have strained health-care systems to their limits, many countries, including the United Kingdom and the United States of America, have begun the mass roll-out of a vaccine against COVID-19, an effort widely seen as pivotal in ultimately overcoming the pandemic that has upended daily life and devastated the economy. While COVAX - the vaccine pillar of the ACT Accelerator - will facilitate equitable access to and distribution of vaccines to protect people in all countries, Bhutan should start developing a national deployment and vaccination plan for the COVID-19 vaccine in 2021.
What key elements would you include in the plan to ensure equity and win public trust?""", 10,
       [("Planning and coordination: national coordinating committee and technical working groups, advice of the national immunisation technical advisory group, roles of all sectors; regulatory preparedness - emergency use approval/ reliance on WHO prequalification, importation, indemnity; costing, budget and financing (COVAX, bilateral donations)", 2),
        ("Prioritisation for equity: WHO SAGE values framework and roadmap - health workers and front-line workers, older people, people with comorbidities, then other groups; vaccine free of charge; reach remote and hard-to-reach communities, people with disability, monastic institutions, migrants; gender and geographic equity; transparent criteria", 2),
        ("Service delivery and logistics: delivery strategies (fixed sites, outreach, mobile teams), registration and scheduling, cold chain (including ultra-cold for some vaccines), storage, transport, safe injection and waste management; trained human resources, supervision", 2),
        ("Vaccine safety: AEFI surveillance, reporting and investigation, pharmacovigilance, management of reactions at sites, no-fault compensation/ indemnity", 1.5),
        ("Public trust and demand: risk communication and community engagement - clear, consistent, honest information on benefits and side effects, counter misinformation, involve trusted leaders (religious, local, health workers), leaders vaccinated publicly, feedback channels; monitoring and evaluation - registry/ digital records, certificates, coverage by group and area, dashboards, after-action review", 2.5)],
       """Key elements of a national deployment and vaccination plan (following WHO guidance), with attention to equity and public trust:
1. Planning and coordination: a national coordinating committee led by the Ministry of Health with technical working groups, advice from the national immunisation technical advisory group, and clear roles for other sectors, local governments and partners.
2. Regulatory preparedness: a fast pathway for emergency use approval (relying on WHO emergency use listing or stringent regulators), importation and release procedures, and indemnity/ liability arrangements.
3. Costing and financing: a budget for vaccines, syringes, cold chain, staff, communication and monitoring; access through COVAX and bilateral donations.
4. Prioritisation and equity: use the WHO SAGE values framework and prioritisation roadmap - while supply is limited, first health and other front-line workers, older people and people with underlying conditions, then other adults; the vaccine is free; transparent, published criteria; special strategies to reach remote villages, people with disability, monastic institutions, prisoners, migrant workers and other vulnerable groups, so that geography, income or gender do not limit access.
5. Service delivery: fixed vaccination posts, outreach and mobile teams, registration and appointment systems, observation after vaccination, and a schedule that does not disrupt other immunisation and health services.
6. Supply chain and cold chain: forecasting, storage at the right temperatures (including ultra-cold for some mRNA vaccines), transport to all dzongkhags, stock management, and safe disposal of waste and sharps.
7. Human resources and training: training vaccinators and supervisors on the vaccines, safe injection, infection prevention and adverse-event management.
8. Vaccine safety monitoring: surveillance, reporting and investigation of adverse events following immunisation (AEFI), pharmacovigilance with the regulator, and readiness to manage anaphylaxis at every site.
9. Communication, demand and trust: a risk communication and community engagement plan - honest, consistent and timely information on benefits, risks and side effects; rapid response to rumours and misinformation; involvement of trusted voices (religious and community leaders, health workers); leaders being vaccinated in public; and feedback channels for people's concerns.
10. Monitoring and evaluation: a registry and digital records of every dose, vaccination certificates, coverage monitoring by age, group and area to find gaps, dashboards, and reviews to improve the plan."""),
])
for x in Q:
    if x.get("key") == "C2Q3":
        x["image"] = "/papers/me/tech3-ph-2020-covid-tests.png"
PATTERN = STANDARD

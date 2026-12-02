"""ME Technical Paper III (Subject Specialisation Paper), Public Health, BCSE 2018 (7 October 2018) - real paper (PDF sent
by the founder).
Standard pattern, same as the 2025 Public Health paper (the latest), so it is ADDED to the pattern. The 2018 paper already
has the 2025 layout (30 MCQs, four 5-mark short answers, Case I or II x 50; both cases total 50), so no re-lay-out was
needed. Short answers have no lead-in in the paper: a one-line lead-in was added before part a) of each.
Repeats: none found (checked against all live Public Health stems, 2019-2025). Similar topics kept as different
questions: Case I Q3 (Lemeshow and Lwanga sample size with a 5% drop-out adjustment) beside the live research case
question on Cochran's formula (no drop-out step); Case II Q3 (prepare a Gantt chart for this assessment) beside 2019
Case I Q12 and Case II Q7 (Gantt chart for the IMNCI assessment / what is a Gantt chart); MCQ 28 (logframe last column)
beside 2019 Case II Q6 (draw a logframe); short answer 3 a) (building blocks) and d) (Health Belief Model) beside the
live MCQs on building blocks and the Health Belief Model; short answer 4 c) (one example each of emerging, re-emerging
and AMR) beside 2025 Case I e) (define emerging and re-emerging, One Health); MCQ 30 (organism of rheumatic fever)
beside the live MCQ on primary prevention of RHD; Case II Q10 (symptoms of DHF) beside 2019 short answer 1 (dengue cause,
transmission, treatment).
Replaced by new MCQs (marked new): 4 (number of 'levels of disasters' - no single standard classification), 5 (key
element to revitalise PHC - none of the options matches the four reform sets of the World Health Report 2008),
7 (year smallpox was eradicated - last natural case 1977, certified 1979, declared by the WHA in 1980: ambiguous),
10 (Klebsiella NICU case fatality rate - 11 deaths among 80 admissions gives 13.75%, not among the options), 14 ('mission'
- options vague, more than one defensible), 15 (chemicals MEA Bhutan is signatory to - Basel accession 26 Aug 2002 is
confirmed (UN Treaty Collection, Chapter XXVII-3,
https://treaties.un.org/doc/Publication/MTDSG/Volume%20II/Chapter%20XXVII/xxvii-3.en.pdf), but Bhutan's 2018 status
under Rotterdam, Stockholm and Minamata could not be confirmed), 16 (most common route of HIV diagnosis in Bhutan -
not confirmable), 19 (name, age, sex... - age is not nominal or categorical; no right option), 22 (NEC PM10 limit for
residential areas - standard value not confirmable; units printed as g/m3), 23 (dengue vectors - 'bite during the day'
and 'breed in man-made containers' are both right), 26 (priority-setting criterion - cost/economics IS a criterion in
common methods such as PEARL), 29 (active surveillance options - ambiguous, wording from animal-health sampling).
Facts checked on the web: MCQ 9 (2017 age pyramid narrow base with a bulge in the young-adult ages - TFR 1.9 in 2017,
below replacement, and the share under 15 falling; NSB Population Projections 2017-2047, https://www.nsb.gov.bt and
https://www.populationpyramid.net/bhutan/2018/ - flagged for the expert to check against the PHCB 2017 pyramid).
MCQ tidy-ups: 18 'Gant' -> 'Gantt'; 24 'systemic' -> 'systematic'.
Case II: the TOR's contact e-mail address is left out (an organisation's address is not needed for the question).
Figure: Case I nutrient table (page 8) cropped to /papers/me/tech3-publichealth-2018-nutrient-table.png and also given
as text in the case.
Flagged for the expert: MCQ 9 (pyramid shape), short answer 2 d) (worst-off groups in Bhutan - open answer), Case I Q9
and Q10 (cancer causes and services in Bhutan as of 2018 - check the current services list), Case II Q2 (budget figures
are illustrative only).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Public Health): BCSE 2018, batch 1"
GROUP_TAG = "ph2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "public-health"
ADDS_TO_PAPER = True  # 2025 is the latest Public Health paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Public Health", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Public Health"

MCQ = r"""[
{
"n": 1,
"stem": "In 1964, the World Medical Association developed a set of ethical principles to guide physicians conducting biomedical research with human subjects. It is called",
"opts": [
"The Declaration of Belmont",
"The Declaration of Ottawa",
"The Declaration of Helsinki",
"The Declaration of Nuremberg"
]
},
{
"n": 2,
"stem": "Which one is NOT a part of descriptive study?",
"opts": [
"Case studies",
"Case control studies",
"Case series",
"Cross sectional studies"
]
},
{
"n": 3,
"stem": "The risk of lung cancer in human is greater when exposed to both radon and cigarette smoke at the same time. This effect is called",
"opts": [
"Additivity",
"Antagonism",
"Potentiation",
"Synergism"
]
},
{
"n": 4,
"stem": "Generally, the levels of disasters are classified into",
"opts": [
"Two levels",
"Three levels",
"Four levels",
"Five levels"
]
},
{
"n": 5,
"stem": "The key elements to revitalizing primary health care is",
"opts": [
"Reform in research and development",
"Reform in medical product distribution",
"Reform in the training curriculum of health workers",
"Reform to increase stakeholder participation"
]
},
{
"n": 6,
"stem": "Mesothelioma is caused due to prolonged exposure to",
"opts": [
"Silica",
"Particulate matter less than 2 microns",
"Asbestos",
"Cement"
]
},
{
"n": 7,
"stem": "Smallpox was eradicated from the world in which year?",
"opts": [
"1982",
"1977",
"1959",
"1975"
]
},
{
"n": 8,
"stem": "Which of the following is used while presenting an epidemiological data?",
"opts": [
"Pie chart and bar chart only",
"Line graph and histogram only",
"Pie chart, bar chart, line graph and histogram",
"None of the above"
]
},
{
"n": 9,
"stem": "The shape of Bhutan’s Age Pyramid as of 2017 is",
"opts": [
"Very broad base with a tapering top.",
"Narrow base with a bulge in the middle.",
"Broad at top of pyramid.",
"Tapers off very fast at the top of pyramid."
]
},
{
"n": 10,
"stem": "On September 1, 2018, the national newspaper Kuensel reported that 11 preterm babies died of Klebsiella pneumonia infection within a span of 19 days in the neonatal intensive care unit at the national referral hospital in Thimphu (JDWNRH). A total of 80 babies were admitted in the NICU in the month of July through 8 August 2018. What is the case fatality rate during the said period?",
"opts": [
"1.25%",
"2.60%",
"4.21%",
"5.26%"
]
},
{
"n": 11,
"stem": "All of the diseases below are nationally notifiable EXCEPT:",
"opts": [
"Acute watery diarrhoea",
"Malaria",
"Dengue",
"Myocardial Infarction (MI)"
]
},
{
"n": 12,
"stem": "The purpose of “Double Blind” study is to",
"opts": [
"avoid interviewee bias and sampling variations.",
"reduce the effect of sampling variations.",
"avoid observer and interviewee bias.",
"achieve comparability of cases and controls."
]
},
{
"n": 13,
"stem": "All are true of probability sampling EXCEPT:",
"opts": [
"Voluntary sampling",
"Cluster sampling",
"Multistage sampling",
"Stratified sampling"
]
},
{
"n": 14,
"stem": "The “mission” of an organization is",
"opts": [
"A statement of hope for the future",
"A statement of guiding principle",
"A statement for overarching end result",
"A statement of distinctiveness"
]
},
{
"n": 15,
"stem": "Amongst the Multilateral Environmental Agreements on Chemicals, Bhutan is signatory to",
"opts": [
"Minamata Convention on Mercury",
"Rotterdam Convention on Prior Informed Consent",
"The Stockholm Convention on persistent organic pollutants",
"Basel Convention on the Control of trans-boundary movement of hazardous wastes and their disposal"
]
},
{
"n": 16,
"stem": "In Bhutan, the most common method of diagnosing HIV/AIDS status of a person is through",
"opts": [
"Voluntary counselling and testing",
"Routine medical check-up",
"Sentinel survey",
"Screening during blood donation"
]
},
{
"n": 17,
"stem": "In a typical Public Health Program Evaluation, measuring input and output is a part of",
"opts": [
"Process Evaluation",
"Outcome Evaluation",
"Impact Evaluation",
"Effect Evaluation"
]
},
{
"n": 18,
"stem": "Which of the following quality improvement tools would best be used to help in the planning and managing quality improvement project?",
"opts": [
"Brainstorming",
"Gantt Chart",
"Prioritization Matrix",
"Voting"
]
},
{
"n": 19,
"stem": "Name, age, sex, occupation, religion are set of",
"opts": [
"Ordinal data",
"Categorical data",
"Nominal data",
"Interval data"
]
},
{
"n": 20,
"stem": "All of the following are examples of quantitative data EXCEPT:",
"opts": [
"Shorter waiting times",
"How a patient felt about the care given",
"Reduced staff turnover",
"Improved employee safety record"
]
},
{
"n": 21,
"stem": "The 5S principles of continuous quality improvement in a work place are",
"opts": [
"Sort, set in order, standardize, spread, sustain",
"Sort, set in order, shine, seek, standardize",
"Sort, set in order, shine, standardize, sustain",
"Shine, standardize, skip, sort, sustain"
]
},
{
"n": 22,
"stem": "As per the Ambient Air Quality Standards of the National Environment Commission, the maximum permissible limits of the respirable particulate matter (PM 10) in the residential area in a day is",
"opts": [
"100 g/m3",
"200 g/m3",
"300 g/m3",
"400 g/m3"
]
},
{
"n": 23,
"stem": "The vector mosquitoes of dengue is different from malaria vectors as it",
"opts": [
"bite during the day",
"bite during night",
"bite all day and night",
"breed in manmade containers"
]
},
{
"n": 24,
"stem": "A “Bias” in research means",
"opts": [
"the probability of a Type I error in a test of hypothesis.",
"the probability of a Type II error in a test of hypothesis.",
"a systematic error that introduces uncertainty in estimates of effect or association.",
"combination of (a), (b) and (c)"
]
},
{
"n": 25,
"stem": "An investigator reviewed the medical records of 200 children admitted in the paediatric ward of JDWNRH in the past year who were between the age of 8 and 12 years old, and identified 40 with asthma. He also identified 40 children of the same ages who were free of asthma. Each child and the family were interviewed to assess whether there might be association between certain environmental factors, such exposure to second-hand smoke, and asthma. This study is an example of",
"opts": [
"Randomized controlled trials",
"Case control study",
"Cohort study",
"Cross sectional study"
]
},
{
"n": 26,
"stem": "Which one of them is NOT used as a criterion in priority setting of health problems in the community?",
"opts": [
"Severity",
"Magnitude",
"Money",
"Concern"
]
},
{
"n": 27,
"stem": "A hypertensive patient reported to the diabetic clinic in JDWNRH for a routine check-up. The health worker found out that he weighed 82 kg with a height of 6 feet. Calculate his BMI?",
"opts": [
"20.5",
"22.5",
"24.5",
"26.5"
]
},
{
"n": 28,
"stem": "The 4 by 4 table of a Logical framework for project execution contains",
"opts": [
"Outcome in the last column",
"Inputs in in the last column",
"Verification means in the last column",
"Assumptions in the last column"
]
},
{
"n": 29,
"stem": "Active surveillance involves",
"opts": [
"Sampling of clinically normal samples",
"Sampling of clinically affected cases",
"Sampling of clinically normal samples & clinically affected cases",
"Sampling in sentinel sites only."
]
},
{
"n": 30,
"stem": "In Rheumatic fever, the causative organism is:",
"opts": [
"Group A Beta - Haemolytic Streptococcus",
"Group B Beta - Haemolytic Streptococcus",
"Group A Beta - Haemolytic Staphylococcus",
"Group B Beta - Haemolytic Staphylococcus"
]
}
]"""

KEY = {
    1: ("c", "The Declaration of Helsinki (World Medical Association, 1964) sets ethical principles for medical research on human subjects."),
    2: ("b", "Case-control studies are analytical; case reports/ studies, case series and cross-sectional studies are descriptive."),
    3: ("d", "Radon and smoking together give a risk greater than the sum of the separate risks: synergism."),
    6: ("c", "Mesothelioma (of the pleura or peritoneum) is caused mainly by long-term exposure to asbestos fibres."),
    8: ("c", "Pie charts, bar charts, line graphs and histograms are all used to present epidemiological data, each for its kind of data."),
    9: ("b", "With fertility below replacement (TFR 1.9 in 2017), Bhutan's pyramid has a narrowing base and a bulge in the young adult ages."),
    11: ("d", "Myocardial infarction is a non-communicable condition and is not a notifiable disease; diarrhoea, malaria and dengue are."),
    12: ("c", "In a double-blind study neither the participants nor the observers know the group allocation, avoiding observer and subject bias."),
    13: ("a", "Voluntary (self-selected) sampling is a non-probability method; cluster, multistage and stratified sampling are probability methods."),
    17: ("a", "Process evaluation looks at inputs, activities and outputs (how the programme is implemented)."),
    18: ("b", "A Gantt chart shows activities against time and is used to plan and manage a project."),
    20: ("b", "How a patient felt about the care is a qualitative (descriptive) measure; the others can be counted or measured."),
    21: ("c", "5S: sort, set in order, shine, standardise, sustain."),
    24: ("c", "Bias is a systematic error that distorts estimates of effect or association (unlike random error)."),
    25: ("b", "Children with asthma (cases) and without asthma (controls) are compared for past exposures: a case-control study."),
    27: ("c", "6 feet = 1.83 m; BMI = 82 / 1.83 squared = 82 / 3.34 = about 24.5 kg/m2."),
    28: ("d", "The four columns of a logframe are narrative summary, indicators, means of verification and assumptions (last)."),
    30: ("a", "Rheumatic fever follows throat infection with group A beta-haemolytic Streptococcus (S. pyogenes)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The Sendai Framework for Disaster Risk Reduction, the global agreement that followed the Hyogo Framework for Action, covers the period",
            ["2005-2015", "2015-2030", "2016-2030", "2020-2035"], "b",
            "The Sendai Framework (adopted in Sendai, Japan, in March 2015) runs from 2015 to 2030 and replaced the Hyogo Framework (2005-2015)."),
    new_mcq(2, T, "The World Health Report 2008 'Primary Health Care - Now More Than Ever' grouped the reforms needed to renew primary health care into four sets. Which of the following is one of them?",
            ["Universal coverage reforms", "Hospital privatisation reforms", "Pharmaceutical patent reforms", "Medical tourism reforms"], "a",
            "The four sets are universal coverage reforms, service delivery reforms, public policy reforms and leadership reforms."),
    new_mcq(3, T, "In which year did the World Health Assembly officially declare that smallpox had been eradicated?",
            ["1977", "1978", "1980", "1982"], "c",
            "The last natural case was in Somalia in 1977; eradication was certified in December 1979 and declared by the WHA in May 1980."),
    new_mcq(4, T, "During an outbreak, 80 people fell ill with a disease and 4 of them died of it. What is the case fatality rate?",
            ["4%", "5%", "20%", "0.5%"], "b",
            "Case fatality rate = deaths from the disease / number of cases x 100 = 4 / 80 x 100 = 5%."),
    new_mcq(5, T, "A short statement of why an organisation exists, what it does and for whom is called its",
            ["Vision", "Mission", "Indicator", "Assumption"], "b",
            "The mission states the organisation's purpose and core work; the vision describes the future it hopes for."),
    new_mcq(6, T, "The Basel Convention, one of the multilateral environmental agreements on chemicals and wastes, deals with",
            ["Persistent organic pollutants", "Prior informed consent for trade in hazardous chemicals", "Control of transboundary movements of hazardous wastes and their disposal", "Mercury and mercury compounds"], "c",
            "Basel - hazardous wastes; Stockholm - persistent organic pollutants; Rotterdam - prior informed consent; Minamata - mercury."),
    new_mcq(7, T, "The first rapid test used to screen a person for HIV (the first test in the national testing algorithm) should above all have a very high",
            ["Sensitivity", "Specificity", "Cost", "Turnaround time"], "a",
            "A highly sensitive first test misses very few infections; reactive results are then confirmed with highly specific tests."),
    new_mcq(8, T, "Blood group (A, B, AB, O) recorded for each patient is an example of",
            ["Ordinal data", "Nominal data", "Interval data", "Ratio data"], "b",
            "Blood groups are categories with no natural order: nominal (categorical) data."),
    new_mcq(9, T, "PM10, used in ambient air quality standards, refers to particulate matter with an aerodynamic diameter of",
            ["10 micrometres or less", "10 nanometres or less", "100 micrometres or less", "1 millimetre or less"], "a",
            "PM10 = inhalable particles 10 micrometres or smaller; PM2.5 = fine particles 2.5 micrometres or smaller."),
    new_mcq(10, T, "Which of the following is the typical breeding place of Aedes aegypti, the main vector of dengue?",
            ["Clean water collected in containers, discarded tyres and flower vases around houses", "Slow-flowing clean streams and paddy fields", "Polluted drains and cess pits", "Large brackish-water lagoons"], "a",
            "Aedes aegypti breeds in clean water in man-made containers near homes; Anopheles prefers clean natural water, Culex polluted water."),
    new_mcq(11, T, "In the Hanlon method (basic priority rating system) for setting priorities among community health problems, the main components are",
            ["Size of the problem, seriousness of the problem and effectiveness of the intervention", "Age, sex and place of residence", "Sensitivity, specificity and predictive value", "Time, place and person"], "a",
            "BPR = (A + 2B) x C, where A = size, B = seriousness and C = effectiveness of the intervention, followed by the PEARL test."),
    new_mcq(12, T, "Which of the following is an example of active surveillance?",
            ["Health workers visit households regularly to look for people with fever", "Hospitals send routine weekly reports of notifiable diseases", "A laboratory reports a positive result when it happens to find one", "Patients come to the clinic on their own"], "a",
            "In active surveillance the health system goes out to search for cases; in passive surveillance it waits for routine reports."),
    saq(1, T, """Answer the following questions on health, global health and the eradication of smallpox.
a) Define health, public health and global health. (1 mark)
b) What are some examples of global health issues? (1 mark)
c) What are the Sustainable Development Goals and how do they relate to health? (1 mark)
d) What were some of the keys to the eradication of smallpox? What lessons does the smallpox eradication programme suggest for other public health programmes? (2 marks)""",
        [("a) Health (WHO): complete physical, mental and social well-being, not merely absence of disease or infirmity; public health: science and art of preventing disease, prolonging life and promoting health through organised efforts of society (Winslow); global health: health issues and solutions that cross national borders, aiming at health equity for all people worldwide", 1),
         ("b) Any relevant: pandemics/ emerging infections (COVID-19, influenza), HIV, TB, malaria, AMR, NCDs, maternal and child mortality, malnutrition, climate change, tobacco, mental health, health inequity, health workforce shortage", 1),
         ("c) 17 global goals (2015-2030) adopted by UN member states; SDG 3 'ensure healthy lives and promote well-being for all at all ages' (MMR, U5MR, AIDS/TB/malaria, NCDs, UHC); health also linked to other goals - poverty, hunger, education, gender, water and sanitation, climate", 1),
         ("d) Keys: effective, heat-stable freeze-dried vaccine, bifurcated needle, one dose, no animal reservoir, no carriers, visible rash for easy case finding; surveillance-containment (ring vaccination); global commitment, WHO leadership, funding, community involvement. Lessons: political commitment and coordination, strong surveillance, targeted strategies, community participation, adequate resources, choose diseases that are biologically eradicable", 2)],
        """a) Health (WHO, 1948) is a state of complete physical, mental and social well-being and not merely the absence of disease or infirmity. Public health is the science and art of preventing disease, prolonging life and promoting health through the organised efforts and informed choices of society, organisations, communities and individuals (Winslow). Global health is the area of study, research and practice that gives priority to improving health and achieving health equity for all people worldwide, focusing on health issues, determinants and solutions that cross national borders and need cooperation between countries.
b) Examples: pandemics and emerging infections (COVID-19, pandemic influenza), HIV/AIDS, tuberculosis and malaria, antimicrobial resistance, the rise of non-communicable diseases, maternal and child deaths, malnutrition, the health effects of climate change, tobacco use, mental health, migration and health, and inequity in access to health care and health workers.
c) The Sustainable Development Goals are 17 global goals with 169 targets, adopted by the UN member states in 2015 for 2030, to end poverty, protect the planet and ensure prosperity for all. SDG 3 is the health goal - 'ensure healthy lives and promote well-being for all at all ages' - with targets on maternal and child mortality, AIDS, TB, malaria, NCDs and mental health, road injuries, reproductive health and universal health coverage. Health is also linked to the other goals: poverty (1), hunger and nutrition (2), education (4), gender equality (5), water and sanitation (6), clean energy and air (7), cities (11) and climate action (13).
d) Keys to eradication: smallpox infected only humans (no animal reservoir) and had no carrier state; infection gave lasting immunity; the rash made cases easy to recognise; there was a safe, effective, cheap, heat-stable freeze-dried vaccine given with the simple bifurcated needle; the strategy changed from mass vaccination to surveillance and containment (finding cases and ring vaccination of contacts); and there was strong WHO leadership, international cooperation (including between rival countries), funding and committed local health workers and communities. Lessons for other programmes: choose diseases that can biologically be eradicated, secure political commitment and long-term funding, build strong surveillance and data use, adapt strategies to local conditions, involve communities, coordinate partners, and use simple, appropriate technology."""),
    saq(2, T, """Answer the following questions on measuring the health of a population.
a) If you could only pick one indicator to describe the health status of Bhutan, which indicator would you use and why? (1 mark)
b) Why is it valuable to have composite indicators like DALYs to measure the burden of disease? (1 mark)
c) As countries develop economically, what are the most important changes that occur in their burden of disease? Why do these changes occur? (2 marks)
d) In Bhutan, what population groups have the worst health status and why? (1 mark)""",
        [("a) One justified choice, e.g. infant mortality rate (sensitive to living standards, MCH care, nutrition, sanitation - a summary of development) or life expectancy at birth / under-five mortality rate; reason given", 1),
         ("b) DALY combines premature death (YLL) and disability (YLD) in one measure: compares diseases and countries, shows burden of non-fatal conditions (mental illness), helps set priorities and allocate resources, cost-effectiveness", 1),
         ("c) Epidemiological (health) transition: from communicable, maternal, perinatal and nutritional diseases to NCDs (CVD, diabetes, cancers, mental illness) and injuries; double burden. Why: better sanitation, nutrition, vaccination and care reduce infections and child deaths; ageing (demographic transition, lower fertility); urbanisation and lifestyle change - tobacco, alcohol, unhealthy diet, inactivity, obesity; road traffic", 2),
         ("d) Reasoned answer, e.g. poor rural and remote/ highland communities, the elderly, people with disabilities, women and children in poor households, urban poor, migrant workers, monastic children - due to poverty, distance/ terrain and access, low education, poor WASH and nutrition", 1)],
        """a) A good single indicator is the infant mortality rate (or the under-five mortality rate). It is sensitive to almost everything that affects health - maternal health, antenatal and delivery care, nutrition, immunisation, safe water and sanitation, education and income - so it summarises both the health of the population and the performance of the health system, it is widely available and it can be compared with other countries and over time. (Life expectancy at birth is also acceptable, as it summarises mortality at all ages.)
b) Composite indicators such as disability-adjusted life years combine years of life lost through premature death (YLL) and years lived with disability (YLD) in one number. This lets us compare very different conditions (e.g. depression and road injuries) and countries on one scale, shows the burden of conditions that disable but rarely kill, helps set priorities and allocate scarce resources, and supports cost-effectiveness analysis (cost per DALY averted).
c) Countries go through the epidemiological (health) transition: the burden shifts from communicable diseases, maternal and perinatal conditions and undernutrition towards non-communicable diseases (cardiovascular disease, diabetes, cancers, chronic respiratory disease, mental disorders) and injuries, often with a 'double burden' during the change. Reasons: better income, nutrition, safe water, sanitation, vaccination and health care reduce infections and child deaths; falling fertility and longer life expectancy make the population older (demographic transition), and NCDs are diseases of older age; urbanisation and lifestyle change bring tobacco and alcohol use, unhealthy diets, physical inactivity and obesity; more vehicles increase road traffic injuries.
d) In Bhutan the groups with the worst health status are generally poor rural households in remote and highland areas (long walking distances to health facilities, difficult terrain, poor WASH and nutrition, lower education), the elderly living alone, people with disabilities, children and women in poor households (undernutrition, anaemia), and vulnerable groups such as migrant workers, the urban poor and children in monastic institutions with poor living conditions. The reasons are poverty, geographical barriers to access, low health literacy and poorer living conditions (social determinants of health)."""),
    saq(3, T, """Answer the following questions on health systems and health behaviour.
a) What is a health system? Describe its functions. What are the building blocks of a health system? (2 marks)
b) What is the relationship between a country's expenditure on health as a share of national income and its health status? (1 mark)
c) What is the difference between 'disease' and 'illness'? (1 mark)
d) Explain in brief the 'Health Belief Model'. (1 mark)""",
        [("a) Health system: all organisations, people and actions whose primary intent is to promote, restore or maintain health (WHO). Functions: service provision, resource generation, financing, stewardship (goals: health, responsiveness, fair financing). Six building blocks: service delivery; health workforce; health information; access to essential medicines, vaccines and technologies; financing; leadership/ governance", 2),
         ("b) Generally higher health spending (% GDP) is associated with better health, but with diminishing returns; not a simple relationship - how money is spent (PHC, equity, efficiency) and social determinants matter (e.g. low-spending countries with good outcomes, high spenders such as the USA with poorer outcomes)", 1),
         ("c) Disease: objective, biological/ pathological abnormality diagnosed by health professionals; illness: the person's subjective experience of being unwell (symptoms, suffering), shaped by culture; one can occur without the other", 1),
         ("d) HBM: health behaviour depends on perceived susceptibility, perceived severity, perceived benefits and perceived barriers, with cues to action and self-efficacy; e.g. a person gets screened if they feel at risk and believe benefits outweigh barriers", 1)],
        """a) A health system consists of all the organisations, people, institutions and actions whose primary intent is to promote, restore or maintain health (WHO, 2000/2007). Its functions are: delivering health services (personal and population-based), generating resources (training health workers, producing medicines and facilities), financing (raising, pooling and purchasing), and stewardship (oversight, policy and regulation) - to achieve better health, responsiveness to people's expectations and fair financing with protection from financial risk. WHO's six building blocks are: (1) service delivery, (2) health workforce, (3) health information systems, (4) access to essential medicines, vaccines and technologies, (5) health financing, and (6) leadership and governance.
b) In general, countries that spend a larger share of national income (GDP) on health tend to have better health status (longer life expectancy, lower child mortality), but the relationship flattens at higher spending (diminishing returns) and is not simple. How the money is spent matters - investment in primary health care, prevention and equity gives more health than spending on expensive hospital care - and health also depends on education, income, water and sanitation. So some low-spending countries (e.g. Sri Lanka, Bhutan) achieve good outcomes, while a high spender such as the USA has poorer outcomes than countries that spend less.
c) Disease is an objective, biological or pathological abnormality of the body's structure or function that a health professional can diagnose (e.g. hypertension found on measurement). Illness is the person's subjective experience of feeling unwell - their symptoms, suffering and how they and their culture understand it. A person can have a disease without feeling ill (early hypertension, cancer), or feel ill with no disease found.
d) The Health Belief Model explains health behaviour by a person's beliefs: a person is likely to take a health action (e.g. get screened, use a bed net, get vaccinated) if they believe they are susceptible to the condition (perceived susceptibility), that it is serious (perceived severity), that the action will help (perceived benefits) and that the obstacles are small (perceived barriers); cues to action (a reminder, a friend's illness, a campaign) and self-efficacy (confidence to act) trigger the behaviour."""),
    saq(4, T, """Answer the following questions on environmental health, women's health, infectious diseases and partners for health in Bhutan.
a) Define environmental health. Give some examples of key environmental health issues. (2 marks)
b) What are some of the most cost-effective investments that should be made to improve the health of women in Bhutan? (1 mark)
c) Give one example each of an emerging infectious disease, a re-emerging infectious disease and antimicrobial resistance by disease. (1 mark)
d) Of the many key actors for health in Bhutan, what are the main functions of WHO, UNICEF, UNFPA and UNAIDS? (1 mark)""",
        [("a) Environmental health: aspects of human health and disease determined by physical, chemical, biological and social factors in the environment, and the assessment and control of those factors (WHO). Examples: safe water and sanitation, solid/ medical waste, indoor and outdoor air pollution, food safety, vector control, housing, occupational health, chemicals/ pesticides, noise, climate change, disasters", 2),
         ("b) Any relevant: family planning, antenatal care, skilled birth attendance and emergency obstetric care, postnatal care, iron-folic acid and nutrition, HPV vaccination and cervical cancer screening, breast cancer awareness, girls' education, prevention of gender-based violence, NCD screening", 1),
         ("c) Emerging: COVID-19/ H5N1/ Nipah/ Zika; re-emerging: dengue, TB, measles, cholera, malaria in some areas; AMR: MDR-TB (or MRSA, drug-resistant gonorrhoea, artemisinin-resistant malaria, ESBL Klebsiella)", 1),
         ("d) WHO: technical guidance, norms and standards, policy support, health security/ IHR, disease programmes; UNICEF: child health, immunisation/ vaccine supply, nutrition, WASH, child protection, education; UNFPA: reproductive health, family planning, maternal health, population data/ census, youth, gender; UNAIDS: coordinating the HIV response, advocacy, strategic information, community/ key population support", 1)],
        """a) Environmental health comprises those aspects of human health, including quality of life, that are determined by physical, chemical, biological, social and psychosocial factors in the environment, and the practice of assessing, correcting, controlling and preventing those factors (WHO). Key issues: safe drinking water and sanitation, solid waste and medical waste management, indoor air pollution from wood stoves and outdoor air pollution (dust, vehicles, forest fires), food safety, vector-borne diseases (dengue, malaria), housing and crowding, occupational hazards, chemicals and pesticides, noise, climate change, and natural disasters such as floods, landslides and earthquakes.
b) Cost-effective investments for women's health: family planning services; at least the recommended antenatal care visits with iron-folic acid supplements and screening; skilled birth attendance in health facilities with emergency obstetric and newborn care and blood availability; postnatal care; HPV vaccination of girls and cervical cancer screening; breast cancer awareness and early detection; nutrition and anaemia control; girls' education and women's empowerment; prevention and response to gender-based violence; and screening for NCDs such as hypertension and diabetes.
c) Emerging: COVID-19 (also avian influenza H5N1, Nipah, Zika). Re-emerging: dengue (also tuberculosis, measles, cholera). Antimicrobial resistance: multidrug-resistant tuberculosis (also MRSA, drug-resistant gonorrhoea, ESBL-producing Klebsiella).
d) WHO gives technical leadership, norms and standards, guidelines and policy advice to the Ministry of Health, supports disease control and health security under the IHR, and helps strengthen the health system. UNICEF supports child survival and development - immunisation and vaccine supply, maternal and child health, nutrition, water, sanitation and hygiene, education and child protection. UNFPA supports sexual and reproductive health - family planning, maternal health, adolescents and youth, gender, and population data such as the census. UNAIDS coordinates the national and UN response to HIV, provides advocacy, strategic information and technical support, and promotes rights and services for people living with HIV and key populations."""),
]

C1 = """Case I: Prevalence of Thiamine and Cobalamin Deficiency in Boarding School Children from Districts of Bhutan with History of Peripheral Neuropathy Outbreaks
Between 1998 and 2012 there had been a total of 14 peripheral neuropathy (PN) outbreaks and the majority of these outbreaks, including the last 7 outbreaks, had been reported from among the boarding school children of seven districts in Bhutan. The first mortality as a result of a PN outbreak occurred in December 2011 in Orong Higher Secondary School. Two school children died and 34 more were admitted at Samdrup Jongkhar district hospital. The deaths of the two schoolchildren were reported to be caused by beriberi, which is a deficiency disease of thiamine. This was based on the sick students' response to thiamine treatment, inadequate micronutrients including thiamine and cobalamin in the school menu, and a lab test which showed a borderline thiamine level despite being supplemented with the vitamin. Based on the investigation reports, the neuropathies were suspected to be caused by nutritional deficiencies, the most likely being thiamine deficiency. Cobalamin deficiency was also suspected to be highly prevalent in these schoolchildren owing to their poor dietary intake of animal-source proteins. Therefore, this study was conducted with the aim of generating evidence on the status of thiamine and cobalamin deficiencies in boarding schoolchildren from districts of Bhutan with a previous history of PN outbreaks.
In order to ascertain the variation in the whole-blood concentration of thiamine throughout the school academic year, data were collected in four study periods (SP). SP1 and SP3 corresponded to the time when the schoolchildren had just joined the school at the start of the academic year and after the short summer break respectively. The blood nutrient levels in these two study periods were indicative of the adequacy of nutrient intakes at home. SP2 was the period that represented the first half of the school academic year while SP4 represented the second half. The blood nutrient levels in SP2 and SP4 were indicative of the adequacy of nutrient intakes while in school. Whole-blood thiamine was assessed in all four study periods while serum cobalamin was assessed only in the fourth study period. Dietary intake of nutrients was determined in all the study periods as below (Req. = requirement).

Thiamine - deficiency: SP1 50.58%, SP2 90.13%, SP3 91.8%, SP4 79.82%
Thiamine - dietary intake (mg; Req. 0.9): SP1 0.77, SP2 0.65, SP3 0.71, SP4 0.57
Cobalamin - deficiency: SP4 64.7% (not measured in SP1-SP3)
Cobalamin - dietary intake (µg; Req. 0.9): SP1 0.61, SP2 0.11, SP3 0.42, SP4 0.07"""

C2 = """Case II: Needs assessment of monastic institutions (WASH, protection and disaster risk management)
You are working in Bumthang district as an assistant district health officer. As a trained public health professional, you have observed that the health, hygiene and sanitation status, and disaster preparedness, in the monastic institutions in Bumthang are deplorable. Since then, you have always aspired to improve the health status and disaster preparedness of monks/nuns through a targeted intervention programme. However, before you start any public health intervention, you want to collect data from the monastic institutions to substantiate your claim. As always, there are not adequate funds from the government to support your ideas. Coincidentally, in a recent Kuensel advertisement you noticed that an NGO working in Bhutan is willing to fund an assessment study of the monastic institutions with the following terms and conditions.

Terms of Reference for the assignment (TOR)
A. Background
Bhutan Health Partners - a not-for-profit organisation - in collaboration with the Department of Disaster Management, Ministry of Home and Cultural Affairs, the Ministry of Health and the Ministry of Education, with support from ECHO, has been implementing consecutive disaster risk reduction and preparedness projects in Bhutan, especially for the education sector. With the development and endorsement of the Ministry of Education's Disaster Management and Contingency Plan in 2016 and with sustained efforts at school level, all schools and Early Childhood Care and Development (ECCD) centres have functional and trained personnel. However, within this scenario, monastic schools and institutions remain a vulnerable section in need of urgent risk reduction and increased disaster preparedness.
The monastic schooling system is categorised into primary, secondary and tertiary college. Currently there are 200 registered monastic schools and 3 nunneries (there are 30 nunneries across the country) in the country, housing over 12,000 novices in the monastic schools, with 1.5% being 6-12-year-old children.
Monastic schools and institutions often serve as a refuge for poor, disabled and very young children. They often live in unhygienic conditions due to inadequate WASH facilities and practices, and in old, vulnerable traditional structures located in remote and usually inaccessible areas.
Within this context, under the 3rd round of the ECHO project, in collaboration with the Ministry of Education, Dratshang Lhentshog and the Department of Disaster Management, Bhutan Health Partners developed and implemented a pilot disaster risk management and capacity-building programme in 4 monastic schools in 2016. In the pilot programme, in addition to the development of a DRM programme, appropriate teaching and learning/awareness materials were developed for monastic schools in the form of stories and posters in Dzongkha and English.
B. Purpose of the needs assessment
The purpose of the situation analysis/needs assessment study in the monastic institutions is to acquire a better understanding of the needs of the monastic schools in terms of WASH, protection and disaster risk management. The study should provide recommendations to inform the formulation of a comprehensive 'resilience'-focused programme for monastic schools and institutions.
C. Scope of the study
The study will be conducted in two pilot Dzongkhags, Bumthang and Paro, and cover all government and privately owned monastic institutions and schools, including nunneries, in the two Dzongkhags. The study should provide, but not be limited to, the following data/information:
1) Information on existing policies related to the governing of monastic schools and institutions.
2) General information in the 2 pilot districts: number of monastic institutions and schools, including nunneries (government and private); number of monks and nuns (by age, per institution/school); number of children with disabilities (by sex, age and impairment); number of orphaned children, children with single parents and children from broken families (by sex and age); number of children with any health condition (by sex, age and condition).
3) Disaster risk management: accessibility/location of the school/institution; availability or lack of communication; history of impact from natural hazards; existing DRM capacities or gaps (disaster management plans, fire extinguishers, water reservoirs, trained teachers/students, open grounds, etc.); information on structures (age, type of building, vulnerabilities observed, use of engineered designs, whether building standards were followed); level of awareness of risk reduction and protective actions, and perceptions of hazard, risk and preparedness.
4) Protection: number of schools/institutes with a child protection focal person; disciplinary issues and the process of dealing with them; system of taking care of younger children; perceptions of various forms of abuse (physical, emotional, sexual, bullying, corporal punishment) and the process of dealing with them; level of awareness of child protection requirements and services.
5) WASH, health and nutrition: number of schools with access to safe drinking water; number with access to proper toilets and washrooms; level of hygiene in hostels; number of children in each room; availability of WASH materials (soap, toothbrush, toothpaste, sanitary pads); availability of clothing, including undergarments; access to medical care; availability of food/nutrition requirements.
6) Challenges and expectations: challenges faced by monastic institutions/schools in ensuring children are safe, protected, healthy and learning; expectations to improve the overall well-being of children and teachers.
7) Conclusions and recommendations: identify the main gaps in the focus areas; provide recommendations and priority activities to meet the gaps; identify any knowledge/information gaps and additional research requirements.
D. Duration of assignment: 40 working days between October and November 2018.
E. Remuneration: the Bhutan Health Partners Country Office will pay the consultant a reasonable amount as consultancy charges, in line with Bhutan Health Partners' hiring policy.
F. Tax: Bhutan Health Partners will deduct 5% tax at source (TDS) as per the Income Tax Act of the Kingdom of Bhutan.
Against this backdrop of the TOR for the consultancy assignment, answer the following questions."""

def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. Discuss, interpret and infer the results of this study.", 10,
       [("Thiamine: deficiency high in all periods - 50.6% at school entry (home), rising to about 90% in SP2 and 91.8% in SP3, 79.8% in SP4; intake below the 0.9 mg requirement in every period, lowest in school (0.65, 0.57)", 3),
        ("Cobalamin: intake far below requirement, especially in school (0.11 and 0.07 µg, under 10%); 64.7% deficient in SP4 - poor animal-source food in school menus", 2),
        ("Interpretation: school diet (polished/ washed rice, little meat/ eggs/ dairy, cooking losses) worsens status; short summer break not enough to replete (SP3 still high); home diets also inadequate; SP4 lower deficiency despite low intake - possibly supplementation/ other factors", 3),
        ("Inference: supports thiamine (and B12) deficiency as the likely cause of PN outbreaks; widespread public health problem needing urgent action; limitations - observational, dietary recall error, B12 measured once, no causal proof", 2)],
       """Thiamine: deficiency was already common when children arrived from home (SP1, 50.6%) and rose sharply during the first half of the school year (SP2, 90.1%). It stayed very high after the short summer break (SP3, 91.8%), showing that a short time at home was not enough to restore thiamine stores, and was still about 80% in the second half of the year (SP4). Dietary thiamine intake was below the requirement of 0.9 mg in every period and lowest in school (0.65 mg in SP2 and 0.57 mg in SP4, about two-thirds of the requirement). Cobalamin: intake was far below the requirement of 0.9 µg in all periods, and extremely low in school (0.11 and 0.07 µg - under 10% of the requirement); 64.7% of children were cobalamin-deficient in SP4. This fits a school diet based mainly on polished, washed rice with little meat, fish, eggs or dairy, and thiamine losses in washing and cooking.
Interpretation: thiamine and cobalamin deficiency are a serious, widespread public health problem among boarding schoolchildren in these districts; school meals are the main problem (status worsens in school), but diets at home are also inadequate. The slightly lower thiamine deficiency in SP4 despite the lowest intake may reflect supplementation given after outbreaks, other foods eaten, or differences between the samples - the data alone cannot explain it.
Inference: the findings support the hypothesis that the peripheral neuropathy outbreaks were caused by nutritional deficiency, mainly thiamine (beriberi) with cobalamin deficiency adding to the neuropathy. Limitations: the design is observational, so it shows association but not proof of cause; dietary intake estimates may be inaccurate; cobalamin was measured only in SP4; cut-offs for deficiency and the requirement used should be stated. Nevertheless the evidence is strong enough to act."""),
    it("2. Based on the findings of the study, what recommendations would you offer to the ministries and school management for the benefit of the students of boarding schools in Bhutan?", 5,
       [("Improve school menus/ stipend: include pulses, whole grains/ parboiled or fortified rice, animal-source foods (eggs, meat, fish, milk/ dairy); proper rice washing and cooking to reduce thiamine loss", 2),
        ("Fortification and supplementation: fortified rice/ flour, B-complex/ thiamine and B12 supplementation especially in high-risk schools; deworming", 1),
        ("Capacity and monitoring: train cooks, matrons and school health coordinators; school nutrition guidelines, kitchen gardens, regular surveillance of PN/ beriberi signs, early treatment, periodic nutrition surveys; multisectoral coordination MoH-MoE-MoAF", 2)],
       """To the Ministries of Education, Health and Agriculture and to school management: (1) revise the school feeding menu and stipend so that meals are balanced - include pulses (dal), whole or parboiled rice or other cereals, and animal-source foods such as eggs, meat, fish, milk and cheese several times a week; (2) reduce losses of thiamine by avoiding repeated washing of rice and discarding of cooking water, and by proper storage and cooking; (3) introduce fortified rice or flour and, in high-risk schools, routine thiamine/vitamin B-complex and B12 supplementation; (4) train cooks, matrons, teachers and school health coordinators in nutrition and early recognition of beriberi and neuropathy, with prompt referral and thiamine treatment; (5) promote school agriculture and kitchen gardens; (6) set national school nutrition guidelines with monitoring and periodic biochemical and dietary surveys, and include PN/beriberi in surveillance; (7) educate parents so that diets at home and during breaks also improve; (8) ensure multisectoral coordination and adequate budget."""),
    it("""3. In most health studies, the sample size determination formula developed by S. Lemeshow and S.K. Lwanga is widely used. Illustrate the formula for calculating the sample size.
In one such study, a confidence level of 95% was decided, with a margin of error of 0.05 and a standard deviation of 0.5. Further, a drop-out/refusal rate of 5% was expected in the study. Using the above formula, calculate the sample size required for the study.""", 10,
       [("Formula: n = Z squared x p(1 - p) / d squared (or Z squared x SD squared / d squared), with each symbol explained: Z = 1.96 for 95% confidence, p (or SD) = expected proportion/ variability, d = margin of error", 3),
        ("Substitution: n = 1.96 squared x 0.5 squared / 0.05 squared = 3.8416 x 0.25 / 0.0025", 2),
        ("n = 384.16, rounded up to 385", 2),
        ("Drop-out adjustment: n adjusted = n / (1 - 0.05) = 385 / 0.95 = 405 (accept 404 if n x 1.05 is used)", 3)],
       """Lemeshow and Lwanga formula for estimating a proportion (or mean) in a population: n = Z² x p(1 - p) / d² (or, with a standard deviation, n = Z² x σ² / d²), where n = required sample size, Z = standard normal value for the chosen confidence level (1.96 for 95%), p = expected proportion (p(1 - p) is the variance; 0.5 gives the largest sample when p is unknown), σ = standard deviation, and d = margin of error (absolute precision).
Calculation: n = (1.96)² x (0.5)² / (0.05)² = 3.8416 x 0.25 / 0.0025 = 0.9604 / 0.0025 = 384.16, rounded up to 385.
Adjusting for a 5% drop-out/refusal rate: n(adjusted) = n / (1 - drop-out rate) = 385 / 0.95 = 405.3, i.e. about 405 participants (using n x 1.05 gives 404 - both accepted). So about 405 children should be recruited."""),
    it("4. Describe the determinants of nutritional status.", 6,
       [("Immediate: dietary intake (quantity and quality) and disease/ infection (diarrhoea, worms, TB) - interacting", 2),
        ("Underlying: household food security, caring and feeding practices (breastfeeding, complementary feeding), health services, WASH and environment, maternal education", 2),
        ("Basic/ structural: poverty and income, education, women's status, culture/ food habits, agriculture and food prices, policies, political and economic systems; also individual factors - age, sex, physiological state (pregnancy, growth), genetics", 2)],
       """Using the UNICEF conceptual framework: (1) Immediate determinants - inadequate dietary intake (quantity and quality of energy, protein and micronutrients) and disease, especially infections (diarrhoea, worm infestation, measles, TB), which act in a vicious cycle (infection reduces appetite and absorption and increases needs). (2) Underlying determinants - household food security (availability, access and use of food), maternal and child care and feeding practices (breastfeeding, complementary feeding, hygiene, institutional meals such as school feeding), access to health services, and a healthy environment (safe water, sanitation, housing). (3) Basic determinants - poverty and income, education (especially of mothers), women's status, cultural beliefs and food habits (e.g. polished rice, food taboos), agriculture, food prices and markets, and political, economic and social policies. Individual factors also matter: age, sex, physiological state (growth, pregnancy, lactation), genetics and physical activity."""),
    it("5. What are the most important micronutrient deficiencies and what health problems do they cause?", 4,
       [("Iron - anaemia: fatigue, poor cognition/ school performance, low productivity, maternal mortality, low birth weight", 1),
        ("Iodine - goitre, cretinism, mental retardation, stillbirth/ abortion (IDD)", 1),
        ("Vitamin A - night blindness, xerophthalmia, childhood blindness, increased infection and mortality", 1),
        ("Others: zinc (diarrhoea, stunting), folate (neural tube defects, anaemia), vitamin D/ calcium (rickets), thiamine (beriberi, neuropathy), B12 (anaemia, neuropathy)", 1)],
       """Iron deficiency - the commonest: iron deficiency anaemia causing tiredness, reduced work capacity, poor concentration and learning in children, and in pregnancy maternal deaths, preterm birth and low birth weight. Iodine deficiency - iodine deficiency disorders: goitre, hypothyroidism, cretinism and intellectual impairment, stillbirth and miscarriage. Vitamin A deficiency - night blindness, xerophthalmia and keratomalacia leading to childhood blindness, and lower immunity with more severe measles and diarrhoea and higher child mortality. Other important ones: zinc (diarrhoea, pneumonia, stunting), folate (neural tube defects, megaloblastic anaemia), vitamin D and calcium (rickets, osteomalacia), thiamine (beriberi, peripheral neuropathy, Wernicke's encephalopathy) and vitamin B12 (megaloblastic anaemia, neuropathy) - the last two being relevant to this case."""),
    it("6. What is the importance of nutrition to the SDGs?", 3,
       [("SDG 2 (zero hunger) target 2.2 - end all forms of malnutrition (stunting, wasting, anaemia) by 2030", 1),
        ("Nutrition underpins SDG 3 (child/ maternal mortality, NCDs), SDG 4 (learning), SDG 1/ 8 (poverty, productivity), SDG 5 (women)", 1),
        ("Good nutrition is both an input and outcome of development - at least 12 of the 17 SDGs contain nutrition-relevant indicators; malnutrition in all forms (double burden) blocks progress", 1)],
       """Nutrition is central to the SDGs. SDG 2 (zero hunger) aims to end hunger and, under target 2.2, to end all forms of malnutrition by 2030, including stunting and wasting in children under five, and to meet the needs of adolescent girls, pregnant and lactating women and older people. Good nutrition is also a foundation for other goals: SDG 3 (lower child and maternal mortality, fewer NCDs linked to obesity and poor diets), SDG 4 (well-nourished children learn better), SDG 1 and SDG 8 (better-nourished people are more productive, breaking the poverty cycle), SDG 5 (women's nutrition and empowerment) and SDG 6 (WASH reduces infection-related malnutrition). Nutrition is therefore both a driver and an outcome of sustainable development, and the double burden of undernutrition and overweight threatens progress."""),
    it("7. What are stunting and wasting?", 2,
       [("Stunting: low height-for-age (below -2 SD of WHO standards) - chronic undernutrition/ repeated infection", 1),
        ("Wasting: low weight-for-height (below -2 SD) or low MUAC - acute undernutrition/ recent weight loss", 1)],
       """Stunting is low height (length) for age - below minus 2 standard deviations (Z-score) of the WHO Child Growth Standards median. It reflects chronic (long-term) undernutrition and repeated infections, especially in the first 1000 days, and affects growth and cognitive development. Wasting is low weight for height - below minus 2 SD of the median (or a low MUAC) - and reflects acute (recent) undernutrition or illness with rapid weight loss; severe wasting (below -3 SD) carries a high risk of death."""),
    it("8. What factors are causing the 'epidemic' of diabetes worldwide?", 3,
       [("Overweight/ obesity from unhealthy diets (energy-dense, sugary drinks, refined carbohydrates, fat) and physical inactivity/ sedentary life", 1),
        ("Urbanisation, nutrition transition, mechanisation, rising incomes; tobacco, alcohol", 1),
        ("Population ageing, better survival, genetic/ ethnic susceptibility, fetal undernutrition (thrifty phenotype), better detection/ screening", 1)],
       """The rapid worldwide rise in type 2 diabetes is driven by: (1) rising overweight and obesity caused by unhealthy diets (energy-dense processed foods, sugar-sweetened drinks, refined rice and flour, fats) and physical inactivity; (2) urbanisation, mechanisation, motorised transport and desk jobs, and the 'nutrition transition' that comes with rising incomes; (3) tobacco use and harmful alcohol use; (4) population ageing and longer survival; (5) genetic and ethnic susceptibility (South Asians develop diabetes at lower BMI) and early-life undernutrition followed by later overnutrition; and (6) better detection through screening, which also adds to the numbers recorded."""),
    it("9. What are the most important causes and risk factors for cancers in Bhutan?", 4,
       [("Common cancers: stomach (most common), cervix, liver, oesophagus, lung, breast", 1),
        ("Infections: H. pylori (stomach), hepatitis B/ C (liver), HPV (cervix)", 1),
        ("Diet: high salt (suja), smoked/ dried meat and fish, preserved foods, low fruit/ vegetables, very hot drinks", 1),
        ("Tobacco (smoking, chewing), doma (betel nut), alcohol, indoor smoke; ageing, genetics, late detection", 1)],
       """Among the most common cancers in Bhutan are stomach cancer (the most common), cancers of the cervix, liver, oesophagus and lung, and breast cancer. Important causes and risk factors: (1) chronic infections - Helicobacter pylori (stomach cancer), hepatitis B and C viruses (liver cancer), human papillomavirus (cervical cancer); (2) diet - high salt intake (salted butter tea, preserved foods), smoked and dried meat and fish, pickled foods, low intake of fresh fruit and vegetables, very hot drinks; (3) alcohol (liver and oesophageal cancer) and tobacco (smoked and chewed); (4) doma (areca nut) chewing (oral cancers); (5) indoor smoke from wood fires and outdoor air pollution; (6) ageing of the population and family history; and late presentation, which increases deaths."""),
    it("10. What are some of the health care services offered for cancer patients in Bhutan?", 3,
       [("Prevention/ early detection: HPV vaccination of girls (since 2010), cervical cancer screening (Pap smear/ VIA), H. pylori testing and treatment, health education", 1),
        ("Diagnosis and treatment at JDWNRH/ regional referral hospitals: endoscopy, imaging, pathology, surgery, chemotherapy (oncology unit); referral abroad (e.g. radiotherapy in India) at government cost", 1),
        ("Palliative care (home-based), free services, support from civil society (e.g. cancer patient support groups, accommodation for referred patients)", 1)],
       """Services for cancer in Bhutan include: prevention and early detection - HPV vaccination of girls (introduced nationally in 2010), cervical cancer screening with Pap smears and later HPV/VIA testing in health facilities and campaigns, breast awareness and clinical breast examination, endoscopy for stomach cancer and H. pylori testing and treatment, and health education on tobacco, alcohol and diet. Diagnosis and treatment - endoscopy, imaging (ultrasound, CT), pathology/histology, cancer surgery and chemotherapy at the national referral hospital (JDWNRH oncology services) and regional referral hospitals. Treatment not available in the country (e.g. radiotherapy in 2018) is provided by referral to hospitals in India at government cost under the free health care policy. Palliative care, including home-based palliative care, pain relief and counselling, and support from civil society organisations for patients and their families."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Describe your understanding of the Terms of Reference for this assignment.", 5,
       [("TOR defines who commissions it, background and purpose: a needs assessment/ situation analysis of monastic institutions on WASH, protection and DRM to inform a resilience programme", 1),
        ("Scope: all government and private monastic institutions and nunneries in Bumthang and Paro; data areas - policies, general/ demographic data, DRM, protection, WASH/ health/ nutrition, challenges, recommendations", 2),
        ("Terms: 40 working days in October-November 2018; consultancy fee per hiring policy; 5% TDS; deliverables (report with gaps, recommendations, research needs); accountability to Bhutan Health Partners and partners", 2)],
       """The TOR is the document in which Bhutan Health Partners (with the Department of Disaster Management, the Ministries of Health and Education and Dratshang Lhentshog, funded by ECHO) sets out what the consultant must do, why, how far and under what conditions. Background: schools and ECCD centres now have disaster plans and trained staff, but monastic schools (200 schools, over 12,000 novices, many very young, poor or disabled, living in old structures with poor WASH) remain vulnerable. Purpose: a situation analysis/needs assessment of WASH, child protection and disaster risk management in monastic institutions, to inform a comprehensive resilience programme. Scope: all government and private monastic schools, institutions and nunneries in Bumthang and Paro, collecting information on policies; numbers of institutions, monks and nuns and vulnerable children; DRM capacities, buildings and awareness; protection systems; WASH, health and nutrition; challenges and expectations; and ending with gaps, recommendations and research needs. Terms: 40 working days in October-November 2018, a fee in line with the organisation's hiring policy, and 5% tax deducted at source. The consultant is accountable for delivering a sound methodology, the data and a final report with recommendations within this time and budget."""),
    it("2. Write a brief project proposal to the funding agency for their support. The proposal should contain both a technical and a financial proposal with an adequate cost breakdown for the project. What methodologies would you adopt to collect information from the monastic schools in Bumthang Dzongkhag?", 20,
       [("Technical proposal structure: title, background/ problem statement, justification, objectives (general and specific, linked to TOR areas), scope, expected outputs/ deliverables, team and experience", 5),
        ("Methodology: mixed methods - desk review of policies; census of all monastic institutions in Bumthang; structured questionnaire for heads/ institutions; observation checklists for WASH, hostels, kitchens and buildings (structural/ DRM); KIIs with lopons, Dratshang, dzongkhag health/ disaster officials; FGDs with monks/ nuns (age-appropriate); child protection perception tool", 6),
        ("Ethics and quality: approval (Dratshang, REBH/ ministry), informed consent and child assent, confidentiality, child safeguarding and referral; pre-testing, trained enumerators, data validation; analysis (descriptive statistics, thematic analysis) and dissemination", 3),
        ("Financial proposal: itemised budget - consultant fees, enumerator/ research assistant fees, travel (vehicle hire, fuel), DSA/ halting, printing/ stationery, communication, validation workshop, report; contingency, 5% TDS noted; total reasonable and justified", 6)],
       """Title: Needs assessment of WASH, child protection and disaster risk management in monastic institutions of Bumthang Dzongkhag.
Technical proposal. 1. Background and problem: monastic schools house many young, poor and disabled children in old, vulnerable buildings with poor WASH; Bumthang is earthquake- and fire-prone and has many monastic institutions, but no reliable data exist to plan interventions. 2. Objectives: general - to assess needs in WASH, protection and DRM; specific - (a) review policies governing monastic institutions; (b) profile institutions, monks/nuns and vulnerable children; (c) assess DRM capacities and building vulnerability; (d) assess child protection systems and perceptions; (e) assess WASH, health and nutrition conditions; (f) identify challenges, gaps and priority recommendations. 3. Methodology: cross-sectional mixed-methods study covering all (census) government and private monastic schools, institutions and nunneries in Bumthang. Tools: desk review of policies and records; structured questionnaire for each institution (head/manager); observation checklists for water sources, toilets, washrooms, hostels, kitchens, food stores and buildings (with an engineer or DDM official for structures, fire safety and open spaces); key informant interviews with lopons, Dratshang, the dzongkhag health and disaster officers and the BHU staff; focus group discussions with monks and nuns (separate, age-appropriate, led by trained facilitators); a short survey of older students on awareness of hazards, hygiene and protection; water quality testing where possible. Ethics: permission from Dratshang Lhentshog and the dzongkhag, ethical approval as required, informed consent from adults and assent from children with guardian consent from the institution, confidentiality, child-safeguarding protocol and referral for any protection concern. Quality: pre-testing, trained enumerators, supervision and data checks. Analysis: descriptive statistics (frequencies, proportions by institution, sex and age) and thematic analysis of qualitative data. Deliverables: inception report, tools, data set, draft report, validation workshop and final report with recommendations. Team: public health lead (consultant), research assistants, engineer/DDM focal person.
Financial proposal (illustrative, Nu): consultant fee 40 days x 3,000 = 120,000; two research assistants 20 days x 1,500 x 2 = 60,000; vehicle hire and fuel 20 days x 4,000 = 80,000; daily allowance for field team 20 days x 3 x 1,000 = 60,000; printing, tools and stationery 15,000; water testing kits 20,000; communication 5,000; refreshments for FGDs 15,000; validation workshop 40,000; report printing 10,000; contingency (5%) about 21,000; total about Nu 446,000 (5% TDS deducted from fees as per the Income Tax Act). Costs are justified by the number of institutions, distances and time available."""),
    it("3. Prepare a Gantt chart to specify the project activities and timeline for completion.", 10,
       [("Correct format: activities listed in rows against time (weeks/ days) in columns, bars showing start and end", 3),
        ("Logical, complete activities: inception/ desk review, tool development and approvals, pre-test and training, field data collection, data entry/ analysis, report writing, validation, final report", 4),
        ("Realistic timing within 40 working days (October-November 2018, about 8 weeks), with sequence/ overlaps and milestones/ responsibility", 3)],
       """Gantt chart (40 working days = 8 weeks, October-November 2018; X = activity running in that week):
Activity | W1 | W2 | W3 | W4 | W5 | W6 | W7 | W8
1. Inception meeting with Bhutan Health Partners, desk review of policies | X | | | | | | |
2. Develop tools, inception report, approvals (Dratshang, dzongkhag, ethics) | X | X | | | | | |
3. Recruit and train research assistants, pre-test tools | | X | | | | | |
4. Field data collection in monastic institutions (survey, observation, KIIs, FGDs) | | | X | X | X | | |
5. Data cleaning, entry and analysis | | | | | X | X | |
6. Draft report writing | | | | | | X | X |
7. Validation workshop with stakeholders | | | | | | | X |
8. Final report and submission | | | | | | | | X
Milestones: inception report end of week 2; field work complete end of week 5; draft report end of week 7; final report end of week 8. The chart shows each activity as a bar across its weeks so that progress can be checked against the plan."""),
    it("4. What approach would you take to enhance access to better water supplies in monastic institutions, and why?", 2,
       [("Approach: participatory/ community-based WASH (involve institution, dzongkhag, rural water supply programme) - protected source, piped/ gravity supply to premises, storage tanks, water safety plan, treatment (chlorination/ filters/ boiling), rainwater harvesting, maintenance committee", 1),
        ("Why: safe adequate water prevents diarrhoea, typhoid, hepatitis A, skin and eye infections; enables hygiene, cooking and fire-fighting; ownership makes it sustainable", 1)],
       """I would use a participatory, institution- and community-based WASH approach with the dzongkhag and the rural water supply programme: protect the source, bring a piped (gravity) supply into the premises with adequate storage tanks, prepare a water safety plan with regular testing and treatment (chlorination, filters or boiling), add rainwater harvesting where useful, and form a caretaker/maintenance committee of monks with training. Why: safe and adequate water prevents water-borne diseases (diarrhoea, typhoid, hepatitis A), allows hand washing, bathing and clean kitchens (skin, eye and worm infections fall), supports fire-fighting reserves for disaster preparedness, and the involvement of the institution builds ownership so that the system is maintained."""),
    it("5. What are some of the health problems associated with indoor air pollution in the monastic institutions?", 2,
       [("Sources: wood/ biomass stoves (bukhari), butter lamps, incense, poor ventilation", 0.5),
        ("Problems: acute respiratory infections/ pneumonia, asthma, chronic bronchitis/ COPD, TB spread in crowded rooms, eye irritation/ cataract, headache, carbon monoxide poisoning, lung cancer and heart disease in the long term", 1.5)],
       """Indoor air in monastic institutions is polluted by smoke from wood stoves (bukhari) and kitchen fires, butter lamps and incense in poorly ventilated, crowded rooms. Health problems: acute respiratory infections and pneumonia (especially in young children), worsening of asthma, chronic bronchitis and COPD, easier spread of tuberculosis in crowded rooms, eye irritation and cataract, headaches, carbon monoxide poisoning from closed rooms with stoves, and in the long term lung cancer and cardiovascular disease."""),
    it("6. Why is it important to promote hand washing?", 1,
       [("Hand washing with soap at critical times breaks faecal-oral and respiratory transmission - reduces diarrhoea (about 30-40%), respiratory infections, worms, eye/ skin infections; cheap and effective", 1)],
       """Hand washing with soap and water at critical times (after using the toilet, before eating or handling food, after coughing or sneezing) removes germs and breaks the faecal-oral and respiratory transmission of disease. It is one of the cheapest and most effective interventions, reducing diarrhoeal diseases (by around a third or more), respiratory infections, worm infections and eye and skin infections - very important in crowded monastic hostels."""),
    it("7. What do you understand by the term disaster? What are the health effects of a natural disaster such as a massive earthquake?", 3,
       [("Disaster: serious disruption of the functioning of a community/ society causing widespread human, material, economic or environmental losses that exceed the community's ability to cope with its own resources", 1),
        ("Direct effects: deaths, injuries (crush, fractures, head injury), trauma needing surgery", 1),
        ("Indirect: damage to health facilities, disease outbreaks (diarrhoea from loss of water/ sanitation, ARI in shelters), malnutrition, mental health (PTSD, depression), disruption of NCD/ MCH care, exposure", 1)],
       """A disaster is a serious disruption of the functioning of a community or society, due to a hazardous event interacting with conditions of exposure, vulnerability and capacity, that causes widespread human, material, economic or environmental losses and exceeds the ability of the affected community to cope using its own resources. Health effects of a massive earthquake: immediate - deaths and injuries (crush injuries, fractures, head and spinal injuries, burns from fires), with a surge of trauma cases; damage to hospitals and loss of staff, power, water and medicines; later - outbreaks of diarrhoea and other communicable diseases from damaged water and sanitation systems and crowded shelters, respiratory infections and exposure to cold, malnutrition, interruption of care for chronic diseases, pregnancy and immunisation, and mental health problems (acute stress, PTSD, depression, anxiety)."""),
    it("8. Bhutan is very vulnerable to frequent earthquakes. As a health worker, formulate a disaster preparedness plan in order to reduce the health impacts.", 3,
       [("Plan before: hazard/ risk and vulnerability assessment (buildings, hospitals), safe hospitals/ retrofitting, health emergency plan with roles, incident command, rapid response and mass-casualty/ triage teams trained, drills", 1),
        ("Stockpile/ logistics: emergency drugs, trauma kits, blood, water, generators, communication, referral and transport, coordination with DDM, dzongkhag, armed forces, Red Cross/ De-suung", 1),
        ("Community: awareness (drop, cover, hold), first aid training, evacuation routes/ open grounds, early warning, surveillance and WASH plans, psychosocial support, post-disaster continuity of essential services", 1)],
       """Disaster preparedness plan for earthquakes (health sector): (1) Assessment - map hazards and vulnerable people and buildings, check the safety of health facilities (safe hospitals), and list resources. (2) Organisation - a written health emergency plan with an incident command system, clear roles, contact lists and coordination with the Department of Disaster Management, dzongkhag administration, armed forces, De-suung and the Red Cross. (3) Capacity - train rapid response, mass-casualty management and triage teams; first aid training for monks, teachers and communities; regular drills ('drop, cover and hold', evacuation). (4) Supplies and logistics - stockpile emergency medicines, trauma and surgical kits, blood supplies, water purification, tents, generators and communication equipment; plan ambulances, referral and helicopter evacuation. (5) Community and institutions - awareness, evacuation routes and safe open grounds, earthquake-safe construction and fixing of heavy objects. (6) Post-disaster - disease surveillance, WASH in shelters, nutrition, mental health and psychosocial support, and continuity of essential services (MCH, NCD medicines, immunisation)."""),
    it("9. Name some climate-sensitive diseases.", 2,
       [("Vector-borne: malaria, dengue, scrub typhus, Japanese encephalitis, chikungunya, kala-azar", 1),
        ("Water/ food-borne: diarrhoea, cholera, typhoid, leptospirosis; heat-related illness, respiratory (air pollution, pollen), malnutrition, injuries from floods/ landslides", 1)],
       """Vector-borne diseases: malaria, dengue, chikungunya, Japanese encephalitis, scrub typhus and leishmaniasis (kala-azar). Water- and food-borne diseases: diarrhoeal diseases, cholera, typhoid, hepatitis A and leptospirosis. Others: heat stroke and heat-related illness, respiratory diseases and asthma made worse by air pollution and pollen, malnutrition from crop failure, and injuries and deaths from floods, GLOFs and landslides."""),
    it("10. Describe the symptoms of dengue haemorrhagic fever.", 2,
       [("Dengue fever features: sudden high fever 2-7 days, severe headache, retro-orbital pain, muscle/ joint pain, rash, nausea/ vomiting", 1),
        ("Haemorrhagic/ warning signs: bleeding (petechiae, positive tourniquet test, gum/ nose bleeding, haematemesis, melaena), abdominal pain, persistent vomiting, restlessness/ lethargy, enlarged liver, plasma leakage (fluid accumulation), low platelets, rising haematocrit; shock (DSS) - cold clammy skin, weak rapid pulse, narrow pulse pressure", 1)],
       """Dengue haemorrhagic fever starts like dengue fever: sudden high fever lasting 2-7 days, severe headache, pain behind the eyes, muscle and joint pain, flushing or rash, nausea and vomiting. Around the time the fever falls, haemorrhagic features appear: petechiae and bruising, a positive tourniquet test, bleeding from the gums and nose, vomiting blood or black stools, with warning signs such as severe abdominal pain, persistent vomiting, restlessness or lethargy, an enlarged tender liver and signs of plasma leakage (fluid in the abdomen or chest), with a low platelet count (100 000/mm3 or less) and a rising haematocrit. It can progress to dengue shock syndrome - cold, clammy skin, a rapid weak pulse, narrow pulse pressure and low blood pressure."""),
])
for q in Q:
    if q["key"].startswith("C1Q"): q["image"] = "/papers/me/tech3-publichealth-2018-nutrient-table.png"
    if q["key"] == "M9": q["issues"] = ["MCQ 9: check the shape of Bhutan's 2017 age pyramid against the PHCB 2017 report (key b, narrow base with a bulge)."]
    if q["key"] == "S2": q["issues"] = ["Short answer 2 d): open answer on Bhutan's worst-off groups - check the model answer."]
    if q["key"] in ("C1Q9", "C1Q10"): q["issues"] = ["Cancer causes and services in Bhutan (as of 2018) written from general knowledge - check against current MoH information."]
    if q["key"] == "C2Q2": q["issues"] = ["Budget figures in the model answer are illustrative only."]
PATTERN = STANDARD

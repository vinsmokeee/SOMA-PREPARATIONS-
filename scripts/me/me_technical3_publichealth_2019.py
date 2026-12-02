"""ME Technical Paper III (Subject Specialisation Paper), Public Health, BCSE 2019 (13 October 2019) - real paper (PDF sent
by the founder).
Standard pattern, same as the 2025 Public Health paper (the latest), so it is ADDED to the pattern. The 2019 paper already
has the 2025 layout (30 MCQs, four 5-mark short answers, Case I or II x 50).
Repeats (already in the bank; recorded as 2019 appearances, not loaded again):
- Short answer 3 a) 'What do you mean by 90-90-90 global target...' = 2021 short answer 3 a) 'What does the target
  90-90-90 mean?'. Parts b)-e) are kept (now a)-d)) and re-marked so the question still carries 5 marks:
  b) 1, c) 1 -> 2, d) 1, e) 1.
- Case II Q2 'objective, aim, target, goal and indicator ... with example' = 2020 Case I Q9 (goals, targets, indicators,
  objectives, vision and mission, with examples).
- Case II Q11 'What do you understand by UHC? How can you measure UHC?' = 2025 short answer 4 a) (UHC and its two SDG
  indicators 3.8.1 and 3.8.2).
  Case II re-marked so it still totals 50 (and renumbered 1-10): Q1 2 -> 3, Q3 3 -> 4, Q4 7 -> 8, Q5 3 -> 4, Q6 5 -> 6,
  Q7 5 -> 6, Q8 3 -> 4, Q9 4 -> 5, Q10 4 -> 5, Q12 5 (unchanged).
Similar topics kept as different questions: MCQ 18 (surveillance EXCEPT - same opening words as 2021 MCQ but different
options: dog-bite graphs, case reports, diagnosis, report to parliament); MCQ 14 (outcome variable = dependent) beside
2024 'The dependent variable ... is the one that is'; MCQ 10 (health inequities) beside the 2023 short answer on equality
vs equity; short answer 1 (dengue: cause, transmission, treatment, reservoir, risk) beside the 2021 MCQ 'Dengue is
transmitted by'; short answer 2 (matching epidemic/ hyperendemic/ endemic/ sporadic/ pandemic) beside 2025 'define
epidemic and pandemic' and 2020 Case II Q1; Case I Q8 (IMR) beside the 2021 MCQ on the IMR definition.
Replaced by new MCQs (marked new): 3 (socio-ecological model 'also known as' upstream/ midstream - no standard source
gives one name), 5 (2017 JEE of Bhutan, technical area with least capacity - Bhutan report detail not confirmable),
13 (Bhutan health spending as % of GDP in the 11th FYP - not confirmable), 19 ('final aim' of negotiation - reach an
agreement and implement an agreement are both defensible), 20 (National Health Promotion Strategic Plan 2015-2023
priority list - not confirmable), 23 (landfill gas is about half methane and half carbon dioxide - two right options).
Facts checked on the web: MCQ 7 (12th FYP has 17 NKRAs, aligned with the SDGs - Twelfth Five Year Plan 2018-2023 Vol. I,
https://lpr.adb.org/sites/default/files/resource/768/bhutan-twelfth-five-year-plan-volume-i.pdf.pdf; option c tidied from
'corresponding to 17 SDG goals of UN' to 'aligned with the SDGs', as the NKRAs are not one-to-one with the SDGs);
MCQ 25 (DHIS2 hosts Bhutan's aggregate HMIS since 2014 - MoH Annual Health Bulletins,
https://moh.gov.bt/wp-content/uploads/2025/01/AHB_2019.pdf); Case I Q5 (schedule: BCG, OPV0 and Hep B at birth; OPV
and pentavalent at 6, 10, 14 weeks; IPV at 14 weeks; MR at 9 and 24 months; DPT booster at 24 months; PCV introduced
2019; HPV for girls - National Immunization Policy and Strategic Guidelines and Revised EPI Manual,
https://moh.gov.bt/wp-content/uploads/2025/01/Revised-EPI-Manual.pdf); Case I Q7 (national malaria guideline, ACT
artemether-lumefantrine plus primaquine -
https://moh.gov.bt/wp-content/uploads/2025/01/Revised-National-Guideline-on-Diagnosis-and-Treatment-on-Malaria-.pdf).
MCQ tidy-ups: 17 '(who had an episiotomy)' added so 'the incision' makes sense; 18 option grammar; 26 option grammar.
Flagged for the expert: Case I Q5 (the PCV doses/ ages in 2019 and later booster doses - check the EPI manual of the
time), Case I Q7 (primaquine dose/ regimen in the 2019 guideline), Case I Q8 (12th FYP IMR and U5MR targets and the
PHCB 2017 baseline values could not be confirmed on the web - the model answer leaves the figures to the examiner),
short answer 3 d) (key populations named as main drivers of Bhutan's HIV epidemic).
No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Public Health): BCSE 2019, batch 1"
GROUP_TAG = "ph2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "public-health"
ADDS_TO_PAPER = True  # 2025 is the latest Public Health paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Public Health", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Public Health"

MCQ = r"""[
{
"n": 1,
"stem": "The following are the essential elements of primary health care EXCEPT",
"opts": [
"Inform, educate, and empower people about health issues.",
"Promotion of healthy food.",
"Health policy development.",
"Provision of essential drugs."
]
},
{
"n": 2,
"stem": "All of the following are measures of central tendency, EXCEPT",
"opts": [
"Mean",
"Median",
"Mode",
"Variance"
]
},
{
"n": 3,
"stem": "The socio-ecological model of health promotion is also known as",
"opts": [
"Midstream approach",
"Downstream approach",
"Upstream approach",
"Intermediate approach"
]
},
{
"n": 4,
"stem": "Multi drug resistance tuberculosis (MDR TB) means",
"opts": [
"resistance to Pyrazinamide and Amikacin.",
"resistance to Rifampicin and Isoniazid (at least both R+INH).",
"resistance to Isoniazid and Pyrazinamide.",
"resistance to Ethambutol and Kanamycin."
]
},
{
"n": 5,
"stem": "The 2017 joint external evaluation report on IHR core capacities of the Kingdom of Bhutan indicates that, of the 19 technical areas under IHR 2005, Bhutan has developed the least core capacities in",
"opts": [
"antimicrobial resistance.",
"real-time surveillance.",
"emergency response operations.",
"chemical events."
]
},
{
"n": 6,
"stem": "A malaria case contracted locally, with strong epidemiological evidence linking it directly to a known imported case is",
"opts": [
"indigenous malaria case.",
"imported malaria case.",
"introduced malaria case.",
"induced malaria case."
]
},
{
"n": 7,
"stem": "The 12th five year plan (2018-2023) of the Royal Government of Bhutan consists of",
"opts": [
"13 National Key Result Areas.",
"15 National Key Result Areas.",
"17 National Key Result Areas (aligned with the SDGs).",
"19 National Key Result Areas."
]
},
{
"n": 8,
"stem": "ICD-10 refers to",
"opts": [
"International Statistical Classification of Diseases and Related Health Problems, 10th revision.",
"International Classification of Diseases, 2010.",
"International Code of Diseases, 2010.",
"International Code of Diseases, 10th edition."
]
},
{
"n": 9,
"stem": "In a study carried out in the hospital emergency ward, every 10th admitted patient was included in the sample. Which sampling procedure is this?",
"opts": [
"Random sampling",
"Stratified sampling",
"Convenient sampling",
"Systematic sampling"
]
},
{
"n": 10,
"stem": "Health inequities",
"opts": [
"is a concept that is same as the concept of health inequalities.",
"refer to differences in population health that are avoidable, such as the gap between the health of the richest and the health of the poorest.",
"result from genetic differences.",
"would disappear if everyone ate healthily, engaged in physical activity regularly, and consumed alcohol in moderation."
]
},
{
"n": 11,
"stem": "Which one of the following sentences is TRUE?",
"opts": [
"Under-five mortality is an indicator.",
"Under-five mortality rate is an indicator.",
"Under-five mortality is lower than infant mortality.",
"The emergency threshold for under-five mortality is 1 death per 10,000 per day."
]
},
{
"n": 12,
"stem": "What is true for descriptive statistics?",
"opts": [
"Hypothesis testing",
"Calculation of p-value",
"Organization & displaying of data",
"Drawing inferences for population"
]
},
{
"n": 13,
"stem": "The percentage of GDP spending on healthcare in Bhutan in the 11th five year plan was",
"opts": [
"3-4%",
"5-6%",
"7-8%",
"9-10%"
]
},
{
"n": 14,
"stem": "The outcome that the investigator is interested in understanding, explaining, or predicting is described as",
"opts": [
"Situational variable",
"Dependent variable",
"Independent variable",
"Extraneous variable"
]
},
{
"n": 15,
"stem": "Project monitoring is sometimes referred to as",
"opts": [
"Evaluation",
"Impact evaluation",
"Process evaluation",
"Performance evaluation"
]
},
{
"n": 16,
"stem": "Which research paradigm is least concerned about generalizing its findings?",
"opts": [
"Quantitative Research",
"Qualitative Research",
"Experimental Research",
"Mixed Research"
]
},
{
"n": 17,
"stem": "A postpartum primipara (who had an episiotomy) asks the nurse, “When can we have sexual intercourse again?” Which of the following would be the nurse’s best response?",
"opts": [
"“Anytime you both want to.”",
"“As soon as you choose a contraceptive method.”",
"“When the discharge has stopped and the incision is healed.”",
"“After your 6 weeks examination.”"
]
},
{
"n": 18,
"stem": "Public health surveillance includes all of the following activities EXCEPT",
"opts": [
"Creating graphs of the number of dog bites by week and village.",
"Soliciting case reports of persons with symptoms compatible with influenza from BHUs.",
"Diagnosing that a case of encephalitis is actually due to dengue virus infection.",
"Writing a report on drunk driving among youths to be shared with members of parliament."
]
},
{
"n": 19,
"stem": "The final aim of negotiation is to",
"opts": [
"end a dispute.",
"reach an agreement.",
"implement an agreement between two parties.",
"win at all cost."
]
},
{
"n": 20,
"stem": "Which one of the following is NOT a priority health issue under the National Health Promotion Strategic Plan 2015-2023?",
"opts": [
"NCDs",
"Nutrition",
"Road Safety",
"Climate change and health impacts"
]
},
{
"n": 21,
"stem": "Health Belief Model is the most widely used conceptual framework in public health studies. It mainly focusses on",
"opts": [
"attitude and beliefs of the individual.",
"social factors of the individual.",
"economic factors of the individual.",
"environmental factors surrounding the individual."
]
},
{
"n": 22,
"stem": "A patient with severe preeclampsia is admitted in Bajo BHU-I with BP 160/110, proteinuria, and severe pitting oedema. Which of the following would be most important to include in the client’s plan of care?",
"opts": [
"Daily weights",
"Seizure precautions",
"Right lateral positioning",
"Stress reduction"
]
},
{
"n": 23,
"stem": "Decomposition of organic wastes at Memelakha landfill can generate",
"opts": [
"Carbon dioxide",
"Carbon monoxide",
"Methane",
"Suphur dioxide"
]
},
{
"n": 24,
"stem": "A statement of hope for the future is",
"opts": [
"Goal statement",
"Mission statement",
"Vision statement",
"Value statement"
]
},
{
"n": 25,
"stem": "In Bhutan, the main source of aggregate health information is from",
"opts": [
"ePIS",
"Bulletin Board",
"DHIS2",
"Electronic Medical Record (EMR)"
]
},
{
"n": 26,
"stem": "Which one of the following best describes the role that history taking plays in patient assessment?",
"opts": [
"Clinical history is of secondary importance to clinical examination.",
"Clinical history provides a primary guiding foundation when making clinical decisions.",
"Clinical history is often misleading.",
"Clinical history always needs to be confirmed by clinical examination."
]
},
{
"n": 27,
"stem": "What does CQI seek to improve?",
"opts": [
"Individual work habits",
"Processes",
"Leadership styles",
"Organizational culture"
]
},
{
"n": 28,
"stem": "The most commonly used beta blocker in the management of hypertension is",
"opts": [
"Furosemide",
"Losartan",
"Propranolol",
"Nifedipine"
]
},
{
"n": 29,
"stem": "The nurse assesses the postpartum vaginal discharge on four clients. Which of the following assessments would warrant notification of the physician?",
"opts": [
"A dark red discharge on a 2-day postpartum client.",
"A pink to brownish discharge on a client who is 5 days postpartum.",
"Almost colourless to creamy discharge on a client 2 weeks after delivery.",
"A bright red discharge 5 days after delivery."
]
},
{
"n": 30,
"stem": "Evaluations measure",
"opts": [
"the timeliness of a program's activities.",
"the outcomes and impact of a program's activities.",
"how closely a program kept to its budget.",
"how well the program was implemented."
]
}
]"""

KEY = {
    1: ("c", "Alma-Ata's eight elements include health education, food and nutrition, essential drugs; health policy development is not one of them."),
    2: ("d", "Variance is a measure of dispersion, not central tendency."),
    4: ("b", "MDR-TB is resistance to at least both rifampicin and isoniazid."),
    6: ("c", "WHO: an introduced case is acquired locally with strong evidence linking it directly to a known imported case."),
    7: ("c", "The 12th Five Year Plan (2018-2023) has 17 National Key Result Areas, aligned with the SDGs."),
    8: ("a", "ICD-10 = International Statistical Classification of Diseases and Related Health Problems, 10th Revision."),
    9: ("d", "Selecting every k-th (10th) unit is systematic sampling."),
    10: ("b", "Health inequities are avoidable, unfair differences in health, e.g. between rich and poor."),
    11: ("b", "A rate (under-five mortality rate) is an indicator; the Sphere emergency threshold is 2 per 10 000 per day."),
    12: ("c", "Descriptive statistics organise, summarise and display data; inference and p-values belong to inferential statistics."),
    14: ("b", "The outcome studied is the dependent variable."),
    15: ("c", "Monitoring of how activities are carried out is often called process evaluation."),
    16: ("b", "Qualitative research seeks in-depth understanding of context, not generalisation."),
    17: ("c", "Intercourse can resume once lochia has stopped and the episiotomy/ perineum has healed."),
    18: ("c", "Diagnosing an individual case is clinical care, not surveillance (collection, analysis, interpretation and dissemination of data)."),
    21: ("a", "The Health Belief Model is built on individual perceptions and beliefs (susceptibility, severity, benefits, barriers)."),
    22: ("b", "Severe pre-eclampsia can progress to eclampsia: seizure precautions (and magnesium sulphate) come first."),
    24: ("c", "A vision statement describes the hoped-for future."),
    25: ("c", "Bhutan's routine aggregate health data (HMIS) are collected in DHIS2."),
    26: ("b", "History taking gives the primary foundation for clinical decisions; most diagnoses come mainly from the history."),
    27: ("b", "Continuous quality improvement focuses on improving processes and systems."),
    28: ("c", "Propranolol is the only beta blocker among the options (furosemide - diuretic, losartan - ARB, nifedipine - calcium channel blocker)."),
    29: ("d", "Lochia rubra should change to serosa by about day 3-4; bright red discharge on day 5 suggests bleeding."),
    30: ("b", "Evaluation measures the outcomes and impact of a programme's activities."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In the socio-ecological model, which of the following acts at the public policy level?",
            ["A national law raising tobacco taxes", "A person's knowledge about smoking", "Family support to quit smoking", "A peer group that does not smoke"], "a",
            "Laws, regulations and taxes are the policy level; knowledge is individual, family and peers are interpersonal."),
    new_mcq(2, T, "The Joint External Evaluation (JEE) assesses a country's capacities to prevent, detect and respond to public health risks under",
            ["The International Health Regulations (2005)", "The Framework Convention on Tobacco Control", "The Alma-Ata Declaration", "The Codex Alimentarius"], "a",
            "The JEE is a voluntary, multisectoral process of the IHR (2005) Monitoring and Evaluation Framework."),
    new_mcq(3, T, "'Current health expenditure as a percentage of GDP' shows",
            ["The share of a country's total economic output spent on health", "Only what households pay out of pocket", "The number of health workers per 1000 people", "The share of the health budget spent on hospitals"], "a",
            "It measures total current health spending (all sources) relative to gross domestic product."),
    new_mcq(4, T, "In principled negotiation (Fisher and Ury, 'Getting to Yes'), the parties are advised to",
            ["Focus on interests, not positions", "Win at all costs", "Hold firmly to their first positions", "Avoid looking for options that benefit both sides"], "a",
            "Principled negotiation: separate people from the problem, focus on interests, invent options for mutual gain, use objective criteria."),
    new_mcq(5, T, "Which of the following is an example of building healthy public policy, an action area of the Ottawa Charter (1986)?",
            ["Banning smoking in public places", "Giving a leaflet on the harms of smoking", "One-to-one counselling of a smoker", "Treating lung cancer in hospital"], "a",
            "Healthy public policy changes the environment for everyone through laws and regulations."),
    new_mcq(6, T, "Landfill gas produced by the decomposition of organic waste in a landfill (such as Memelakha) is mainly made up of",
            ["Methane and carbon dioxide", "Carbon monoxide and sulphur dioxide", "Nitrogen and oxygen", "Hydrogen sulphide and ammonia"], "a",
            "Anaerobic decomposition gives landfill gas of roughly 45-60% methane and 40-60% carbon dioxide, with traces of other gases."),
    saq(1, T, """Dengue cases reported from 19 dzongkhags (Kuensel, 19 September 2019): Bhutan this year reported the highest number of dengue cases since 2004. In 2004 about 2579 cases were reported, followed by 1101 cases in 2012. No cases were reported in 2014 and 2015. As of 17 September, a total of 9000 suspected cases of dengue had been reported. About 3309 cases from 19 dzongkhags tested positive by rapid test kits, 77 percent of them from Phuentsholing. In Doksum, where dengue cases were reported for the first time this year, health officials found the primary vector in most houses. Health workers are continuing with house surveillance, mass campaigns and other preventive measures. About 430 cases required hospital admission. Six patients died of dengue so far, including two maternal deaths. Phuentsholing hospital has referred 21 patients to JDWNRH so far. An official from the Department of Public Health said that, of the four types of dengue virus, Bhutan now had three types circulating in the country.
Based on the above case, answer the following questions.
a) What causes dengue? (1 mark)
b) How is dengue transmitted? (1 mark)
c) What is the treatment for dengue or dengue haemorrhagic fever? (1 mark)
d) Who are the reservoirs of dengue virus? (1 mark)
e) Who has an increased risk of being exposed to dengue? (1 mark)""",
        [("a) Dengue virus - a flavivirus (RNA virus) with four serotypes DENV-1 to DENV-4", 1),
         ("b) Bite of an infected female Aedes mosquito (Aedes aegypti mainly, Aedes albopictus), day-biting; mosquito becomes infective after feeding on a viraemic person; rarely blood transfusion/ vertical", 1),
         ("c) No specific antiviral: supportive - rest, oral fluids/ ORS, paracetamol for fever (no aspirin/ NSAIDs), monitor warning signs, platelets/ haematocrit; DHF/ shock - careful IV crystalloid fluids, blood if bleeding, hospital care", 1),
         ("d) Humans are the main reservoir (urban cycle); non-human primates in the forest (sylvatic) cycle; Aedes mosquitoes maintain the virus (also transovarially)", 1),
         ("e) People living in or travelling to areas with Aedes mosquitoes and transmission - e.g. Phuentsholing and other southern border towns, crowded urban areas with water storage/ containers, people active outdoors in the daytime; previous dengue infection raises risk of severe disease", 1)],
        """a) Dengue is caused by the dengue virus, a flavivirus (single-stranded RNA virus) with four serotypes (DENV-1, 2, 3 and 4); infection with one serotype gives lifelong immunity to that serotype only.
b) It is transmitted by the bite of an infected female Aedes mosquito - mainly Aedes aegypti (and Aedes albopictus) - which bites during the day and breeds in clean stored water and containers. The mosquito becomes infective about 8-12 days after feeding on a viraemic person and stays infective for life. It does not spread directly from person to person (rarely through blood transfusion or from mother to baby).
c) There is no specific antiviral treatment or cure; management is supportive: rest, plenty of oral fluids/ ORS, paracetamol for fever and pain (avoid aspirin and NSAIDs, which increase bleeding), and daily monitoring of warning signs (abdominal pain, persistent vomiting, bleeding, lethargy, rising haematocrit with falling platelets). Dengue haemorrhagic fever/ dengue shock syndrome needs hospital admission with careful intravenous crystalloid fluid replacement guided by haematocrit and vital signs, oxygen, and blood transfusion for significant bleeding.
d) Humans are the main reservoir and source of infection for mosquitoes in the urban cycle; in forest areas non-human primates (monkeys) maintain a sylvatic cycle; Aedes mosquitoes also act as reservoirs because the virus can pass to their eggs (transovarial transmission).
e) Anyone living in or travelling to areas where Aedes mosquitoes and dengue transmission are present - in Bhutan mainly the southern border towns such as Phuentsholing (77% of 2019 cases) and newly affected places like Doksum; people in crowded urban areas with poor water storage, discarded containers and tyres; people outdoors during the day (workers, students); travellers to endemic areas; and those previously infected with a different serotype, who are at higher risk of severe dengue."""),
    saq(2, T, """Match the following diseases with the case description that reflects each one, e.g. F (2). (1 mark each)
A. Epidemic disease
B. Hyperendemic disease
C. Endemic disease
D. Sporadic disease
E. Pandemic disease
1) Usually about 30-40 cases of diabetes are reported per week; last week, 38 cases.
2) The average annual incidence of micronutrient deficiency anaemia among students in Thimphu is 330.
3) 30 cases of typhoid occurred within 2 weeks among residents of Gelephu city (usually 0 or 1 case of typhoid per year).
4) Over 18 million people worldwide died from influenza in 1918-1919.
5) A single case of kala-azar was diagnosed in Mongar.""",
        [("A (epidemic) - 3: typhoid 30 cases in 2 weeks, far above the usual 0-1 a year", 1),
         ("B (hyperendemic) - 2: persistently high level of anaemia (average annual incidence 330) among students", 1),
         ("C (endemic) - 1: diabetes at its usual, constant level (30-40 a week)", 1),
         ("D (sporadic) - 5: a single, isolated case of kala-azar", 1),
         ("E (pandemic) - 4: worldwide 1918-1919 influenza with over 18 million deaths", 1)],
        """A (epidemic) - 3: 30 typhoid cases in 2 weeks in Gelephu is clearly in excess of the usual 0-1 case a year.
B (hyperendemic) - 2: micronutrient deficiency anaemia among Thimphu students is constantly present at a persistently high level (an average annual incidence of 330).
C (endemic) - 1: diabetes is constantly present at its usual expected level (30-40 cases a week; 38 last week is within the usual range).
D (sporadic) - 5: a single, isolated case of kala-azar in Mongar occurs irregularly and infrequently.
E (pandemic) - 4: the 1918-1919 influenza spread across many countries and continents, killing over 18 million people."""),
    saq(3, T, """The July 2019 HIV epidemiological surveillance report of the Ministry of Health reported that a total of 663 HIV cases had been detected, 483 were on ART and 505 were still living. The UNAIDS Spectrum report (2013) estimated that there are 1265 people living with HIV/AIDS in Bhutan. Answer the following with reference to the UNAIDS 90-90-90 targets for 2020.
a) From the information given, what percentage of the people living with HIV know their HIV status? (1 mark)
b) What is the detection gap in order to reach the 90-90-90 global target of ending the AIDS epidemic by 2020? (2 marks)
c) What is the treatment coverage? (1 mark)
d) Which population groups do you suspect as the main drivers of the HIV epidemic in Bhutan? (1 mark)""",
        [("a) People living with HIV who know their status = 505 / 1265 x 100 ≈ 39.9% (about 40%); (663 / 1265 = 52.4% counts detected cases who have died)", 1),
         ("b) First 90 target = 90% x 1265 ≈ 1139 people diagnosed; detected and living 505; gap ≈ 1139 - 505 = 634 people (about 50% of estimated PLHIV) still to be detected", 2),
         ("c) Treatment coverage among diagnosed = 483 / 505 x 100 ≈ 95.6% (meets the second 90); of all estimated PLHIV = 483 / 1265 ≈ 38.2%", 1),
         ("d) Mainly heterosexual transmission: people with multiple partners/ casual sex, sex workers and their clients, mobile populations (truck drivers, migrant/ cross-border workers, uniformed personnel), men who have sex with men, people who inject drugs; spouses/ partners of these", 1)],
        """a) Of the 663 people ever detected, 505 are still alive. People living with HIV who know their status = 505 / 1265 x 100 ≈ 39.9%, i.e. about 40% (far below the first 90). (If all 663 detected cases are used, 663 / 1265 = 52.4%, but this wrongly includes people who have died.)
b) The first 90 requires 90% of the estimated 1265 people living with HIV to know their status: 0.9 x 1265 ≈ 1139. Only 505 living people are diagnosed, so the detection gap is 1139 - 505 ≈ 634 people (about half of the estimated people living with HIV still need to be found).
c) Treatment coverage among diagnosed people = 483 / 505 x 100 ≈ 95.6%, which meets the second 90 (90% of diagnosed on ART). As a share of all estimated people living with HIV, coverage is only 483 / 1265 ≈ 38.2%, because so many are undiagnosed.
d) In Bhutan HIV spreads mainly through unprotected heterosexual sex, so the likely drivers are people with multiple or casual sexual partners, female sex workers and their clients, mobile and migrant populations (truck drivers, cross-border and construction workers, uniformed personnel), men who have sex with men and people who inject drugs, and from them their spouses and regular partners. [Examiner: compare with the key populations named in the national HIV strategy.]"""),
    saq(4, T, """In the past 5 years, the number of TB cases reported to the BHMIS was just 2-3 cases per year. Recently, a total of 20 TB cases were reported within a span of two and a half months. All but two of these cases were reported from one district. The national newspaper Kuensel published an article about one of the first reported cases, which occurred in a girl aged 2 years. Describe the possible causes of the increase in reported cases.""",
        [("A true increase - an outbreak/ cluster: recent transmission from an undiagnosed infectious adult source case (household, school, monastery, crowded setting); a 2-year-old case is a sentinel of recent transmission; possible drug-resistant strain", 2),
         ("Increased susceptibility: HIV, malnutrition, diabetes, crowding/ poor ventilation, migration of people from high-burden areas", 1),
         ("Artefactual increase: better case finding (active screening/ contact tracing after the child's case, GeneXpert), greater awareness after the Kuensel article - more people seeking care, more reporting", 1),
         ("Reporting/ data artefacts: change in case definition or reporting system (new BHMIS/ DHIS2), duplicate reports, backlog/ delayed reporting, misdiagnosis/ laboratory error (false positives), new health facility or staff", 1)],
        """An increase in reported cases can be a true increase in disease or an artefact of reporting; both must be checked before declaring an outbreak.
True increase: (1) an outbreak/ cluster from ongoing transmission - 18 of 20 cases in one district within 2½ months suggests a common infectious source, such as an undiagnosed adult with smear-positive pulmonary TB in a household, school, monastery, hostel or workplace; (2) TB in a 2-year-old child is a sentinel event showing recent transmission from a close adult contact; (3) possible drug-resistant TB or delayed diagnosis and treatment allowing spread; (4) increased susceptibility in the population - HIV infection, malnutrition, diabetes, alcohol use, crowded and poorly ventilated housing, and movement of people from high-burden areas.
Artefactual increase: (1) improved case detection - active case finding and contact screening after the child's case, new diagnostic tools such as GeneXpert, a new doctor or facility, or a screening programme; (2) increased awareness - the Kuensel article may have made more people with cough seek care and more health workers suspect TB; (3) changes in reporting - a new reporting system or case definition, improved completeness of BHMIS reporting, catch-up of delayed reports, duplicate counting of the same patients, or counting of cases diagnosed elsewhere; (4) diagnostic errors - false-positive results or laboratory contamination.
The investigation should verify the diagnoses, remove duplicates, compare with the expected numbers, describe cases by time, place and person, and screen contacts."""),
]
C1 = """Case I: Integrated Management of Neonatal and Childhood Illness (IMNCI) assessment
The assessment of BHU and hospital-based Integrated Management of Neonatal and Childhood Illness (IMNCI) was carried out from January to March 2019 to assess the extent to which IMNCI was being implemented in the country. The report presents the main findings of the survey as reported by the health workers. It provides the national overview, the strengths and weaknesses of the IMNCI programme and the way forward.
A total of 46 BHU-IIs, 2 sub-posts, 3 satellite clinics, 1 BHU-I and 7 hospitals, including the national referral hospital and two regional referral hospitals, in 15 districts were visited during the survey. In addition, a total of 110 health workers, including 8 district health managers, were interviewed.
In 2018, the majority of health centres maintained IMNCI case sheet records, except for 3 BHUs and 4 hospitals. Since its revitalisation in 2009, the IMNCI programme had provided in-service training to 92.5% of health workers across the country. Another 20% confirmed receiving pre-service IMNCI training while at the Faculty of Nursing and Public Health. However, only 45% of health workers were able to tell all 4 danger signs correctly. Likewise, many health workers expressed their inability to secure an intravenous line, insert a nasogastric tube and nebulise a sick child with respiratory distress, indicating loss of clinical skills and acumen over the last few years.
Monitoring of IMNCI implementation has also slackened over the years, as is evident from the fact that only 47% of BHUs received supportive supervisory visits from the IMNCI focal persons, including district health officers. Five districts reported having a functional IMNCI focal person designated in the district. The majority of health workers voiced their preference for supportive supervision by a practising IMNCI clinician at least once every 6 months. Most health centres reported having an adequate supply of IMNCI drugs and equipment, except gentian violet and nystatin paste, which had been deleted from the essential drug list.
The results from this assessment provide guidance and direction for the development of future child survival strategies. If the first two components of IMNCI, namely improving the skills of health workers and strengthening the health system, are established, there is no doubt that Bhutan should be able to achieve the 12th FYP targets and the SDG health goals within a short span of time."""
C2 = """Case II: Project management and evaluation for Lhak-Sam
Lhak-Sam, a network of people living with HIV and AIDS in the country, was registered as a non-profit organisation in 2010, mainly to complement the Ministry of Health in its effort to contain the HIV epidemic. Lhak-Sam has been particularly effective in advocacy campaigns about HIV and its prevention. It also facilitates treatment, care and support for people living with HIV/AIDS. Recognising the important role played by Lhak-Sam in society, the government in particular and international donors in part have supported Lhak-Sam to achieve its targets and strategies through numerous grants and projects. Of late, many international donors have been withdrawing from Bhutan, which is most worrying as the sustainability of a young NGO is put to the test. While there is no doubt about the capacity of Lhak-Sam's staff in performing their duties, their lack of skills in writing project proposals and managing projects effectively, weak monitoring and evaluation mechanisms and so on need to be improved in order to access funds and meet donor requirements for its sustainability.
To build the in-house capacity of Lhak-Sam, you are invited to train its staff on the fundamentals of project management and programme evaluation."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. What do you understand by integrated management?", 1,
       [("Managing a sick child's main illnesses together in one assessment (not one disease at a time), combining curative, preventive and promotive care with standard guidelines", 1)],
       "Integrated management means assessing, classifying and treating all the main childhood illnesses of a sick child (and its nutrition and immunisation status) together during one visit using one standard guideline, instead of focusing on a single disease - combining curative care with prevention and health promotion at health facility, health system and family/ community levels."),
    it("2. What is the use of implementing IMNCI in the country?", 1,
       [("Reduce neonatal and under-five deaths, illness and disability; improve growth and development by improving health worker skills, health systems and family/ community practices with standard, cost-effective case management", 1)],
       "IMNCI aims to reduce deaths, illness and disability among newborns and children under five and to promote their growth and development, by improving health workers' case-management skills, strengthening the health system (drugs, supervision, referral) and improving family and community practices - a cost-effective way to reach the child mortality targets."),
    it("3. What illnesses are commonly seen among children under 5 years in Bhutan?", 5,
       [("Acute respiratory infections/ pneumonia (common cold, ARI the most frequent)", 1),
        ("Diarrhoeal diseases/ acute watery diarrhoea and dysentery, worm infestation", 1),
        ("Neonatal conditions: prematurity/ low birth weight, birth asphyxia, neonatal sepsis, jaundice", 1),
        ("Malnutrition (stunting, underweight, wasting) and anaemia/ micronutrient deficiency", 1),
        ("Others: skin infections/ scabies, ear infections, conjunctivitis, fever (dengue/ malaria/ scrub typhus in endemic areas), measles and other vaccine-preventable diseases (rare now), injuries", 1)],
       "1. Acute respiratory infections - common cold, pharyngitis, pneumonia (ARI is the most commonly reported illness in children). 2. Diarrhoeal diseases - acute watery diarrhoea, dysentery, and intestinal worms. 3. Newborn problems - prematurity and low birth weight, birth asphyxia, neonatal sepsis and neonatal jaundice (major causes of under-five deaths). 4. Malnutrition - stunting, underweight, wasting - and anaemia and other micronutrient deficiencies. 5. Others - skin infections and scabies, ear infections (otitis media), conjunctivitis, fever from infections such as dengue, scrub typhus or malaria in endemic southern areas, occasional measles/ vaccine-preventable diseases, and injuries (burns, falls)."),
    it("4. What are the four general danger signs of a sick child?", 4,
       [("Not able to drink or breastfeed", 1), ("Vomits everything", 1), ("Has had convulsions (in this illness)", 1), ("Lethargic or unconscious", 1)],
       "The IMNCI general danger signs (child 2 months to 5 years): (1) not able to drink or breastfeed; (2) vomits everything; (3) has had convulsions during this illness; (4) is lethargic or unconscious (convulsing now is also treated as a danger sign). A child with any general danger sign needs urgent treatment and referral."),
    it("5. Write down the immunisation schedule used in Bhutan.", 5,
       [("Birth: BCG, OPV-0, hepatitis B birth dose (within 24 hours)", 1),
        ("6, 10 and 14 weeks: OPV and pentavalent (DPT-HepB-Hib) 1, 2, 3; IPV at 14 weeks; PCV (introduced 2019) with the infant doses", 1.5),
        ("9 months: MR (measles-rubella) 1st dose; 24 months: MR 2nd dose and DPT booster", 1.5),
        ("School age: HPV for girls (about 12 years), Td boosters; Td for pregnant women", 1)],
       """Routine schedule (Expanded Programme on Immunization, Bhutan, about 2019):
- At birth: BCG, OPV-0 and hepatitis B birth dose (within 24 hours).
- 6 weeks: OPV-1, pentavalent-1 (DPT-HepB-Hib).
- 10 weeks: OPV-2, pentavalent-2.
- 14 weeks: OPV-3, pentavalent-3, IPV.
- Pneumococcal conjugate vaccine (PCV) was introduced in 2019 and is given with the infant doses.
- 9 months: MR-1 (measles-rubella).
- 24 months: MR-2 and DPT booster.
- School age: HPV vaccine for girls (about 12 years) and Td booster doses; Td for pregnant women to prevent neonatal tetanus.
[Examiner: check PCV doses/ ages and later boosters against the EPI manual of the time.]"""),
    it("6. Classify malnutrition in children.", 3,
       [("Undernutrition: wasting (low weight-for-height; moderate/ severe acute malnutrition, MUAC < 115 mm/ oedema = SAM), stunting (low height-for-age, chronic), underweight (low weight-for-age); clinical - marasmus, kwashiorkor, marasmic kwashiorkor", 1.5),
        ("Micronutrient deficiencies (iron, vitamin A, iodine, zinc)", 0.5),
        ("Overweight and obesity (weight-for-height > +2 SD); cut-offs below -2 SD moderate, below -3 SD severe (WHO)/ Gomez or IAP grading", 1)],
       "WHO classification: (1) Undernutrition - wasting (low weight-for-height, below -2 SD; severe wasting below -3 SD, MUAC below 115 mm or bilateral oedema = severe acute malnutrition, MUAC 115-124 mm = moderate acute malnutrition), stunting (low height-for-age, below -2 SD - chronic malnutrition), underweight (low weight-for-age, below -2 SD); clinically, severe forms are marasmus (severe wasting), kwashiorkor (oedematous malnutrition) and marasmic kwashiorkor. (2) Micronutrient-related malnutrition - deficiency of iron, vitamin A, iodine, zinc and others. (3) Overweight and obesity (weight-for-height above +2 SD/ +3 SD). Older classifications (Gomez, IAP) grade weight-for-age as a percentage of the reference."),
    it("7. Name the drugs commonly used in the treatment of uncomplicated P. falciparum malaria.", 2,
       [("Artemisinin-based combination therapy - artemether-lumefantrine (Coartem), first line in Bhutan", 1.5),
        ("Plus single low-dose primaquine (gametocytocidal, to block transmission); other ACTs (artesunate-mefloquine, DHA-piperaquine) as alternatives", 0.5)],
       "Uncomplicated P. falciparum malaria is treated with an artemisinin-based combination therapy (ACT): in Bhutan artemether-lumefantrine (Coartem) for 3 days, together with a single low dose of primaquine to kill gametocytes and stop transmission (as per the national guideline). Other ACTs such as artesunate-mefloquine, artesunate-amodiaquine or dihydroartemisinin-piperaquine are alternatives. [Examiner: check the primaquine regimen in the national guideline of the time.]"),
    it("8. What is IMR? How do you calculate IMR? What is its significance? How much is the government trying to achieve at the end of the 12th FYP in 2023 in terms of IMR and U5MR reduction, based on the 2017 PHCB indicators?", 5,
       [("Definition: number of deaths of infants under 1 year per 1000 live births in a given year/ area", 1),
        ("Formula: IMR = deaths under 1 year in a year / live births in the same year x 1000", 1),
        ("Significance: sensitive indicator of a population's health status, socio-economic development, maternal and child health services, environmental sanitation and quality of life; used for planning/ comparison, SDG 3.2", 1.5),
        ("12th FYP targets for IMR and U5MR as stated in the plan's NKRA key performance indicators, against the PHCB 2017 baseline (examiner to confirm the figures)", 1.5)],
       """Infant mortality rate (IMR) is the number of deaths of infants under one year of age per 1000 live births in a given year and area.
IMR = (number of deaths of children under 1 year of age in a year / number of live births in the same year) x 1000.
Significance: IMR is one of the most sensitive indicators of a population's health status and socio-economic development; it reflects maternal health, antenatal and delivery care, newborn care, immunisation, nutrition, breastfeeding, water and sanitation and women's education; it is used to compare countries and regions, plan and evaluate maternal and child health programmes, and track SDG target 3.2 (end preventable deaths of newborns and under-fives).
12th FYP targets: the plan's key performance indicators set IMR and U5MR targets for 2023 against the Population and Housing Census of Bhutan (PHCB) 2017 baselines. [Examiner: the exact PHCB 2017 values and 12th FYP target figures could not be confirmed - give marks for figures that match the 12th FYP document.]"""),
    it("9. What was the objective of assessing the IMNCI programme in 2019?", 2,
       [("To assess the extent of IMNCI implementation in the country - national overview of coverage, training, records, skills, supervision, drugs/ equipment", 1),
        ("To identify strengths, weaknesses/ gaps and the way forward (recommendations) to guide future child survival strategies and reach the 12th FYP/ SDG targets", 1)],
       "To assess the extent to which IMNCI was being implemented in BHUs and hospitals - giving a national overview of training coverage, case records, health workers' knowledge and clinical skills, supervision and availability of drugs and equipment - and to identify the programme's strengths and weaknesses and the way forward, so as to guide future child survival strategies and help achieve the 12th FYP and SDG targets."),
    it("10. What possible methods do you think were adopted during the IMNCI assessment?", 3,
       [("Cross-sectional facility-based survey of selected BHUs and hospitals in 15 districts (sampling)", 1),
        ("Interviews of health workers and district health managers with structured questionnaires (knowledge, e.g. danger signs, training, supervision)", 1),
        ("Facility checklists/ observation (drugs, equipment), review of IMNCI case sheets and records; possibly skill observation/ focus group discussions", 1)],
       "A descriptive cross-sectional, facility-based survey: selection (sampling) of BHUs, sub-posts, satellite clinics and hospitals in 15 districts; face-to-face interviews of 110 health workers and 8 district health managers using structured or semi-structured questionnaires (training received, knowledge such as danger signs, skills, supervision, preferences); facility assessment with checklists and observation of drugs, equipment and supplies; and review of records such as IMNCI case sheets. Qualitative methods (key informant interviews or group discussions) may have been used for views on the way forward."),
    it("11. If you were the assessor, what instruments would you use for data collection during the assessment?", 2,
       [("Structured/ semi-structured questionnaires for health workers and managers (knowledge test, training, supervision)", 1),
        ("Facility checklists (drugs, equipment, supplies), record review forms (case sheets/ registers), observation checklists for clinical skills; key informant interview guides", 1)],
       "1. Structured and semi-structured interview questionnaires for health workers and district health managers (training, knowledge such as danger signs and classification, supervision, challenges). 2. Facility assessment checklists for essential IMNCI drugs, equipment and job aids; record review forms to check IMNCI case sheets and registers; and observation checklists to watch case management or clinical skills (IV line, nasogastric tube, nebulisation); key informant interview guides for managers."),
    it("12. If you were asked to do the IMNCI assessment, how would you present your project work plan with a timeline in the form of a Gantt chart?", 5,
       [("Gantt chart explained: activities listed in rows against time (weeks/ months) in columns, bars showing start, duration and end; responsible person/ milestones", 1),
        ("Activities in logical order: planning/ proposal and ethics approval, tool development and pre-test, training of data collectors, data collection in districts, data entry/ analysis, report writing, dissemination", 2.5),
        ("Realistic timeline (e.g. January-March data collection) with overlaps and milestones shown", 1.5)],
       """A Gantt chart lists the activities down the left side and the time periods (weeks or months) across the top; a bar for each activity shows when it starts, how long it lasts and when it ends, with milestones and the responsible person.
Example (October 2018 - June 2019):
- Develop proposal and get approval/ ethical clearance: October-November 2018.
- Develop and pre-test questionnaires and checklists: November-December 2018.
- Select facilities and train data collectors: December 2018.
- Data collection in 15 districts (facility visits, interviews, record review): January-March 2019.
- Data entry, cleaning and analysis: March-April 2019.
- Report writing and validation workshop: April-May 2019.
- Dissemination of findings and recommendations to the Ministry and districts: June 2019.
(Drawn as a table with months as columns and shaded bars for each activity; data entry can overlap with the last month of data collection.)"""),
    it("13. What are the major strengths and barriers of IMNCI implementation in the country?", 4,
       [("Strengths: high in-service training coverage (92.5%) plus pre-service training; most facilities keep IMNCI case sheets; adequate drug and equipment supply; nationwide coverage including BHUs; health worker willingness for supportive supervision", 2),
        ("Barriers: only 45% know all 4 danger signs; loss of clinical skills (IV line, NG tube, nebulisation); weak supportive supervision (47% of BHUs); few functional district focal persons (5 districts); some facilities without records; drugs deleted from EDL; staff turnover", 2)],
       "Strengths: very high in-service training coverage (92.5% of health workers since 2009) plus pre-service training at the Faculty of Nursing and Public Health; most health centres maintain IMNCI case sheet records; adequate supply of IMNCI drugs and equipment in most centres; IMNCI is implemented across the network of BHUs and hospitals; health workers are motivated and ask for regular supportive supervision. Barriers: poor knowledge retention - only 45% could name all four danger signs; loss of clinical skills (IV line, nasogastric tube, nebulisation); weak monitoring and supportive supervision (only 47% of BHUs visited); few functional IMNCI focal persons (only 5 districts); some facilities (3 BHUs, 4 hospitals) not keeping case records; some IMNCI drugs (gentian violet, nystatin) removed from the essential drug list without guideline updates; staff turnover and low caseloads in small BHUs, which reduce practice."),
    it("14. Based on the assessment, what recommendations would you offer to improve the IMNCI programme?", 6,
       [("Refresher training/ skills labs and clinical attachments (danger signs, IV, NG tube, nebulisation), mentoring; update pre-service curriculum", 1.5),
        ("Regular supportive supervision (at least every 6 months by practising IMNCI clinicians) with checklists and feedback; designate functional focal persons in every district", 1.5),
        ("Strengthen records and monitoring: case sheets in all facilities, integrate IMNCI indicators in HMIS/ DHIS2, periodic review", 1),
        ("Update IMNCI guidelines/ chart booklet in line with the essential drug list; ensure drugs, equipment and job aids; community/ family component (care-seeking, danger signs), quality improvement", 2)],
       "1. Refresher training and skills practice - regular in-service refresher courses, simulation/ skills labs and short clinical attachments in hospitals to restore skills (danger signs, IV access, nasogastric tube, nebulisation), with mentoring and job aids (chart booklets, wall charts). 2. Supportive supervision - at least once every 6 months by practising IMNCI clinicians and district health officers, using standard checklists with on-the-job coaching and feedback. 3. Designate and train a functional IMNCI focal person in every district, with clear roles. 4. Records and monitoring - ensure IMNCI case sheets are used in all facilities, include IMNCI indicators in the HMIS/ DHIS2, and hold periodic review meetings. 5. Update IMNCI guidelines and chart booklets to match the current essential drug list (alternatives to gentian violet and nystatin) and keep drugs, equipment and supplies available. 6. Strengthen the community and family component - educate caregivers about danger signs and prompt care-seeking through village health workers. 7. Strengthen pre-service training and periodic external assessment."),
    it("15. Why is it important to have good supportive supervision for the IMNCI programme?", 1,
       [("Maintains and improves health worker skills and knowledge through on-the-job coaching, motivation and feedback; ensures quality and correct case management; identifies and solves problems (drugs, records)", 1)],
       "Supportive supervision keeps health workers' knowledge and skills up to date through on-the-job coaching and feedback, motivates them, ensures that children are assessed, classified and treated correctly (quality of care), and identifies and solves problems such as drug shortages and poor record keeping early."),
    it("16. What do you know about kangaroo mother care (KMC)?", 1,
       [("Care of preterm/ low birth weight babies by continuous skin-to-skin contact on the mother's chest, exclusive breastfeeding and early discharge with follow-up; keeps the baby warm and reduces mortality/ infection", 1)],
       "Kangaroo mother care is the care of preterm or low birth weight babies by keeping them in continuous skin-to-skin contact on the mother's (or another carer's) chest, with exclusive breastfeeding and early discharge with close follow-up. It keeps the baby warm, promotes breastfeeding and bonding, and reduces hypothermia, infection and deaths."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. As a trainer for Lhak-Sam, how would you explain the basic concepts of project and programme management?", 3,
       [("Project: temporary, one-time set of activities with defined objectives, scope, budget, start and end, producing specific outputs", 1),
        ("Programme: a group of related projects and ongoing activities managed together towards a broader, long-term goal", 1),
        ("Project/ programme management: applying knowledge, skills, tools and techniques to plan, organise, implement, monitor and close work to meet objectives within time, cost and quality (triple constraint)", 1)],
       "A project is a temporary effort with a defined start and end, specific objectives, scope, budget and resources, carried out to produce a unique output - for example a one-year project to train 50 peer educators on HIV prevention. A programme is a group of related projects and ongoing activities managed in a coordinated way to achieve a broader, long-term goal - for example Lhak-Sam's HIV care and support programme, made up of advocacy, peer-support and treatment-adherence projects. Project and programme management means applying knowledge, skills, tools and techniques to plan, organise, implement, monitor, control and close the work so that objectives are achieved on time, within budget and to the required quality (the triple constraint of time, cost and scope/quality), while managing stakeholders and risks."),
    it("2. Describe in your own words your understanding of output and outcome, with examples.", 4,
       [("Output: direct, immediate products/ services delivered by project activities, under the project's control - e.g. 200 condoms distributed, 50 people trained, 20 awareness sessions held", 2),
        ("Outcome: the short- to medium-term changes that result from outputs in the target group (knowledge, behaviour, service use) - e.g. increased condom use, more people tested for HIV, better ART adherence; leads to impact", 2)],
       "Outputs are the direct, tangible products or services that a project's activities deliver and that are largely under the project's control - for example: 30 HIV awareness sessions held, 50 peer educators trained, 5000 condoms distributed, 200 people counselled. Outcomes are the short- and medium-term changes that occur in the target population because of those outputs - for example: increased knowledge of HIV prevention among youth, higher condom use with casual partners, more people testing for HIV, improved ART adherence among Lhak-Sam members. Outcomes in turn contribute to the long-term impact, such as fewer new HIV infections and deaths."),
    it("3. What is project management? What are the different phases of the project management life cycle?", 8,
       [("Project management: applying knowledge, skills, tools and techniques to project activities to meet objectives within scope, time, cost and quality", 2),
        ("Initiation: identify need/ idea, feasibility, stakeholders, project charter/ proposal", 1.5),
        ("Planning: objectives, scope, work breakdown, schedule (Gantt), budget, resources, risks, M&E plan, logframe", 1.5),
        ("Execution/ implementation: carry out activities, manage team, procurement, communication", 1),
        ("Monitoring and controlling: track progress against plan, indicators, changes, corrective action", 1),
        ("Closure: deliver outputs, final report, evaluation, lessons learnt, release resources", 1)],
       """Project management is the application of knowledge, skills, tools and techniques to project activities so that the project meets its objectives within the agreed scope, time, cost and quality, and satisfies stakeholders.
Phases of the project management life cycle:
1. Initiation - identify the problem or need (e.g. donor withdrawal threatening Lhak-Sam's services), assess feasibility, identify stakeholders, define the project's purpose and get approval (project charter or concept note/ proposal).
2. Planning - set goals and SMART objectives, define scope and work breakdown, prepare the activity schedule (Gantt chart), budget, human and material resources, risk management, communication plan, logical framework and M&E plan.
3. Execution (implementation) - carry out the planned activities, manage the team, procurement and finances, coordinate with partners and communicate with stakeholders.
4. Monitoring and controlling - continuously track progress, spending and indicators against the plan, manage changes and risks and take corrective action (this runs alongside execution).
5. Closure - complete and hand over outputs, close accounts and contracts, prepare the final report, conduct the end-of-project evaluation and record lessons learnt."""),
    it("4. What is monitoring and evaluation? Why is it important to have a monitoring and evaluation plan in the life cycle of a project?", 4,
       [("Monitoring: continuous, routine tracking of inputs, activities and outputs against plan during implementation; evaluation: periodic, systematic assessment of relevance, effectiveness, efficiency, outcomes, impact and sustainability (mid-term/ end)", 2),
        ("Importance of M&E plan: defines indicators, baselines, targets, data sources, frequency and responsibilities; tracks progress and early problem-solving; accountability to donors/ government; evidence for decisions, learning and future funding; resource efficiency", 2)],
       "Monitoring is the continuous, routine collection and analysis of information on inputs, activities and outputs during implementation, to check whether the project is on track (e.g. monthly reports of sessions held and condoms distributed). Evaluation is the periodic, systematic assessment (baseline, mid-term, end-line) of a project's relevance, effectiveness, efficiency, outcomes, impact and sustainability. An M&E plan, made at the planning stage, sets out the indicators, baselines, targets, data sources and methods, frequency, responsibilities and budget. It is important because it allows progress to be tracked and problems corrected early, shows results and ensures accountability to donors, the government and members, supports evidence-based decisions and learning, uses resources efficiently, and demonstrates performance - which is essential for Lhak-Sam to win and keep donor funding."),
    it("5. What are the different steps involved in a programme evaluation?", 6,
       [("Engage stakeholders; describe the programme (logic model: inputs, activities, outputs, outcomes)", 2),
        ("Focus the evaluation design: purpose, evaluation questions, criteria, methods, indicators; gather credible evidence (data collection - quantitative and qualitative)", 2),
        ("Analyse and justify conclusions against standards; ensure use and share lessons learned (report, dissemination, action on recommendations)", 2)],
       """Using the CDC Framework for Programme Evaluation:
1. Engage stakeholders - involve those involved in, affected by or using the evaluation (Lhak-Sam staff, members, the Ministry of Health, donors).
2. Describe the programme - its need, goals, target group, resources, activities, outputs and expected outcomes, usually as a logic model or logframe, and its stage of development.
3. Focus the evaluation design - decide the purpose (process, outcome or impact evaluation), users and key evaluation questions, the criteria (relevance, effectiveness, efficiency, impact, sustainability), indicators, design and methods, and the time and budget.
4. Gather credible evidence - collect quantitative and qualitative data (records, surveys, interviews, focus groups, observation) of good quality.
5. Justify conclusions - analyse and interpret the data, compare with targets and standards, and draw conclusions and recommendations.
6. Ensure use and share lessons learned - prepare and disseminate the report, give feedback to stakeholders and follow up so that the findings are used to improve the programme.
These steps follow standards of utility, feasibility, propriety and accuracy."""),
    it("6. Draw a 4 by 4 logical framework table.", 6,
       [("Columns: narrative summary (intervention logic), objectively verifiable indicators, means of verification, assumptions/ risks", 2),
        ("Rows: goal (impact), purpose/ objective (outcome), outputs (results), activities (with inputs/ budget)", 2),
        ("Filled with a relevant example (e.g. Lhak-Sam HIV prevention project) with logical vertical and horizontal links", 2)],
       """A logical framework (logframe) has 4 columns (narrative summary, objectively verifiable indicators, means of verification, assumptions) and 4 rows (goal, purpose, outputs, activities). Example for a Lhak-Sam project:
Row 1 - Goal: Reduced new HIV infections in Bhutan | Indicator: number of new HIV cases per year | Verification: MoH HIV surveillance reports | Assumption: national HIV programme continues.
Row 2 - Purpose: Increased safe sexual practices and HIV testing among young people in two districts | Indicators: % of youth reporting condom use at last casual sex; number tested | Verification: baseline and end-line surveys; testing records | Assumption: testing services are available and acceptable.
Row 3 - Outputs: 50 peer educators trained; 40 awareness sessions held; 10 000 condoms distributed | Indicators: number trained, sessions held, condoms distributed | Verification: training reports, attendance sheets, stock records | Assumption: trained educators stay active.
Row 4 - Activities: recruit and train peer educators; conduct sessions; procure and distribute condoms; refer for testing | Inputs/ budget: trainers, materials, Nu X | Verification: financial reports, activity reports | Assumption: funds released on time; community and schools cooperate.
(The logic reads upwards: if the activities are done and assumptions hold, the outputs are produced, leading to the purpose and contributing to the goal.)"""),
    it("7. What is a Gantt chart? Illustrate with an example.", 4,
       [("Gantt chart: bar chart project schedule - activities listed vertically, time horizontally, bars show start, duration, end; shows sequence, overlaps, milestones, progress (Henry Gantt)", 2),
        ("Example drawn/ described with activities and months for a project (e.g. Lhak-Sam proposal writing training or HIV awareness project)", 2)],
       """A Gantt chart (developed by Henry Gantt) is a bar chart used to plan and track a project schedule: activities are listed down the left side and time units (days, weeks or months) run across the top; a horizontal bar for each activity shows its start date, duration and end date, so the sequence, overlaps, dependencies, milestones and progress can be seen at a glance.
Example - Lhak-Sam capacity-building project (January-June):
Activity | Jan | Feb | Mar | Apr | May | Jun
Training needs assessment | ### | | | | |
Develop training modules | | ### | | | |
Train staff on proposal writing and project management | | | ### | | |
Staff write two project proposals | | | ### | ### | |
Set up M&E system | | | | ### | ### |
Evaluation and report | | | | | | ###
(### = shaded bar for the months the activity runs.)"""),
    it("8. What is SWOT analysis? Illustrate with an example.", 5,
       [("SWOT: strategic planning tool assessing internal Strengths and Weaknesses and external Opportunities and Threats, often in a 2x2 matrix, to plan strategies", 1),
        ("Example strengths and weaknesses (internal) for Lhak-Sam: committed staff, advocacy record, network of PLHIV vs weak proposal writing, project management and M&E skills, dependence on donors", 2),
        ("Example opportunities and threats (external): government support, national HIV strategy, new funders/ partnerships, CSO Act vs donor withdrawal, stigma, competition for funds, policy changes", 2)],
       """SWOT analysis is a strategic planning tool that examines an organisation's internal Strengths and Weaknesses and the external Opportunities and Threats in its environment, usually in a 2 x 2 matrix, so that strategies can build on strengths, correct weaknesses, use opportunities and reduce threats.
Example - Lhak-Sam:
Strengths (internal): committed and capable staff; effective record in HIV advocacy; trusted network of people living with HIV; links with the Ministry of Health.
Weaknesses (internal): weak skills in proposal writing and project management; weak monitoring and evaluation; heavy dependence on a few donors; small organisation with limited funds.
Opportunities (external): government support and the national HIV strategy; possible new funders (regional and global funds, corporate social responsibility); partnerships with other CSOs; growing public awareness.
Threats (external): withdrawal of international donors; competition for limited funds; continuing HIV stigma and discrimination; changes in policies or donor priorities.
Strategy example: use its advocacy strength and government support to apply to new funders after training staff in proposal writing (S-O and W-O strategies)."""),
    it("9. What role do non-governmental organisations play in implementing programmes and projects for the government? How can the government help NGOs in the country?", 5,
       [("Roles of NGOs: reach hard-to-reach/ marginalised groups (key populations, PLHIV), community mobilisation, advocacy and awareness, service delivery (care, support, counselling, referral), peer support, reducing stigma, innovation, feedback to policy, filling gaps, mobilising resources", 3),
        ("Government help: funding/ grants and contracting, enabling legal framework (CSO Authority registration), capacity building (training in project management/ M&E), partnership in planning and policy, sharing data, tax exemptions/ facilitation, recognition", 2)],
       "Roles of NGOs/ CSOs: they complement government services by reaching groups the government finds hard to reach (people living with HIV, sex workers, youth, people with disabilities) with trust and peer approaches; mobilise communities and raise awareness; advocate for rights and reduce stigma; deliver services such as counselling, care and support, and treatment adherence and referral; pilot innovative approaches; give community feedback into policies; and bring in additional resources and volunteers. How the government can help: provide grants and contracts to implement parts of national programmes; keep a supportive legal and policy framework and simple registration through the CSO Authority; build capacity (training in proposal writing, project management, financial management and M&E); involve NGOs in planning, policy and coordination forums; share data and technical guidance; offer tax exemptions and facilitation; and recognise their work - so that NGOs like Lhak-Sam become sustainable when donors withdraw."),
    it("10. Elaborate the 9 domains of the GNH philosophy. Explain in detail the health domain and its variables.", 5,
       [("Nine domains: psychological well-being, health, education, time use, cultural diversity and resilience, good governance, community vitality, ecological diversity and resilience, living standards", 2.5),
        ("Health domain indicators: self-reported health status, number of healthy days (in the past month), disability (long-term), mental health (GHQ-12); with brief explanation of each and thresholds", 2.5)],
       """The GNH Index measures well-being in nine equally weighted domains: (1) psychological well-being, (2) health, (3) education, (4) time use, (5) cultural diversity and resilience, (6) good governance, (7) community vitality, (8) ecological diversity and resilience, and (9) living standards; each domain has several indicators and a person is counted as happy when sufficient in enough of them.
Health domain - measures both physical and mental health with four indicators: (1) self-reported health status - how a person rates their own health (excellent to very poor); (2) healthy days - the number of days in the past 30 days that the person was in good health (sufficiency at a set threshold of healthy days); (3) disability - long-term disability that restricts daily activities; (4) mental health - measured with the General Health Questionnaire (GHQ-12), screening for distress such as depression and anxiety. Together they show that GNH sees health as an essential condition for happiness and links it to the other domains (living standards, time use, psychological well-being)."""),
])
PATTERN = STANDARD

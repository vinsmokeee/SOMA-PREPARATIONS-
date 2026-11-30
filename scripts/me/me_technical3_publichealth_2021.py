"""ME Technical Paper III (Subject Specialisation Paper), Public Health, BCSE 2021 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Public Health paper (the latest), so it is ADDED to the pattern. The 2021 paper already
has the 2025 layout and marks (30 MCQs, four 5-mark short answers, Case I or II x 50), so nothing was re-marked.
No repeats of live Public Health questions were found (similar topics kept as different questions: MCQ 17 incidence,
MCQs 21-22 Alma-Ata, short answer 3 HIV targets, short answer 4 levels of prevention, Case I Q4 communicable disease control).
Replaced by new MCQs (marked new): 5 (most common cause of reported deaths in Bhutan - Bhutan figure not confirmable),
7 ('determinants' EXCEPT: both 'control measures' and 'public health actions' are not determinants - two answers),
19 (iceberg phenomenon: options a and b both describe it), 20 (HIV window period: 'up to 3 months' today, older sources
6 months - out of date), 25 (Bhutan's 2030 maternal mortality target), 26 (source of HIV case detection, MoH report
Jan-Jul 2021), 27 (Bhutan's target year for malaria-free certification - changed over time), 28 (health expenditure as
% of GDP, FY 2019-20) - Bhutan figures that could not be confirmed.
MCQ 30 (iodine deficiency eliminated since 2003) is kept: a later RCSC Public Health paper states the same year.
MCQ tidy-up: 16 and 18 'first year of live' -> 'life'.
Case I Q2 (ten fill-in blanks): blanks a-f asked Bhutan TB figures (treatment success rates for the 2019 and 2018
cohorts, 12th Five Year Plan targets for TB deaths and incidence, the years DOTS was introduced and reached 100% coverage)
that could not be confirmed; they are replaced by six new blanks of the same kind (marked new in the question: (i)-(vi)),
using WHO/ international facts, so the question stays 10 x 1. Blanks g-j are kept as (vii)-(x).
Case I Q1 (roles of NTRL, NTCP, Dzongkhag hospitals and BHU II health workers) and Case II Q1 (Bhutan's COVID-19
measures): the model answers describe the roles and measures without figures - expert to check against national guidelines.
Case II Q2-Q3 asked for the VoC/ VoI definitions and VoC names 'as presently labelled by WHO'; WHO's lists and definitions
have changed since (Omicron added in November 2021; definitions revised in March 2023), so the questions now say 'as
labelled by WHO in 2021, when this paper was set'. Case II has no case text in the paper; a short heading is used.
Short answer 3: the paper calls 90-90-90 the 2030 target; it was the UNAIDS 2020 target (95-95-95 for 2025/2030) - the
model answer says so.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Public Health): BCSE 2021, batch 1"
GROUP_TAG = "ph2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "public-health"
ADDS_TO_PAPER = True  # 2025 is the latest Public Health paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Public Health", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Public Health"

MCQ = r"""[
{
"n": 1,
"stem": "Public health surveillance includes all of the following activities, EXCEPT",
"opts": [
"Data collection",
"Data analysis",
"Data interpretation",
"Disease control"
]
},
{
"n": 2,
"stem": "Current public health surveillance targets which one of the following?",
"opts": [
"Chronic diseases",
"Communicable diseases",
"Occupational hazards",
"All of the above"
]
},
{
"n": 3,
"stem": "Data collected through which of the following methods is commonly used for surveillance?",
"opts": [
"Vital registration",
"Disease notifications",
"Population surveys",
"All of the above"
]
},
{
"n": 4,
"stem": "Common uses and applications of public health surveillance include which of the following?",
"opts": [
"Detecting individual persons with the disease so that they can receive prompt and appropriate treatment.",
"Helping resource allocation for disease control.",
"Documenting changes in the incidence of the disease after a public health intervention.",
"All of the above."
]
},
{
"n": 5,
"stem": "Most common cause of reported mortality in Bhutan is",
"opts": [
"Heart disease",
"Alcohol liver disease",
"Road traffic accidents",
"Pneumonia"
]
},
{
"n": 6,
"stem": "In the definition of epidemiology, “distribution” refers to",
"opts": [
"Who",
"When",
"Where",
"All of the above"
]
},
{
"n": 7,
"stem": "In the definition of epidemiology, “determinants” generally includes all the following, EXCEPT",
"opts": [
"Agents",
"Causes",
"Control measures",
"Public Health actions"
]
},
{
"n": 8,
"stem": "The hallmark feature of an analytic epidemiologic study is: (choose the best one)",
"opts": [
"Use of an appropriate comparison group.",
"Laboratory confirmation of the diagnosis.",
"Publication in a peer-reviewed journal.",
"Statistical analysis using logistic regression."
]
},
{
"n": 9,
"stem": "A Representative sample of residents were telephoned and asked how much they exercise each week and whether they currently have (have ever been diagnosed with) heart disease. This study can be classified as",
"opts": [
"Experimental",
"Observational cohort",
"Observational case-control",
"Observational cross-sectional"
]
},
{
"n": 10,
"stem": "Dengue is transmitted to the people by",
"opts": [
"the bite of a female anopheles mosquito that is infected with the dengue virus.",
"the bite of an Aedes mosquito that is infected with the dengue virus.",
"spread directly from person to person.",
"spread through drinking unclean water."
]
},
{
"n": 11,
"stem": "A study in which children are randomly assigned to receive a newly formulated vaccine or the currently available vaccine, and are followed to monitor for the side effects and effectiveness of each vaccine is an example of which type of study?",
"opts": [
"Observational",
"Cohort",
"Case control",
"Clinical trial"
]
},
{
"n": 12,
"stem": "The epidemiologic triad of disease causation refers to:",
"opts": [
"Agent, host, environment",
"Time, place, person",
"Source, mode of transmission, susceptible host",
"John Snow, Robert Koch, Kenneth Rothman"
]
},
{
"n": 13,
"stem": "What is the single most effective strategy for reducing the threat of infectious diseases?",
"opts": [
"Immunizations",
"Hygiene education",
"Generating political willpower",
"Drug development"
]
},
{
"n": 14,
"stem": "What statistical test is used to measure the relationship of two dichotomous variables? (2X2 table)",
"opts": [
"Chi square",
"Correlation coefficient",
"Multiple regression analysis",
"Multiple logistic regression analysis"
]
},
{
"n": 15,
"stem": "A factory worker has developed Pulmonary Fibrosis after decades of exposure to one of the pollutants in a cement factory. The most likely inhaled pollutants would be",
"opts": [
"Silica",
"Tobacco smoke",
"Ozone",
"Wood dust"
]
},
{
"n": 16,
"stem": "The numerator for calculating crude birth rate includes all",
"opts": [
"Live births.",
"Births that survived to their first year of live.",
"Live births and still births.",
"None of the above."
]
},
{
"n": 17,
"stem": "The number of new occurrences of the disease in a population, over a period of time is called",
"opts": [
"Prevalence",
"Point prevalence",
"Incidence",
"Burden of disease"
]
},
{
"n": 18,
"stem": "Which of the following statements regarding infant mortality rate is correct?",
"opts": [
"The numerator contains the number of neonates who died during the first month of life.",
"This is the ratio of neonatal deaths during the first week of life per 1000 live births.",
"This is the ratio of infant deaths during the first year of life per 1000 live births.",
"This is the ratio of infant deaths during the first year of live per 10,000 live births."
]
},
{
"n": 19,
"stem": "The term \"iceberg phenomenon\"",
"opts": [
"is used to describe latent morbidity phenomena.",
"means diseases not presented to the health care delivery system for treatment.",
"means that medical care is delivered, although not for the actual diagnosis.",
"indicates diseases of unknown etiology."
]
},
{
"n": 20,
"stem": "After becoming infected by the HIV virus, a person can still test negative for HIV for up to",
"opts": [
"2 months",
"4 months",
"6 months",
"1 year"
]
},
{
"n": 21,
"stem": "The concept of Primary Health care was adopted at an international conference on health at Alma Ata in the year",
"opts": [
"1978",
"1979",
"1969",
"1984"
]
},
{
"n": 22,
"stem": "Which one of the following statements is/are the excerpts from the Alma Ata Declaration?",
"opts": [
"Health is a fundamental human right.",
"Gross inequality on the health status of the people is politically, socially and economically unacceptable.",
"People have the right and duty to participate individually and collectively in the planning and implementation of their health care.",
"All of the above."
]
},
{
"n": 23,
"stem": "In comparing the numbers and rates of illness in a community, the rates are preferred for (choose best one)",
"opts": [
"Conducting surveillance for communicable diseases.",
"Deciding how many doses of immune globulin are needed.",
"Estimating subgroups at highest risk.",
"Telling physicians which strain of influenza is most prevalent."
]
},
{
"n": 24,
"stem": "Severe disease caused by coronavirus is",
"opts": [
"Severe Acute Respiratory Syndrome (SARS)",
"Middle East Respiratory Syndrome (MERS)",
"COVID 19",
"All of the above."
]
},
{
"n": 25,
"stem": "Bhutan has set the target of reducing maternal mortality ratio by the year 2030 to",
"opts": [
"less than 70 per 100,000 live births.",
"less than 84 per 100,000 live births.",
"less than 75 per 100,000 live births.",
"less than 80 per 100,000 live births."
]
},
{
"n": 26,
"stem": "As per the latest HIV/AIDs report (Jan-Jul 2021) of the Ministry of Health, Bhutan, majority of the positive cases were detected through",
"opts": [
"Contact tracing",
"Medical screening",
"Voluntary counselling and testing",
"Ante-Natal Screening"
]
},
{
"n": 27,
"stem": "Bhutan aims to achieve WHO malaria elimination certification by the year",
"opts": [
"2022",
"2025",
"2030",
"2023"
]
},
{
"n": 28,
"stem": "What percentage of Gross Domestic Product (GDP) was the total expenditure on health for the financial year (FY) 2019-2020 in Bhutan?",
"opts": [
"3.2%",
"5.7%",
"7.3%",
"4.5%"
]
},
{
"n": 29,
"stem": "The important source of data for vital statistics is",
"opts": [
"Morbidity",
"Mortality",
"Injury and disability",
"Outpatient health-care usage"
]
},
{
"n": 30,
"stem": "Bhutan has eliminated iodine deficiency disorder as a public health problem since",
"opts": [
"2003",
"2000",
"1997",
"2005"
]
}
]"""

KEY = {
    1: ("d", "Surveillance is the ongoing collection, analysis, interpretation and dissemination of data; disease control is the public health action it informs, not part of surveillance itself."),
    2: ("d", "Surveillance today covers communicable and chronic diseases, injuries, occupational and environmental hazards and risk factors."),
    3: ("d", "Vital registration, notifiable disease reports and population surveys are all common surveillance data sources."),
    4: ("d", "Surveillance finds cases for treatment and contact follow-up, guides resource allocation and documents the effect of interventions."),
    6: ("d", "Distribution means the pattern of a health event by person (who), place (where) and time (when)."),
    8: ("a", "Analytic studies test hypotheses by comparing groups (exposed vs unexposed, cases vs controls)."),
    9: ("d", "Exposure and outcome measured at the same point in time in a sample = an observational cross-sectional survey."),
    10: ("b", "Dengue virus is spread by the bite of infected Aedes mosquitoes (mainly Aedes aegypti, also Aedes albopictus)."),
    11: ("d", "The investigator randomly assigns the intervention, so it is an experimental study - a (randomised) clinical trial."),
    12: ("a", "The epidemiologic triad is agent, host and environment (time, place and person describe distribution)."),
    13: ("a", "Immunisation is the single most effective (and cost-effective) way of preventing infectious diseases."),
    14: ("a", "The chi-square test compares proportions of two categorical (dichotomous) variables in a 2 x 2 table."),
    15: ("a", "Long-term inhalation of crystalline silica (cement, quarrying, stone work) causes silicosis, a pulmonary fibrosis."),
    16: ("a", "Crude birth rate = live births in the year / mid-year population x 1000; stillbirths are not counted."),
    17: ("c", "Incidence is the number of new cases in a population over a specified period."),
    18: ("c", "Infant mortality rate = deaths under one year of age per 1000 live births in the same year."),
    21: ("a", "The International Conference on Primary Health Care at Alma-Ata (now Almaty) was held in September 1978."),
    22: ("d", "All three statements are in the Alma-Ata Declaration (articles I, II and IV)."),
    23: ("c", "Rates allow comparison between groups of different sizes, so they identify the subgroups at highest risk; counts are used for planning supplies."),
    24: ("d", "SARS (SARS-CoV), MERS (MERS-CoV) and COVID-19 (SARS-CoV-2) are all severe diseases caused by coronaviruses."),
    29: ("b", "Vital statistics come from registration of vital events - mainly deaths (mortality) and births."),
    30: ("a", "Bhutan was recognised as having eliminated iodine deficiency disorders as a public health problem in 2003 (a later RCSC paper gives the same year)."),
}
FIX = {
    16: {"opts": ["Live births.", "Births that survived to their first year of life.", "Live births and still births.", "None of the above."]},
    18: {"opts": ["The numerator contains the number of neonates who died during the first month of life.",
                  "This is the ratio of neonatal deaths during the first week of life per 1000 live births.",
                  "This is the ratio of infant deaths during the first year of life per 1000 live births.",
                  "This is the ratio of infant deaths during the first year of life per 10,000 live births."]},
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "Which source gives the most complete and reliable information on the causes of death in a population?",
            ["Outpatient registers of health centres", "Civil registration of deaths with a medically certified cause of death (ICD-coded)", "Newspaper reports", "The population census"], "b",
            "Complete civil registration with medical certification and ICD coding of the underlying cause is the gold standard for cause-of-death statistics."),
    new_mcq(2, T, "In the definition of epidemiology, 'determinants' are best described as",
            ["the distribution of cases by person, place and time", "the causes and other factors (agents, risk factors, sources) that influence the occurrence of a health event", "the control measures applied in an outbreak", "the number of cases reported in a year"], "b",
            "Determinants are the causes and factors that influence whether and how a health event occurs; distribution is person, place and time."),
    new_mcq(3, T, "In which disease is the 'iceberg' of hidden infection practically absent, because almost every infection becomes clinically apparent?",
            ["Poliomyelitis", "Hypertension", "Rabies", "Type 2 diabetes"], "c",
            "Rabies has virtually no subclinical infections - nearly all infected people develop the disease; polio, hypertension and diabetes have large hidden fractions."),
    new_mcq(4, T, "A fourth-generation HIV test detects",
            ["HIV RNA only", "HIV-1/2 antibodies and the p24 antigen", "CD4 cell count", "HIV antibodies in saliva only"], "b",
            "Fourth-generation assays detect both antibodies and p24 antigen, so infection is detected earlier than with antibody-only tests."),
    new_mcq(5, T, "Sustainable Development Goal target 3.1 aims to reduce the global maternal mortality ratio by 2030 to less than",
            ["140 per 100 000 live births", "100 per 100 000 live births", "70 per 100 000 live births", "12 per 1000 live births"], "c",
            "SDG 3.1: global MMR below 70 per 100 000 live births by 2030 (12 per 1000 is the SDG 3.2 neonatal mortality target)."),
    new_mcq(6, T, "Prevention of mother-to-child transmission of HIV relies mainly on",
            ["caesarean section for all pregnant women", "HIV testing of all pregnant women and lifelong antiretroviral therapy for those who test positive", "stopping all breastfeeding in every setting", "giving antibiotics in labour"], "b",
            "Routine antenatal HIV testing with lifelong ART for positive mothers (plus infant prophylaxis and safe feeding) can cut transmission to below 5%."),
    new_mcq(7, T, "WHO certifies a country as malaria-free when it shows that the chain of local (indigenous) malaria transmission has been interrupted nationwide for at least the past",
            ["1 year", "2 years", "3 consecutive years", "10 years"], "c",
            "Certification needs at least 3 consecutive years with zero indigenous cases and a surveillance system able to detect and prevent re-establishment."),
    new_mcq(8, T, "In health financing, 'out-of-pocket expenditure' means",
            ["government spending on health from tax revenue", "payments made directly by households at the time of using health services, not reimbursed by insurance", "donor funding for health programmes", "insurance premiums paid by employers"], "b",
            "Out-of-pocket payments are direct household payments at the point of care; a high share causes financial hardship and blocks universal health coverage."),
    saq(1, T, """What is the full form of the following abbreviations used in the medical field?
a) RT-PCR (1 mark)
b) COVID-19 (1 mark)
c) HPV (1 mark)
d) H. pylori (1 mark)
e) ELISA (1 mark)""",
        [("a) Reverse transcription polymerase chain reaction (real-time RT-PCR for COVID-19 testing)", 1),
         ("b) Coronavirus disease 2019", 1),
         ("c) Human papillomavirus", 1),
         ("d) Helicobacter pylori", 1),
         ("e) Enzyme-linked immunosorbent assay", 1)],
        """a) RT-PCR: reverse transcription polymerase chain reaction (for SARS-CoV-2 it is usually real-time RT-PCR, rRT-PCR).
b) COVID-19: coronavirus disease 2019 (caused by SARS-CoV-2).
c) HPV: human papillomavirus (cause of cervical cancer; vaccine for girls).
d) H. pylori: Helicobacter pylori (bacterium causing peptic ulcer and linked to stomach cancer).
e) ELISA: enzyme-linked immunosorbent assay."""),
    saq(2, T, """Give the date and month on which the following important days are observed.
a) World Health Day (1 mark)
b) World Tuberculosis Day (1 mark)
c) International Women's Day (1 mark)
d) World No Tobacco Day (1 mark)
e) World Rabies Day (1 mark)""",
        [("a) 7 April (WHO founding day, 1948)", 1),
         ("b) 24 March (Robert Koch's discovery of the TB bacillus, 1882)", 1),
         ("c) 8 March", 1),
         ("d) 31 May", 1),
         ("e) 28 September (death of Louis Pasteur)", 1)],
        """a) World Health Day: 7 April (founding of WHO in 1948).
b) World Tuberculosis Day: 24 March (Robert Koch announced the discovery of Mycobacterium tuberculosis on 24 March 1882).
c) International Women's Day: 8 March.
d) World No Tobacco Day: 31 May.
e) World Rabies Day: 28 September (anniversary of Louis Pasteur's death)."""),
    saq(3, T, """Bhutan is committed to the Sustainable Development Goal (SDG) target of ending the epidemic of AIDS by 2030. UNAIDS set the global target 90-90-90.
a) What does the target 90-90-90 mean? (3 marks)
b) List the common routes (modes) of transmission of HIV from one infected person to another. (2 marks)""",
        [("a) 90% of all people living with HIV know their HIV status; 90% of those diagnosed receive sustained antiretroviral therapy; 90% of those on ART have viral suppression (UNAIDS 2014, target for 2020; updated to 95-95-95 for 2025/2030)", 3),
         ("b) Unprotected sexual intercourse (vaginal, anal, oral) with an infected person; blood - transfusion of infected blood/ products, sharing needles and syringes (injecting drug use), unsafe injections, needle-stick injury; mother to child during pregnancy, delivery or breastfeeding; organ/ tissue transplant", 2)],
        """a) The UNAIDS 90-90-90 target (launched in 2014): by 2020, (1) 90% of all people living with HIV will know their HIV status; (2) 90% of all people diagnosed with HIV infection will receive sustained antiretroviral therapy (ART); and (3) 90% of all people receiving ART will have viral suppression. It is a treatment cascade target - together it means about 73% of all people living with HIV virally suppressed, which reduces deaths and transmission. (Note: 90-90-90 was the 2020 target; UNAIDS has since set 95-95-95 for 2025 as the path to ending AIDS as a public health threat by 2030.)
b) Routes of HIV transmission: (1) sexual - unprotected vaginal, anal or oral sex with an infected person (the commonest route); (2) blood and blood products - transfusion of unscreened blood, sharing needles and syringes among people who inject drugs, unsafe injections and instruments, needle-stick injuries in health workers, organ or tissue transplants; (3) mother-to-child (vertical) transmission - during pregnancy, labour and delivery, or breastfeeding. HIV is not spread by casual contact, sharing food, insects or toilets."""),
    saq(4, T, """The following are examples of which type of prevention: primary, secondary or tertiary prevention?
a) Cessation of smoking to prevent lung cancer. (1 mark)
b) Early diagnosis and treatment of hypertension to prevent stroke. (1 mark)
c) Physical activity and dietary change to prevent non-communicable diseases. (1 mark)
d) A disability-friendly environment and rehabilitation. (1 mark)
e) Immunisation for measles. (1 mark)""",
        [("a) Primary prevention (removing a risk factor before disease occurs)", 1),
         ("b) Secondary prevention (early detection and treatment); also accepted as primary prevention of stroke - credit if explained", 1),
         ("c) Primary prevention (health promotion/ lifestyle)", 1),
         ("d) Tertiary prevention (disability limitation and rehabilitation)", 1),
         ("e) Primary prevention (specific protection)", 1)],
        """a) Primary prevention - stopping smoking removes a risk factor before lung cancer develops.
b) Secondary prevention - early diagnosis and prompt treatment of a disease (hypertension) to halt its progression and prevent complications such as stroke. (Treating hypertension is primary prevention for stroke itself; an answer explaining this is acceptable.)
c) Primary prevention - health promotion through physical activity and a healthy diet before disease occurs.
d) Tertiary prevention - reducing disability and restoring function (disability limitation and rehabilitation).
e) Primary prevention - specific protection by immunisation."""),
]

C1 = """Case I
Tuberculosis is still one of the major communicable diseases in Bhutan, and the Ministry of Health is committed to TB control. The Ministry of Health has established a strong system across the country to carry out TB control activities."""
C2 = """Case II: COVID-19 and public health terms"""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("""1. Describe the roles and responsibilities of the following in tuberculosis control in Bhutan:
(i) The National TB Reference Laboratory (NTRL) under the Royal Centre for Disease Control (RCDC). (5 marks)
(ii) The National Tuberculosis Control Programme (NTCP) in the Ministry of Health. (5 marks)
(iii) Dzongkhag Health Services/ hospitals. (5 marks)
(iv) Health workers at the BHU II level. (5 marks)""", 20,
       [("(i) NTRL: national reference for TB diagnosis - culture (solid/ liquid), drug susceptibility testing (phenotypic, line probe assay, molecular - GeneXpert support), diagnosis of MDR-TB; external quality assurance of peripheral smear microscopy and GeneXpert sites (blinded rechecking, panel testing, supervision); training of laboratory staff; lab guidelines, biosafety; supplies/ reagents; lab data for surveillance and drug-resistance surveys; link with supranational reference laboratory", 5),
        ("(ii) NTCP: national policy, strategic plan and guidelines; planning and budgeting; procurement and supply of anti-TB drugs and diagnostics; training and capacity building; supervision, monitoring and evaluation; recording and reporting, case notification and surveillance data; programmatic management of drug-resistant TB; TB/HIV and TB-diabetes collaboration; advocacy, communication and social mobilisation; coordination with partners (WHO, Global Fund), research; working towards End TB targets", 5),
        ("(iii) Dzongkhag health services/ hospitals: diagnosis (smear microscopy, GeneXpert, X-ray, clinical), registration and starting treatment (TB register, treatment cards), DOT and case management, management of side effects and complications, referral of MDR/ complicated cases, contact investigation, TB infection control, recording and quarterly reporting, drug stock management, supervision and support of BHUs, health education, coordination with Dzongkhag administration", 5),
        ("(iv) BHU II health workers: identify presumptive TB (cough 2 weeks or more etc.), collect and send sputum, refer; provide DOT and adherence support; counsel patients and families; monitor side effects and refer; trace patients who miss doses/ lost to follow-up; screen household contacts and give preventive therapy as advised; BCG immunisation; health education and community awareness, reduce stigma; record and report", 5)],
       """(i) National TB Reference Laboratory (NTRL), RCDC: it is the apex laboratory of the TB programme. It performs mycobacterial culture (solid Lowenstein-Jensen and liquid media) and drug susceptibility testing (phenotypic and molecular, e.g. line probe assay; supports the GeneXpert network) to confirm TB and diagnose rifampicin-resistant and multidrug-resistant TB and monitor treatment by culture; it runs external quality assurance for all peripheral smear microscopy and GeneXpert sites (blinded rechecking of slides, proficiency panels, on-site supervision); trains laboratory staff; develops laboratory standards, SOPs and biosafety; forecasts and distributes reagents; provides laboratory data for surveillance and drug-resistance surveys; and links with an international supranational reference laboratory for quality assurance.
(ii) National Tuberculosis Control Programme (NTCP), Ministry of Health: it sets national TB policy, the strategic plan and the treatment and diagnosis guidelines; plans and budgets; procures and distributes anti-TB drugs and diagnostics and manages the supply chain; trains health workers; supervises, monitors and evaluates programme performance; maintains the recording and reporting system, case notification and surveillance data and reports to WHO; leads programmatic management of drug-resistant TB, TB/HIV and other comorbidity collaboration and preventive therapy; carries out advocacy, communication and social mobilisation; coordinates partners (WHO, Global Fund, other sectors); supports operational research; and steers the country towards the End TB targets.
(iii) Dzongkhag Health Services/ hospitals: they diagnose TB (sputum smear microscopy, GeneXpert, chest X-ray, clinical and extrapulmonary diagnosis), register patients and start treatment according to national guidelines, organise directly observed treatment and case management, manage side effects and complications, refer complicated and drug-resistant cases, carry out contact investigation, implement TB infection control in facilities, keep TB registers and submit quarterly reports, manage drug stocks at district level, supervise and support the BHUs in the Dzongkhag, and run health education with the Dzongkhag administration and communities.
(iv) Health workers at BHU II level: they identify people with presumptive TB in the community and at the clinic (e.g. cough for 2 weeks or more, fever, weight loss, night sweats, contacts), collect and transport sputum or refer them for testing; provide directly observed treatment for patients living in their area; counsel patients and families on treatment adherence and infection control; watch for and refer side effects; trace patients who miss doses or are lost to follow-up; screen household contacts, especially children, and give preventive treatment as advised; give BCG at immunisation sessions; educate the community and reduce stigma; and keep records and report to the Dzongkhag."""),
    it("""2. Answer the following (fill in the blanks). Blanks (i)-(vi) are new (marked new): the paper's blanks on Bhutan TB figures could not be confirmed.
(i) Tuberculosis is caused by the bacterium ____________.
(ii) The full form of DOTS is ____________.
(iii) The standard treatment of drug-sensitive TB lasts ____ months.
(iv) Multidrug-resistant TB (MDR-TB) is TB resistant to at least ____________ and ____________.
(v) The End TB Strategy aims to reduce TB deaths by ____% by 2035, compared with 2015.
(vi) The End TB Strategy aims to reduce TB incidence by ____% by 2035, compared with 2015.
(vii) WHO's post-2015 strategy for TB control is called ____________.
(viii) The World Health Assembly adopted WHO's post-2015 strategy for TB control in the year ________.
(ix) The name of the vaccine given to children to prevent tuberculosis is ________.
(x) The medicine recommended for TB prophylaxis among HIV-positive people is ____________. (10 x 1)""", 10,
       [("(i) Mycobacterium tuberculosis", 1), ("(ii) Directly Observed Treatment, Short-course", 1),
        ("(iii) 6 months (2 months HRZE + 4 months HR)", 1), ("(iv) Isoniazid and rifampicin", 1),
        ("(v) 95%", 1), ("(vi) 90%", 1), ("(vii) The End TB Strategy", 1),
        ("(viii) 2014 (67th World Health Assembly, May 2014)", 1), ("(ix) BCG (Bacille Calmette-Guerin)", 1),
        ("(x) Isoniazid (isoniazid preventive therapy, IPT)", 1)],
       """(i) Mycobacterium tuberculosis.
(ii) Directly Observed Treatment, Short-course.
(iii) 6 months - an intensive phase of 2 months of isoniazid, rifampicin, pyrazinamide and ethambutol (2HRZE) followed by a 4-month continuation phase of isoniazid and rifampicin (4HR).
(iv) Isoniazid and rifampicin.
(v) 95% (and 75% by 2025).
(vi) 90% (to fewer than 10 cases per 100 000 population; 50% by 2025).
(vii) The End TB Strategy.
(viii) 2014 (adopted by the 67th World Health Assembly in May 2014, for 2016-2035).
(ix) BCG (Bacille Calmette-Guerin), given at birth.
(x) Isoniazid - isoniazid preventive therapy (IPT) for people living with HIV once active TB is ruled out (newer shorter regimens such as rifapentine plus isoniazid are also recommended)."""),
    it("3. The global strategy for TB control has a package of interventions under three pillars. Briefly describe the three pillars (first, second and third) of the global End TB Strategy.", 10,
       [("Pillar 1 - integrated, patient-centred care and prevention: early diagnosis including universal drug-susceptibility testing and systematic screening of contacts and high-risk groups; treatment of all people with TB including drug-resistant TB, with patient support; collaborative TB/HIV activities and management of comorbidities; preventive treatment of high-risk people and vaccination against TB", 4),
        ("Pillar 2 - bold policies and supportive systems: political commitment with adequate resources; engagement of communities, civil society and all public and private care providers; universal health coverage, regulatory frameworks for case notification, vital registration, quality and rational use of medicines and infection control; social protection, poverty alleviation and action on other determinants of TB", 3.5),
        ("Pillar 3 - intensified research and innovation: discovery, development and rapid uptake of new tools, interventions and strategies (diagnostics, drugs, vaccines); research to optimise implementation and impact and promote innovations", 2.5)],
       """The End TB Strategy (WHO, 2014) has three pillars:
Pillar 1 - Integrated, patient-centred care and prevention: (a) early diagnosis of TB, including universal drug-susceptibility testing, and systematic screening of contacts and high-risk groups; (b) treatment of all people with TB, including drug-resistant TB, with patient support (adherence, nutrition, counselling); (c) collaborative TB/HIV activities and management of comorbidities such as diabetes, undernutrition, tobacco and alcohol use; (d) preventive treatment of people at high risk (e.g. household contacts, people living with HIV) and vaccination against TB (BCG).
Pillar 2 - Bold policies and supportive systems: (a) political commitment with adequate resources for TB care and prevention; (b) engagement of communities, civil society organisations and all public and private care providers; (c) universal health coverage policy and regulatory frameworks for case notification, vital registration, quality and rational use of medicines, and infection control; (d) social protection, poverty alleviation and action on other determinants of TB (housing, nutrition).
Pillar 3 - Intensified research and innovation: (a) discovery, development and rapid uptake of new tools, interventions and strategies - rapid diagnostics, shorter drug regimens, new vaccines; (b) research to optimise implementation and impact and to promote innovation, including operational research by national programmes.
The strategy rests on four principles: government stewardship and accountability with monitoring and evaluation; a strong coalition with civil society and communities; protection of human rights, ethics and equity; and adaptation of the strategy at country level."""),
    it("4. Describe the public health strategies for the control of communicable diseases.", 10,
       [("Control of the reservoir/ source: early diagnosis and treatment, notification, epidemiological investigation, isolation, quarantine of contacts, treatment of carriers, control of animal reservoirs (e.g. dog vaccination for rabies)", 3),
        ("Interruption of transmission: safe water, sanitation and hygiene (hand-washing), food safety, vector control (bed nets, indoor residual spraying, larval source management), infection prevention and control in health facilities, blood safety, disinfection, condoms/ safe injections, masks", 3),
        ("Protection of the susceptible host: immunisation (EPI), chemoprophylaxis (e.g. IPT, malaria), nutrition, health education and behaviour change, personal protection", 2),
        ("Supporting systems: surveillance and early warning, laboratory capacity, outbreak preparedness and response (rapid response teams), IHR, One Health and intersectoral collaboration, risk communication and community engagement, research, elimination/ eradication programmes", 2)],
       """Communicable disease control acts on the links of the chain of infection (agent/ reservoir - transmission - susceptible host), supported by strong public health systems.
1. Controlling the reservoir or source of infection: early diagnosis and prompt treatment of cases (e.g. TB, malaria), notification of diseases to the health authority, epidemiological investigation of cases and outbreaks, isolation of infectious cases, quarantine and surveillance of contacts, treatment of carriers, and control of animal reservoirs (vaccinating and managing dogs for rabies, culling infected poultry for avian influenza).
2. Interrupting transmission: safe drinking water, sanitation and hand-washing; food safety and hygiene; vector control (insecticide-treated nets, indoor residual spraying, larval source management for malaria and dengue); infection prevention and control in health facilities (standard precautions, sterilisation, waste management); blood safety; safe injection practices; condoms and harm reduction for STIs and HIV; masks, ventilation and physical distancing for respiratory infections; disinfection.
3. Protecting susceptible hosts: immunisation through the Expanded Programme on Immunization and campaigns; chemoprophylaxis (isoniazid preventive therapy, malaria prophylaxis for travellers, post-exposure prophylaxis for rabies and HIV); good nutrition (e.g. vitamin A); health education and behaviour change; personal protection (repellents, protective clothing).
4. Supporting systems and approaches: disease surveillance and early warning systems (indicator- and event-based), laboratory capacity, outbreak preparedness and rapid response teams, implementation of the International Health Regulations (2005) at points of entry, the One Health approach with animal health and environment sectors, intersectoral collaboration and community participation, risk communication, research, and targeted control, elimination and eradication programmes (e.g. malaria elimination, measles elimination, polio eradication)."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. Describe in brief the public health interventions that the Royal Government of Bhutan put in place to prevent the entry and spread of COVID-19 in the country.", 20,
       [("Preparedness and leadership: national preparedness and response plan, whole-of-government approach under His Majesty's leadership, national task forces and incident command, guidelines and legal measures/ notifications", 4),
        ("Points of entry and quarantine: border closure and travel restrictions, screening at points of entry, mandatory facility quarantine for all arrivals (extended to 21 days), surveillance of southern border towns, De-suung and security personnel guarding the border", 4),
        ("Testing, surveillance, contact tracing, isolation: RT-PCR and rapid antigen testing including mass/ targeted testing of high-risk groups, flu clinics, contact tracing (including Druk Trace app), isolation of cases, zoning and nationwide lockdowns when local transmission was found", 4),
        ("Public health and social measures and risk communication: masks, hand hygiene stations, physical distancing, closure of schools and gatherings, daily updates and risk communication, community engagement (De-suups as volunteers), food and essential supplies during lockdown", 4),
        ("Health system and vaccination: isolation and treatment facilities, ICU and oxygen capacity, protection of health workers, laboratory expansion; nationwide vaccination campaign from March 2021 (vaccines received as gifts and through COVAX), high adult coverage; social and economic relief (Druk Gyalpo's Relief Kidu)", 4)],
       """Bhutan used a whole-of-government and whole-of-society approach under the leadership of His Majesty The King:
1. Preparedness and coordination: a national COVID-19 preparedness and response plan was prepared early in 2020; national task forces, incident command structures and Dzongkhag task forces coordinated the response; the Ministry of Health issued technical guidelines and protocols, and executive orders gave a legal basis to the measures.
2. Points of entry and quarantine: screening of travellers at points of entry, then closure of the borders to tourists and other non-essential travel and strict entry controls; mandatory facility quarantine for everyone entering the country (later extended to 21 days) with testing before release; strengthened surveillance and patrolling along the southern border (De-suung volunteers and security forces) to prevent unregulated crossings.
3. Testing, surveillance, contact tracing and isolation: expansion of RT-PCR laboratories and use of rapid antigen tests; flu clinics in hospitals; targeted and mass testing of high-risk groups and areas (e.g. border towns, front-line workers); thorough contact tracing, supported by the Druk Trace app and QR-code scanning; isolation of all cases; zoning of affected areas and nationwide lockdowns when community transmission was detected (e.g. August 2020 and December 2020-January 2021), with delivery of food and essential goods.
4. Public health and social measures and risk communication: mandatory mask use, hand-washing stations and hand hygiene, physical distancing, temporary closure of schools and institutions, restrictions on gatherings and movement between high- and low-risk areas; regular press releases and public updates, risk communication through media and community leaders, and engagement of De-suups and volunteers.
5. Health system strengthening and vaccination: isolation wards and treatment centres, increased ICU, ventilator and oxygen capacity, protection and training of health workers, reliable supply of PPE; a nationwide vaccination campaign starting in March 2021 with vaccines received as gifts from partner countries and through COVAX, reaching high coverage of the eligible adult population quickly, followed by second doses in mid-2021. Social and economic support (Druk Gyalpo's Relief Kidu, loan deferrals) helped people comply with the measures.
(Expert to check details and dates against Ministry of Health reports.)"""),
    it("""2. Describe in brief the working definitions of a Variant of Concern (VoC) and a Variant of Interest (VoI) for the COVID-19 virus, as used by the World Health Organization in 2021, when this paper was set.
(i) Variant of Concern (5 marks)
(ii) Variant of Interest (5 marks)""", 10,
       [("(i) VoC: a variant that meets the VoI definition and, through comparative assessment, has been shown to be associated with one or more of: increased transmissibility or a harmful change in COVID-19 epidemiology; increased virulence or change in clinical disease presentation; or decreased effectiveness of public health and social measures or of available diagnostics, vaccines and therapeutics; at a degree of global public health significance", 5),
        ("(ii) VoI: a SARS-CoV-2 variant with genetic changes that are predicted or known to affect virus characteristics such as transmissibility, disease severity, immune escape, diagnostic or therapeutic escape; AND identified to cause significant community transmission or multiple COVID-19 clusters in multiple countries with increasing relative prevalence/ number of cases over time, or other apparent emerging risks to global public health", 5)],
       """(i) Variant of Concern (VoC) - WHO working definition (2021): a SARS-CoV-2 variant that meets the definition of a Variant of Interest and, through a comparative assessment, has been shown to be associated with one or more of the following changes at a degree of global public health significance: (1) an increase in transmissibility or a detrimental change in COVID-19 epidemiology; (2) an increase in virulence or a change in the clinical presentation of disease; or (3) a decrease in the effectiveness of public health and social measures or of available diagnostics, vaccines and therapeutics. VoCs were given Greek-letter labels.
(ii) Variant of Interest (VoI) - WHO working definition (2021): a SARS-CoV-2 variant (1) with genetic changes that are predicted or known to affect virus characteristics such as transmissibility, disease severity, immune escape, diagnostic or therapeutic escape; and (2) identified to cause significant community transmission or multiple COVID-19 clusters, in multiple countries, with increasing relative prevalence alongside an increasing number of cases over time, or with other apparent epidemiological impacts suggesting an emerging risk to global public health (examples in 2021: Lambda, Mu).
(WHO revised these definitions in March 2023.)"""),
    it("3. Give the names of the Variants of Concern (VoC) for the COVID-19 virus as labelled by the World Health Organization in 2021, when this paper was set (by October 2021).", 10,
       [("Alpha - Pango lineage B.1.1.7, first documented in the United Kingdom (September 2020)", 2.5),
        ("Beta - B.1.351, first documented in South Africa (May 2020)", 2.5),
        ("Gamma - P.1, first documented in Brazil (November 2020)", 2.5),
        ("Delta - B.1.617.2, first documented in India (October 2020); (Omicron B.1.1.529 was added later, on 26 November 2021)", 2.5)],
       """By October 2021 WHO had labelled four Variants of Concern:
1. Alpha - Pango lineage B.1.1.7, earliest documented in the United Kingdom (September 2020); more transmissible.
2. Beta - B.1.351, earliest documented in South Africa (May 2020); some immune escape.
3. Gamma - P.1, earliest documented in Brazil (November 2020).
4. Delta - B.1.617.2, earliest documented in India (October 2020); much more transmissible and dominant worldwide in 2021.
Omicron (B.1.1.529, first reported from South Africa and Botswana) was designated a VoC on 26 November 2021, after this examination; Alpha, Beta, Gamma and Delta were later reclassified as previously circulating VoCs."""),
    it("""4. Define the following terms used in public health:
(i) Surveillance
(ii) Epidemic
(iii) Cluster
(iv) Isolation
(v) Quarantine (5 x 2)""", 10,
       [("(i) Surveillance: the ongoing, systematic collection, analysis and interpretation of health data, and timely dissemination to those who need it, for planning, implementing and evaluating public health action", 2),
        ("(ii) Epidemic: occurrence in a community or region of cases of an illness (or health-related events) clearly in excess of normal expectancy for that population, place and time", 2),
        ("(iii) Cluster: an aggregation of cases grouped in place and time that is suspected to be greater than expected, whether or not the expected number is known", 2),
        ("(iv) Isolation: separation of ill/ infected persons from others during the period of communicability to prevent spread", 2),
        ("(v) Quarantine: restriction of movement/ separation of well persons who have been exposed to a communicable disease, for up to the longest incubation period, to see if they become ill", 2)],
       """(i) Surveillance: the ongoing, systematic collection, analysis and interpretation of health-related data essential to the planning, implementation and evaluation of public health practice, closely integrated with timely dissemination of the data to those who need to know, and linked to prevention and control.
(ii) Epidemic: the occurrence in a community or region of cases of an illness, specific health-related behaviour or other health-related events clearly in excess of normal expectancy for that place and time (an outbreak usually refers to a more localised epidemic).
(iii) Cluster: an aggregation of cases of a disease or health event grouped together in place and time (e.g. in a school, household or village) that is suspected to be greater than the number expected, even if the expected number is not known; it prompts investigation.
(iv) Isolation: separation, for the period of communicability, of infected or ill persons from others, in places and under conditions that prevent or limit transmission of the infectious agent to susceptible people.
(v) Quarantine: restriction of the activities or movement of healthy persons who have been exposed to a communicable disease, for a period not longer than the longest usual incubation period of the disease, to prevent transmission if they become infected (e.g. facility quarantine of travellers during COVID-19)."""),
])
PATTERN = STANDARD

"""ME Technical Paper III (Subject Specialisation Paper), Public Health, BCSE 2013 (14 October 2013) - real paper (PDF sent
by the founder).
Standard pattern, same as the 2025 Public Health paper (the latest), so it is ADDED to the pattern. The 2013 paper already
has the 2025 layout (30 MCQs, four 5-mark short answers, Case 1 or 2 x 50; Case 1 totals 50 (10+5+5+5+5+5+5+5+5) and
Case 2 totals 50 (3+1+2+5+5+3+3+2+2+5+10+5+4)), so no re-lay-out of marks was needed. Case 1 parts A, B(i)-(iii), C(i)-(iii),
D and E are one case question each (the B and C lead-in is repeated in each sub-question); Case 2 parts a) to m) are one
case question each. Short answer lead-in lines were added before part a); SAQ 2 a) (mean, median, mode, 1 mark each) is one
3-mark part. SAQ 4 (matching): the printed paper shows the answer letters beside the statements; they are removed here.
Replaced by new MCQs (marked new): 3 (what community diagnosis 'does not include' - every option is part of a community
diagnosis in common texts: no single key), 11 ('iceberg phenomenon' - options a (latent morbidity) and b (diseases not
presented to the health system) both describe it), 17 (BCG contraindication - WHO lists both HIV infection (since 2007, even
asymptomatic infants) and pregnancy: two defensible keys), 18 (reconstituted BCG: older Indian texts say 3 hours, current
WHO multi-dose vial policy says discard within 6 hours or at the end of the session: two keys), 24 (HIV window period
'up to 6 months' is out of date - current tests detect infection within weeks to 3 months), 27 (parity: 'births' vs 'live
births' - textbook (births after 28 weeks, including stillbirths) and demographic (live births) definitions differ).
Repeats (dropped, not padded): MCQ 7 (crude birth rate numerator), MCQ 9 (new occurrences of disease = incidence) and
MCQ 10 (infant mortality rate statements) are the same questions as live Public Health MCQs. Part I therefore has 21 real
+ 6 new MCQs (27 in all).
MCQ keys checked: 4 (the stem is the Dictionary of Epidemiology definition of an epidemic), 12 (cervical cancer is the most
common cancer in Bhutanese women - Bhutan Population-Based Cancer Registry report 2019-2022, Ministry of Health,
https://moh.gov.bt/wp-content/uploads/2025/07/A4_Final_PBCR-19-22-report.pdf, and HPV Information Centre Bhutan fact sheet,
https://hpvcentre.net/statistics/reports/BTN_FS.pdf), 15 (plastics as the standard 'cannot be autoclaved' answer; some
plastics such as polypropylene can be - flagged lightly), 22 (all three are listed misconceptions about communication).
Case 1 facts: Bhutan introduced the quadrivalent HPV vaccine (Gardasil: types 6, 11, 16, 18) for girls in 2010 (first
low/middle-income country with a national programme; 12-year-olds, with a catch-up campaign for girls 13-18), moved from
3 doses to 2 doses in 2016, and extended vaccination to boys about 2020-2021 (gender-neutral programme). Sources: Gavi
'Beyond cervical cancer: How Bhutan is winning the war against HPV',
https://www.gavi.org/vaccineswork/beyond-cervical-cancer-how-bhutan-winning-war-against-hpv; 'Gender-neutral HPV
elimination, cervical cancer screening, and treatment: Experience from Bhutan', https://pubmed.ncbi.nlm.nih.gov/33930178/;
CDC Emerging Infectious Diseases 27(1), https://www.cdc.gov/eid/article/27/1/pdfs/19-1364.pdf. FLAG for the expert: the
current national HPV dose schedule (WHO since 2022 allows one or two doses) and the current screening age/method (Pap
smear vs HPV DNA test) - the model answers give the 2013 answer and the newer position.
Case 2: attack rate 91/120 = 75.8%. Likeliest diagnosis written as influenza (influenza-like illness) - FLAGGED: the paper
gives no answer key; the reasoning (closed community, very high attack rate, short illness, recovery without treatment,
cough, travellers returning from India) is in the model answer.
Figure: SAQ 1 bar graph of HIV cases in Bhutan 1993-2013 by age and sex (page 7)
/papers/me/tech3-publichealth-2013-hiv-cases.png. Values read from the bar labels: males <5: 5, 5-14: 4, 15-19: 1, 20-24: 13,
25-29: 45, 30-39: 61, 40-49: 21, 50+: 1 (total 151); females 14, 3, 9, 37, 44, 39, 10, 3 (total 159). All 310.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Public Health): BCSE 2013, batch 1"
GROUP_TAG = "ph2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "public-health"
ADDS_TO_PAPER = True  # 2025 is the latest Public Health paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Public Health", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Public Health"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Demography relates to study of population with regard to:",
  "opts": [
   "Size and density,",
   "Fertility,",
   "Mortality,",
   "All of above"
  ]
 },
 {
  "n": 2,
  "stem": "In the ICPD,1994 at Cairo, the population community decided that",
  "opts": [
   "Higher population growth is hindering development and governments should invest in family planning programs",
   "Under development and economic power relationships between developing and developed word is perpetuating the population growth in developing countries",
   "Advancing gender equity and women empowerment will play a key role in the success of family planning and other development programs",
   "Family planning programs should be strengthened to achieve demographic objectives"
  ]
 },
 {
  "n": 3,
  "stem": "Establishing the community diagnosis does not include:",
  "opts": [
   "the health diagnosis",
   "the environmental factors",
   "an analysis of the quality of life",
   "study of the factors influencing behavior"
  ]
 },
 {
  "n": 4,
  "stem": "The occurrence in a community or region of cases of an illness, specific health related behavior or other health related events in excess of normal expectancy for a given period of time.",
  "opts": [
   "Communicable disease",
   "Epidemic",
   "Endemic",
   "Out break"
  ]
 },
 {
  "n": 5,
  "stem": "Epidemiology can be regarded as the study of",
  "opts": [
   "the etiology of human diseases",
   "the incidence and causes of human death",
   "the distribution and determinants of disease risk in human populations",
   "the functional parameters of the health care delivery system"
  ]
 },
 {
  "n": 6,
  "stem": "All are steps in primary prevention of disease EXCEPT",
  "opts": [
   "Promotion of healthy life styles",
   "Good nutrition",
   "Immunization",
   "Treatment"
  ]
 },
 {
  "n": 7,
  "stem": "The numerator for calculating crude birth rate includes:",
  "opts": [
   "All live births",
   "All births that survived to their first year of live",
   "All live births and still births",
   "None of the above"
  ]
 },
 {
  "n": 8,
  "stem": "All are true about Focus Group Discussions EXCEPT",
  "opts": [
   "it helps prepare a questionnaire",
   "used to find out why people behave in a particular way",
   "the information is quantitative in nature",
   "it gives indication for further investigation"
  ]
 },
 {
  "n": 9,
  "stem": "The number of new occurrences of the disease in a population, over a period of time is called:",
  "opts": [
   "Prevalence",
   "Point prevalence",
   "Incidence",
   "Burden of disease"
  ]
 },
 {
  "n": 10,
  "stem": "Which of the following statements regarding infant mortality rate is correct?",
  "opts": [
   "the numerator contains the number of neonates who died during the first month of life",
   "this is the ratio of neonatal deaths during the first week of life per 1000 live births",
   "this is the ratio of infant deaths during the first year of life per 1000 live births",
   "this is the ratio of infant deaths during the first year of live per 10,000 live births"
  ]
 },
 {
  "n": 11,
  "stem": "The term \"iceberg phenomenon\":",
  "opts": [
   "is used to describe latent morbidity phenomena",
   "means diseases not presented to the health care delivery system for treatment",
   "means that medical care is delivered, although not for the actual diagnosis",
   "indicates diseases of unknown etiology"
  ]
 },
 {
  "n": 12,
  "stem": "How does the incidence of cervical cancer rank among all female malignancies in Bhutan?",
  "opts": [
   "first place",
   "second place",
   "third place",
   "fourth place"
  ]
 },
 {
  "n": 13,
  "stem": "What is the mortality rate of rabies?",
  "opts": [
   "20-40%",
   "50-60%",
   "70-80%",
   "100%"
  ]
 },
 {
  "n": 14,
  "stem": "The World Health Day is celebrated on",
  "opts": [
   "May 12th",
   "April 7th",
   "April 13th",
   "December 18th"
  ]
 },
 {
  "n": 15,
  "stem": "All of these can be sterilized by autoclaving except:",
  "opts": [
   "Gloves",
   "Culture media",
   "Plastics",
   "Linen"
  ]
 },
 {
  "n": 16,
  "stem": "The most heat sensitive vaccine is:",
  "opts": [
   "BCG",
   "OPV",
   "DPT",
   "Measles"
  ]
 },
 {
  "n": 17,
  "stem": "BCG vaccination is CONTRAINDICATED:",
  "opts": [
   "unless tuberculin testing has been performed earlier",
   "in symptomatic and asymptomatic HIV-positive individuals",
   "in pregnancy",
   "in symptomatic HIV- positive patients"
  ]
 },
 {
  "n": 18,
  "stem": "Reconstituted BCG vaccine should be used within:",
  "opts": [
   "3 hours",
   "6 hours",
   "18 hours",
   "24 hours"
  ]
 },
 {
  "n": 19,
  "stem": "The Primary Schedule of hepatitis B vaccination is:",
  "opts": [
   "0, 1, 6 months",
   "3. 6 months",
   "1, 2, 12 months",
   "0, 1, 5 months"
  ]
 },
 {
  "n": 20,
  "stem": "The confirmatory test for paralytic poliomyelitis is a:",
  "opts": [
   "Stool examination",
   "CSF examination",
   "Nerve examination",
   "Blood examination"
  ]
 },
 {
  "n": 21,
  "stem": "All are barriers to good communication EXCEPT?",
  "opts": [
   "Service provider use simple words and language",
   "Lack of privacy",
   "Adolescents are unable to talk because of fear",
   "Insufficient time to explain"
  ]
 },
 {
  "n": 22,
  "stem": "Some misconception about communication are:",
  "opts": [
   "Communication solves all problems",
   "Communication physically breaks down",
   "The meaning we attach to a word will be the meaning everyone else attaches to the word",
   "All of the given options"
  ]
 },
 {
  "n": 23,
  "stem": "The person who attaches meaning to a message is called",
  "opts": [
   "Sender",
   "Encoder",
   "Transmitter",
   "Receiver"
  ]
 },
 {
  "n": 24,
  "stem": "After becoming infected by the HIV virus, a person can still test negative for HIV for up to",
  "opts": [
   "2 months",
   "4 months",
   "6 months",
   "1 year"
  ]
 },
 {
  "n": 25,
  "stem": "Major route of transmission of Hepatitis A is:",
  "opts": [
   "Feco oral route",
   "Parental route",
   "Sexual transmission",
   "Perinatal transmission"
  ]
 },
 {
  "n": 26,
  "stem": "The contraceptive failure rates is highest on typical use with",
  "opts": [
   "Condoms",
   "Exclusive breast feeding in the first six months",
   "Intrauterine device",
   "Oral contraceptives"
  ]
 },
 {
  "n": 27,
  "stem": "The term ‘parity' refers to",
  "opts": [
   "Total number of pregnancies a woman had",
   "Total number of births a woman had",
   "Total number of live births a woman had",
   "Total number of living children a woman has at the time of survey"
  ]
 },
 {
  "n": 28,
  "stem": "Which of the following factors has the greatest significance in the transmission of nosocomial infections?",
  "opts": [
   "nursing equipment",
   "medical instruments and devices",
   "contaminated hands of the staff",
   "ambient air"
  ]
 },
 {
  "n": 29,
  "stem": "The following are the contents of ORS except:",
  "opts": [
   "Sodium Chloride",
   "Potassium Chloride",
   "Sugar",
   "Calcium Carbonate"
  ]
 },
 {
  "n": 30,
  "stem": "Dental caries is caused due to deficiency of:",
  "opts": [
   "Iodine",
   "Iron",
   "Fluorine",
   "Copper"
  ]
 }
]"""
FIX = {
    1: {"opts": ["Size and density", "Fertility", "Mortality", "All of the above"]},
    2: {"opts": ["Higher population growth is hindering development and governments should invest in family planning programs",
                 "Underdevelopment and economic power relationships between the developing and developed world are perpetuating population growth in developing countries",
                 "Advancing gender equity and women's empowerment will play a key role in the success of family planning and other development programs",
                 "Family planning programs should be strengthened to achieve demographic objectives"]},
    19: {"opts": ["0, 1, 6 months", "3, 6 months", "1, 2, 12 months", "0, 1, 5 months"]},
    21: {"opts": ["The service provider uses simple words and language", "Lack of privacy", "Adolescents are unable to talk because of fear", "Insufficient time to explain"]},
    22: {"stem": "Some misconceptions about communication are:"},
    25: {"opts": ["Faeco-oral route", "Parenteral route", "Sexual transmission", "Perinatal transmission"]},
    26: {"stem": "The contraceptive failure rate on typical use is highest with"},
    30: {"stem": "Dental caries is associated with a deficiency of:", "opts": ["Iodine", "Iron", "Fluorine (fluoride)", "Copper"]},
}
KEY = {
    1: ("d", "Demography studies the size, density, composition and distribution of populations and the processes that change them: fertility, mortality and migration."),
    2: ("c", "The 1994 Cairo ICPD shifted from demographic targets to individual reproductive rights, holding that gender equality and women's empowerment are central to family planning and development."),
    4: ("b", "This is the standard (Dictionary of Epidemiology) definition of an epidemic: cases clearly in excess of normal expectancy in a community or region for a given period."),
    5: ("c", "Epidemiology is the study of the distribution and determinants of health-related states (disease risk) in human populations, and the application of this study to control health problems."),
    6: ("d", "Treatment of disease is secondary (early diagnosis and treatment) or tertiary prevention; health promotion, nutrition and immunisation are primary prevention."),
    8: ("c", "Focus group discussions are a qualitative method: they explore why people behave as they do, help design questionnaires and point to further investigation."),
    12: ("a", "Cervical cancer is the most common cancer among Bhutanese women (Bhutan Population-Based Cancer Registry 2019-2022; HPV Information Centre fact sheet), ahead of stomach and breast cancer."),
    13: ("d", "Once symptoms of rabies appear the disease is almost always fatal: the case-fatality rate is close to 100%."),
    14: ("b", "World Health Day is celebrated on 7 April, the founding day of WHO in 1948."),
    15: ("c", "Most plastics melt or deform at autoclave temperature (121 degC) and are sterilised by ethylene oxide or radiation; gloves, culture media and linen can be autoclaved."),
    16: ("b", "Oral polio vaccine is the most heat-sensitive of the routine vaccines; it is stored frozen and needs strict cold chain."),
    19: ("a", "The standard primary schedule of hepatitis B vaccine is three doses at 0, 1 and 6 months."),
    20: ("a", "Paralytic polio is confirmed by isolating poliovirus from stool samples (two samples 24 hours apart within 14 days of paralysis onset)."),
    21: ("a", "Simple words and language help communication; lack of privacy, fear and lack of time are barriers."),
    22: ("d", "Believing communication solves all problems, that it 'breaks down' physically, and that words mean the same to everyone are all common misconceptions."),
    23: ("d", "The receiver decodes the message and attaches meaning to it; the sender (encoder) creates and transmits it."),
    25: ("a", "Hepatitis A spreads mainly by the faeco-oral route through contaminated food and water."),
    26: ("a", "Of these methods, male condoms have the highest typical-use failure rate (about 13-18% in the first year); LAM (when its criteria are met) and the IUD fail far less often, and oral pills about 7-9%."),
    28: ("c", "Contaminated hands of health staff are the most important route of hospital-acquired (nosocomial) infection; hand hygiene is the key control measure."),
    29: ("d", "WHO ORS contains sodium chloride, potassium chloride, glucose (sugar) and trisodium citrate; calcium carbonate is not a component."),
    30: ("c", "Low fluoride intake is associated with dental caries; fluoride strengthens enamel."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A community diagnosis is best described as",
            ["Identifying the health problems and needs of a community and the factors that cause them, using data on the community", "Diagnosing illness in each household member during a home visit", "The clinical diagnosis made at the community's health centre", "A list of the diseases notified by the district hospital"], "a",
            "Community diagnosis uses health and other data to identify the main health problems and needs of a community and their causes, so that a community health programme can be planned."),
    new_mcq(2, T, "Subclinical infections, carriers and undiagnosed cases that health services do not see make up",
            ["The submerged part of the 'iceberg' of disease", "The tip of the iceberg", "The case-fatality rate", "The herd immunity threshold"], "a",
            "In the iceberg concept the clinical cases seen by health services are the visible tip; subclinical, carrier and undiagnosed cases form the larger hidden (submerged) part."),
    new_mcq(3, T, "BCG vaccine given at birth mainly protects young children against",
            ["Severe forms of tuberculosis such as TB meningitis and miliary TB", "Adult pulmonary tuberculosis in all cases", "Leprosy only", "Measles"], "a",
            "BCG protects young children well against severe disseminated TB (TB meningitis, miliary TB); its protection against adult pulmonary TB varies."),
    new_mcq(4, T, "The 'open vial' policy of WHO allows an opened multi-dose vial of which of the following vaccines to be used in later sessions (up to 28 days) if storage conditions are met?",
            ["Pentavalent (DTP-HepB-Hib) liquid vaccine", "BCG", "Measles-rubella (reconstituted)", "Yellow fever (reconstituted)"], "a",
            "The open vial policy applies to liquid vaccines with preservative (e.g. pentavalent, OPV, TT/Td, hepatitis B); reconstituted vaccines such as BCG and MR must be discarded within 6 hours or at the end of the session."),
    new_mcq(5, T, "After a needle-stick injury with blood from a person living with HIV, post-exposure prophylaxis (PEP) should be started",
            ["As soon as possible, and not later than 72 hours after the exposure", "Only after the health worker's own HIV test turns positive", "Within 7 to 14 days", "Within one month"], "a",
            "WHO advises starting HIV PEP as soon as possible, ideally within hours and no later than 72 hours after exposure, and continuing it for 28 days."),
    new_mcq(6, T, "Gravida refers to",
            ["The total number of pregnancies a woman has had, whatever their outcome", "The number of live children a woman has", "The number of births after 28 weeks", "The number of caesarean sections"], "a",
            "Gravidity counts all pregnancies (including the current one, miscarriages and abortions); parity counts births beyond the age of viability."),
]
SA = [
    saq(1, T, """Part II, question 1. The bar graph shows the age- and sex-disaggregated data of HIV cases detected in Bhutan (1993-2013); the x axis shows age groups of males and females and the y axis the number of positive cases detected (source: NACP, Ministry of Health). You are trying to win local support for HIV/AIDS programme activities in your district, and the District Multisectoral Task Force (MSTF) is an important stakeholder. Critically analyse the data in the graph and write down five pertinent findings you would share with the MSTF members.
a) Finding 1 (1 mark)
b) Finding 2 (1 mark)
c) Finding 3 (1 mark)
d) Finding 4 (1 mark)
e) Finding 5 (1 mark)""",
        [("a) Total 310 cases: females 159, males 151 - women are affected as much as men (feminisation of the epidemic)", 1),
         ("b) Most cases are in the productive age group 25-39 years (189 of 310, about 61%): loss of workforce and of parents; men peak at 30-39 (61), women at 25-29 (44)", 1),
         ("c) Women are infected younger: 15-24 years, 46 females vs 14 males (20-24: 37 vs 13; 15-19: 9 vs 1) - young women need targeted prevention (older partners, low condom use, sex work, gender power)", 1),
         ("d) 19 children under 5 (5 boys, 14 girls) and 7 aged 5-14 - mother-to-child transmission is still happening: antenatal HIV testing and PPTCT are needed", 1),
         ("e) Any other valid finding: men 40-49 more than women (21 vs 10); few cases at 50+; cumulative numbers are low but rising and many more are undetected (iceberg) - more testing, condoms, multisectoral action needed", 1)],
        """a) In all 310 HIV cases were detected from 1993 to 2013: 159 females and 151 males, so women are affected as much as or more than men.
b) The epidemic is concentrated in the most productive and reproductive age groups: 25-29 (89 cases) and 30-39 (100 cases) make up about 61% of all cases. Male cases peak at 30-39 years (61) and female cases at 25-29 (44); this threatens the workforce, families and the economy.
c) Young women are infected earlier than young men: at 20-24 years there are 37 female against 13 male cases, and at 15-19 years 9 against 1. This points to young women's higher vulnerability (older partners, transactional sex, low condom use, gender inequality) and the need for youth- and women-focused prevention.
d) Nineteen children under five (14 girls, 5 boys) and seven children aged 5-14 are infected, mostly through mother-to-child transmission: universal antenatal HIV testing, prevention of parent-to-child transmission and early infant diagnosis must be strengthened.
e) Among older adults, men outnumber women (40-49: 21 vs 10), and there are few cases over 50. The reported numbers are only the detected cases; many more people are likely undiagnosed, so the MSTF should support wider testing (VCT), condom promotion, awareness, reduction of stigma and multisectoral action (education, police, business, religious bodies, local government)."""
        , image="/papers/me/tech3-publichealth-2013-hiv-cases.png",
        issues=["Bar values read from the printed labels (males 5, 4, 1, 13, 45, 61, 21, 1; females 14, 3, 9, 37, 44, 39, 10, 3). Any five valid findings earn the marks."]),
    saq(2, T, """Part II, question 2. You are the District Health Officer of Thimphu Dzongkhag and visit Talakha Goenpa to supervise the monthly outreach for the monks. You measure the diastolic blood pressure (mmHg) of 9 older monks: 83, 90, 80, 105, 80, 85, 80, 74, 88.
a) Calculate (i) the mean, (ii) the median and (iii) the mode. (3 marks)
b) Calculate the percentage of monks who are hypertensive and require treatment. (1 mark)
c) Of the above three measures, which is the most commonly used? (1 mark)""",
        [("a) Mean = 765 / 9 = 85 mmHg (1); median: ordered 74, 80, 80, 80, 83, 85, 88, 90, 105 - the 5th value = 83 mmHg (1); mode = 80 mmHg (occurs 3 times) (1)", 3),
         ("b) Diastolic 90 mmHg or more = hypertension: 90 and 105, so 2 / 9 = 22.2% (accept 1/9 = 11.1% if 'above 90' is used and explained)", 1),
         ("c) The mean (arithmetic average) is the most commonly used measure of central tendency", 1)],
        """a) (i) Mean = sum / n = (83 + 90 + 80 + 105 + 80 + 85 + 80 + 74 + 88) / 9 = 765 / 9 = 85 mmHg.
(ii) Median: arrange in order - 74, 80, 80, 80, 83, 85, 88, 90, 105. With n = 9 the median is the (9 + 1)/2 = 5th value = 83 mmHg.
(iii) Mode: the most frequent value is 80 mmHg (three times).
b) A diastolic pressure of 90 mmHg or more is taken as hypertension needing treatment (JNC/WHO cut-off). Two monks (90 and 105 mmHg) qualify: 2 / 9 x 100 = 22.2%. (If only values above 90 are counted, 1 / 9 = 11.1%.) They should be confirmed with repeat readings and referred.
c) The mean is the most commonly used measure, because it uses every value and is the basis of further statistics; the median is preferred for skewed data."""),
    saq(3, T, """Part II, question 3. The National HIV/AIDS Control Programme has decided to expand Voluntary Counselling and Testing (VCT) services to all Basic Health Units in your dzongkhag. You must estimate the logistics and supplies needed, starting from the size of the population that will use VCT, without a local survey.
a) Name two sources of data you will use to identify the size of your target population. (2 marks)
b) You need more information to make the VCT service acceptable and accessible and decide to conduct audience research. Name three methods you may use. (3 marks)""",
        [("a) Any two: Population and Housing Census of Bhutan (2005)/ NSB population projections and Dzongkhag statistics; BHU/ hospital records and HMIS (annual health bulletin, VCT/ANC testing data, STI cases); village/ gewog household registers (village health worker records); NACP surveillance and behavioural survey data; school and monastery enrolment records", 2),
         ("b) Any three: focus group discussions; in-depth (key informant) interviews; short questionnaire/ exit interviews with clients; observation; community meetings/ participatory methods (mapping); review of existing reports", 3)],
        """a) Existing data sources: (1) the Population and Housing Census and National Statistics Bureau population projections/ Dzongkhag statistical yearbook, giving the number of people by age and sex in each gewog; (2) health information system data - BHU and hospital registers, the Annual Health Bulletin, antenatal care and STI clinic numbers, previous VCT/ HIV testing data and village health worker household records. National HIV programme surveillance and behavioural survey reports, and school, monastery and workplace records of the main target groups, may also be used.
b) Audience research methods: (1) focus group discussions with young people, women, drivers, monks etc. to learn their views on HIV testing and barriers; (2) in-depth or key-informant interviews with community leaders, teachers, health workers and people living with HIV; (3) a short structured questionnaire or exit interviews with BHU clients; observation and participatory community meetings can also be used."""),
    saq(4, T, """Part II, question 4. Match each statement with the correct term. Terms: A. Sensitivity; B. Specificity; C. Predictive value; D. Validity; E. Relative risk.
a) Indicates that the method or test in fact measures the targeted parameter. (1 mark)
b) Has a negative value in healthy individuals. (1 mark)
c) Has a positive value in ill individuals. (1 mark)
d) Indicates the risk of developing the disease if the individual is exposed to certain risk factors. (1 mark)
e) Indicates the proportion of patients among the cases shown positive by the method. (1 mark)""",
        [("a) D - Validity", 1), ("b) B - Specificity", 1), ("c) A - Sensitivity", 1), ("d) E - Relative risk", 1), ("e) C - Predictive value (positive predictive value)", 1)],
        """a) D - Validity: the extent to which a test measures what it is intended to measure.
b) B - Specificity: the proportion of healthy (disease-free) people who test negative.
c) A - Sensitivity: the proportion of ill people who test positive.
d) E - Relative risk: the risk of disease in the exposed divided by the risk in the unexposed; it shows how much an exposure raises the risk.
e) C - Predictive value: the positive predictive value is the proportion of people with a positive test who truly have the disease."""),
]
Q += SA
C1 = """Case 1: Cervical cancer talk to a women's group
You are invited to a local women's group (amtsu tsogpa) to give a talk on cervical cancer. The women have been sensitised on cervical cancer before, but the President of the group, Aum Chimmi, has arranged this talk because two members of their group have recently died of the disease. The women are very concerned and have many doubts to clarify. You decide to give a presentation on cervical cancer followed by a question and answer session."""
B = "B. Several members of the group have teenage daughters and want more information on the recently introduced vaccine their daughters are receiving in school."
C = "C. The women's group wants information on cervical cancer."
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("A. You want to pass important messages on cervical cancer to this audience through your presentation. Write down 10 key messages in bullet points. (Base your answer on your experience in the districts and think about the key factors related to late detection of cervical cancer.)", 10,
       [("Any ten messages, 1 mark each: cervical cancer is the commonest cancer in Bhutanese women; caused by long-term HPV infection (sexually transmitted); it is preventable and curable if found early; get screened regularly (Pap smear/ VIA/ HPV test) even without symptoms; screening is free at health centres; report warning signs early (bleeding after sex, between periods or after menopause, foul discharge, pain); do not be shy or afraid - female health workers and privacy are available; have daughters (and sons) vaccinated against HPV; delay sexual debut, limit partners, use condoms; do not smoke; collect and act on results, complete referral and treatment; tell other women; late detection is due to shyness, fear, no symptoms early, distance, low awareness, not collecting results", 10)],
       """Key messages:
- Cervical cancer is the most common cancer among women in Bhutan, and it kills women who could have been saved.
- It is caused by long-lasting infection with human papillomavirus (HPV), which spreads through sexual contact; almost every sexually active woman can be exposed.
- It develops slowly over 10-15 years through pre-cancer changes that can be found and treated before cancer develops.
- Every woman in the screening age group should be screened regularly (Pap smear, VIA or HPV test) even if she feels well; it is free at hospitals and BHUs.
- In the early stage there are no symptoms - waiting for symptoms means late detection. Most women in Bhutan are diagnosed late because of shyness, fear of the test or the result, lack of symptoms, distance and costs of travel, and not collecting results.
- See a health worker at once for bleeding after intercourse, between periods or after menopause, a foul-smelling discharge, or pelvic or back pain.
- The examination is quick and private, and a female health worker can do it; there is nothing to be ashamed of.
- Collect your results and complete any follow-up and treatment; pre-cancer is treated simply and cancer found early can be cured.
- Protect your daughters (and sons) with the HPV vaccine given in school; reduce risk by delaying first sex, limiting partners, using condoms and not smoking.
- Share these messages with other women in the village - one woman screened can save a family."""),
    it(f"{B}\n(i) Which vaccine are they talking about? In which year was it integrated into the routine immunisation schedule of Bhutan? Why?", 5,
       [("Human papillomavirus (HPV) vaccine (quadrivalent, Gardasil)", 1.5),
        ("Introduced in 2010 (girls aged 12, with a catch-up campaign for girls up to 18) - Bhutan was the first low/middle-income country with a national HPV programme", 1.5),
        ("Why: cervical cancer is the commonest cancer and a leading cause of cancer death in Bhutanese women; screening coverage was low and cases presented late; the vaccine prevents infection with HPV 16/18 (about 70% of cervical cancers); donated vaccine (partnership) made it affordable", 2)],
       """(i) It is the human papillomavirus (HPV) vaccine - the quadrivalent vaccine (Gardasil) protecting against HPV types 6, 11, 16 and 18. Bhutan introduced it into its national immunisation programme in 2010, vaccinating 12-year-old school girls with a catch-up campaign for older girls (13-18 years), and became the first low- or middle-income country to do so. Reason: cervical cancer was (and is) the most common cancer among Bhutanese women, most cases were detected late, screening coverage with Pap smears was low, and the vaccine given before sexual debut prevents infection with the HPV types that cause about 70% of cervical cancer; a donation partnership made a national programme possible."""),
    it(f"{B}\n(ii) The vaccine protects girls against four main types of the virus. Name the four types and say which type protects against which disease. How many doses would you recommend for full protection?", 5,
       [("HPV 16 and 18 - cervical cancer (about 70%) and other anogenital and throat cancers", 2),
        ("HPV 6 and 11 - genital warts (about 90%) and recurrent respiratory papillomatosis", 2),
        ("Doses: 3 doses at 0, 2 and 6 months when introduced in 2010; 2 doses 6-12 months apart for girls aged 9-14 (Bhutan from 2016); WHO since 2022 accepts 1 or 2 doses - follow the current national schedule", 1)],
       """(ii) The quadrivalent vaccine covers HPV types 6, 11, 16 and 18. Types 16 and 18 are high-risk types that cause about 70% of cervical cancers (and some vulval, vaginal, anal, penile and throat cancers). Types 6 and 11 are low-risk types that cause about 90% of genital warts and recurrent respiratory papillomatosis. Doses: when it was introduced in 2010 the schedule was 3 doses (0, 2 and 6 months); from 2016 Bhutan followed WHO in giving 2 doses at least 6 months apart to girls aged 9-14. Since 2022 WHO also accepts a single dose for 9-20-year-olds, so the current national schedule should be followed."""),
    it(f"{B}\n(iii) Provide information on the vaccine (dose, route and vaccination schedule) so that mothers can make sure their daughters complete the doses. Enter the information in columns: vaccine, dose, route, schedule.", 5,
       [("Vaccine: HPV (quadrivalent) vaccine", 1),
        ("Dose: 0.5 mL", 1),
        ("Route: intramuscular, deltoid (upper arm)", 1.5),
        ("Schedule: girls about 12 years (class 6) in school; 2 doses 6 (to 12) months apart (3 doses at 0, 2, 6 months in 2010, or for those 15 years and older or immunocompromised); follow the current national schedule", 1.5)],
       """Vaccine | Dose | Route | Schedule
HPV vaccine (quadrivalent, types 6/11/16/18) | 0.5 mL per dose | Intramuscular injection in the deltoid muscle of the upper arm | Given in school to girls of about 12 years: dose 1, then dose 2 six to twelve months later (2-dose schedule for 9-14 years). Girls who start at 15 or more, or who are immunocompromised, need 3 doses (0, 1-2 and 6 months). In 2010 the schedule was 3 doses (0, 2, 6 months).
Mothers should keep the vaccination card and make sure the second dose is not missed."""),
    it(f"{C}\n(i) Mention five risk factors of cervical cancer.", 5,
       [("Any five, 1 mark each: persistent high-risk HPV infection (16, 18); early sexual debut; multiple sexual partners (or partner with many partners); many pregnancies/ early first pregnancy; long-term oral contraceptive use (over 5 years); smoking; HIV infection/ immunosuppression; other STIs (chlamydia, herpes); never or rarely screened; low socio-economic status; poor genital hygiene", 5)],
       """Risk factors: (1) persistent infection with high-risk HPV types (especially 16 and 18) - the necessary cause; (2) early start of sexual activity and early marriage; (3) multiple sexual partners, or a husband with multiple partners; (4) high parity and early first pregnancy; (5) smoking tobacco; also long-term use of oral contraceptive pills (more than 5 years), HIV infection or other immunosuppression, other sexually transmitted infections, never having been screened, and poverty with poor access to services."""),
    it(f"{C}\n(ii) Tell them about the strategies to prevent cervical cancer, i.e. primary prevention strategies.", 5,
       [("HPV vaccination of girls (and boys) aged 9-14 before sexual debut", 2),
        ("Health education and sexual health: delay first sex, fewer partners, condom use, male circumcision, treat STIs", 2),
        ("Avoid tobacco; healthy lifestyle; community awareness and school health programmes", 1)],
       """Primary prevention stops HPV infection or cancer developing in the first place: (1) HPV vaccination of girls aged 9-14 (and boys) before they become sexually active - the most effective measure; (2) health education and comprehensive sexuality education: delaying sexual debut, having fewer sexual partners, faithful relationships and correct, consistent condom use; (3) prevention and treatment of other STIs and HIV, and male circumcision which lowers HPV transmission; (4) avoiding tobacco smoking; (5) community and school awareness programmes. (Screening and treatment of pre-cancer is secondary prevention and should still be promoted.)"""),
    it(f"{C}\n(iii) Tell them about the signs and symptoms of cervical cancer.", 5,
       [("Early stage: often no symptoms - why screening matters", 1),
        ("Abnormal vaginal bleeding: after intercourse (post-coital), between periods, after menopause, heavier or longer periods", 2),
        ("Foul-smelling, watery or blood-stained vaginal discharge; pain during intercourse", 1),
        ("Advanced: pelvic/ back/ leg pain, leg swelling, weight loss, tiredness (anaemia), urinary or bowel problems (fistula), kidney failure", 1)],
       """Early cervical cancer and pre-cancer usually cause no symptoms, which is why regular screening is needed. Symptoms include: abnormal vaginal bleeding - after intercourse, between periods, after menopause, or heavier and longer periods; an unusual watery, blood-stained or foul-smelling vaginal discharge; pain or discomfort during intercourse. In advanced disease: pain in the pelvis, lower back or legs, swelling of one leg, loss of appetite and weight, tiredness from anaemia, difficulty or pain in passing urine or stools, leakage of urine or stool from the vagina (fistula) and kidney failure."""),
    it("D. Some women are confused and ask: \"We are told that our daughters are being vaccinated in schools to protect them from cervical cancer. Do they still need Pap smear screening in the future, i.e. after the age of 20 years?\" Give an explanation.", 5,
       [("Yes, they still need screening", 1),
        ("The vaccine protects against HPV 16/18 (about 70% of cervical cancers), not all high-risk types (31, 33, 45 etc.)", 1.5),
        ("It does not treat an infection acquired before vaccination; protection depends on completing doses; duration being studied", 1.5),
        ("So vaccinated women should still be screened when they reach the screening age (national guideline, e.g. Pap/ VIA or HPV test from about 25-30 to 65 years) and see a health worker for symptoms", 1)],
       """Yes. The vaccine greatly reduces the risk but does not remove it, so vaccinated girls will still need screening when they reach the screening age. Reasons: (1) the quadrivalent vaccine protects against HPV 16 and 18, which cause about 70% of cervical cancers - other high-risk types (31, 33, 45, 52, 58 and others) cause the rest; (2) the vaccine prevents new infection but does not treat an infection already present, so a girl infected before vaccination is not protected; (3) protection depends on receiving the full doses. Therefore every woman, vaccinated or not, should be screened at the ages set by the national programme (in Bhutan Pap smear/ VIA screening was offered to women about 25-65 years; the programme now also uses HPV testing) and should see a health worker promptly for any warning signs."""),
    it("E. Since HPV is transmitted through the sexual route, several women ask you about vaccinating boys and men. What would be your best answer?", 5,
       [("HPV also causes disease in men: genital warts, anal, penile and throat (oropharyngeal) cancers; men transmit HPV to women", 2),
        ("Vaccinating boys gives direct protection and adds herd protection for women; vaccine is safe and effective in males", 1.5),
        ("Bhutan extended HPV vaccination to boys (gender-neutral programme, about 2020-2021); girls remain the priority when supply is limited; condoms and fewer partners also help", 1.5)],
       """HPV infects men too. It causes genital warts and cancers of the anus, penis and throat in men, and men pass the virus to their partners. The vaccine is safe and effective in boys, so vaccinating boys protects them directly and also reduces the spread of HPV to girls and women (herd protection), which speeds up the elimination of cervical cancer. In 2013, when vaccine supply and money were limited, the priority was to vaccinate girls, who carry the greatest burden; Bhutan has since extended HPV vaccination to boys (a gender-neutral programme, from about 2020-2021). Meanwhile men can protect their partners by delaying sex, having fewer partners and using condoms."""),
])
C2 = """Case 2: Acute febrile illness at a sheydra in Tsirang
You are the DHO of Tsirang Dzongkhag. At 4.50 pm on a Friday you receive a call from Tobgay, the Health Assistant at Pataley BHU. He sounds stressed: in the last two weeks he has seen an increasing number of cases of acute febrile illness at his BHU. Tobgay has just passed out from the RIHS and is not well informed about routine reporting. Most of the patients were monks from the local sheydra about 2 miles from the BHU; cases among the local community are not significantly higher than last year.
As a field investigator you must verify the problem before raising the alarm. You form a small team (a doctor and a laboratory technician) and arrive at the sheydra on Saturday afternoon. The BHU clinic register shows 91 of the 120 monks were affected. Most recovered fully without treatment; 40 were still ill. There were no admissions or deaths. A senior monk tells you that 10 senior monks recently returned from Bodh Gaya and were among the first cases. From the clinic register you tabulate:
Symptom - number with symptom: malaise (general discomfort) 90; myalgia (muscle aches) 87; fever 83; chills 83; headache 83; cough 51; dizziness 48; nausea 41; chest pain 40; joint pain 38; sore throat 28; abdominal pain 23; confusion 18; bizarre dreams 5; irritability 2."""
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("a) Which group of symptoms would you use to decide whether a patient is a 'case'?", 3,
       [("The most common symptoms (present in over 90% of the 91 ill): malaise, myalgia, fever, chills and headache", 2),
        ("Write as a case definition with person, place and time: a monk (or resident) of the sheydra with fever plus at least two of malaise, myalgia, chills or headache since [date] onwards", 1)],
       "Use the symptoms present in almost all ill monks: malaise (90), myalgia (87), fever (83), chills (83) and headache (83). Case definition: any monk or resident of the sheydra in Pataley with onset of fever and at least two of malaise, muscle aches, chills or headache in the period from two weeks before the visit (with the date of the first case) onwards."),
    it("b) Why would you not want to include a symptom such as 'sore throat' in your definition?", 1,
       [("Only 28 of 91 (31%) had sore throat - it is not specific or common to the outbreak; including it would miss most cases and include other common illnesses (lower sensitivity/ specificity)", 1)],
       "Only 28 of the 91 ill monks (about 31%) had a sore throat, so it is not characteristic of this illness; requiring it would miss most cases, and as an alternative it would pull in people with ordinary colds and sore throats, making the case definition less accurate."),
    it("c) What is the attack rate among the monks at the time of your arrival on Saturday? (Show your working.)", 2,
       [("Attack rate = cases / population at risk x 100 = 91 / 120 x 100", 1), ("= 75.8% (about 76%)", 1)],
       "Attack rate = number of new cases during the outbreak / population at risk x 100 = 91 / 120 x 100 = 75.8%."),
    it("d) What information do you need in order to develop a hypothesis?", 5,
       [("Time: dates of onset of each case - epidemic curve, incubation period, first (index) cases", 1),
        ("Place: where cases live, sleep, eat and study in the sheydra (dormitory, classes), water and food sources, links with community", 1),
        ("Person: age, sex, seniority, travel history (Bodh Gaya returnees), contacts, vaccination status, underlying illness", 1),
        ("Clinical details and lab results: symptoms, duration, severity, signs (rash, jaundice), test results", 1),
        ("Exposures: common food/ water, gatherings, animals, mosquitoes/ vectors, illness in visitors; interviews with cases, monks and HA; local disease patterns and literature", 1)],
       "To form a hypothesis I need: (1) time - date of onset for each case to draw an epidemic curve, identify the first cases and estimate the incubation period and type of spread (point source or person to person); (2) place - where cases sleep, eat, study and pray, the water supply, kitchen and toilets, and any spread to the community (spot map); (3) person - age, sex and class of the monks, travel history (who went to Bodh Gaya and when), contact with the returnees, visitors, vaccination status; (4) clinical picture - full symptoms, duration, severity, signs such as rash, jaundice or bleeding, and any laboratory results; (5) possible exposures - shared food and water, ceremonies or gatherings, mosquitoes or other vectors, animals. Interviews with the ill and well monks, the senior monks and the HA, and knowledge of diseases common in Bihar and in Tsirang, complete the picture."),
    it("e) Considering the geographic location and travel history, which five infectious diseases do you suspect the monks might have, and why? (This is your differential diagnosis.)", 5,
       [("Influenza (seasonal or pandemic H1N1) - fever, chills, myalgia, headache, cough, high attack rate in a crowded closed community, rapid person-to-person spread", 1),
        ("Dengue fever - fever, headache, severe myalgia/ joint pain; endemic in Bihar and southern Bhutan (Tsirang foothills), Aedes mosquitoes", 1),
        ("Malaria - fever with chills, headache; Bihar and southern Bhutan are malarious; travel history", 1),
        ("Chikungunya - fever with joint pain, myalgia; Aedes; outbreaks in India", 1),
        ("Others (any): typhoid fever, leptospirosis, scrub typhus, Japanese encephalitis (confusion), measles, COVID-like viral respiratory infection - with reason", 1)],
       "Differential diagnosis: (1) Influenza (seasonal or pandemic H1N1): sudden fever, chills, headache, myalgia, malaise and cough, spreading rapidly from person to person in a crowded sheydra after travellers returned from a large pilgrimage gathering. (2) Dengue fever: fever, headache, muscle and joint pain; dengue is common in Bihar and in the southern foothills of Bhutan where Aedes mosquitoes live. (3) Malaria: fever with chills and headache; Bihar and southern Bhutan are malaria areas. (4) Chikungunya: fever, muscle and joint pain, Aedes-borne, with large outbreaks in India. (5) Typhoid (enteric) fever: fever, headache, abdominal pain and nausea, linked with food and water. Other possibilities: Japanese encephalitis (confusion, bizarre dreams), scrub typhus and leptospirosis."),
    it("f) Do you think this is an outbreak? Define an outbreak.", 3,
       [("Yes: 91 of 120 monks ill in 2 weeks (attack rate 76%) is far above the expected number of cases in the sheydra (cases in the community were at the usual level)", 1.5),
        ("Definition: the occurrence of cases of a disease in excess of what is normally expected in a defined community, place or season (often a localised epidemic; two or more linked cases)", 1.5)],
       "Yes. Ninety-one of 120 monks became ill within about two weeks - an attack rate of 76% - which is far more than is normally expected in the sheydra, while community cases stayed at last year's level, showing clustering in one group. An outbreak is the occurrence of more cases of a disease than normally expected in a particular community, geographic area or season; it is a localised epidemic, and for some diseases (e.g. cholera, polio) even a single case or two linked cases count."),
    it("g) Which types of samples would you take to try to identify the organism responsible for the outbreak?", 3,
       [("Nasopharyngeal and throat swabs (in viral transport medium) from ill monks within 3-5 days of onset - influenza/ respiratory viruses", 1),
        ("Blood: for malaria smear/ RDT, dengue NS1/ IgM, culture (typhoid), serology (paired acute and convalescent sera), full blood count", 1),
        ("Others as indicated: stool, urine, CSF in confused patients; water and food samples; collect from early, untreated cases and keep cold chain", 1)],
       "From 5-10 recently ill, untreated monks: (1) nasopharyngeal and throat swabs in viral transport medium, kept cold, for influenza and other respiratory viruses (PCR at the Royal Centre for Disease Control); (2) blood - thick and thin smears or RDT for malaria, serum for dengue NS1/ IgM and chikungunya IgM, blood culture for typhoid, and paired acute and convalescent sera for antibody tests; (3) where indicated, stool and urine, CSF from monks with confusion, and water samples from the sheydra supply."),
    it("h) Which tests do you think need to be done?", 2,
       [("RT-PCR (or rapid test) for influenza A/B and subtype on swabs; malaria RDT/ smear; dengue NS1/ IgM ELISA, chikungunya IgM", 1),
        ("Complete blood count (platelets, white cells), blood culture/ Widal for typhoid; water quality tests if indicated", 1)],
       "Rapid influenza test and RT-PCR for influenza A/B with subtyping (e.g. H1N1, H3N2) on the swabs; malaria rapid diagnostic test and blood smear; dengue NS1 antigen and IgM ELISA and chikungunya IgM; complete blood count (low platelets suggest dengue; white cell count); blood culture (and Widal) for typhoid; scrub typhus IgM; and bacteriological testing of drinking water if a water-borne cause is suspected."),
    it("i) What is your likeliest diagnosis in this case? Give a reason.", 2,
       [("Influenza (influenza-like illness, e.g. pandemic H1N1/ seasonal influenza)", 1),
        ("Reason: sudden fever, chills, malaise, myalgia, headache with cough; very high attack rate in a crowded, closed community; person-to-person spread starting with travellers from a mass gathering in India; short self-limiting illness, no deaths; little spread by vector (community not affected)", 1)],
       "Influenza (influenza-like illness, such as seasonal or pandemic H1N1 influenza). Reasons: the symptoms (sudden fever, chills, malaise, myalgia, headache, with cough in more than half) match influenza; the attack rate was very high (76%) in a crowded residential community where monks sleep, eat and pray together; the first cases were monks returning from a large gathering at Bodh Gaya, and the illness then spread person to person within two weeks; most recovered without treatment and nobody died; a mosquito-borne disease would also have affected the surrounding community. Laboratory confirmation is needed."),
    it("j) The disease is clearly infectious. What everyday precautions can the monks take to protect their own health and that of their communities?", 5,
       [("Hand hygiene: frequent hand washing with soap and water (or alcohol rub)", 1),
        ("Respiratory etiquette: cover coughs and sneezes (tissue/ elbow), masks for the ill, no spitting", 1),
        ("Isolate ill monks (separate room), rest at home, avoid gatherings/ visitors and travel while ill; stay away until 24 hours without fever", 1),
        ("Ventilation of dormitories and classrooms, less crowding, clean shared surfaces and utensils, do not share cups", 1),
        ("Seek care early for danger signs; good nutrition and fluids; influenza vaccination for high-risk people; mosquito protection if vector-borne (nets, repellents)", 1)],
       "1. Wash hands often with soap and water, especially after coughing or sneezing and before eating. 2. Cover the mouth and nose with a tissue or the elbow when coughing or sneezing, wear a mask when ill, and do not spit. 3. Ill monks should rest in a separate, well-ventilated room, not attend prayers, classes or community events and not travel until at least 24 hours after the fever ends; limit visitors. 4. Keep dormitories, classrooms and prayer halls well ventilated and less crowded, clean shared surfaces, and do not share cups, plates or bedding. 5. Drink plenty of fluids, eat well, report early to the BHU if breathless, very weak or confused, and get the seasonal influenza vaccine when offered; if a mosquito-borne disease is found, sleep under insecticide-treated nets and clear mosquito breeding sites."),
    it("k) In investigating an outbreak speed is essential, but getting the right answer is essential too, so epidemiologists approach investigations systematically. Write down ten steps you will follow after you are informed about an outbreak.", 10,
       [("1 Prepare for field work (team, supplies, permission, contacts); 2 establish the existence of an outbreak (compare with expected numbers)", 2),
        ("3 Verify the diagnosis (clinical review, lab); 4 construct a working case definition", 2),
        ("5 Find cases systematically and record information (line list); 6 perform descriptive epidemiology (time, place, person; epidemic curve)", 2),
        ("7 Develop hypotheses; 8 evaluate hypotheses (analytical study: cohort/ case-control); refine and do more studies (environmental, lab)", 2),
        ("9 Implement control and prevention measures (as early as possible); 10 communicate findings (report) and maintain surveillance", 2)],
       "1. Prepare for field work: form the team, collect supplies and sample kits, inform supervisors and contacts. 2. Establish the existence of an outbreak by comparing the observed number of cases with the expected number (past records). 3. Verify the diagnosis: review clinical findings, examine patients and confirm with laboratory tests. 4. Construct a working case definition (clinical criteria with time, place and person). 5. Find cases systematically (registers, active search, health workers) and record them in a line list. 6. Perform descriptive epidemiology: epidemic curve (time), spot map (place) and characteristics of cases (person), and calculate attack rates. 7. Develop hypotheses about the source, mode of transmission and exposures. 8. Evaluate the hypotheses with analytical studies (cohort or case-control) and, if needed, refine them with further environmental and laboratory studies. 9. Implement control and prevention measures - as early as possible, even before the investigation is complete. 10. Communicate findings - a written report and feedback to the community, health authorities and media - and maintain surveillance to see that the measures work and detect new cases."),
    it("l) Prepare a media report.", 5,
       [("Clear headline and who/ what/ where/ when: illness among monks of the sheydra in Pataley, Tsirang; 91 of 120 ill, no deaths", 1.5),
        ("What is being done: investigation team, samples sent, sick monks isolated and cared for, situation under control", 1.5),
        ("Advice to the public: hygiene, cover coughs, seek care early, no need for panic; contact for information", 1.5),
        ("Factual, simple, no names of patients, issued by the responsible authority with date", 0.5)],
       "PRESS RELEASE - Dzongkhag Health Sector, Tsirang (date)\nOutbreak of fever among monks at Pataley sheydra under investigation\nThe Dzongkhag health team is investigating an outbreak of acute fever at the sheydra near Pataley BHU, Tsirang. Over the past two weeks 91 of the 120 monks have had fever, body aches, headache and chills, some with cough. Most have recovered without treatment, 40 are still ill and are being cared for at the sheydra; no one has needed admission and there have been no deaths. Cases in the surrounding community remain at the usual level.\nA team of a doctor, laboratory technician and the District Health Officer visited the sheydra on Saturday, examined the patients and sent samples to the Royal Centre for Disease Control to find the cause; influenza is suspected. The ill monks have been separated from the others and the sheydra is being advised on hygiene.\nThe public is advised not to panic. Please wash hands often with soap, cover coughs and sneezes, keep sick family members at home and visit the nearest health centre early if you have fever with difficulty breathing or are very weak. Further information will be released when test results are available. Contact: District Health Officer, Tsirang (phone)."),
    it("m) With whom else will you share the above information? Why?", 4,
       [("Ministry of Health / Royal Centre for Disease Control (surveillance, NEWARS reporting, lab support, national response, notifiable disease) and Department of Public Health", 1),
        ("Dzongkhag administration (Dzongdag), gewog and local leaders - resources and community mobilisation; hospital and nearby BHUs - case finding, preparedness", 1),
        ("Sheydra/ monastic body (Zhung Dratshang, Dratshang Lhentshog) and lam - cooperation, control measures in monastic institutions; schools", 1),
        ("Community and media - awareness, prevent rumours; HA Tobgay - feedback and training on reporting; neighbouring dzongkhags if travel-related", 1)],
       "1. The Ministry of Health - Royal Centre for Disease Control and the Communicable Disease Division - through the national early warning and surveillance system, because outbreaks must be notified, they provide laboratory confirmation and support, and other areas may be affected. 2. The Dzongkhag administration (Dzongdag), gewog administration and local leaders, for resources, coordination and community support. 3. The sheydra authorities and the monastic body (Zhung Dratshang/ Dratshang Lhentshog), so that control measures are applied in this and other monastic schools and travel of monks is managed. 4. The district hospital and neighbouring BHUs and dzongkhags, for case finding and preparedness; the community, schools and media, to prevent panic and rumours; and Tobgay the HA, with feedback and training on routine reporting."),
])
PATTERN = STANDARD

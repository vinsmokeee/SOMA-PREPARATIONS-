"""ME Technical Paper III (Subject Specialisation Paper), Public Health, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Public Health paper (the latest). Part II was printed as two 10-mark questions; it is
re-marked to four short answers x 5: (1) Q1 a) indicator- and event-based surveillance; (2) Q1 e) attributes of a good
surveillance system (re-marked 2 -> 5); (3) Q2 fill-in blanks a), b), c), f); (4) a new short answer (marked new) on
time, place and person (from Q2 e). Left out as unconfirmable: Q1 b)-d) (numbers of NEWARS reportable/ weekly/ immediately
notifiable diseases), Q2 d) (cohort assessment quarter) and Q2 g) (year of rubella elimination certification).
Case I Q2 e) (national IHR focal point) and the list of recent PHEICs should be checked by an expert.
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 13 (cancers and infectious agents).
Replaced by new MCQs (marked new): 4 (raised BP is also modifiable), 8 (year of a national health conference - could not be
confirmed), 22 ('all of the above' as the EXCEPT option), 28 (news media are used in event-based surveillance),
29 (programme figures could not be confirmed).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Public Health): BCSE 2023, batch 1"
GROUP_TAG = "publichealth2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "public-health"
ADDS_TO_PAPER = True  # 2025 is the latest Public Health paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Public Health", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Public Health"

MCQ = r"""[
{
"n": 1,
"stem": "Which model for health is represented by the following statement: “Vaccines have the same physiologic mechanism whether administered in the United States or Bhutan. This is why they work, why they have led to a global reduction in vaccine-preventable illnesses such as measles and polio.”",
"opts": [
"Sociocultural Model",
"Universal Coverage Model",
"Biomedical Model",
"Primary Care Model"
]
},
{
"n": 2,
"stem": "Which of the following determinants of health can be associated with alcohol and tobacco use and abuse?",
"opts": [
"Political stability",
"Exposure to mass media",
"Poor sanitation",
"Malnutrition"
]
},
{
"n": 3,
"stem": "Which statement best describes about the global epidemiology and burden about NCDs?",
"opts": [
"Globally, cardiovascular diseases account for most NCD deaths annually, followed by cancers, respiratory diseases and diabetes.",
"Globally, cancers account for most NCD deaths annually, followed by cardiovascular diseases, respiratory diseases and diabetes.",
"Globally, diabetes account for most NCD deaths annually, followed by cardiovascular diseases, respiratory diseases and cancers.",
"Globally, respiratory diseases account for most NCD deaths annually, followed by cardiovascular diseases, cancers and diabetes."
]
},
{
"n": 4,
"stem": "All of the following are the modifiable risk factors contributing to NCDs EXCEPT",
"opts": [
"Unhealthy diet",
"Raised blood pressure",
"Tobacco use",
"Physical inactivity"
]
},
{
"n": 5,
"stem": "Choose the most appropriate statement about evolving model of care for NCDs.",
"opts": [
"Geared towards acute conditions",
"Doctor dependent and hospital centered",
"Patient as passive recipient",
"Team based continuous care with patient as a partner"
]
},
{
"n": 6,
"stem": "Head and neck cancers are the third most common cancer in Bhutan. What are the most common modifiable risk factors within Bhutan’s context for these cancers?",
"opts": [
"Tobacco use, betel nut, and alcohol usage",
"Tobacco use, physical inactivity, and unhealthy diet",
"Family history, excessive salt intake and betel nut consumption",
"Both (a) and (c)"
]
},
{
"n": 7,
"stem": "Mental health disorder is recognized as one of the major public health issues today. Which of the following are major determinants of mental health disorder?",
"opts": [
"Socialeconomic factors",
"Genetic factors",
"Family and working environment",
"All of the above"
]
},
{
"n": 8,
"stem": "The notifiable diseases for surveillance and reporting in Bhutan was first recommended in one of the National Health conferences to then then Public Health Laboratory. What was the year of this conference?",
"opts": [
"2009",
"2002",
"2007",
"2016"
]
},
{
"n": 9,
"stem": "The level of prevention in which the emergence of risk factors of a chronic disease in a population is prevented is called",
"opts": [
"Primary prevention",
"Primordial prevention",
"Secondary prevention",
"Tertiary prevention"
]
},
{
"n": 10,
"stem": "In terms of costs, what is/are the best buys for NCDs response?",
"opts": [
"Invest in both population and individual measures",
"Take actions on risk factors particularly tobacco",
"Adopt integrated primary care approach",
"All of the above"
]
},
{
"n": 11,
"stem": "The strategy for primary level of prevention for Rheumatic Health Disease (RHD) is to",
"opts": [
"treat RHD with heart failure medication and anti-coagulation.",
"treat Group A Streptococcal Infection (GAS) pharyngitis with antibiotics.",
"treat Acute Rheumatic Fever with injection Benzathine Penicillin.",
"perform surgery for valve repair or replacement."
]
},
{
"n": 12,
"stem": "What percentages of cancers are preventable through primary level intervention?",
"opts": [
"20 %",
"40%",
"60%",
"75%"
]
},
{
"n": 13,
"stem": "Identify a pair of cancers with a risk factor related to infectious agents from the following.",
"opts": [
"Lungs and Liver cancers",
"Cervical and Breast Cancers",
"Stomach and Cervical Cancers",
"Head and Neck cancers"
]
},
{
"n": 14,
"stem": "What should be included for the Primary Health Centre (PHC) monitoring program in service with care and compassion?",
"opts": [
"The team should visit the health facility without prior notice to the PHC staff.",
"The team should only talk with the staff trained on PEN HEARTS and leave out other staff of the PHC.",
"Observe and assess the services using the standard checklist.",
"Conduct a debriefing of the visit after a week."
]
},
{
"n": 15,
"stem": "An adverse effect of a preventive, therapeutic or diagnostic procedure which causes disability or death is called",
"opts": [
"Nosocomial infection",
"Iatrogenic disease",
"Opportunistic infection",
"Sequelae"
]
},
{
"n": 16,
"stem": "_____________ refers to the work of health care professionals who act as a first point of consultation for all patients within the health care system?",
"opts": [
"Primary care",
"Secondary care",
"Urgent care",
"None of the above"
]
},
{
"n": 17,
"stem": "Which of the following is TRUE about the International Health Regulation (IHR 2005)?",
"opts": [
"The IHR (2005) aim to prevent, protect against, control and respond to the international spread of disease.",
"IHR avoids unnecessary interference with international traffic and trade.",
"The responsibility for implementing the IHR (2005) rests upon all the member States.",
"All of the above"
]
},
{
"n": 18,
"stem": "Virulence is an agent characteristic which refers to",
"opts": [
"the ability to infect susceptible host.",
"a measure of the degree of disease that a pathogen causes.",
"a degree of organism to cause clinical disease.",
"the proportion of exposed persons who become infected."
]
},
{
"n": 19,
"stem": "The time period between exposure of host to until it becomes infectiousness is termed as",
"opts": [
"Infectious period",
"Latent period",
"Incubation period",
"Susceptibility period"
]
},
{
"n": 20,
"stem": "In the multifactorial disease causation theory, which of the following is NOT true of the necessary cause?",
"opts": [
"Infectious diseases always have necessary causes",
"Lung cancer is NCD and do not always have necessary cause",
"It is commonly observed that one necessary cause is also a sufficient cause all by itself",
"In genetic disorder like Down’s syndrome, the chromosomal abnormality is necessary and sufficient cause by itself"
]
},
{
"n": 21,
"stem": "Factor A, B or C can each individually cause a certain disease without the other two factors, but only when followed by exposure to factor X. Exposure to factor X alone is not followed by the disease, but the disease never occurs in the absence of exposure to factor X. Factor X is",
"opts": [
"a necessary and sufficient cause.",
"a necessary but not sufficient cause.",
"a sufficient, but not necessary cause.",
"neither necessary nor sufficient."
]
},
{
"n": 22,
"stem": "The significance of statistical association observed between exposure and outcome variables in epidemiological studies depends on the following factors EXCEPT",
"opts": [
"Magnitude of the difference",
"Variability of the difference",
"Sample size",
"All of the above"
]
},
{
"n": 23,
"stem": "Which of the following is NOT the Bradford-Hill criteria used in assessment to establish causal inference between exposure and outcome?",
"opts": [
"Systemic relationship",
"Experimental evidence",
"Dose-response relationship",
"Specificity of association"
]
},
{
"n": 24,
"stem": "Amongst the epidemiological study design, which of the following provides the strongest evidence for causality between a risk factor and outcome?",
"opts": [
"Ecological studies",
"Case-control studies",
"Cohort study",
"Case series"
]
},
{
"n": 25,
"stem": "A researcher plans to study about disease X and possible risk factors in one community. The disease X is not common occurrence in the community and epidemiological information on the disease is limited. What type of study design will be the most appropriate to answer this research question?",
"opts": [
"Case-control",
"Case series",
"Clinical trial",
"Cohort design"
]
},
{
"n": 26,
"stem": "Which of the following is NOT TRUE about measure of health or disease frequency?",
"opts": [
"Incidence risk also known as cumulative incidence is a measure of the probability that an individual person will develop a disease in a defined time period.",
"Prevalence count is the number of individuals in a population that have disease at a particular time.",
"Attack rate is incidence rate used to describe the frequency of disease in outbreak situations.",
"Case fatality rate is really a risk measure (proportion) instead of a rate."
]
},
{
"n": 27,
"stem": "In epidemiological studies, the strength of association between an exposure and a disease is usually expressed using a “relative effect” measure. Which of the following statement is CORRECT about measure of association?",
"opts": [
"Odds Ratio (OR) is a measure of association which can be used for only case-control study type.",
"Risk Ratio is a measure of association which says nothing about how much disease is occurring in the population.",
"Risk ratio is a measure of association which can be used in cohort studies, case-control and cross-sectional studies.",
"Incidence rate ratio is also a relative effect measure which can range between -1 to ∞ (Infinity)."
]
},
{
"n": 28,
"stem": "Choose the option that is NOT a source of data used for public health surveillance.",
"opts": [
"Administrative data systems",
"Disease notifications",
"Vital records",
"Newspaper articles"
]
},
{
"n": 29,
"stem": "All of the following are TRUE about the national HIV/AIDS prevention and control program EXCEPT",
"opts": [
"Community-based testing using HIV self-testing kits is introduced to reach the untested and undiagnosed people.",
"The case detection gap for HIV has been reduced from 47.6% in 2019 to 15% in in December 2022 (32.7%).",
"The provider Initiated HIV counselling and testing services for HIV are provided through health facilities.",
"The medical screening has been the main mode for diagnosis for people with HIV infection."
]
},
{
"n": 30,
"stem": "The WHO NTD roadmap 2021-2030 identify 20 disease or disease group as Neglected Tropical diseases (NTD) that mainly affect the poor and those living in poverty. All of the following are important NTDs present in Bhutan EXCEPT",
"opts": [
"Soil Transmitted Helminths",
"Chagas disease",
"Visceral Leishmaniasis",
"Snake bites envenomation"
]
}
]"""
FIX = {19: {"stem": "The time period between exposure of the host until the host becomes infectious is termed as"}}
KEY = {
    1: ("c", "The biomedical model: biology works the same everywhere."), 2: ("b", "Mass media (advertising, portrayal) influences alcohol and tobacco use."),
    3: ("a", "CVDs cause most NCD deaths, then cancers, chronic respiratory diseases and diabetes."), 5: ("d", "Chronic care: team-based, continuous, patient as partner."),
    6: ("a", "Tobacco (including chewing), betel nut (doma) and alcohol."), 7: ("d", "Socio-economic, genetic, family and work factors."), 9: ("b", "Primordial prevention."),
    10: ("d", "Population and individual measures, tobacco control and integrated primary care."), 11: ("b", "Treating streptococcal pharyngitis prevents rheumatic fever."),
    12: ("b", "About 30-50% (commonly cited ~40%) of cancers are preventable."),
    14: ("c", "Use a standard checklist to observe and assess services."), 15: ("b", "Iatrogenic disease."), 16: ("a", "Primary care."), 17: ("d", "All statements are true of IHR (2005)."),
    18: ("b", "Virulence = degree of severity of disease caused."), 19: ("b", "Latent period: exposure to onset of infectiousness."),
    20: ("c", "A necessary cause is usually not sufficient by itself."), 21: ("b", "X is necessary (disease never without it) but not sufficient (X alone does not cause it)."),
    23: ("a", "'Systemic relationship' is not a Bradford Hill criterion."), 24: ("c", "Among these, cohort studies give the strongest evidence."), 25: ("a", "Case-control suits rare diseases."),
    26: ("c", "An attack rate is really an incidence proportion (risk), not a true rate."), 27: ("b", "Relative measures say nothing about absolute disease burden."), 30: ("b", "Chagas disease is not found in Bhutan."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Which of the following is a NON-modifiable risk factor for NCDs?", ["Tobacco use", "Age", "Unhealthy diet", "Physical inactivity"], "b",
            "Age, sex and genetics cannot be changed."),
    new_mcq(2, T, "The national agency that serves as Bhutan's public health reference laboratory and surveillance centre is the", ["Royal Centre for Disease Control (RCDC)", "Bhutan Food and Drug Authority", "National Statistics Bureau", "Bhutan Standards Bureau"], "a",
            "RCDC (formerly the Public Health Laboratory) runs national surveillance including NEWARS."),
    new_mcq(3, T, "A p-value below 0.05 in a study comparing two groups means that", ["the observed difference is unlikely to be due to chance alone", "the difference is large and clinically important", "the study has no bias", "the null hypothesis is proved true"], "a",
            "Statistical significance says nothing about size, importance or bias."),
    new_mcq(4, T, "Event-based surveillance commonly uses information from", ["media reports, rumours and community reports", "only laboratory-confirmed case reports", "census data only", "insurance claims only"], "a",
            "EBS captures unstructured reports (news, hotlines, community) of unusual events."),
    new_mcq(5, T, "The '95-95-95' targets for HIV refer to", ["diagnosis, treatment and viral suppression", "condom use, testing and counselling", "vaccination, screening and cure", "prevention, care and research"], "a",
            "95% of people with HIV know their status, 95% of them are on ART, 95% of those are virally suppressed."),
    new_mcq(6, T, "Vaccination against which infection helps prevent liver cancer?", ["Hepatitis B", "Measles", "Rotavirus", "Diphtheria"], "a",
            "Chronic hepatitis B infection causes hepatocellular carcinoma; Bhutan gives HepB vaccine at birth."),
    saq(1, T, "The Royal Center for Disease Control (RCDC) under the Ministry of Health is the designated national focal point for management of National Early Warning, Alert and Response Surveillance system (NEWARS). The NEWARS system is based on both the indicator and event based surveillance. Define what do you understand by \"Indicator-based surveillance\" and \"Event-based surveillance\". Give one disease or health event each as example. (2.5 × 2 = 5 marks)",
        [("Indicator-based: routine, systematic collection of structured data on pre-defined diseases/ syndromes through health facilities (case definitions, weekly/ immediate reporting); example - weekly reporting of acute diarrhoea, ILI, dengue, malaria cases", 2.5),
         ("Event-based: organised rapid capture of unstructured information about unusual events/ public health risks from media, rumours, community, hotlines; example - cluster of unexplained deaths, animal die-off, outbreak reported in news", 2.5)],
        "Indicator-based surveillance is the routine, systematic collection, analysis and reporting of structured data on pre-defined diseases or syndromes from health facilities using standard case definitions and regular (weekly or immediate) reporting - e.g. weekly reporting of acute watery diarrhoea, influenza-like illness or dengue cases through NEWARS. Event-based surveillance is the organised and rapid capture of unstructured information about events that may be a public health risk, from sources such as news media, social media, community reports, rumours and hotlines, followed by verification - e.g. a report of a cluster of unexplained deaths in a village, sudden death of poultry, or food poisoning at a gathering."),
    saq(2, T, "Describe two attributes that should be there in a good public health surveillance system. (5 marks)",
        [("Two attributes described with meaning and why they matter (2.5 each): simplicity, flexibility, data quality/ completeness, acceptability, sensitivity, positive predictive value, representativeness, timeliness, stability", 5)],
        "Any two well explained, e.g.: (1) Timeliness - data are reported, analysed and acted upon quickly enough to detect outbreaks early and respond (e.g. immediate notification of suspected cholera within 24 hours). (2) Sensitivity - the system detects a high proportion of the true cases or events, so outbreaks are not missed. Others: simplicity, flexibility, acceptability to reporters, data quality and completeness, positive predictive value, representativeness and stability.", marks=5),
    saq(3, T, """Fill up the blanks with correct answers.
a) Public Health Surveillance is the ______________, ____________ collection, analysis, and interpretation of health-related data. (2 marks)
b) The three classical symptoms of diabetes are polyuria, polyphagia and ____________. (1 mark)
c) __________________ is the result of undernourishment, poor absorption and/or poor biological use of nutrients consumed. (1 mark)
d) ________________ is considered the model One Health zoonosis that can be used to promote collaborative approaches for its prevention and control between human, animal and environmental sectors. (1 mark)""",
        [("a) ongoing (continuous), systematic", 2), ("b) polydipsia", 1), ("c) Undernutrition (malnutrition)", 1), ("d) Rabies", 1)],
        """a) Ongoing (continuous), systematic.
b) Polydipsia (excessive thirst).
c) Undernutrition (a form of malnutrition).
d) Rabies."""),
    dict(saq(4, T, """In descriptive epidemiology, health data are analysed and interpreted by three characteristics.
a) Name the three characteristics. (3 marks)
b) Explain why describing a health event by these characteristics helps in an outbreak investigation. (2 marks)""",
        [("a) Time, place and person", 3), ("b) Shows when (epidemic curve, incubation, source), where (clusters, spot map) and who (risk groups) - generating hypotheses about source and mode of transmission and targeting control measures", 2)],
        """a) Time, place and person.
b) Describing cases by time (epidemic curve), place (spot map, clusters) and person (age, sex, occupation, exposures) shows when the outbreak started and whether there is a common source, where cases are concentrated and who is at risk; this generates hypotheses about the source and mode of transmission and helps target control measures."""), real=False, new=True),
]
C1 = """CASE I"""
CQ1 = """Infectious diseases have for centuries ranked with wars and famine as major challenges to human progress and survival. They remain among the leading causes of death and disability worldwide. Emerging Infectious Diseases (EIDs) continue to pose serious public health threats globally and South Asia is considered "hotspots" for EIDs. The WHO has warned in its 2007 report that infectious diseases are emerging at a rate that has not been seen before. Since the 1970s, about 40 infectious diseases have been discovered, including SARS, MERS, Ebola, chikungunya, avian flu, swine flu, Zika and most recently COVID-19, caused by a new coronavirus, SARS-CoV-2."""
CQ2 = """The EIDs pose continued public health threats that can extend beyond the borders of one country. The International Health Regulations (IHR) grew out of the response to deadly infectious disease epidemics that once overran whole of Europe. The IHR are an instrument of international law that is legally-binding on 196 countries, including the 194 WHO Member States. They create rights and obligations for countries, including the requirement to report public health events. The Regulations also outline the criteria to determine whether or not a particular event constitutes a "Public health emergency of international concern", as was followed by WHO during global COVID-19 pandemic response and management."""
C2 = """CASE II
After almost 60 years since the failed global malaria eradication program, eliminating malaria by 2030 was reaffirmed and adopted as a global Sustainable Development Goal in 2015. To guide countries in their efforts, the World Health Organisation (WHO) developed a comprehensive Global Technical Strategy (GTS) for malaria elimination 2016-2030 and set an ambitious global target to reduce global malaria incidence and mortality by at least 90%. WHO has identified many countries in Asia Pacific region with potential to eliminate malaria. Bhutan is one of the countries in this special initiative called "E-2025 countries" that are set for WHO certification for malaria elimination by 2025. The revised National Strategic Plan for Malaria Elimination and Prevention of Re-introduction 2020-2025 has aligned targets to interrupt indigenous malaria transmission in the country by 2022 and obtain WHO malaria-free certification by 2025."""
Q += case("publichealth2023", 1, T, C1, items=[
    (f"Question 1\n{CQ1}\na) Define what do you understand by the term \"Emerging Infectious Diseases\". Give two causes of EIDs. (3 + 2)", 5,
     [("Definition: infections newly appearing in a population or existing ones rapidly increasing in incidence or geographic range (incl. re-emerging)", 3), ("Two causes: microbial adaptation/ mutation, human-animal contact/ land use change, travel and trade, climate change, urbanisation, antimicrobial resistance, breakdown of public health", 2)],
     "Emerging infectious diseases are infections that have newly appeared in a population, or that existed before but are rapidly increasing in incidence or geographic range (including re-emerging diseases). Causes: microbial adaptation and change (mutation, antimicrobial resistance), and human factors such as closer contact with animals through deforestation and farming, international travel and trade, climate change, urbanisation and breakdown of public health measures."),
    ("Question 1 b) Majority of the EIDs are zoonosis that has its origin in domestic or wild animals. What are the key drivers (factors) that contribute to the emergence of zoonotic EIDs? Briefly elaborate and explain how each of the identified factors lead to EIDs. (5 × 2)", 10,
     [("Five drivers each explained (2 each): land-use change/ deforestation, agricultural intensification/ livestock, wildlife trade and bushmeat, climate change, urbanisation/ population growth, travel and trade, microbial adaptation, weak health systems", 10)],
     "(1) Land-use change and deforestation bring people and livestock into contact with wildlife reservoirs (e.g. Nipah, Ebola). (2) Agricultural intensification and livestock production - large dense herds and poultry farms allow viruses to spread and mutate (avian and swine influenza). (3) Wildlife trade, wet markets and bushmeat expose people to novel pathogens (SARS, possibly COVID-19). (4) Climate change alters vector and host distribution and breeding (dengue, chikungunya spreading to new areas and altitudes). (5) Urbanisation, population growth and international travel and trade spread pathogens rapidly between people and countries. Also microbial adaptation and antimicrobial resistance, and weak surveillance and health systems that miss early spillover."),
    ("Question 1 c) List down and describe five main public health strategies and interventions that can be deployed for prevention and control of EIDs. (2 × 5)", 10,
     [("Five strategies described (2 each): One Health approach; strengthened surveillance and early warning (IBS/ EBS, lab capacity); rapid response teams and outbreak investigation; risk communication and community engagement; infection prevention and control; vaccines/ research; preparedness plans and IHR core capacities; regulation of wildlife trade, biosecurity", 10)],
     "(1) One Health approach - joint surveillance, investigation and control by human, animal and environment sectors. (2) Strong surveillance and early warning - indicator- and event-based surveillance, laboratory capacity and genomic sequencing for early detection. (3) Preparedness and rapid response - plans, trained rapid response teams, stockpiles, outbreak investigation and containment (isolation, contact tracing, quarantine). (4) Infection prevention and control in health facilities and the community. (5) Risk communication and community engagement - timely, accurate information to promote protective behaviour. Also vaccines and research, regulation of wildlife trade and farm biosecurity, and implementation of IHR core capacities with cross-border cooperation."),
    (f"Question 2\n{CQ2}\na) Which three diseases were included in the International Health Regulations from 1969? (3 × 1)\nb) Define what do you understand by the term Public Health Emergency of International Concern (PHEIC). (4)", 7,
     [("a) Cholera, plague, yellow fever (smallpox removed after eradication)", 3), ("b) An extraordinary event that constitutes a public health risk to other States through international spread of disease and potentially requires a coordinated international response - declared by WHO DG on advice of Emergency Committee; serious, sudden, unusual/ unexpected", 4)],
     "a) Cholera, plague and yellow fever (the 1969 IHR originally also covered smallpox, removed after its eradication in 1980). b) Under IHR (2005), a PHEIC is 'an extraordinary event which is determined to constitute a public health risk to other States through the international spread of disease and to potentially require a coordinated international response'. It implies a situation that is serious, sudden, unusual or unexpected, has implications beyond the affected country and may need immediate international action; it is declared by the WHO Director-General on the advice of an IHR Emergency Committee."),
    ("Question 2 c) List down the five most recent PHEICs as declared by WHO. (1 × 5)\ne) Who is the National IHR focal Point designated under Ministry of Health in Bhutan? Name other two key stakeholders that are responsible for IHR implementation, along with MoH. (1 × 3)", 8,
     [("c) Up to 2023: mpox (2022), COVID-19 (2020), Ebola in DRC (2019), Zika (2016), Ebola in West Africa (2014) / polio (2014); (H1N1 2009)", 5), ("e) National IHR focal point within MoH (Department of Public Health/ RCDC - per current designation); other stakeholders e.g. Department of Livestock (animal health), BAFRA/ BFDA, immigration and customs at points of entry, Department of Disaster Management", 3)],
     "c) Up to 2023: mpox (July 2022), COVID-19 (January 2020), Ebola in the Democratic Republic of the Congo (July 2019), Zika virus (February 2016), Ebola in West Africa (August 2014) and polio (May 2014); the first was H1N1 influenza (2009). e) The National IHR Focal Point sits in the Ministry of Health (the communicable disease/ public health department working with the Royal Centre for Disease Control). Other key stakeholders include the animal health sector (Department of Livestock/ National Centre for Animal Health), the food and drug regulatory authority, and immigration, customs and points-of-entry authorities, together with disaster management.", ),
    ("Question 2 d) Describe briefly the 10 of the 13 core areas for capacity building that are identified under IHR (2005) for implementation and evaluation by WHO member countries? And also explain how it contributes to meeting IHR objectives. (1 × 10)", 10,
     [("Ten core capacities briefly (1 each, SPAR 2018): policy/ legal and financing; IHR coordination and NFP functions; financing; laboratory; surveillance; human resources; health emergency management; health service provision; risk communication; points of entry; zoonotic events/ human-animal interface; food safety; chemical events; radiation emergencies - with contribution to prevent, detect, respond", 10)],
     "The 13 capacities (SPAR, 2018): (1) policy, legal and normative instruments; (2) IHR coordination and National Focal Point functions; (3) financing; (4) laboratory; (5) surveillance; (6) human resources; (7) health emergency management (planning, response, logistics); (8) health service provision (case management, IPC); (9) risk communication; (10) points of entry; (11) zoonotic events and the human-animal interface; (12) food safety; (13) chemical events and radiation emergencies. Together they let a country prevent, detect, assess, notify and respond to public health risks quickly at their source, which is the core objective of IHR - limiting international spread with minimal interference with travel and trade."),
])
Q += case("publichealth2023", 2, T, C2, items=[
    ("1. Define the following terminologies used in the context of disease control. Give one example each of the disease that has been eradicated or eliminated. (2.5 × 2)\n(i) Eradication\n(ii) Elimination", 5,
     [("(i) Eradication: permanent reduction to zero of worldwide incidence of infection; interventions no longer needed - smallpox (1980)", 2.5), ("(ii) Elimination: reduction to zero (or very low target) incidence in a defined geographic area; continued measures needed - e.g. malaria elimination in Sri Lanka/ Maldives, measles in Bhutan (2017), lymphatic filariasis/ kala-azar", 2.5)],
     "(i) Eradication is the permanent reduction to zero of the worldwide incidence of infection caused by a specific agent, so intervention measures are no longer needed - e.g. smallpox (certified 1980; also rinderpest in animals). (ii) Elimination is the reduction to zero (or to a defined very low level) of the incidence of a disease in a defined geographical area as a result of deliberate efforts, with continued measures needed to prevent re-establishment - e.g. malaria elimination in Sri Lanka (2016) and the Maldives, or measles elimination in Bhutan (verified 2017)."),
    ("2. The updated version of Global technical strategy for malaria 2016-2030 was endorsed by the World Health Assembly in May 2021. Briefly describe the three pillars and two supporting elements that are identified in this strategic plan to guide global malaria efforts to move closer to malaria elimination. (5 × 3)", 15,
     [("Pillar 1: ensure universal access to malaria prevention, diagnosis and treatment", 3), ("Pillar 2: accelerate efforts towards elimination and attainment of malaria-free status", 3), ("Pillar 3: transform malaria surveillance into a core intervention", 3),
      ("Supporting element 1: harnessing innovation and expanding research", 3), ("Supporting element 2: strengthening the enabling environment (political commitment, financing, multisectoral action, health systems)", 3)],
     "Pillar 1 - Ensure universal access to malaria prevention (vector control, chemoprevention), diagnosis and treatment for all at risk. Pillar 2 - Accelerate efforts towards elimination and attainment of malaria-free status: tailored strategies to interrupt transmission, case and foci investigation, and prevention of re-establishment. Pillar 3 - Transform malaria surveillance into a core intervention: track every case and use data for decisions. Supporting element 1 - Harnessing innovation and expanding research (new tools, drugs, insecticides, vaccines, diagnostics). Supporting element 2 - Strengthening the enabling environment: political commitment, sustainable financing, multisectoral collaboration, cross-border cooperation and strong health systems."),
    ("3. Many elimination strategies are designed and implemented by the malaria program under MoH to achieve the elimination goal. Describe the four key anti-malarial interventions that are implemented in Bhutan to achieve the elimination goal. Discuss in your answer how each of the intervention applied for elimination phase should be different from the control phase to not only expedite the elimination process but also to sustain the program in post-elimination phase. (4 × 5)", 20,
     [("Case management: universal diagnosis (RDT/ microscopy) and radical treatment (primaquine for vivax), every case confirmed and followed; vs control - presumptive/ symptomatic treatment", 5), ("Surveillance: case-based reporting, 1-3-7 (notify day 1, investigate day 3, respond day 7), foci classification, active/ reactive case detection; vs aggregate data in control", 5),
      ("Vector control: targeted LLIN and IRS in active foci and receptive areas, entomological surveillance; vs blanket coverage", 5), ("Border/ migrant screening and IEC/ community engagement, private sector involvement; prevention of re-introduction - vigilance, imported case management, sustained funding and capacity", 5)],
     "(1) Case management: in control, many cases were treated presumptively; in elimination every suspected case is tested by RDT or microscopy, all confirmed cases receive complete radical treatment (including primaquine for P. vivax, single low-dose primaquine for P. falciparum) with follow-up to ensure cure. (2) Surveillance as an intervention: from aggregate reporting to case-based surveillance - every case notified within 1 day, investigated within 3 days and the focus responded to within 7 days (1-3-7), with foci classification and reactive/ active case detection; after elimination, vigilance in receptive areas continues. (3) Vector control: from blanket distribution of long-lasting insecticidal nets and indoor residual spraying in endemic districts to targeted, high-coverage vector control in active foci and receptive areas, guided by entomological surveillance and insecticide resistance monitoring. (4) Prevention of importation and community engagement: screening and treating migrant workers and travellers from endemic areas (especially along the southern border), cross-border collaboration, behaviour change communication; in post-elimination the programme must keep diagnostic capacity, rapid response and funding to prevent re-introduction."),
    ("4. Identify the two major challenges that impede malaria elimination efforts in Bhutan. Elaborate the possible strategies/solutions that you consider will help to address the challenges faced in the elimination program. (2 × 5)", 10,
     [("Challenge 1: imported cases/ cross-border transmission (porous border with India, migrant workers, high receptivity in south) - solutions: border screening, cross-border collaboration, migrant registration/ testing, targeted vector control", 5),
      ("Challenge 2: sustaining vigilance and funding/ capacity with very few cases (declining donor funds, loss of skills, complacency, P. vivax relapse, insecticide resistance) - solutions: domestic funding, integration into general health services, training, quality-assured diagnosis, community engagement", 5)],
     "Challenge 1 - importation and cross-border transmission: Bhutan shares a long, porous border with high-burden areas of India, with daily movement of people and many migrant workers in construction and hydropower projects; southern districts remain receptive to transmission. Solutions: screening and treatment of migrants and travellers at points of entry and work sites, cross-border meetings and data sharing with Indian states, targeted vector control in border foci and rapid 1-3-7 responses to imported cases. Challenge 2 - sustaining the programme when cases are very low: reduced donor funding (Global Fund), loss of diagnostic skills, complacency among health workers and communities, P. vivax relapses and insecticide resistance. Solutions: secure domestic funding, integrate malaria services into primary health care, refresher training and external quality assurance for microscopy, maintain surveillance and community awareness, and monitor drug and insecticide resistance."),
])
for x in Q:
    if x.get("key") == "C1Q5":
        x["issues"] = ["Bhutan's National IHR focal point designation and the 'most recent PHEICs' list change over time: an expert should check."]
PATTERN = STANDARD

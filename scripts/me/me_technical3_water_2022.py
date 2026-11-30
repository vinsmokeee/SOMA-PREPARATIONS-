"""ME Technical Paper III (Subject Specialisation Paper), Water Engineering, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Loaded in the latest (2025) Water Engineering layout: 30 MCQs, four short answers x 5, Section B any five of six
questions x 10 (each with the paper's list of formulae). Re-layout: the 2022 paper printed Section B as five compulsory
10-mark questions; they are offered here as separate 10-mark questions of the 2025 'any five of six' section (marks
unchanged). Question 1 (household water use) gives its table as text in the stem (no figure needed).
MOST OF THIS PAPER REPEATS WATER 2025/2023 (word for word or with reordered options): MCQs 1, 3-9, 11-13, 15-17,
21-30, short answer 4 (causes of high water losses = 2025 Section B Q2 (iii)), Section B Q2 (town of 100,000 demand
calculations = 2025 Section B Q6) and Section B Q5 (pipe constriction = 2025 short answer 4) - recorded as 2022
appearances, not loaded again and not padded with invented questions. MCQ 7 (rainfall recorded by NCHM) has two
different distractors from the live 2025 item but is the same question. Only new material is loaded: MCQs 2, 10, 14,
18, 19, 20, short answers 1-3, Section B Q1, Q3 and Q4.
MCQ 14: option (c) misprinted 'it is economical large flows' corrected to 'it is economical.' (textbook answer: all of the above).
No MCQ replaced (all kept new MCQs have confirmed keys). No figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1"
GROUP_TAG = "water2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "water-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Water Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Water Engineering"

MCQ = r"""[
{
"n": 1,
"stem": "What percentage of the world’s water is potable?",
"opts": [
"less than 3%",
"about 15%",
"about 25%",
"more than half"
]
},
{
"n": 2,
"stem": "When is World Water Day observed?",
"opts": [
"22nd May",
"22nd March",
"2nd June",
"22nd September"
]
},
{
"n": 3,
"stem": "Which goal out of the 17 Sustainable Development Goals (SDGs) mentions “Ensure availability and sustainable management of water and sanitation for all”?",
"opts": [
"SDG 17",
"SDG 13",
"SDG 6",
"SDG 7"
]
},
{
"n": 4,
"stem": "Pick up the correct equation from the following:",
"opts": [
"Run off = Surface run off + Ground water flow",
"Run off = Surface run off - Ground water flow",
"Run off = Surface run off / Ground water flow",
"Run off = Surface run off x Ground water flow"
]
},
{
"n": 5,
"stem": "Runoff is measured in",
"opts": [
"cubic meters.",
"cubic meters per sec.",
"cubic meters per minute.",
"cubic meters per hour."
]
},
{
"n": 6,
"stem": "For determination of average annual precipitation in a catchment basin, the best method is",
"opts": [
"Thiessen's mean method.",
"Arithmetical method.",
"Isohyetal method.",
"None of the above"
]
},
{
"n": 7,
"stem": "In Bhutan, rainfall is recorded by:",
"opts": [
"National Environment Commission",
"National Center for Hydrology and Meteorology",
"National Biodiversity Center",
"Ministry of Works and Human Settlement"
]
},
{
"n": 8,
"stem": "A hyetograph is a graphical representation of",
"opts": [
"rainfall intensity and time.",
"discharge and time.",
"cumulative rainfall and time.",
"rainfall depth and time."
]
},
{
"n": 9,
"stem": "The time required by rainwater to reach the outlet of the drainage basin is generally called",
"opts": [
"time of concentration.",
"duration of rainfall.",
"time of overland flow.",
"detention time."
]
},
{
"n": 10,
"stem": "Which source of water among the following is not a surface source?",
"opts": [
"ocean",
"river",
"well",
"lake"
]
},
{
"n": 11,
"stem": "Which one of the following is NOT a geological factor governing the occurrence of groundwater?",
"opts": [
"Porosity of the soil",
"Permeability of the soil",
"Transmissibility of the soil",
"Elasticity of the soil"
]
},
{
"n": 12,
"stem": "The quantity of water available from an infiltration gallery depends upon the",
"opts": [
"the yield of the aquifer source.",
"size of gallery.",
"the efficiency of the drain pipes.",
"All of the above"
]
},
{
"n": 13,
"stem": "Sharp crested weirs are generally used for",
"opts": [
"small flows.",
"large flows.",
"streams carrying high sediment loads.",
"rivers carrying floating debris."
]
},
{
"n": 14,
"stem": "Generally, the weir is aligned at right angles to the direction of the main river current because",
"opts": [
"it gives a better discharging capacity.",
"it ensures less length of the weir.",
"it is economical large flows.",
"All of the above"
]
},
{
"n": 15,
"stem": "Per capita demand of water is calculated in liters",
"opts": [
"per person per year.",
"per person per month.",
"per person per day.",
"None of the above"
]
},
{
"n": 16,
"stem": "Per capita water demand is defined as the liters of water consumed daily by each person over a period of",
"opts": [
"24 hours.",
"one month.",
"one year.",
"10 years."
]
},
{
"n": 17,
"stem": "As per the Bhutan Drinking Water Quality Standard 2016, water is microbiologically safe if E.coli (in CFU/100ml sample) is within the following permissible limit:",
"opts": [
"0",
"1 - 5",
"6 - 10",
"None of the above"
]
},
{
"n": 18,
"stem": "pH value of water indicates its:",
"opts": [
"acidity",
"alkalinity",
"both (a) and (b)",
"None of above"
]
},
{
"n": 19,
"stem": "The most ideal disinfectant used for drinking water throughout the world is_____________.",
"opts": [
"alum",
"chlorine",
"nitrogen",
"lime"
]
},
{
"n": 20,
"stem": "Disinfection efficiency of chlorine treatment",
"opts": [
"is highest when pH of water is 7.",
"is decreased at higher pH of water.",
"is increased at higher pH of water.",
"is unaffected by pH of water."
]
},
{
"n": 21,
"stem": "In Water Supply Engineering “meters water column” is frequently used as a unit of pressure (head) expressed as “mwc’’ or “cm-wc”. 10 m water column (mwc) is equivalent to:",
"opts": [
"0.1 bar",
"1 bar",
"10 bar",
"100 bar"
]
},
{
"n": 22,
"stem": "In a hydraulic system, there are Elevation Head, Pressure Head, and Velocity Head. The Total Energy Head in a hydraulic system is equal to:",
"opts": [
"Elevation Head - Pressure Head + Velocity Head",
"Elevation Head - Pressure Head - Velocity Head",
"Elevation Head + Pressure Head - Velocity Head",
"Elevation Head + Pressure Head + Velocity Head"
]
},
{
"n": 23,
"stem": "The Hydraulic Grade Line (HGL) is a graph of the pressure head _________ the pipe centerline.",
"opts": [
"along",
"below",
"above",
"near"
]
},
{
"n": 24,
"stem": "The energy loss due to viscosity and friction along the straight length of the pipeline is called ______________ and accounts for most of the pressure drop.",
"opts": [
"major loss",
"minor loss",
"apparent loss",
"physical loss"
]
},
{
"n": 25,
"stem": "As the water flows through valves, bends, and other tube fittings, there are additional losses due to turbulence which is called ____________.",
"opts": [
"major loss",
"minor loss",
"apparent loss",
"physical loss"
]
},
{
"n": 26,
"stem": "Which of the following system/type is used in a water distribution network?",
"opts": [
"dead end system",
"radial system",
"grid iron system",
"all of the above"
]
},
{
"n": 27,
"stem": "Pressure pipes are exclusively used for carrying water supplies because",
"opts": [
"such pipes can go up and down the hills and valleys thus requiring a lesser length.",
"such pipes are closed and hence not exposed to pollution.",
"since water runs under pressure, pollution from the outside surrounding cannot enter even if some joints are loose.",
"All of the above"
]
},
{
"n": 28,
"stem": "The formula which is most appropriate to the design of pressure pipes is",
"opts": [
"Mannings formula",
"Darcy Weisbach formula",
"Dupuit’s formula",
"Chezy’s formula"
]
},
{
"n": 29,
"stem": "Water hammer pressures can be reduced by using",
"opts": [
"critically closing time valves.",
"fast closing valves.",
"slow closing valves.",
"None of the above"
]
},
{
"n": 30,
"stem": "Air valves are special kinds of valves that are generally placed at the ________ along the pipeline.",
"opts": [
"summit",
"bottom",
"middle",
"none of the above"
]
}
]
"""
FIX = {14: {"opts": ["it gives a better discharging capacity.", "it ensures less length of the weir.", "it is economical.", "All of the above"]}}
KEY = {  # only the questions not already in the bank (see the docstring)
    2: ("b", "World Water Day (UN) is observed on 22 March every year."),
    10: ("c", "A well draws groundwater; oceans, rivers and lakes are surface sources."),
    14: ("d", "A weir at right angles to the main current has the shortest length, the best discharging capacity and is the most economical."),
    18: ("c", "pH measures hydrogen-ion activity, so it shows whether water is acidic (below 7) or alkaline (above 7)."),
    19: ("b", "Chlorine is the most widely used disinfectant: cheap, effective and leaves a protective residual."),
    20: ("b", "At higher pH, hypochlorous acid (HOCl) dissociates to the much weaker hypochlorite ion (OCl-), so disinfection efficiency falls."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    saq(1, T, "What are the advantages of groundwater as a source of water supply over surface water?",
        [("Better quality: naturally filtered, usually free of turbidity and pathogens, little or no treatment (often only disinfection)", 2), ("Reliability: less affected by droughts, seasons, floods and evaporation; constant temperature", 1.5), ("Cost and location: can be tapped near the point of use, lower treatment, transmission and storage costs, little land needed; less exposed to pollution and sedimentation", 1.5)],
        "Groundwater has several advantages over surface water as a source of supply. 1. Quality: water percolating through soil and rock is naturally filtered, so it is usually clear, free of suspended solids and largely free of pathogens; often only disinfection is needed, while surface water needs full treatment (coagulation, sedimentation, filtration and disinfection). 2. Reliability: aquifers store large volumes and respond slowly, so yields are less affected by dry seasons and droughts; there is little loss by evaporation and the source is not damaged by floods, landslides or sediment. 3. Constant temperature and quality through the year. 4. Location and cost: wells, springs and infiltration galleries can often be developed close to the users, reducing the cost of dams, intakes, long transmission mains and treatment plants, and needing little land. 5. Protection: being underground it is less exposed to direct contamination, accidental spills and algae. (Limitations: hardness, iron or arsenic, pumping costs and risk of over-abstraction.)"),
    saq(2, T, "Which factors should be considered while selecting a water supply source?",
        [("Quantity: adequate and reliable yield for the design population and design period, including the dry season", 1.5), ("Quality: physical, chemical and bacteriological quality, treatment needed, risk of pollution in the catchment", 1.5), ("Location/ elevation (gravity supply possible, distance), cost of development, operation and treatment, water rights/ other users and environmental flow, protection of catchment, climate and disaster risk (floods, landslides, GLOF), community acceptance", 2)],
        "1. Quantity: the source must yield enough water for the design population at the end of the design period, reliably in the lean (dry) season - measure flows of springs and streams in the dry months. 2. Quality: physical, chemical and bacteriological quality; the less treatment needed the better; check pollution risk from settlements, farms, mining or industry in the catchment. 3. Location and elevation: a source above the town allows a gravity supply (common in Bhutan) and avoids pumping; distance and terrain affect the length and cost of transmission mains. 4. Cost: capital, operation and maintenance and treatment costs. 5. Reliability and safety: protection from floods, landslides, glacial lake outburst floods, earthquakes and climate change; possibility of protecting the catchment. 6. Legal and social: water rights, existing users (irrigation, other villages), environmental flows, land acquisition and community acceptance. 7. Possibility of future expansion."),
    saq(3, T, "What are the factors governing the design period of a water supply system?",
        [("Design period definition: number of years ahead the system/ component is designed to serve", 1), ("Useful life of components and structures (pipes, pumps, reservoirs)", 1), ("Ease and cost of extension/ phasing; rate of population growth and demand", 1.5), ("Interest rate/ funds available (cost of borrowing), performance in early years under capacity, anticipated changes (industry, urbanisation, technology)", 1.5)],
        "The design period is the number of years for which a water supply system or component is designed to meet demand (typically about 30 years for the scheme, 15 years for pumps and treatment units). It is governed by: 1. The useful life of the structures and equipment - long-life items such as dams and large mains get longer periods than pumps. 2. Ease and cost of extension - components that are difficult or costly to enlarge later (intakes, tunnels, large mains) are designed for longer periods; units that can be added in phases (pumps, filters) for shorter ones. 3. Rate of population growth and of demand - fast-growing towns need shorter periods or phased construction. 4. Interest rate and availability of funds - at high interest rates it is cheaper to build for a shorter period and expand later. 5. Efficiency in the early years - an over-sized system may operate poorly (low velocities, long detention, water quality problems). 6. Expected changes such as new industries, urbanisation, tourism and technology."),
]
FORM = "\n\nFormulae given: Q = v x A; average daily demand = P x q (lpcd); maximum daily demand = 1.8 x P x q (lpcd); maximum hourly demand of the maximum day = 1.5 x maximum daily demand (P = population, q = per capita water demand); principle of continuity of flow, Q1 = Q2."
INTRO = "Section B: answer any five of the six questions (10 marks each)." + FORM
B = [
    ("""1. The annual average amount of water used for different activities in a household of 4 people is listed below (activity - frequency of activity - water consumption per activity in litres):
Toilet flushing - 5 times per person per day - 6
Bath - 0.3 times per person per day - 80
Shower - 1.5 times per person per day - 30
Dish washing - 3 times per household per day - 20
Cloth washing - 4 times per household per week - 60
Other outdoor use - 50 times per household per year - 50
Calculate the average per capita domestic water demand.""",
     [("Personal uses per person per day: toilet 5 x 6 = 30 L, bath 0.3 x 80 = 24 L, shower 1.5 x 30 = 45 L (= 99 L)", 4), ("Household uses converted to per person per day: dish washing 3 x 20/4 = 15 L; cloth washing 4 x 60/7/4 = 8.57 L; outdoor 50 x 50/365/4 = 1.71 L", 4.5), ("Total ≈ 124.3 L per capita per day (household ≈ 497 L/day)", 1.5)],
     "Per person per day: toilet flushing 5 x 6 = 30 L; bath 0.3 x 80 = 24 L; shower 1.5 x 30 = 45 L; subtotal 99 L. Household uses, converted to per person per day (4 people): dish washing 3 x 20 = 60 L/household/day = 15 L; cloth washing 4 x 60 = 240 L/household/week = 240/7 = 34.3 L/household/day = 8.57 L; other outdoor use 50 x 50 = 2500 L/household/year = 2500/365 = 6.85 L/household/day = 1.71 L. Average per capita domestic demand = 99 + 15 + 8.57 + 1.71 ≈ 124.3 L per capita per day (about 497 L per household per day)."),
    ("""3. A water treatment plant supplies 15 million m³ of water per year to a city with a population of 300,000. The domestic demand is estimated to be 65% of the total water demand. Calculate:
(i) the per capita total water demand
(ii) the per capita domestic water demand.""",
     [("Daily supply = 15,000,000/365 = 41,096 m³/day", 3), ("(i) Per capita total demand = 41,096 x 1000/300,000 ≈ 137 lpcd", 4), ("(ii) Domestic = 0.65 x 137 ≈ 89 lpcd", 3)],
     "Average daily supply = 15,000,000 m³ / 365 days = 41,096 m³/day = 41,096,000 L/day. (i) Per capita total water demand = 41,096,000 / 300,000 ≈ 137 L per capita per day (lpcd). (ii) Per capita domestic water demand = 0.65 x 137 ≈ 89 lpcd. The remaining 35% (about 48 lpcd) covers commercial, institutional, industrial and public uses and losses."),
    ("4. Determine the required diameter (d) of a pipe that will carry a discharge of 50 ML/d of water at a velocity of 3 m/s.",
     [("Q = 50 ML/d = 50,000 m³/d = 50,000/86,400 = 0.579 m³/s", 3.5), ("A = Q/v = 0.579/3 = 0.193 m²", 3), ("d = √(4A/π) ≈ 0.496 m, i.e. about 500 mm", 3.5)],
     "Q = 50 ML/d = 50 x 10⁶ L/d = 50,000 m³/d; Q = 50,000 / 86,400 = 0.5787 m³/s. From Q = v x A: A = Q/v = 0.5787 / 3 = 0.1929 m². A = πd²/4, so d = √(4 x 0.1929/π) = √0.2456 = 0.496 m. A pipe of about 0.50 m (500 mm) diameter is required (a velocity of 3 m/s is high for a water main; at about 1-1.5 m/s a larger pipe would be chosen)."),
]
for i, (s, kp, mod) in enumerate(B):
    Q += case("water2022", i + 1, T, INTRO, items=[(s, 10, kp, mod)])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Answer any FIVE of six questions", "type": "passage", "count": 6, "marks_each": 10, "answer_any": 5},
]

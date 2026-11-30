"""ME Technical Paper III (Subject Specialisation Paper), Water Engineering, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Same layout as the 2025 Water Engineering paper (the latest): 30 MCQs, four short answers x 5, Section B any five of six
questions x 10 (each with the paper's list of formulae).
MOST OF THIS PAPER REPEATS THE WATER 2025 PAPER (word for word): MCQs 1, 3-19, 21-29, short answer 1 (aquifers = 2025
Section B Q1) and Section B Q2-Q5 (leakage, production capacity, channel, sewer) - recorded as 2023 appearances, not
loaded again and not replaced (only new material is loaded: MCQs 2, 20 + one new, short answers 2-4, Section B Q1 and Q6).
Figure from the paper: Section B Q6 (pipes).
Replaced by a new MCQ (marked new): 30 (check valves - 'both' and 'delivery side only' both defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Water Engineering): BCSE 2023, batch 1"
GROUP_TAG = "water2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "water-engineering"
ADDS_TO_PAPER = True  # 2025 is the latest Water Engineering paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Water Engineering", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Water Engineering"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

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
"stem": "Which goal out of the 17 Sustainable Development Goals (SDGs) mentions “Ensure availability and sustainable management of water and sanitation for all”?",
"opts": [
"SDG 17",
"SDG 6",
"SDG 13",
"SDG 7"
]
},
{
"n": 3,
"stem": "The field of hydrology deals with:",
"opts": [
"flood water",
"river water",
"rainwater",
"surface and ground water"
]
},
{
"n": 4,
"stem": "Runoff is measured in:",
"opts": [
"cubic meters",
"cubic meters per sec",
"cubic meters per minute",
"cubic meters per hour"
]
},
{
"n": 5,
"stem": "The runoff is affected by:",
"opts": [
"rain intensity and duration",
"rain distribution",
"soil moisture",
"all of the above"
]
},
{
"n": 6,
"stem": "Pick up the correct equation from the following:",
"opts": [
"Run off = Surface run off + Ground water flow",
"Run off = Surface run off - Ground water flow",
"Run off = Surface run off / Ground water flow",
"Run off = Surface run off x Ground water flow"
]
},
{
"n": 7,
"stem": "In Bhutan, rainfall is recorded by:",
"opts": [
"National Environment Commission",
"National Biodiversity Center",
"National Center for Hydrology and Meteorology",
"Ministry of Works and Human Settlement"
]
},
{
"n": 8,
"stem": "A hyetograph is a graphical representation of:",
"opts": [
"rainfall intensity and time",
"discharge and time",
"cumulative rainfall and time",
"rainfall depth and time"
]
},
{
"n": 9,
"stem": "A hydrograph is a graphical representation of:",
"opts": [
"rain fall",
"discharge flowing in the river",
"surface runoff",
"all of the above"
]
},
{
"n": 10,
"stem": "For determination of average annual precipitation in a catchment basin, the best method is:",
"opts": [
"Thiessen's mean method",
"Arithmetical method",
"Isohyetal method",
"none of the above"
]
},
{
"n": 11,
"stem": "The average mean velocity of a stream having depth h may be obtained by taking the readings of a current meter at a depth of:",
"opts": [
"0.1 h and 0.9 h",
"0.2 h and 0.8 h",
"0.3 h and 0.7 h",
"0.4 h and 0.6 h"
]
},
{
"n": 12,
"stem": "The time required by rainwater to reach the outlet of the drainage basin is generally called:",
"opts": [
"time of concentration",
"duration of rainfall",
"time of overland flow",
"detention time"
]
},
{
"n": 13,
"stem": "The following is NOT a geological factor governing the occurrence of groundwater.",
"opts": [
"porosity of the soil",
"permeability of the soil",
"elasticity of the soil",
"transmissibility of the soil"
]
},
{
"n": 14,
"stem": "The quantity of water available from an infiltration gallery depends upon the:",
"opts": [
"the yield of the aquifer source",
"size of gallery",
"the efficiency of the drain pipes",
"all of the above"
]
},
{
"n": 15,
"stem": "If the grain size of soil increases,",
"opts": [
"water supply in well increases",
"specific retention decreases",
"surface area decreases",
"all of the above"
]
},
{
"n": 16,
"stem": "Sharp crested weirs are generally used for:",
"opts": [
"small flows",
"large flows",
"streams carrying high sediment loads",
"rivers carrying floating debris"
]
},
{
"n": 17,
"stem": "Per capita demand of water is calculated in liters:",
"opts": [
"per person per year",
"per person per month",
"per person per day",
"none of the above"
]
},
{
"n": 18,
"stem": "Per capita water demand is defined as the liters of water consumed daily by each person over a period of:",
"opts": [
"24 hours",
"one month",
"one year",
"10 years"
]
},
{
"n": 19,
"stem": "Generally, the multiplying (peak) factor that is applied to compute the maximum daily water demand in relation to the average per capita daily demand is:",
"opts": [
"1.5",
"1.8",
"2.0",
"2.7"
]
},
{
"n": 20,
"stem": "As per the Bhutan Drinking Water Quality Standard 2016, water is microbiologically safe if E.coli (in CFU/100ml sample) is within the following permissible limit :",
"opts": [
"0",
"1 - 5",
"6 - 10",
"none of the above"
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
"stem": "The distribution system in a typical urban water supply is designed on the basis of::",
"opts": [
"average daily demand",
"peak hourly demand",
"maximum daily demand + fire demand",
"greater of (b) and (c)"
]
},
{
"n": 23,
"stem": "In a hydraulic system, there are Elevation Head, Pressure Head, and Velocity Head. The Total Energy Head in a hydraulic system is equal to:",
"opts": [
"Elevation Head - Pressure Head + Velocity Head",
"Elevation Head - Pressure Head - Velocity Head",
"Elevation Head + Pressure Head - Velocity Head",
"Elevation Head + Pressure Head + Velocity Head"
]
},
{
"n": 24,
"stem": "The Hydraulic Grade Line (HGL) is a graph of the pressure head _________ the pipe centerline.",
"opts": [
"along",
"below",
"above",
"near"
]
},
{
"n": 25,
"stem": "The energy loss due to viscosity and friction along the straight length of the pipeline is called _______ and accounts for most of the pressure drop.",
"opts": [
"major loss",
"minor loss",
"apparent loss",
"physical loss"
]
},
{
"n": 26,
"stem": "As the water flows through valves, bends, and other tube fittings, there are additional losses due to turbulence which is called ______ losses.",
"opts": [
"major",
"minor",
"apparent",
"physical"
]
},
{
"n": 27,
"stem": "Pressure pipes are exclusively used for carrying water supplies because:",
"opts": [
"such pipes can go up and down the hills and valleys thus requiring a lesser length",
"such pipes are closed and hence not exposed to pollution",
"since water runs under pressure, pollution from the outside surrounding cannot enter even if some joints are loose",
"all of the above"
]
},
{
"n": 28,
"stem": "Water hammer pressures can be reduced by using:",
"opts": [
"critically closing time valves",
"fast closing valves",
"slow closing valves",
"none of the above"
]
},
{
"n": 29,
"stem": "Air valves are special kinds of valves that are generally placed at the ______ along the pipeline.",
"opts": [
"summit",
"bottom",
"middle",
"none of the above"
]
},
{
"n": 30,
"stem": "Check valves are installed:",
"opts": [
"on the delivery side of the pump",
"at the interface connection between the treated water and raw water",
"both (a) and (b)",
"neither (a) nor (b)"
]
}
]"""
FIX = {}
KEY = {  # only the questions not already in the bank (see the docstring)
    2: ("b", "SDG 6: clean water and sanitation."), 20: ("a", "E. coli must be 0 per 100 ml."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A non-return (check) valve on a pump delivery line mainly prevents", ["backflow when the pump stops", "air entry at summits", "silt deposition", "corrosion of the pipe"], "a",
            "It closes when flow reverses, protecting the pump and preventing the main from draining back."),
    saq(2, T, "Which factors should be considered while selecting a site for a stream gauging station? (5 marks)",
        [("Straight, uniform reach with stable bed and banks, flow confined in all stages", 1.5), ("Stable stage-discharge relationship (good control - rapids/ riffle downstream), no backwater from tributaries/ confluences/ dams", 1.5), ("Sensitivity, accessibility in all seasons, safety, free from obstruction/ vegetation, suitable for instruments/ cableway, security, upstream of diversions", 2)],
        "Choose a straight, uniform reach (about 100 m or more) with a stable bed and banks, where all flow is confined within the channel at all stages (no overbank or bypass flow). There should be a stable control (rock riffle, rapids or a structure) downstream giving a stable and sensitive stage-discharge relationship, and no backwater effects from tributaries, confluences, dams or tides. The site should be free of weeds, debris and eddies, have smooth parallel flow lines for current-meter measurements, be safe and accessible in all seasons (including monsoon floods), allow installation of staff gauges, recorders and cableways, be secure from damage, and be located where the data are needed (e.g. upstream of a proposed intake or hydropower site)."),
    saq(3, T, "Explain uplift pressure on hydraulic structures. How are hydraulic structures designed to make it safe from uplift pressure? (5 marks)",
        [("Uplift: upward water pressure under the base of dams/ weirs/ aprons from seepage through foundation; reduces effective weight, can cause floor failure/ overturning/ sliding", 2),
         ("Design measures: adequate floor thickness/ weight, upstream impervious floor/ cutoffs (sheet piles) to increase creep length (Bligh/ Lane/ Khosla), drainage galleries/ relief wells and filters, grout curtains, inverted filters, check exit gradient", 3)],
        "Uplift pressure is the upward pressure of water seeping beneath a hydraulic structure such as a dam, weir or barrage floor. It acts on the base and reduces the effective weight of the structure, and can cause floor bursting, piping, sliding or overturning. Safe design: make the floor thick and heavy enough to resist uplift at each point (with a factor of safety); lengthen the seepage path with an upstream impervious floor, cut-off walls and sheet piles (Bligh's, Lane's and Khosla's theories) to reduce uplift and the exit gradient; provide drainage galleries, relief wells and drains with inverted filters downstream to release pressure; grout curtains to reduce seepage; and keep the exit gradient within safe limits to prevent piping."),
    saq(4, T, "List down the strategies/activities/techniques to address reservoir sedimentation. Which five strategies/activities/techniques would you propose to avoid reservoir sedimentation in Bhutan? (5 marks)",
        [("Strategies: catchment management (afforestation, slope stabilisation, check dams), sediment bypassing, sluicing/ flushing, venting turbidity currents, dredging, sediment traps/ desilting basins, design allowance (dead storage), operation rules", 2),
         ("Five proposals for Bhutan explained: watershed protection and reforestation, controlling road-cut/ landslide debris, check dams and sediment traps upstream, flushing/ sluicing during monsoon with low-level outlets, desilting chambers for run-of-river plants, monitoring/ bathymetric surveys", 3)],
        "Strategies: reduce sediment inflow - catchment management (afforestation, slope stabilisation, terracing, check dams, controlling road construction spoil and landslides); route sediment through or around the reservoir - sediment bypass tunnels, sluicing during floods, venting of turbidity currents; remove deposited sediment - flushing through low-level outlets, dredging, dry excavation; and adapt - design dead storage, raise dams, adjust operating rules. For Bhutan's steep, monsoon-fed and landslide-prone catchments I would propose: (1) watershed management and reforestation with community forests; (2) strict control of road-construction spoil dumping and slope stabilisation; (3) check dams and sediment traps on tributaries; (4) monsoon sluicing/ flushing through low-level outlets for run-of-river reservoirs; (5) efficient desilting chambers before turbines and regular bathymetric surveys to monitor sediment."),
]
FORM = "\n\nFormulae given: Q = A C √(m i) (C = Chezy's constant, m = hydraulic mean depth, i = slope); m = A/P (A = area of flow, P = wetted perimeter); C = (1/N) m^(1/6) (N = Manning's n); average daily demand (ADD) = P x q; maximum daily demand (MDD) = 1.8 x P x q; maximum hourly demand of the maximum day = 1.5 x MDD (P = population, q = per capita demand, lpcd); geometric increase Pn = P0 (1 + r)^n; linear increase Pn = P0 (1 + rn); continuity Q1 = Q2 = v x A."
INTRO = "Section B: answer any five of the six questions (10 marks each)." + FORM
B = [
    ("1. Explain the stream flow measurement by velocity-area method. How can it be used to estimate stream flow in Bhutan? What corrections are needed to estimate flow by velocity-area method?",
     [("Principle: Q = Σ (area of segment × mean velocity); divide cross-section into verticals, measure depths (sounding) and velocities by current meter (0.6 d or 0.2 & 0.8 d)/ ADCP/ floats", 4), ("Bhutan use: NCHM hydrometric stations, cableways/ ADCP during monsoon, rating curves, hydropower design/ flood forecasting", 3),
      ("Corrections: current meter calibration, wet-line/ air-line correction for sounding line drag in deep fast flow, angle (oblique flow) correction, float coefficient, stage change during gauging", 3)],
     "The velocity-area method computes discharge as the sum of the products of partial areas and their mean velocities. The cross-section is divided into vertical segments (usually 15-25, each carrying under 10% of flow); at each vertical the depth is measured by sounding and the velocity by a current meter at 0.6 of the depth (shallow) or at 0.2 and 0.8 of the depth (average), or by an ADCP or floats; segment area = width × depth and Q = Σ a_i v_i (mid-section or mean-section method). In Bhutan NCHM uses this at hydrometric stations - from cableways or bridges, and ADCPs in turbulent monsoon flows - to develop stage-discharge rating curves for flood forecasting, water resources assessment and hydropower design; for steep mountain streams it is combined with float or dilution gauging. Corrections: current meter calibration; air-line and wet-line corrections when the sounding line is dragged downstream in deep, fast water; angle correction for flow not perpendicular to the section; surface float coefficient (about 0.85) to convert surface to mean velocity; and allowance for changing stage during the measurement."),
    ("2. The leakage in a water distribution system was 20 m³/h at the average pressure of 50 m. Given L = K P^1.5, where L = leakage, P = pressure:\n(i) What will be the leakage at the average pressure of 40 m?\n(ii) What should be the average pressure in the above distribution system to reduce the leakage to 10 m³/h?\n(iii) List the causes of high water losses in a distribution system.",
     [("(i) L2 = 20 × (40/50)^1.5 = 14.3 m³/h", 3), ("(ii) P2 = 50 × (10/20)^(2/3) = 31.5 m", 3), ("(iii) Causes: high/ fluctuating pressure, old/ corroded pipes, poor joints/ workmanship, ground movement, illegal connections, meter inaccuracy, overflowing tanks, lack of leak detection/ maintenance", 4)],
     "(i) L ∝ P^1.5, so L2 = L1 (P2/P1)^1.5 = 20 × (40/50)^1.5 = 20 × 0.716 = 14.3 m³/h. (ii) P2 = P1 (L2/L1)^(1/1.5) = 50 × (10/20)^(2/3) = 50 × 0.630 = 31.5 m. (iii) Causes: excessive or fluctuating pressure; old, corroded or poor-quality pipes and fittings; poor joints and workmanship; damage from ground movement, landslides, road works and traffic loads; overflowing reservoirs and tanks; illegal connections and meter under-registration (apparent losses); and lack of active leak detection, district metering and maintenance."),
    ("3. (i) What should be the production capacity in m³/h of a treatment facility that has to supply a city with 300,000 people with an average quantity of 130 lpcd?\n(ii) If the population of the city is increasing geometrically at the rate of 2% per year, estimate the increase in the production capacity of the treatment plant required after 15 years for the following scenarios: (a) the average total per capita water demand remains constant (130 lpcd); (b) the average total per capita water demand increases linearly 1% per year.",
     [("(i) Design on MDD: 1.8 × 300,000 × 130 = 70,200 m³/d = 2,925 m³/h (ADD = 1,625 m³/h)", 3), ("(ii) P15 = 300,000 × 1.02^15 ≈ 403,760", 2),
      ("(a) MDD = 1.8 × 403,760 × 130/24,000 ≈ 3,937 m³/h; increase ≈ 1,012 m³/h", 2.5), ("(b) q = 130 × (1 + 0.01 × 15) = 149.5 lpcd; MDD ≈ 4,527 m³/h; increase ≈ 1,602 m³/h", 2.5)],
     "(i) A treatment plant is sized for the maximum daily demand: MDD = 1.8 × 300,000 × 130 L = 70,200,000 L/day = 70,200 m³/day = 2,925 m³/h (the average daily demand would be 1,625 m³/h). (ii) Population after 15 years: P15 = 300,000 × (1.02)^15 = 403,760. (a) With 130 lpcd: MDD = 1.8 × 403,760 × 130/1,000 = 94,480 m³/day = 3,937 m³/h; increase = 3,937 - 2,925 ≈ 1,012 m³/h. (b) Per capita demand grows linearly: q15 = 130 × (1 + 0.01 × 15) = 149.5 lpcd; MDD = 1.8 × 403,760 × 149.5/1,000 = 108,650 m³/day = 4,527 m³/h; increase ≈ 1,602 m³/h."),
    ("4. Determine the discharge of water through the channel shown in the diagram (rectangular top portion 1.2 m deep above a semicircular bottom of radius 1.5 m; total depth 2.7 m; flowing full to the top). Take the value of Chezy's constant as 60 and slope of the bed as 1 in 2000.",
     [("Area = 3.0 × 1.2 + π × 1.5²/2 = 3.60 + 3.53 = 7.13 m²", 3), ("Wetted perimeter = 2 × 1.2 + π × 1.5 = 2.40 + 4.71 = 7.11 m; m = A/P ≈ 1.003 m", 3), ("Q = A C √(m i) = 7.13 × 60 × √(1.003/2000) ≈ 9.59 m³/s", 4)],
     "Width = 2R = 3.0 m. Area A = rectangle + semicircle = 3.0 × 1.2 + (π × 1.5²)/2 = 3.60 + 3.534 = 7.134 m². Wetted perimeter P = 2 × 1.2 + π × 1.5 = 2.40 + 4.712 = 7.112 m. Hydraulic mean depth m = A/P = 1.003 m. Q = A C √(m i) = 7.134 × 60 × √(1.003 × 1/2000) = 7.134 × 60 × 0.02239 ≈ 9.59 m³/s."),
    ("5. Find the diameter of a circular sewer pipe (see diagram) which is laid at a slope of 1 in 8000 and carries a discharge of 800 l/s when flowing half full. Take the value of Manning's N as 0.02.",
     [("Half full: A = πD²/8, P = πD/2, m = D/4", 3), ("C = (1/N) m^(1/6); Q = A C √(m i) = (1/N) A m^(2/3) i^(1/2)", 3), ("0.8 = (πD²/8)(50)(D/4)^(2/3)(1/8000)^(1/2) → D^(8/3) ≈ 9.15 → D ≈ 2.30 m", 4)],
     "For a half-full circular pipe: A = πD²/8, wetted perimeter P = πD/2, so m = A/P = D/4. With C = (1/N) m^(1/6), Q = A C √(m i) = (1/N) A m^(2/3) i^(1/2). Substituting: 0.8 = (πD²/8) × (1/0.02) × (D/4)^(2/3) × (1/8000)^(1/2) = 0.3927 D² × 50 × 0.397 D^(2/3) × 0.01118 = 0.0871 D^(8/3). So D^(8/3) = 9.18 and D ≈ 2.30 m."),
    ("6. Water flows through Pipe AB of 1.20 m diameter at 3.00 m/s and then passes through Pipe BC of 1.50 m diameter. At point C, the pipe branches into two pipes. Branch Pipe CD is 0.80 m in diameter and carries one-third of the flow in Pipe AB. The flow velocity in branch Pipe CE is 2.50 m/s. Find the volume rate of flow in Pipe AB, the velocity in Pipe BC, the velocity in Pipe CD and the diameter of Pipe CE in meters (see diagram).",
     [("Q_AB = π/4 × 1.2² × 3 = 3.39 m³/s", 2.5), ("V_BC = 3.39/(π/4 × 1.5²) = 1.92 m/s", 2.5), ("Q_CD = 1.13 m³/s; V_CD = 1.13/(π/4 × 0.8²) = 2.25 m/s", 2.5), ("Q_CE = 2.26 m³/s; A = 2.26/2.5 = 0.905 m²; D_CE = 1.07 m", 2.5)],
     "Q_AB = A × V = (π/4 × 1.2²) × 3.0 = 1.131 × 3 = 3.393 m³/s. Continuity: V_BC = 3.393/(π/4 × 1.5²) = 3.393/1.767 = 1.92 m/s. Q_CD = 3.393/3 = 1.131 m³/s; V_CD = 1.131/(π/4 × 0.8²) = 1.131/0.503 = 2.25 m/s. Q_CE = 3.393 - 1.131 = 2.262 m³/s; A_CE = 2.262/2.5 = 0.905 m²; D_CE = √(4 × 0.905/π) = 1.07 m."),
]
B = [B[0], B[5]]  # questions 2-5 repeat Water 2025 Section B (recorded as appearances)
for i, (s, kp, mod) in enumerate(B):
    Q += case("water2023", i + 1, T, INTRO, items=[(s, 10, kp, mod)])
for q in Q:
    if q["key"] == "C2Q1": q["image"] = "/papers/me/tech3-water-2023-pipes.png"
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 4, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Answer any FIVE of six questions", "type": "passage", "count": 6, "marks_each": 10, "answer_any": 5},
]

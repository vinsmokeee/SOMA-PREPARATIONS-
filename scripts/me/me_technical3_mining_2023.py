"""ME Technical Paper III (Subject Specialisation Paper), Mining, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 Mining layout (the latest): 30 MCQs, five short answers x 5 (2023: answer 4 of 5 - now all five),
two case options x 45 (2023: 50 marks, five questions x 10 - each re-marked to 9).
Case I Q1 gives no densities: the model answer assumes SG 2.7 for the mineral and 2.0 for overburden (flagged).
Short answer 4 (Environment Restoration Bond formula) depends on the regulation in force: an expert should check.
Repeats (already in the bank; recorded as 2023 appearances): MCQs 3, 11, 21, 22, 23, 26 (replaced by new MCQs 6-11).
Replaced by new MCQs (marked new): 12 (magazine distance), 13 and 16 (ad valorem royalty basis and point - could not be
confirmed), 24 (MMMR noise limit - could not be confirmed), 30 (secondary blasting is also used for toes - two options defensible).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mining): BCSE 2023, batch 1"
GROUP_TAG = "mining2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
ADDS_TO_PAPER = True  # 2025 is the latest Mining paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Mining", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mining"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Quartzite is an example of",
"opts": [
"Rock",
"Mineral",
"Ore",
"Slag"
]
},
{
"n": 2,
"stem": "Which of the following is NOT a stake holder of mining?",
"opts": [
"Department of Geology and Mines",
"Department of Environment & Climate Change",
"Department of Forest and Park Services",
"Department of Energy"
]
},
{
"n": 3,
"stem": "A FMFS report is a document containing",
"opts": [
"in reasonable detail, the technical, financial, environmental and social impact analyses required prior to the approval of a mining lease.",
"an EIA report including all scoping and baseline studies",
"mine plan but no environmental management plan",
"a detail of geological report"
]
},
{
"n": 4,
"stem": "Which one of the following is softest mineral?",
"opts": [
"Gypsum",
"Graphite",
"Talc",
"Dolomite"
]
},
{
"n": 5,
"stem": "The amount of measurement of the gradient of a slope is",
"opts": [
"A vertical angle.",
"A horizontal angle.",
"Both vertical and horizontal angles.",
"None of the above"
]
},
{
"n": 6,
"stem": "If the gradient of a section of a mine access road is 1:12, the gradient of the road in percentage is",
"opts": [
"7.33%",
"8.33%",
"9.33%",
"10.33%"
]
},
{
"n": 7,
"stem": "A surveyed mine area was first mapped at the scale of 1: 1000 and then secondly at the scale of 1: 2000. How will the second map be compared to the first one?",
"opts": [
"Bigger",
"Smaller",
"Same",
"None of the above"
]
},
{
"n": 8,
"stem": "A map is drawn with a scale of 1 centimeter = 2 kilometers. How many kilometers does 5 centimeters represent?",
"opts": [
"0.4 km",
"2.5 km",
"5 km",
"10 km"
]
},
{
"n": 9,
"stem": "A topographic map",
"opts": [
"uses contour lines to show the shape and elevation of the land.",
"is a type of globe with bumps showing the shape of the land.",
"shows the depths of the oceans.",
"uses contour lines to show latitude and longitude."
]
},
{
"n": 10,
"stem": "Following are the processes involved in the extraction of rock/mineral EXCEPT",
"opts": [
"The removal of OB",
"The rock extraction",
"Irrigation",
"Site restoration"
]
},
{
"n": 11,
"stem": "As per the provisions of the MMMR 2002, under ‘Environmental restoration bond’ the lessee shall deposit an environmental bond to the Government as security for",
"opts": [
"carrying out the mining/quarrying operations not as per the approved FMFS report and other relevant rules & regulations set up by the government.",
"mine reclamation and environmental restoration in the mine and for ensuring that the negative impacts on the surrounding environment are minimized.",
"claiming the interest given on the security bond by the government for increasing the mining activities in the country.",
"taking out loans from the financial institutions to carry out the mining/quarrying operations in the Country."
]
},
{
"n": 12,
"stem": "The minimum distance between magazine and public dwellings should be:",
"opts": [
"500 metres",
"700 metres",
"200 metres",
"100 metres"
]
},
{
"n": 13,
"stem": "Ad valorem royalty is levied for the export of minerals on:",
"opts": [
"the MFP or the invoice value whichever is higher.",
"the MFP or the invoice value whichever is lower.",
"the MRF or the invoice value whichever is higher.",
"the MRF or the invoice value whichever is lower."
]
},
{
"n": 14,
"stem": "Explosives inside Detonator",
"opts": [
"ASA and Gun powder",
"PETEN and Gunpowder",
"ASA and PETN",
"Gunpowder and ANFO"
]
},
{
"n": 15,
"stem": "Which of the following stripping ratio (ore to waste) is best for miming/quarrying project?",
"opts": [
"1:5",
"1:11",
"1: 2",
"1: 0.5"
]
},
{
"n": 16,
"stem": "Ad valorem royalty for export of minerals is levied at",
"opts": [
"mine exit point.",
"country exit point.",
"the destination.",
"the weighbridge."
]
},
{
"n": 17,
"stem": "Long wall method is generally employed for",
"opts": [
"Copper ore mining",
"lron ore mining",
"Coal mining",
"Gypsum mining"
]
},
{
"n": 18,
"stem": "Grab sampling consists in",
"opts": [
"picking pieces of ore at one place only.",
"picking pieces of ore at random to make up a sample.",
"picking pieces of coal only.",
"picking pieces of ore in a grid fashion."
]
},
{
"n": 19,
"stem": "The rate at which detonation wave passes through the column of explosives is known as:",
"opts": [
"Strength of detonation",
"velocity of detonation",
"density of explosives",
"stability of explosives"
]
},
{
"n": 20,
"stem": "The mining terminology, exploitation or winning is",
"opts": [
"the process of blasting.",
"the process of extracting the ore or economic mineral from the earth.",
"the process of ventilation.",
"the detailed mapping of the ore body."
]
},
{
"n": 21,
"stem": "Minimum metal percentage, at which mining is profitable, is known as",
"opts": [
"Average grade",
"Cut-off grade",
"Mill grade",
"Economical grade"
]
},
{
"n": 22,
"stem": "Ultimate Pit slope is the angle made by the imaginary line joining the",
"opts": [
"average of the all bench angles.",
"top most crest of the bench to bottom most toe of the bench.",
"top most toe of the bench to the bottom most toe of the bench.",
"top most crest of the bench to bottom most crest of the bench."
]
},
{
"n": 23,
"stem": "Coal formation takes place in which of the following order?",
"opts": [
"Peat- lignite – anthracite – bituminous",
"Peat – lignite – bituminous – anthracite",
"Bituminous – peat – lignite – anthracite",
"Lignite – peat – bituminous – anthracite"
]
},
{
"n": 24,
"stem": "As per the MMMR 2022, the maximum permissible noise level on the site shall be",
"opts": [
"120 dBA for an 8 hour shift.",
"180 dBA for an 8 hour shift.",
"90 dBA for an 8 hour shift.",
"80 dBA for an 8 hour shift."
]
},
{
"n": 25,
"stem": "A building, where explosives and detonators are stored, is called",
"opts": [
"Shelter",
"Magazine",
"Store",
"House"
]
},
{
"n": 26,
"stem": "Contours in a topographic map",
"opts": [
"lines joining the point of same elevations.",
"shows the level of depth of mine.",
"used for calculating the area.",
"None of the above"
]
},
{
"n": 27,
"stem": "PPE for miner includes",
"opts": [
"Helmet and safety shoes",
"Pen and diary",
"Safety booklet",
"Hand plan of a mine"
]
},
{
"n": 28,
"stem": "Factor of safety for stability of benches depends on the",
"opts": [
"Height of the bench",
"Slope angle",
"Strength of the rock",
"All of the above"
]
},
{
"n": 29,
"stem": "Which of the following factor is considered for calculation of cycle time of excavating machine?",
"opts": [
"Swell Factor",
"Bucket factor",
"Swing Factor",
"Drill factor"
]
},
{
"n": 30,
"stem": "Which of the following statement is INCORRECT?",
"opts": [
"Controlled blasting is done to avoid fly rock",
"Secondary blasting is done for big size boulders",
"Secondary blasting is done to avoid the toe formation",
"Stemming is required to avoid the blown out shots"
]
}
]"""
FIX = {14: {"stem": "The explosives inside a detonator are", "opts": ["ASA and gunpowder", "PETN and gunpowder", "ASA and PETN", "Gunpowder and ANFO"]},
       15: {"stem": "Which of the following stripping ratios (ore to waste) is best for a mining/ quarrying project?"},
       17: {"opts": ["Copper ore mining", "Iron ore mining", "Coal mining", "Gypsum mining"]}}
KEY = {
    1: ("a", "Quartzite is a (metamorphic) rock."), 2: ("d", "The Department of Energy is not directly a mining stakeholder agency."),
    4: ("c", "Talc (Mohs 1)."), 5: ("a", "Gradient is measured as a vertical angle."), 6: ("b", "1/12 × 100 = 8.33%."),
    7: ("b", "1:2000 is a smaller scale, so the map is smaller."), 8: ("d", "5 × 2 = 10 km."), 9: ("a", "Contours show shape and elevation."),
    10: ("c", "Irrigation is not part of extraction."), 14: ("c", "Detonators contain a primary charge (ASA - lead azide, lead styphnate, aluminium) and a base charge of PETN."),
    15: ("d", "1:0.5 means least waste per unit of ore."), 17: ("c", "Longwall is mainly used for coal seams."), 18: ("b", "Random pieces picked to make a sample."),
    19: ("b", "Velocity of detonation."), 20: ("b", "Winning = extracting the ore/ mineral."), 25: ("b", "Magazine."), 27: ("a", "Helmet and safety shoes."), 28: ("d", "Bench height, slope and rock strength all matter."),
    29: ("c", "Swing factor affects excavator cycle time."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Explosives and detonators in a mine should be stored", ["together in the same room for convenience", "separately, in licensed magazines", "in the site office", "in vehicles"], "b",
            "Detonators and explosives are kept apart in approved magazines to prevent accidental initiation."),
    new_mcq(2, T, "Royalty paid to the government on minerals is mainly a", ["payment for the right to extract a state-owned resource", "tax on employees' salaries", "fee for using roads", "loan repayment"], "a",
            "Mineral royalty compensates the state (owner of mineral resources) for extraction."),
    new_mcq(3, T, "Ad valorem royalty is calculated as", ["a fixed amount per tonne regardless of value", "a percentage of the value of the mineral", "a fixed annual fee per lease", "a share of the workers' wages"], "b",
            "Ad valorem = 'according to value': a percentage of price/ value."),
    new_mcq(4, T, "Continuous exposure to high noise levels in mines mainly leads to", ["noise-induced hearing loss", "improved concentration", "better sleep", "no health effect"], "a",
            "Long exposure above about 85-90 dBA causes permanent noise-induced hearing loss; hearing protection is required."),
    new_mcq(5, T, "A blasted hole that fails to fire is called a", ["misfire", "fly rock", "back break", "toe"], "a",
            "Misfires must be identified and dealt with by approved procedures before work resumes."),
    new_mcq(6, T, "Dilution in mining refers to", ["waste rock mixed with ore during mining, lowering the grade", "loss of ore left in pillars", "adding water to slurry", "removal of topsoil"], "a",
            "Dilution lowers the run-of-mine grade; ore loss is ore left behind."),
    new_mcq(7, T, "Progressive reclamation of a quarry means", ["restoring mined-out areas step by step during the life of the mine", "restoring the site only after mine closure", "buying new land", "stopping mining during monsoon"], "a",
            "Progressive reclamation reduces disturbed area and final closure cost."),
    new_mcq(8, T, "A bench whose face slopes at 70° and is 10 m high has a horizontal face width (toe to crest offset) of about", ["1.8 m", "3.6 m", "5.0 m", "10.0 m"], "b",
            "10/tan 70° = 10/2.75 ≈ 3.6 m."),
    new_mcq(9, T, "Swell factor is used to convert", ["bank (in-situ) volume to loose volume after blasting/ excavation", "tonnes to rupees", "grade to recovery", "depth to area"], "a",
            "Broken rock occupies more volume than in place (e.g. swell 1.3-1.6)."),
    new_mcq(10, T, "In an open pit, the berm (safety bench) is mainly provided to", ["catch falling rocks and improve slope safety", "increase stripping ratio deliberately", "store explosives", "park dumpers"], "a",
            "Catch benches stop rockfall and contain small slope failures."),
    new_mcq(11, T, "Which instrument is commonly used to measure ground vibration from blasting?", ["Seismograph (blast monitor)", "Barometer", "Hygrometer", "Lux meter"], "a",
            "Blast seismographs record peak particle velocity and air overpressure."),
    saq(1, T, """What do you mean by Conversion Factor (CF)? How do you think conversion factor is important? Calculate the domestic royalty for limestone, given: volume 460 cubic ft; royalty and mineral rent Nu. 34 and Nu. 8.5/MT respectively; CF 25. (5 marks)""",
        [("CF: factor converting volume (cft) of mineral to weight (MT) - cft per tonne, based on density/ bulk density", 1.5), ("Importance: accurate royalty/ rent, production records, prevents under-reporting, transport/ sale", 1.5),
         ("Calculation: 460/25 = 18.4 MT; royalty 18.4 × 34 = Nu 625.60; mineral rent 18.4 × 8.5 = Nu 156.40; total Nu 782", 2)],
        "The conversion factor converts a measured volume of mineral (e.g. cubic feet in a truck) into weight in metric tonnes; it reflects the material's bulk density (here 25 cft = 1 MT). It is important because royalty and mineral rent are charged per tonne: a correct CF ensures fair, accurate revenue for the government, prevents under-reporting, and is used for production records and sales. Calculation: weight = 460/25 = 18.4 MT; royalty = 18.4 × Nu 34 = Nu 625.60; mineral rent = 18.4 × Nu 8.5 = Nu 156.40; total payable = Nu 782.00."),
    saq(2, T, "Why it is necessary to carry out Break Even Analysis in a mining business? What is a break-even point? (5 marks)",
        [("Break-even point: production/ sales level where total revenue = total cost (no profit/ loss); BEP = fixed costs/ (price - variable cost per unit)", 2), ("Necessity: viability of the mine/ lease, minimum production, pricing, cost control, risk with price changes, financing decisions, cut-off grade", 3)],
        "The break-even point is the level of production and sales at which total revenue equals total cost, so there is neither profit nor loss; BEP (tonnes) = fixed costs ÷ (selling price per tonne - variable cost per tonne). Break-even analysis is needed in mining to judge whether a project is viable before investing, find the minimum output to cover costs, set prices and cut-off grades, plan production, control costs, test the impact of falling prices or rising costs, and convince banks and investors."),
    saq(3, T, "What are the two legislations that govern and regulate the mining operation in Bhutan? Describe the role of mining industry in the economic development of a country. (5 marks)",
        [("Mines and Minerals Management Act 1995 and Mines and Minerals Management Regulations (2002, revised 2022); (also the Mines and Minerals Bill/ new Act 2024 and environmental acts)", 2), ("Role: raw materials for industry/ construction, revenue (royalty, taxes), exports/ foreign exchange, jobs, infrastructure in remote areas, linkages/ value addition", 3)],
        "Mining in Bhutan has been governed by the Mines and Minerals Management Act 1995 and the Mines and Minerals Management Regulations (2002, revised in 2022), together with environmental laws such as the National Environment Protection Act and the Environmental Assessment Act 2000 (a new Mines and Minerals Act was later adopted). Role in development: supplies raw materials for cement, ferro-alloy, steel and construction; earns government revenue through royalty, rent and taxes; earns foreign exchange through exports of dolomite, gypsum and limestone; creates jobs and businesses, often in remote areas; brings roads and services; and supports industrialisation through value addition."),
    saq(4, T, "Explain the Environment Restoration Bond Formula and its mode of payment. (5 marks)",
        [("Purpose: security deposited by the lessee to ensure reclamation/ restoration of the mined area", 1), ("Formula: based on the area to be disturbed and the estimated cost of restoration per unit area (as prescribed in the MMMR), adjusted for the mine life/ phases", 2.5),
         ("Mode of payment: deposited before operation (cash/ bank guarantee/ fixed deposit) with the government, may be paid in instalments; refunded after satisfactory restoration, forfeited if not", 1.5)],
        "The Environment Restoration Bond is a security the lessee deposits with the government to guarantee that the mined land will be reclaimed and restored. Under the regulations it is calculated from the area to be disturbed (and the mine life or phases) multiplied by the estimated cost of restoration per unit area prescribed by the government (and reviewed periodically). It is paid before operations start, as cash or a bank guarantee/ fixed deposit in the government's name, sometimes in instalments as new areas are opened; it is released after the department certifies satisfactory progressive and final restoration and forfeited if the lessee fails to restore.", issues=["Bond formula and payment terms depend on the regulation in force: an expert should check against the current MMMR."]),
    saq(5, T, "Why is EIA important to be carried out for projects? What are the major components of assessment required in EIA study? What is ToR and who endorses it for mining projects? Explain the need to carry out Social Impact Assessment during the EIA process. (5 marks)",
        [("Importance: predict and mitigate impacts before approval, legal requirement (EA Act 2000), sustainable decisions", 1), ("Components: baseline (physical, biological, socio-economic), impact prediction, alternatives, mitigation/ EMP, monitoring, public consultation", 1.5),
         ("ToR: Terms of Reference - scope of the EIA study; endorsed by the competent authority (Department of Environment/ NEC, with DGM for mining)", 1), ("SIA: assess effects on communities - land, livelihoods, health, culture, compensation, benefit sharing, conflicts", 1.5)],
        "EIA identifies, predicts and mitigates environmental and social impacts before a project is approved, so decisions are sustainable; it is required by the Environmental Assessment Act 2000 for environmental clearance. Major components: description of the project and alternatives, baseline of physical (air, water, soil, noise), biological (forests, wildlife) and socio-economic conditions, prediction and evaluation of impacts, mitigation measures and an environmental management plan, monitoring plan and public consultation. ToR (Terms of Reference) defines the scope, issues and methods of the EIA study; for mining projects it is endorsed by the competent environmental authority (the National Environment Commission/ Department of Environment and Climate Change) in consultation with the Department of Geology and Mines. Social Impact Assessment is needed because mining affects land, water sources, livelihoods, health, culture and sacred sites of nearby communities; it ensures their concerns are heard, fair compensation and benefit sharing, and reduces conflicts."),
]
C1 = "CASE I"
C2 = "CASE II"
Q += case("mining2023", 1, T, C1, issues=DRAW, items=[
    ("1. A mine bench measures 5 m width, 5 m height, 100 m length and 60° bench slope angle. The bench has 2 m thick OB. If the whole bench is removed, what would be the amount of the OB and the mineral excavated, in metric tonne? Also calculate the stripping ratio of the bench.", 9,
     [("Cross-section with 60° face: horizontal offset 5/tan60 = 2.89 m; area = 5 × (5 + 7.89)/2 = 32.2 m²", 3), ("OB (top 2 m): 2 × (5 + 6.15)/2 = 11.15 m² → 1,115 m³; mineral 21.06 m² → 2,106 m³; with assumed SG (mineral 2.7, OB 2.0): mineral ≈ 5,687 t, OB ≈ 2,231 t", 4),
      ("Stripping ratio OB : ore ≈ 1,115/2,106 ≈ 0.53 : 1 by volume (≈ 0.39 : 1 by weight) - stated assumptions", 2)],
     "Take the bench as 5 m wide at the top, 5 m high, with a 60° face: the face adds 5/tan 60° = 2.89 m at the toe, so the cross-section is a trapezium of area 5 × (5 + 7.89)/2 = 32.2 m². Overburden is the top 2 m: widths 5 m and 5 + 2/tan 60° = 6.15 m, area = 2 × (5 + 6.15)/2 = 11.15 m²; mineral area = 32.2 - 11.15 = 21.06 m². Volumes over 100 m: OB = 1,115 m³, mineral = 2,106 m³. No densities are given; assuming SG 2.7 for the mineral and 2.0 for overburden: mineral ≈ 5,687 t, OB ≈ 2,231 t. Stripping ratio (waste : ore) ≈ 1,115/2,106 = 0.53 : 1 by volume (2,231/5,687 ≈ 0.39 : 1 by weight). (A simpler rectangular approach - 5 × 5 × 100 = 2,500 m³, OB 1,000 m³, mineral 1,500 m³, SR 0.67 - is also acceptable if assumptions are stated.)"),
    ("2. With a neat diagram, explain the open pit mining sequence for a pipe like ore body. What is the effect of haul road gradient, bench and overall pit slope angle on the stripping ratio? How does stripping ratio and cut-off grade determine the ultimate pit limits? Why is it important to manage overburden in a mine?", 9,
     [("Sequence and diagram: clearing, OB removal, box cut/ ramp, benches developed downward in pushbacks around the pipe, drilling-blasting-loading-hauling, pit deepens as an inverted cone", 3), ("Steeper overall/ bench slopes and shorter, steeper (within limits) ramps reduce waste and stripping ratio; flatter slopes and long ramps increase it", 2),
      ("Ultimate pit limit where incremental stripping ratio = break-even stripping ratio (value of ore above cut-off grade pays for waste)", 2), ("OB management: stability of dumps, land use, erosion/ sedimentation, reclamation, cost, safety", 2)],
     "Diagram: an inverted-cone pit around a vertical pipe-like ore body. Sequence: clear vegetation and topsoil, remove overburden, make a box cut and access ramp, then develop benches downward in successive pushbacks (drill, blast, load, haul), widening the pit at the top as it deepens until the final pit. Effects: steeper bench and overall slope angles reduce the waste that must be removed, lowering the stripping ratio; flatter slopes (for stability) and wide benches or long haul roads with gentle gradients increase waste and the stripping ratio. Ultimate pit limits: mining continues while the value of ore recovered (above the cut-off grade) pays for the waste removed - the final pit boundary is where the incremental stripping ratio equals the break-even (economic) stripping ratio; a higher cut-off grade or price changes move the limit. Overburden must be managed to keep dumps stable, avoid landslides, erosion and siltation of streams, save topsoil for reclamation, use land efficiently and control costs."),
    ("3. When an accident takes place in a mine area, what is lessee or the mines manager supposed to do to the department?", 9,
     [("Immediate: rescue and first aid, secure the site, stop work in the area", 2), ("Notify the Department of Geology and Mines (and police/ labour authority) immediately/ within the prescribed time - nature, time, place, casualties", 3),
      ("Preserve the scene for inspection, submit written accident report in prescribed form, cooperate with investigation, implement corrective measures, maintain accident register, compensation", 4)],
     "The mine manager/ lessee must first rescue and give first aid to the injured, take them to hospital, stop work and make the area safe. Then they must inform the Department of Geology and Mines (and the police and labour authorities for serious or fatal accidents) immediately by the fastest means, giving the date, time, place, nature of the accident and casualties, followed by a written report in the prescribed form within the time set by the regulations. The site must not be disturbed (except for rescue) until inspected; the manager must cooperate with the investigation, record the accident in the register, carry out the corrective safety measures ordered, and arrange compensation for workers as per labour laws."),
    ("4. What do you mean by conservation of minerals? Explain the context of mineral conservations in Bhutanese mining industry in context to value addition policy.", 9,
     [("Conservation: optimal, scientific extraction and use of finite mineral resources - minimise waste, maximise recovery, use low grades, recycle, substitution, long-term planning", 4), ("Bhutan context: small finite deposits, export of raw minerals (dolomite, gypsum) at low value; value addition policy - process domestically (ferro-alloys, cement, calcined products), State ownership (SMCL), restrictions on raw exports, revenue and jobs, intergenerational equity", 5)],
     "Mineral conservation means extracting and using finite mineral resources wisely: scientific mine planning, maximum recovery and minimum waste, using lower-grade material and by-products, preventing illegal and wasteful mining, recycling and long-term planning for future generations. In Bhutan, deposits of dolomite, limestone, gypsum and quartzite are limited, and much has been exported raw at low prices. The Economic Development Policy and mineral policy promote value addition - processing within Bhutan into ferro-silicon, cement, calcium carbide, calcined dolomite and other products - and restrict raw exports, with strategic minerals managed by State Mining Corporation Ltd. This increases revenue and jobs per tonne mined, so less resource is depleted for the same benefit, keeping minerals for future generations."),
    ("5. What are the two mineral royalty system of Bhutan? Elaborate on the process of levying the Domestic and Export Mineral Royalty system of Bhutan. List down the advantage and disadvantage of having mix mode of royalty system in the country.", 9,
     [("Two systems: specific (fixed rate per tonne) royalty for domestic sales and ad valorem (percentage of value) for exports", 3), ("Process: domestic - tonnage (weighbridge/ CF) × rate collected by DGM; export - % of invoice/ reference price, verified at export point/ customs", 3),
      ("Mixed mode: advantages - simple for domestic users, captures higher value of exports, encourages domestic value addition; disadvantages - complexity, transfer pricing/ under-invoicing, administrative burden, unequal treatment", 3)],
     "Bhutan uses (1) a specific royalty - a fixed amount per tonne - for minerals sold in the domestic market, and (2) an ad valorem royalty - a percentage of the value - for exported minerals. Domestic: production is measured at the weighbridge (or by volume × conversion factor) and royalty = tonnes × prescribed rate, paid to the Department of Geology and Mines with mineral rent. Export: royalty = prescribed percentage × value of the export consignment (invoice or reference price), verified with export documents at the border. Advantages of the mixed system: simple and predictable for domestic users, captures more revenue when export prices rise, and encourages processing within Bhutan. Disadvantages: more complex administration, risk of under-invoicing or misdeclaring exports, price volatility in revenue, and differences that may be seen as unfair between buyers."),
])
Q += case("mining2023", 2, T, C2, items=[
    ("1. State the provisions of Corporate Social Responsibilities (CSR) in line with the MMMR 2022.", 9,
     [("Lessee obligations to contribute to local community development - CSR plan/ fund (e.g. % of profit/ turnover as prescribed), agreed with local government/ community", 4), ("Areas: infrastructure (roads, water, schools, health), employment and skills of local people, environment, compensation and benefit sharing; reporting/ monitoring", 5)],
     "The regulations require lessees to plan and implement corporate social responsibility for communities affected by mining: preparing a CSR plan with the local government and community, contributing a prescribed share of profit or turnover to a CSR fund, priority employment and skills training for local people, support for community infrastructure (farm roads, drinking water, schools, health facilities), protection of community assets, cultural and religious sites, mitigation of nuisance (dust, noise), and fair compensation; activities are reported to and monitored by the department and local government.", ),
    ("2. What is mine planning? Explain mine planning and its components. Explain the difference between Geological reserve and Mineable reserve.", 9,
     [("Mine planning: designing how a deposit will be developed and extracted safely, economically and sustainably over its life", 2), ("Components: geology/ reserve estimation, method selection, pit/ mine design, production scheduling, equipment selection, infrastructure, waste/ OB management, environmental/ closure plan, financial analysis", 4),
      ("Geological reserve: total estimated quantity in the deposit; mineable reserve: part economically and technically extractable after losses, pillars, slopes, cut-off, regulations", 3)],
     "Mine planning is the process of designing how a mineral deposit will be opened, developed, mined and closed safely, economically and with minimum environmental damage over its life. Components: exploration data and reserve estimation, choice of mining method, design of pits/ benches, ramps and dumps, production scheduling, equipment selection, infrastructure (roads, power, water, magazine), workforce, safety plans, environmental management and progressive reclamation, mine closure, and cost and financial analysis. Geological reserve is the total quantity of mineral estimated in the deposit from exploration; mineable reserve is the part that can actually be extracted economically and legally after allowing for slope and boundary constraints, barriers, losses, dilution and cut-off grade."),
    ("3. How will you apply basic management strategy in mine management? What are the features of mine management system?", 9,
     [("Apply management functions: planning (production, safety), organising (manpower, equipment), staffing, directing/ leading, coordinating, controlling (monitoring KPIs, costs), decision making", 5), ("Features: safety and health management, statutory compliance, production and quality control, cost control, environmental management, communication, training, records/ reporting, continuous improvement", 4)],
     "Apply the basic management functions: planning production targets, budgets and safety programmes; organising manpower, equipment and work shifts; staffing and training competent people; directing and motivating workers; coordinating mining, maintenance, transport and sales; and controlling - monitoring output, grade, costs and safety indicators and taking corrective action. Features of a mine management system: a clear organisational structure and responsibilities (manager, supervisors, blasters), safety and health management with risk assessment, compliance with mining and environmental laws, production and quality control, cost control, equipment maintenance, environmental management and reclamation, communication with workers and communities, training, records and reporting, and continuous improvement."),
    ("4. Briefly describe various operations involved in Surface Mining. Give classification of Surface mining method in relation to equipment used.", 9,
     [("Operations: site clearing/ topsoil removal, OB removal, drilling, blasting, loading, hauling, crushing/ processing, dumping, reclamation; support - roads, drainage, maintenance", 5), ("Classification by equipment: shovel-dumper (truck) system, dragline mining, bucket wheel excavator/ continuous systems, scraper mining, surface miner/ ripper-dozer, dredging/ hydraulic", 4)],
     "Operations: clearing and topsoil removal; overburden stripping; drilling of blast holes; blasting; loading broken material with excavators or loaders; hauling with dumpers to crusher or dump; crushing and screening; dumping overburden; and reclamation, supported by haul road construction, drainage, dust control and equipment maintenance. Classification by equipment: (1) shovel/ excavator-dumper (truck) systems - most common in Bhutan's quarries; (2) dragline mining for stripping overburden; (3) bucket wheel excavators and other continuous systems with conveyors; (4) scraper mining; (5) dozer-ripper and surface miner (no blasting); (6) hydraulic mining and dredging for alluvial deposits."),
    ("5. Define misfire, its identification and treatment. Explain two techniques for control blasting. Write down at least four ways how you can reduce ground vibration during blasting operation.", 9,
     [("Misfire: charged hole that fails to detonate fully; identification - count shots, inspect for unblasted holes/ smoke, broken connections; treatment - wait prescribed time, trained blaster, reconnect/ re-fire or wash out stemming and place new primer, never drill into it", 3), ("Controlled blasting: pre-splitting, smooth (cushion) blasting, line drilling, delay/ sequential blasting", 3),
      ("Reduce vibration: limit maximum charge per delay, use delays/ electronic detonators, proper burden/ spacing, decking, good stemming, smaller holes, avoid over-confinement, pre-splitting, blast timing/ direction", 3)],
     "A misfire is a charged hole (or part of a charge) that fails to explode. Identification: count the shots heard, inspect the face after the waiting period for undisturbed holes, unburnt fuse or broken connections. Treatment: wait the prescribed time, only the competent blaster deals with it - check and reconnect and re-fire if possible, or wash out the stemming and insert a new primer, or drill a relief hole parallel at a safe distance - never drill into or pull out the charge; mark and report it. Controlled blasting techniques: (1) pre-splitting - closely spaced, lightly charged holes along the final wall fired before the main blast to form a crack plane; (2) smooth (cushion) blasting - lightly charged perimeter holes fired last to give a smooth wall; also line drilling and delay blasting. Reducing ground vibration: limit the maximum charge per delay, use delay detonators/ electronic initiation, optimise burden and spacing, use decked charges and proper stemming, reduce hole diameter, avoid over-confinement, use pre-splits, and blast away from sensitive structures at suitable times."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]

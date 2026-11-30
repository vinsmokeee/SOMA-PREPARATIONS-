"""ME Technical Paper III (Subject Specialisation Paper), Mining, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 Mining layout (the latest): 30 MCQs, five short answers x 5 (2022: four - one new short answer
added, marked new: S5 haul road design), two case options x 45 (2022: 50 marks each).
Case I re-marked 15/20/5/10 -> 14/18/5/8. Case II: Q3 (procedure to report a mine accident) repeats the live 2023/2025
accident question, so it is left out; the remaining questions are re-marked 5/5/10/10/10 -> 7/8/10/10/10 = 45 and
renumbered 1-5.
Repeats (already in the bank; recorded as 2022 appearances, not loaded again and not padded): MCQs 3 (exploitation or
winning) and 24 (grab sampling); Case II Q3 (accident reporting).
Replaced by new MCQs (marked new): 5 (white cement and wall putty raw material - several options defensible), 6 (bench
tonnage - none of the options is right: 220 x 6 x 6 x 2.65 = 20 988 t), 7 (MMMA shift hours - could not be confirmed),
9 (longwall - 'deep mining' and 'thin coal seams' both defensible), 13 (number of leases per individual - could not be
confirmed), 15 (MMMR 2022 sectoral clearance for an exploration permit - could not be confirmed), 22 (stripping ratio
definition - more than one definition is in use).
Flagged for an expert (Bhutan mining law): SAQ 4 and Case II Q3 (paper's Q4: MMMA 1995 offences and penalties), Case I
Q1 (lease procedure under MMMA 1995/ MMMR 2022), Case I Q4 (ERB formula Ax + By + Cz - meaning of the terms and the rates
are assumed), Case II Q1 (ad valorem royalty - example rate is illustrative). The model answers describe these in general
terms.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mining): BCSE 2022, batch 1"
GROUP_TAG = "mining2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
ADDS_TO_PAPER = True  # 2025 is the latest Mining paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mining"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
LAW = "Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."

MCQ = r"""[
{
"n": 1,
"stem": "When the material collected to represent a rock type, or a formation or an ore body in a quantitative sense, then it is termed as:",
"opts": [
"Specimen",
"Sample",
"Both specimen and sample can be used",
"Quantitative specimen"
]
},
{
"n": 2,
"stem": "Strip mining is a method of",
"opts": [
"underground mining.",
"opencast mining with high degree of mechanization.",
"horizon mining.",
"longwall mining."
]
},
{
"n": 3,
"stem": "In mining terminology, the exploitation or winning is",
"opts": [
"a process of blasting.",
"a process of extracting the ore or economic mineral from the earth.",
"a process of ventilation in the underground mine.",
"the detailed mapping of an ore body."
]
},
{
"n": 4,
"stem": "Blasting gelatin is made up of",
"opts": [
"nitroglycerine and ammonium nitrate.",
"nitroglycerine and sodium nitrate.",
"nitroglycerine and guncotton.",
"nitroglycerine only."
]
},
{
"n": 5,
"stem": "What are the major raw material required for production of white cement and wall putty?",
"opts": [
"Crystalline limestone",
"Cement grade limestone",
"Dolomitic limestone",
"Gypsum"
]
},
{
"n": 6,
"stem": "A bench has a length of 220 meters, width and height of 6 meters. How much material can be excavated if the whole bench is blasted for extraction? (Note: Specific gravity of the material is 2.65)",
"opts": [
"13,200 MT",
"12,000 MT",
"5,000 MT",
"14,575 MT"
]
},
{
"n": 7,
"stem": "As per the MMMA 1995 and its Regulation, the maximum number of hours a worker can work in one shift is:",
"opts": [
"5 hours",
"6 hours",
"7 hours",
"8 hours"
]
},
{
"n": 8,
"stem": "A horizontal coal deposit of 15 meters thickness with 500 meters strike length is found below 200 meters sub-surface on a flat topography. What type of mining method would you apply to win the coal?",
"opts": [
"Adit mining",
"Open cast mining",
"Drifting",
"Underground mining"
]
},
{
"n": 9,
"stem": "What is Long wall method of mining?",
"opts": [
"Mining method adopted to do deep mining.",
"Mining method adopted to do mining in plain topography.",
"Mining method generally applicable to thin coal seams.",
"Mining method adopted for very deep mining with thick coal seams."
]
},
{
"n": 10,
"stem": "A proposed mining has a deposit of 1.2 million MT of rocks. The stripping ratio (ore: overburden) estimated for the deposit is 1:0.35. What would be the volume of overburden for the whole deposit if it is excavated?",
"opts": [
"320,000m3",
"450,000m3",
"420,000m3",
"480,000m3"
]
},
{
"n": 11,
"stem": "What is artisanal mining?",
"opts": [
"A mining method to mine precious metals.",
"A mining method to locate the petroleum.",
"A mining method to mine diamonds.",
"A small scale mining using basic hand held tools."
]
},
{
"n": 12,
"stem": "Dimensional stones and floor slabs are usually made from which one of the following rocks type?",
"opts": [
"Quartzite and dolomite",
"Granite and marble",
"Limestone and slate",
"Gypsum and sandstone"
]
},
{
"n": 13,
"stem": "As per MMMA 1995 or MMMR 2022, an individual cannot apply for more than _________ mines/quarries.",
"opts": [
"3",
"1",
"2",
"5"
]
},
{
"n": 14,
"stem": "In Bhutan, which one of the following machines is mostly used to excavate material from mines/quarries?",
"opts": [
"Excavator",
"Dozer",
"Pay Loader",
"Dragline excavators"
]
},
{
"n": 15,
"stem": "As per the MMMR 2022, only sectoral clearance required to obtain Exploration Permit from Department of Geology and Mines is:",
"opts": [
"Environmental Clearance",
"SRF Land Lease Clearance",
"Dzongkhag Clearance",
"Forestry Clearance"
]
},
{
"n": 16,
"stem": "The colour of the mineral in powder form is termed as:",
"opts": [
"Luster",
"Streak",
"Cleavage",
"Colour"
]
},
{
"n": 17,
"stem": "The conversion factor of land area from hectare to acre is:",
"opts": [
"2.471",
"2.741",
"2.147",
"2.714"
]
},
{
"n": 18,
"stem": "Which one of the following is an igneous rock?",
"opts": [
"Quartzite",
"Granite",
"Gneiss",
"Limestone"
]
},
{
"n": 19,
"stem": "There is a coal seam deposited in a hilly terrain and is having overburden of about 100 m thick. Traces of coal deposit are exposed at the base of the hill. Which of the following mining methods will be most suitable to extract the coal deposit efficiently?",
"opts": [
"Shaft mining",
"Incline mining",
"Adit mining",
"Opencast mining"
]
},
{
"n": 20,
"stem": "A dumper takes 10 minutes to travel from crusher point to working face when empty and 15 minutes to travel the other way around with load. It takes 1 minute to position to get loaded and another minute to position and unload the material at crusher site. If the loader takes 4 minutes to load the dumper, how many trips can it make in a shift of 8 hours?",
"opts": [
"15 trips",
"16 trips",
"17 trips",
"18 trips"
]
},
{
"n": 21,
"stem": "Which of the following, by geological definition, is not a rock?",
"opts": [
"Gypsum",
"Limestone",
"Granite",
"Quartzite"
]
},
{
"n": 22,
"stem": "Stripping ratio is defined as a ratio of",
"opts": [
"volume of overburden removed to tonnage of mineral extracted.",
"volume of overburden removed to volume of mineral extracted.",
"tonnage of overburden removed to volume of mineral extracted.",
"tonnage of overburden removed to tonnage of mineral extracted."
]
},
{
"n": 23,
"stem": "Which of the following is not a drilling method to drill blast hole?",
"opts": [
"Percussion",
"Rotary",
"Rotary Percussion",
"Circular"
]
},
{
"n": 24,
"stem": "Grab sampling is process of",
"opts": [
"picking pieces of ore at one place only.",
"picking pieces of ore at random to make up a sample.",
"picking pieces of ore at regular interval.",
"picking pieces of ore in a grid fashion."
]
},
{
"n": 25,
"stem": "Environment Impact Assessment (EIA) of a proposed mining site is done usually to study which one of the following?",
"opts": [
"To see the feasibility of a proposed mining site.",
"To collect environmental baseline data of the mining site, identify environmental impact and to propose mitigation method for each impact.",
"To study the environmental condition of a mining site.",
"To find how much the material can be excavated from the proposed mining site."
]
},
{
"n": 26,
"stem": "Demarcation pillar in a mine plan is a pillar to indicate which one of the following?",
"opts": [
"Mine boundary",
"Magazine",
"Mine bench",
"Access road to the mine"
]
},
{
"n": 27,
"stem": "A mining company has target to excavate 500 MT of ore materials in one day. A Jackhammer takes 10 minutes to make one drill hole. Approximately, how many Jackhammers are required to excavate the targeted quantity of material? Note: A blast hole can excavate 20.8 MT per one blast and as per job routine a blaster has only 2 hours to make the hole in one shift.",
"opts": [
"1 Jackhammer",
"3 Jackhammers",
"2 Jackhammers",
"5 Jackhammers"
]
},
{
"n": 28,
"stem": "Which one of the following is TRUE?",
"opts": [
"Bhutan is rich in metallic mineral deposit",
"Bhutan is rich in non-metallic mineral deposits",
"Bhutan is rich in precious mineral deposits",
"Bhutan is rich in petroleum deposits."
]
},
{
"n": 29,
"stem": "Glass is produced from which one of the following minerals?",
"opts": [
"Limestone",
"Gypsum",
"Dolomite",
"Quartz"
]
},
{
"n": 30,
"stem": "When some limestone be called as dolomitic limestone?",
"opts": [
"When limestone has more percentage of calcium oxide.",
"When limestone has more percentage of calcium carbonate.",
"When limestone has more percentage of iron oxide.",
"When limestone has more percentage of magnesium oxide."
]
}
]"""
FIX = {}
KEY = {
    1: ("b", "Material collected to represent a rock or ore body quantitatively is a sample; a specimen is a single piece for study or display."),
    2: ("b", "Strip mining is a surface (opencast) method using large machines, e.g. draglines, for flat-lying seams."),
    4: ("c", "Blasting gelatin is nitroglycerine gelatinised with about 8% nitrocellulose (guncotton/ collodion cotton)."),
    8: ("d", "A 15 m seam under 200 m of cover on flat ground gives a very high stripping ratio, and adits/ drifts need a hillside, so underground (shaft) mining is used."),
    10: ("c", "Overburden = 0.35 x 1.2 million = 420 000 (the ratio is applied per tonne of rock, giving m³)."),
    11: ("d", "Artisanal mining is small-scale mining by individuals or groups using basic hand tools."),
    12: ("b", "Granite and marble are the main dimension stones for slabs and flooring."),
    14: ("a", "Hydraulic excavators are the main excavating machines in Bhutan's mines and quarries."),
    16: ("b", "Streak is the colour of a mineral's powder."),
    17: ("a", "1 hectare = 2.471 acres."),
    18: ("b", "Granite is a plutonic igneous rock; quartzite and gneiss are metamorphic, limestone sedimentary."),
    19: ("c", "The seam crops out at the base of the hill, so it can be entered by a horizontal adit, avoiding 100 m of overburden."),
    20: ("a", "Cycle = 10 + 15 + 1 + 1 + 4 = 31 min; 480/31 = 15.5, so 15 complete trips."),
    21: ("a", "Gypsum is a mineral (CaSO4·2H2O); limestone, granite and quartzite are rocks."),
    23: ("d", "Blast holes are drilled by percussion, rotary or rotary-percussion methods; 'circular' is not a drilling method."),
    25: ("b", "EIA collects baseline data, predicts impacts and proposes mitigation for each impact."),
    26: ("a", "Demarcation pillars mark the boundary of the lease/ mine area."),
    27: ("c", "Holes needed = 500/20.8 ≈ 24; one jackhammer drills 120/10 = 12 holes in 2 hours, so about 2 jackhammers."),
    28: ("b", "Bhutan's mineral wealth is mainly non-metallic (dolomite, limestone, gypsum, quartzite, coal, talc)."),
    29: ("d", "Glass is made mainly from silica (quartz sand), with soda ash and limestone/ dolomite as fluxes."),
    30: ("d", "Limestone with appreciable magnesium (MgO, from dolomite) is dolomitic limestone."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Limestone used for making white cement must be especially low in", ["iron oxide (and manganese)", "calcium carbonate", "calcium oxide", "carbon dioxide"], "a",
            "Iron and manganese oxides colour cement grey; white cement needs very pure, low-iron limestone and clay."),
    new_mcq(2, T, "A bench 200 m long, 5 m wide and 5 m high is completely blasted. If the specific gravity of the rock is 2.6, the quantity of rock is about", ["5000 MT", "12 500 MT", "13 000 MT", "26 000 MT"], "c",
            "Volume = 200 x 5 x 5 = 5000 m³; tonnage = 5000 x 2.6 = 13 000 MT."),
    new_mcq(3, T, "Immediately before firing a blast, the blaster must make sure that", ["all people have left the danger zone, guards are posted and warning signals are given", "the explosives magazine is open", "the excavator is parked next to the face", "stemming is removed from the holes"], "a",
            "Clearing the danger zone, posting guards and sounding warnings prevent injuries from fly rock and blast effects."),
    new_mcq(4, T, "In longwall mining, the roof behind the advancing face (the goaf) is usually", ["supported permanently by large pillars", "allowed to cave in a controlled way", "filled with water", "left open for ventilation"], "b",
            "Powered supports protect the face; behind them the roof is allowed to collapse into the goaf."),
    new_mcq(5, T, "For loaded dump trucks, the sustained gradient of an open-pit haul road is generally kept to about", ["1-2%", "8-10%", "25-30%", "40-50%"], "b",
            "About 8-10% (roughly 1 in 10 to 1 in 12) balances truck speed, safety, fuel use and road length."),
    new_mcq(6, T, "Topsoil removed at the start of a surface mine should be", ["mixed with overburden in the waste dump", "stockpiled separately and reused for reclamation", "dumped into the nearest stream", "burnt to remove roots"], "b",
            "Topsoil is a scarce resource for revegetation, so it is stored separately (and protected) for restoration."),
    new_mcq(7, T, "A quarry removes 60 000 m³ of overburden to extract 20 000 m³ of stone. The stripping ratio (waste : ore, by volume) is", ["1 : 3", "2 : 1", "3 : 1", "4 : 1"], "c",
            "60 000 / 20 000 = 3, i.e. 3 : 1 (waste to ore)."),
    saq(1, T, "Give some of the reasons why all mines/quarries are operated by the open cast mining method in Bhutan. (5 marks)",
        [("Deposits are industrial minerals/ construction materials of low unit value, near the surface or exposed on hill slopes (thin overburden, low stripping ratio)", 1.5),
         ("Hilly terrain allows hillside (contour) quarrying with benches, gravity drainage and easy access; no deep shafts/ hoisting needed", 1),
         ("Lower capital and operating cost, quicker start, higher production and recovery; simpler machinery (excavators, dumpers)", 1),
         ("Safer and easier to supervise; lack of underground expertise, equipment, ventilation/ support skills and regulations; underground would be uneconomic for low-value minerals", 1.5)],
        "Bhutan's mined commodities - dolomite, limestone, gypsum, quartzite, stone, sand and small coal deposits - are mostly low-value industrial and construction minerals that occur at or near the surface, often exposed on hill slopes with thin overburden, so the stripping ratio is low. The hilly terrain allows hillside (contour) quarries worked in benches from the top down, with natural drainage and short haul roads; no shafts, hoisting or deep pumping are needed. Open cast mining has much lower capital and operating costs, starts faster, gives higher production and recovery with simple machines such as excavators, breakers and dumpers, and is safer and easier to supervise (no ventilation, roof support or gas problems). Bhutan also has little underground mining expertise, equipment and specific regulation, and for low-value minerals the high cost of underground mining would make projects uneconomic."),
    saq(2, T, "Explain the ideal features of a good mining site in Bhutan. (5 marks)",
        [("Geology: enough proven reserve of required quality/ grade, uniform deposit, thin overburden, low stripping ratio, stable rock", 1.5),
         ("Access and logistics: near road/ market/ border or industry, short haul, power and water available, space for crusher, stockpiles and dumps", 1),
         ("Environment and social: away from settlements, water sources, religious/ cultural sites, protected areas and critical forests; minimal impact on agriculture; community acceptance", 1.5),
         ("Safety and hazards: stable slopes, not in landslide/ flood-prone areas; good drainage; land available/ clearances obtainable; reclamation possible", 1)],
        "A good mining site in Bhutan has: (1) a sufficient, proven reserve of the required quality, fairly uniform, with thin overburden and a low stripping ratio, in competent rock that stands in stable benches; (2) good access - close to a motorable road, the market, industries or the border, with short haul distances, power and water available and enough flat or gently sloping land for the crusher, stockpiles, office, magazine and waste dumps; (3) minimal environmental and social impact - away from settlements, schools, drinking water sources, rivers, religious and cultural sites, protected areas, biological corridors and critical forest, and not on productive farmland, with the support of the local community; (4) safe ground - not in landslide-, flood- or GLOF-prone areas, with natural drainage and suitable sites for dumps; and (5) land and clearances that can be obtained, and conditions that allow progressive reclamation."),
    saq(3, T, "List down and explain each of the properties of explosives. (5 marks)",
        [("Strength (weight/ bulk strength) and density", 1), ("Velocity of detonation (VOD) and detonation pressure", 1), ("Sensitivity/ sensitiveness (ease of initiation, gap sensitivity) and critical diameter", 1),
         ("Water resistance and stability (shelf life, storage)", 1), ("Fume characteristics/ oxygen balance and safety in handling", 1)],
        "Strength: the energy or work done by an explosive, expressed as weight strength or bulk (volume) strength, often relative to ANFO. Density: mass per unit volume; it determines how much energy fits in a hole and affects sensitivity. Velocity of detonation (VOD): the speed at which the detonation wave travels through the column (about 2000-7000 m/s); high VOD gives shattering effect for hard rock. Detonation pressure: the pressure in the detonation front, related to density and VOD, important for primers and hard rock. Sensitivity/ sensitiveness: how easily the explosive is initiated (cap-sensitive or needing a booster) and how well detonation passes across gaps; critical diameter is the smallest diameter that sustains detonation. Water resistance: ability to work after exposure to water (ANFO poor; emulsions, slurries good). Stability: ability to stay safe and effective in storage (shelf life). Fume characteristics: amount of toxic gases (CO, NOx) produced, depending on oxygen balance - important for ventilation and health. Safety in handling: resistance to accidental initiation by friction, impact or heat."),
    saq(4, T, "As per MMMA 1995, what are some of the offences while carrying out mining/quarrying in Bhutan? (5 marks)",
        [("Mining/ quarrying or exploring without a valid lease or permit, or outside the lease area", 1.5), ("Violating lease conditions, approved mine plan/ feasibility study, or environmental and safety conditions; not restoring/ reclaiming", 1.5),
         ("Not paying royalty, mineral rent or other dues; false records/ returns; illegal sale or transport of minerals", 1), ("Obstructing inspectors, not reporting accidents, transferring the lease without approval", 1)],
        "Offences under the Mines and Minerals Management Act include, for example: (1) carrying out exploration, mining or quarrying without a valid permit or lease, or outside the approved lease boundary; (2) violating the terms and conditions of the lease, the approved mine plan/ feasibility study or the environmental and safety conditions, including failing to carry out restoration; (3) failing to pay royalty, mineral rent and other dues, keeping false records or submitting false returns, and removing, selling or transporting minerals illegally; (4) obstructing or refusing information to authorised inspectors, failing to report accidents, and transferring or subletting the lease without approval. Such offences attract fines, suspension or cancellation of the lease, confiscation of minerals and equipment and, for serious cases, prosecution, as set out in the Act and Regulations.",
        issues=[LAW]),
    dict(saq(5, T, "What factors must be considered when designing a haul road for an open-cast mine or quarry? (5 marks)",
        [("Width: at least 3-4 times the widest truck for two-way traffic; curves and passing bays", 1), ("Gradient: sustained about 8-10% maximum; gentler on curves and near intersections", 1),
         ("Safety: safety berm/ windrow at least half the wheel height on open edges, sight distance, curve radius and superelevation, signs, escape lanes", 1.5),
         ("Construction and maintenance: well-compacted sub-base and wearing course, cross-fall (2-3%) and side drains, dust suppression, regular grading", 1.5)],
        "Width: for two-way traffic the running width should be at least about 3.5-4 times the width of the largest truck (about 2-3 times for one-way), with extra width on curves and passing bays. Gradient: sustained grades are kept to about 8-10% for loaded trucks, with shorter, gentler sections at curves, intersections and the loading and dumping points. Alignment and safety: adequate curve radius and superelevation, good sight distance, safety berms (windrows) at least half the height of the largest wheel along open edges, escape lanes or arrester beds on long downgrades, clear signs, speed limits and separation of light vehicles. Construction: a strong, well-compacted sub-base and a durable wearing course of crushed rock to carry heavy axle loads. Drainage: a cross-fall of about 2-3% and side drains with culverts so water does not soften the road, which is critical in Bhutan's monsoon. Maintenance and environment: regular grading, repair of potholes and spillage, and water spraying to control dust."), real=False, new=True),
]
C1 = """CASE I
Assume that you are a mining engineer working for the State Mining Corporation Limited (SMCL). The company intends to operate a stone quarry in the southern belt of the country."""
C2 = """CASE II
You are a Mining Engineer working with the Department of Geology and Mines. Answer the following scenarios."""
Q += case("mining2022", 1, T, C1, issues=DRAW + [LAW], items=[
    ("1. What are the processes you will go through to complete formalities of mine lease as required by the Mines and Minerals Management Act, 1995 and the Mines and Minerals Management Regulations, 2022? Briefly describe how you will handle each processing step.", 14,
     [("Identify the site/ deposit; exploration and reserve assessment; application to the Department of Geology and Mines in the prescribed form with fees", 3),
      ("Site verification/ joint inspection; public consultation and local government (Gewog/ Dzongkhag) clearance; land and forestry clearances", 3),
      ("Environmental assessment (IEE/ EIA as required) and environmental clearance", 2), ("Final Mine Feasibility Study (FMFS)/ mine plan prepared and approved; deposit of Environment Restoration Bond and other securities", 3),
      ("Approval and signing of the lease agreement; boundary demarcation (pillars); permission to start operations; how each step is handled (documents, coordination, timelines)", 3)],
     "1. Site identification and exploration: confirm the stone deposit, its quality and reserve through mapping, pitting/ drilling and testing. 2. Application: submit the lease application to the Department of Geology and Mines in the prescribed form with maps, company documents and fees. 3. Site verification: joint field inspection by the department with the Dzongkhag, Gewog and other agencies, and public consultation with nearby communities. 4. Sectoral clearances: local government (Gewog/ Dzongkhag) clearance, land clearance (state land lease), forestry clearance and any others needed (roads, heritage, water). 5. Environmental clearance: prepare the IEE/ EIA with an environmental management plan and obtain clearance from the environmental authority. 6. Final Mine Feasibility Study: prepare the FMFS (reserve, mine design, production, equipment, safety, environment, reclamation, financials) and get it approved. 7. Securities: deposit the Environment Restoration Bond and other dues. 8. Lease agreement: approval by the competent authority and signing of the lease deed; demarcation of the lease boundary with pillars; notice of start of operations. For each step I would prepare complete documents, coordinate with each agency, follow up within the time limits, keep records and respond quickly to queries."),
    ("2. The site was assessed to be feasible for operation, sought all the required clearances and has got the following details: tentative lease area of the quarry is 42 acres; mineable reserve of the quartzite deposit is 3 million MT; average thickness of overburden is 10 m distributed over an area of 300 x 100 m²; the site was accessible by a farm road till its base and an additional access road of 1 km is required to be constructed to reach the top of the deposit; the proposed site is a gently sloping protruding ridge with dry depression on both the sides. Now SMCL intends to operate the quarry and export the construction material as ballast for the North-Eastern Frontier Railway lines in India. Therefore, prepare a tentative Plan/ Final Mine Feasibility Study (FMFS) report of the proposed site: how would you go about the operation of the proposed quarry to produce ballast material?", 18,
     [("Introduction, location/ access, geology and reserve (3 Mt quartzite); OB 10 x 300 x 100 = 300 000 m³; stripping ratio ≈ 0.1 m³/t", 3),
      ("Mining method: open cast, top-down benches (e.g. 6-10 m high, 60-70° face), 1 km access road and ramps; drilling (e.g. 76-115 mm), blasting design, loading by excavator, haulage by dumpers", 4),
      ("Production plan and mine life (e.g. 300 000 t/yr → 10 years), equipment and manpower; crushing and screening to ballast specification (size ~25-65 mm, hard, angular, cubical; impact/ abrasion tests)", 4),
      ("Infrastructure: crusher, stockpiles, magazine, office, weighbridge, water, power; transport to railway/ border", 2), ("Environment, safety and social: dust, noise, vibration, drainage, dumps, ERB, progressive reclamation; safety plan; CSR", 3),
      ("Financial analysis: capital and operating cost, royalty, revenue, NPV/ IRR, break-even", 2)],
     "Introduction: SMCL's quartzite quarry in southern Bhutan on a 42-acre lease, to supply railway ballast to the Northeast Frontier Railway. Geology and reserve: mineable reserve 3 million t of hard quartzite; overburden 10 m x 300 m x 100 m = 300 000 m³ (about 600 000 t at an assumed density of 2.0), giving a stripping ratio of about 0.1 m³ of overburden per tonne of rock. Mining method: open cast, top-down benching on the protruding ridge after building the 1 km access road to the top; remove and stockpile topsoil, strip overburden to the dump, then develop benches 6-10 m high with 60-70° faces and berms; drill holes (e.g. 76-115 mm) with compressor or crawler drills, blast with designed burden, spacing and stemming using delays to control fly rock and vibration, load with hydraulic excavators and haul with dumpers to the crusher. Production (assumed): about 300 000 t/year, giving a mine life of about 10 years; working one or two shifts, about 300 days a year. Processing: primary jaw and secondary cone crushers with screens to produce ballast meeting the railway specification (hard, durable, angular, cubical stone, typically 25-65 mm, tested for aggregate impact value, abrasion, water absorption and flakiness); fines sold as aggregate/ sand. Equipment and manpower: drills, excavators, dumpers, wheel loader, crusher plant, water tanker; mine manager, blaster, operators, mechanics, safety officer. Infrastructure: access road and ramps, crusher, stockpiles, weighbridge, magazine, office, workshop, water and power. Transport: trucks to the railway siding/ border point with export documentation. Environment and safety: dust suppression, noise and vibration control, drainage and settling ponds, stable dumps, ERB, progressive reclamation and closure plan; safety rules, PPE, blasting procedures and training; CSR for local communities. Financials: capital cost, operating cost per tonne, royalty and rent, selling price, cash flow, NPV, IRR, payback and break-even to show viability."),
    ("3. Assume a suitable place as dump yard (ideal dump yard) and illustrate the dumping design with an appropriate diagram. Explain why you have chosen such a location.", 5,
     [("Location: one of the dry depressions beside the ridge, close to the pit, on stable ground, no stream/ spring, not upslope of houses, roads or farms, not on the deposit", 2),
      ("Design and diagram: topsoil removed, toe wall/ gabion, dump built in lifts/ terraces (e.g. 5-10 m) with berms, overall slope about 26-28° or flatter, drains around and on berms, settling pond, revegetation", 3)],
     "Location: one of the dry depressions on the side of the ridge, close to the working area (short haul), away from the deposit so it does not sterilise reserves, on stable ground without springs or streams, and not upslope of settlements, roads, farms or water sources, so a dump failure would not cause damage. Design (diagram): plan and section of the depression with a toe retaining wall or gabion wall at the downslope end; topsoil stripped and stored separately; the dump built bottom-up in compacted lifts of about 5-10 m with benches/ berms, giving an overall slope of about 26-28° (or flatter); catch drains around the dump and on each berm leading to a settling pond; the top and berms revegetated progressively. This choice keeps the dump stable, contained and drained, reduces erosion and siltation, and makes reclamation easier."),
    ("4. Calculate the tentative Environmental Restoration Bond (ERB) fund required to be deposited using the approved formula Ax + By + Cz and also making your own assumptions.", 8,
     [("Formula terms stated: e.g. A = area to be disturbed (acres) x rate x; B = volume of overburden/ waste (m³) x rate y; C = length of road or other disturbed feature x rate z (as in the regulations)", 3),
      ("Assumptions stated clearly (area, OB volume, road length, rates)", 2), ("Correct calculation and total with units; payment/ refund noted", 3)],
     "Formula: ERB = Ax + By + Cz, where (as assumed here) A = area to be disturbed in acres and x = restoration cost per acre; B = volume of overburden/ waste to be handled in m³ and y = rate per m³; C = length of access road in km and z = restoration cost per km. Assumptions: A = 42 acres, x = Nu 50 000 per acre; B = 300 000 m³ (10 m x 300 m x 100 m), y = Nu 10 per m³; C = 1 km, z = Nu 500 000 per km. Calculation: Ax = 42 x 50 000 = Nu 2 100 000; By = 300 000 x 10 = Nu 3 000 000; Cz = 1 x 500 000 = Nu 500 000. ERB = Nu 5 600 000 (Nu 5.6 million). It is deposited with the government (cash, fixed deposit or bank guarantee) before operations, as prescribed, and released after satisfactory restoration.",
     ),
])
Q += case("mining2022", 2, T, C2, issues=[LAW], items=[
    ("1. One of the proponents of the mine did not understand the ad valorem system of royalty payment put forth by the government. Explain how you will make him understand the ad valorem royalty system.", 7,
     [("Meaning: royalty as a percentage of the value (price) of the mineral, not a fixed amount per tonne", 2), ("How it is calculated and paid: rate (%) x value (sale/ export price or reference price) x quantity; documents/ invoices; when and where paid", 3),
      ("Simple example and comparison with specific royalty; why the government uses it (revenue follows market price)", 2)],
     "I would explain that 'ad valorem' means 'according to value': instead of a fixed amount per tonne (specific royalty), the royalty is a percentage of the value of the mineral sold. Royalty = rate (%) x value per tonne (the sale/ export price shown on the invoice or a reference price set by the government) x quantity sold. Example: if the rate were 10% and he exported 1000 t at Nu 2000 per tonne, the value would be Nu 2 000 000 and the royalty Nu 200 000; if the price rose to Nu 2500, the royalty would rise to Nu 250 000. He must keep invoices and export documents and pay as prescribed. The system is fair because the payment rises and falls with market prices, and it lets the state share in higher values. (The rate in the example is illustrative; the actual rates are set in the rules.)"),
    ("2. Explain why underground mining is not possible or not done in Bhutan.", 8,
     [("Deposits are near-surface, low-value industrial minerals; open cast is cheaper and recovers more", 3), ("High capital/ operating cost, need for ventilation, support, hoisting, pumping; young, fractured, weak Himalayan rocks, high seismicity and groundwater make underground workings risky", 3),
      ("Lack of skilled manpower, equipment, experience and specific underground regulations; small market", 2)],
     "Underground mining is technically possible but is not done because: (1) Bhutan's deposits (dolomite, limestone, gypsum, quartzite, stone) are low-value bulk minerals that outcrop on hill slopes with little overburden, so open cast quarrying is far cheaper and recovers more of the deposit; (2) underground mining needs high capital and operating costs - shafts or adits, ventilation, roof support, hoisting, pumping and lighting - that these minerals cannot pay for; (3) the young, highly fractured and weathered Himalayan rocks, active faults, high seismicity and heavy rainfall with groundwater make underground openings unstable and dangerous; (4) Bhutan lacks trained underground miners, mine engineers and rescue services, equipment and detailed underground safety regulations; and (5) the small domestic market and limited high-value deposits do not justify the investment."),
    ("3. As per MMMA 1995, what are the different types of offences and write down the penalties for each?", 10,
     [("Offences: mining/ exploring without a lease/ permit or outside the area; violation of lease terms, mine plan, environmental/ safety conditions; non-payment of royalty/ rent; false records; illegal sale/ transport; obstruction of inspectors; failure to restore", 5),
      ("Penalties: fines (as prescribed), suspension or cancellation of the lease/ permit, forfeiture of ERB/ securities, confiscation of minerals, equipment and vehicles, recovery of dues with penalty, prosecution/ imprisonment for serious offences", 5)],
     "Types of offences and penalties (in general terms, as provided in the Act and Regulations): (1) unauthorised exploration, mining or quarrying without a permit or lease, or outside the lease boundary - stop-work order, confiscation of the mineral, equipment and vehicles, fines and prosecution; (2) violation of lease terms, the approved mine plan or environmental and safety conditions - warning and fine, suspension and, if repeated, cancellation of the lease and forfeiture of the Environment Restoration Bond; (3) non-payment or late payment of royalty, mineral rent and other dues, or false returns and records - recovery of the dues with penalty or interest, fines and possible cancellation; (4) illegal sale or transport of minerals - confiscation and fines; (5) obstructing inspectors or refusing information, and failure to report accidents - fines and prosecution; (6) failure to restore the land - forfeiture of the bond and the cost of restoration recovered from the lessee. The exact amounts are fixed in the Act and Regulations."),
    ("4. What is a Mine Restoration Plan and what information should be included in it?", 10,
     [("Definition: plan to restore/ reclaim land disturbed by mining progressively and at closure to a safe, stable, productive state; part of FMFS/ EMP; linked to ERB", 3),
      ("Contents: baseline (land use, vegetation, soil, drainage), areas and phases to be disturbed, topsoil management, backfilling/ re-grading, slope stabilisation, drainage, revegetation species and methods, dump rehabilitation, final land use, schedule, costs, monitoring and maintenance, responsibilities, closure and post-closure, ERB", 7)],
     "A Mine Restoration (Reclamation) Plan is the lessee's plan for returning land disturbed by mining to a safe, stable and productive condition, progressively during operations and fully at closure; it is part of the feasibility study and environmental management plan and is secured by the Environment Restoration Bond. It should include: baseline conditions before mining (land use, vegetation, soil, drainage, wildlife, community use); maps of areas to be disturbed in each phase (pit, dumps, roads, plant); topsoil stripping, storage and reuse; backfilling and re-grading of pits and benches; stabilisation of slopes and dumps; surface drainage, sediment control and protection of streams; revegetation - plant species (native), methods, plantation density and after-care; rehabilitation of dumps, roads and buildings; proposed final land use; a time schedule linked to mining progress; cost estimates; monitoring indicators and maintenance; responsibilities; and closure and post-closure measures."),
    ("5. Explain your job responsibilities if you are selected through this exam to work with the Department of Geology & Mines.", 10,
     [("Regulatory: processing lease/ permit applications, site verification, reviewing FMFS/ mine plans, inspections and monitoring of mines for compliance (safety, environment, approved plans)", 4),
      ("Revenue and records: royalty/ rent assessment and collection, production records, ERB; enforcement against illegal mining, accident investigation", 3),
      ("Development and service: mine planning advice, technical support to SMCL/ lessees, policy and regulation inputs, data/ GIS, public awareness, coordination with agencies, professional conduct", 3)],
     "As a mining engineer in the Department of Geology and Mines my responsibilities would be: process applications for exploration permits and mining leases - site verification, joint inspections and review of feasibility studies and mine plans; inspect and monitor mines and quarries for compliance with approved plans, safety, blasting and environmental conditions, and issue notices and enforcement action; assess and collect royalty and mineral rent, verify production and dispatch records, and manage Environment Restoration Bonds and closure; investigate accidents and illegal mining; advise lessees and state enterprises on mine planning, slope stability, blasting, safety and reclamation; contribute to mineral policy, regulations, standards and guidelines; maintain mining data, maps and GIS databases; coordinate with Dzongkhags, environmental and forest agencies and communities; raise awareness on safe and responsible mining; and serve with integrity, impartiality and professional skill in the public interest."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]

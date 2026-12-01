"""ME Technical Paper III (Subject Specialisation Paper), Mining, BCSE 2020 - real paper (PDF sent by the founder; exam
held 27 Feb 2021). Re-laid to the 2025 Mining layout (the latest): 30 MCQs, five short answers x 5 (2020: four - one new
short answer added, marked new: S5 fly rock), two case options x 45 (2020: 50 marks each).
Case I: Q1 (steps/ formalities for a mining lease under MMMA 1995) repeats the live 2022 Case I Q1 and Q3 (ideal dump
yard with dumping design) repeats the live 2022 Case I Q3 word for word, so both are left out; the remaining Q2 (PFS
report, 20) and Q4 (mining method and machinery, 10) are re-marked 30 and 15 (= 45) and renumbered 1-2.
Case II: Q3 (why underground mining is not done in Bhutan) repeats the live 2022 Case II Q2 and Q7 (most common mining
method in Bhutan, reasons) repeats the live short answer on why all mines are open cast in Bhutan, so both are left
out; the remaining questions are re-marked 10/10/10/5/5 -> 12/13/10/5/5 = 45 and renumbered 1-5.
Figure: Case II map of the curved highway round a spur, with the proposed straight alignment (box cut) and section line
A-A', cropped from page 8: /papers/me/tech3-mining-2020-boxcut.png. Contour labels read 715, 720, 725, 730, 735 m
(5 m interval; a second 730 label inside the spur).
Repeats (already in the bank; recorded as 2020 appearances, not loaded again and not padded): MCQs 8 (horizontal coal
deposit 200 m deep), 10 (1.2 Mt deposit, stripping ratio 1:0.35), 18 (coal seams in sedimentary rock), 30 (dolomitic
limestone); short answer 2 (environmental pollution and mitigation = 2021 Case I Q5);
Case I Q1 and Q3; Case II Q3 and Q7.
Kept although similar: MCQ 27 (jackhammers, 1000 MT, answer 4) - the live 2022 MCQ has different data (500 MT, answer 2); MCQ 6 (bench 200 x 5 x 5 m, SG 2.65) - the live 2022 item is a new (Claude) MCQ with SG 2.6;
MCQ 17 (30 acres in hectares) - the live item asks only for the conversion factor; short answer 4 (advantages of open
cast mining) - the live item asks why Bhutan uses open cast.
Replaced by new MCQs (marked new): Bhutan rule details that could not be confirmed - 1 (permissible ultimate pit slope),
4 (name of the transport document), 7 (continuous working hours under MMMA), 13 (use of Lhamoizingkha iron ore), 19
(mineral not mined in Bhutan - quartz/ quartzite), 24 (lease lapse period), 28 (why Bhutanese marble gives no slabs);
no single defensible answer - 3 (Powergel: secondary or 'tertiary' explosive depends on the classification used),
23 (ordinary detonator: lead azide is the primary charge, PETN the larger base charge), 26 (detonator and scraper both
arguable as 'not an accessory'), 29 (limestone, gypsum and dolomite are all used as food additives).
Flagged for an expert: Case I Q1 PFS figures (overburden density, production rate, costs) are illustrative assumptions;
Case II Q1 section A-A' heights are read from the printed map.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Mining): BCSE 2020, batch 1"
GROUP_TAG = "mining2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "mining"
ADDS_TO_PAPER = True  # 2025 is the latest Mining paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Mining"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
MAP = "/papers/me/tech3-mining-2020-boxcut.png"

MCQ = r"""[
{
"n": 1,
"stem": "As per the Mines and Mineral Management Act 1995 and its Regulation, the permissible ultimate pit slope of mining benches on hard rocks allowed in Bhutan is",
"opts": [
"65 degree",
"45 degree",
"60 degree",
"50 degree"
]
},
{
"n": 2,
"stem": "What is a crimper?",
"opts": [
"A tool to make holes in the explosives.",
"A tool to bind safety fuse and detonators together.",
"A tool to detect cracks in the blast holes.",
"A tool to explode the explosives."
]
},
{
"n": 3,
"stem": "Powergel is a",
"opts": [
"Primary explosive",
"Secondary explosive",
"Tertiary explosive",
"Safety fuse"
]
},
{
"n": 4,
"stem": "Transportation of minerals and rock in a truck is only allowed after the transporter seeks _________________ documents from the authorized officials.",
"opts": [
"performa invoice",
"transport permit",
"cash memo",
"form B"
]
},
{
"n": 5,
"stem": "What are the major raw materials required for production of cement?",
"opts": [
"Limestone, Gypsum, Sandstone and Coal.",
"Limestone, Quartz, Sandstone and Dolomite.",
"Limestone, Gypsum, Sandstone and Iron Ore.",
"Limestone, Quartzite, Iron Ore and Dolomite."
]
},
{
"n": 6,
"stem": "A bench has a length of 200 meters, width and height of 5 meters. How much material can be excavated if the whole bench is blasted for extraction? (Note: Specific gravity of the material is 2.65)",
"opts": [
"13,200 MT",
"12,000 MT",
"5000 MT",
"13,250 MT"
]
},
{
"n": 7,
"stem": "As per the MMMA 1995 and its Regulation, the maximum hour a worker can work continuously at one go before taking rest is",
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
"stem": "What is Placer Mining?",
"opts": [
"Mining method adopted to do mining in steep topography.",
"Mining method adopted to do mining in plain topography.",
"Mining method by using water to excavate, transport, concentrate, and recover heavy minerals from alluvial deposits.",
"Mining method to excavate heavy minerals."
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
"stem": "What is fossicking?",
"opts": [
"A mining method to mine precious metals.",
"A mining method to locate the petroleum.",
"A mining method adopted to collect semi-precious and precious gemstones.",
"A mining method to mine diamonds."
]
},
{
"n": 12,
"stem": "Hematite is an ore for which one of the following metal?",
"opts": [
"Copper",
"Gold",
"Tungsten",
"Iron"
]
},
{
"n": 13,
"stem": "In Bhutan, iron ore is mined at Lhamoizingkha under Dagana Dzongkhag. As per rule, it is not allowed for export and it is supplied only in domestic market to manufacture which one of the following product?",
"opts": [
"Ferro alloys",
"Cement",
"Sponge Iron",
"Calcium Carbide"
]
},
{
"n": 14,
"stem": "In an open cast mine, the width which is extracted from the working bench is termed as",
"opts": [
"Bench width",
"Bank width",
"Cut",
"Bench face"
]
},
{
"n": 15,
"stem": "The source of energy for Pneumatic Jackhammer is",
"opts": [
"Diesel",
"Electricity",
"Kerosene generator",
"Compressed air"
]
},
{
"n": 16,
"stem": "What do you mean by relieving hole?",
"opts": [
"A hole in the mining bench to keep explosives.",
"A hole drilled adjacent to blast hole to treat misfire.",
"A hole drilled to blast a mine bench.",
"A hole drilled to blast the mine bench face."
]
},
{
"n": 17,
"stem": "If a mine lease area is 30 acres, what would be its area in hectare?",
"opts": [
"12.44 hectares",
"12.14 hectares",
"14.12 hectares",
"14.14 hectares"
]
},
{
"n": 18,
"stem": "Coal seam/deposits are usually found in",
"opts": [
"Igneous rock",
"Sedimentary rock",
"Metamorphic rock",
"Lunar rock"
]
},
{
"n": 19,
"stem": "Which one of the following mineral is not mined in Bhutan?",
"opts": [
"Dolomite",
"Limestone",
"Quartz",
"Quartzite"
]
},
{
"n": 20,
"stem": "What is the full form of GPS?",
"opts": [
"Global Position System",
"Globe Position System",
"Global Positioning System",
"Global Partition System"
]
},
{
"n": 21,
"stem": "Which one of following is the use of tailing dams in opencast mines?",
"opts": [
"A dam constructed to check the erosion of soil down the slope.",
"A dam to check the runoff water flowing out from the mine area.",
"A dam constructed along the base of a waste dump to check the spillage of waste.",
"a dam used to store the waste byproducts produced during the process of extracting the valuable commodity/product from an ore."
]
},
{
"n": 22,
"stem": "Which one of the following is high grade coal?",
"opts": [
"Anthracite",
"Brown Coal",
"Bituminous Coal",
"Sub-bituminous"
]
},
{
"n": 23,
"stem": "Which one of the following is the primary content of an ordinary detonator?",
"opts": [
"PETN",
"Gunpowder",
"ANFO",
"Lead Azide"
]
},
{
"n": 24,
"stem": "As per the Mines and Mineral Management Act 1995 and its Regulation, a mining lease shall lapse automatically if the promoter does not operate the mine/quarry within a period of ___________ from the date of signing the lease agreement.",
"opts": [
"1 year",
"2 years",
"3 years",
"4 years"
]
},
{
"n": 25,
"stem": "As per the Mines and Mineral Management Regulation 2002, a Mines Inspector is authorized for all of the following EXCEPT",
"opts": [
"Call for and examine all reports, registers and records required to be maintained by all holders of a mining lease.",
"Visit, enter, inspect and examine, with or without previous notice, all facilities related to operation directly or indirectly related to a mining lease.",
"Investigate the circumstances surrounding an accident, dangerous occurrence, or activity connected with the health and safety of workers or the public.",
"Prepare FMFS Report for the promoter, make necessary changes in the mine plan, prepare monthly and annual report of the mine/quarry for Promoter."
]
},
{
"n": 26,
"stem": "All of the following are accessories in ordinary detonator blasting EXCEPT",
"opts": [
"Crimper",
"Scrapper",
"Detonator",
"Wooden Stick"
]
},
{
"n": 27,
"stem": "A mining company has target to excavate 1000 MT of ore materials in one day. However, the Company has only Jackhammer to drill the blast hole. A Jackhammer takes 10 minutes to make one drill hole. Approximately, how many Jackhammers are required to excavate the targeted quantity of material? Note: A blast hole can excavate 20.82 MT per one blast and as per job routine a blaster has only 2 hours to make the hole in one day.",
"opts": [
"1 Jackhammer",
"3 Jackhammers",
"4 Jackhammers",
"5 Jackhammers"
]
},
{
"n": 28,
"stem": "Marble slabs cannot be produced from deposit of marble in Bhutan because",
"opts": [
"all marble deposits in Bhutan are white in colour.",
"there is no homogenous marble deposit in Bhutan and it is mostly fractured.",
"quality of marble in Bhutan is very low.",
"all marble deposits are located in high altitude."
]
},
{
"n": 29,
"stem": "Which one of the following mineral is acceptable for human consumption as food additives?",
"opts": [
"Limestone",
"Gypsum",
"Dolomite",
"Quartz"
]
},
{
"n": 30,
"stem": "When is some limestone deposit called as dolomitic limestone after doing the lab analysis?",
"opts": [
"When limestone deposit has more percentage of calcium oxide.",
"When limestone deposit has more percentage of calcium carbonate.",
"When limestone deposit has more percentage of iron oxide.",
"When limestone deposit has more percentage of magnesium oxide."
]
}
]
"""

FIX = {
    6: {"stem": "A bench has a length of 200 metres and a width and height of 5 metres each. How much material can be excavated if the whole bench is blasted for extraction? (Specific gravity of the material is 2.65.)"},
    12: {"stem": "Hematite is an ore of which one of the following metals?"},
    27: {"stem": "A mining company has a target to excavate 1000 MT of ore in one day, and has only jackhammers to drill the blast holes. A jackhammer takes 10 minutes to make one drill hole. Approximately how many jackhammers are required to excavate the target quantity? (One blast hole breaks 20.82 MT per blast, and as per job routine a blaster has only 2 hours a day to make the holes.)"},
    21: {"stem": "Which one of the following is the use of a tailings dam in mining?",
         "opts": ["A dam constructed to check the erosion of soil down the slope.", "A dam to check the runoff water flowing out from the mine area.",
                  "A dam constructed along the base of a waste dump to check the spillage of waste.",
                  "A dam used to store the waste by-products produced while extracting the valuable product from an ore."]},
}
KEY = {
    2: ("b", "A crimper firmly fixes (crimps) a plain detonator onto the end of the safety fuse."),
    5: ("c", "Cement raw mix: limestone (lime), sandstone/ silica, iron ore (iron oxide) and gypsum added to the clinker; coal is the fuel, not a raw material."),
    6: ("d", "Volume = 200 x 5 x 5 = 5000 m³; tonnage = 5000 x 2.65 = 13 250 MT."),
    9: ("c", "Placer mining uses water to excavate, wash and concentrate heavy minerals (gold, tin, gems) from alluvial deposits."),
    11: ("c", "Fossicking is small-scale searching for and collecting gemstones (and minerals) by hand."),
    12: ("d", "Hematite (Fe₂O₃) is the main ore of iron."),
    14: ("c", "The width taken out of the working bench in one pass is the cut."),
    15: ("d", "A pneumatic jackhammer is driven by compressed air from a compressor."),
    16: ("b", "A relieving hole is drilled parallel to, and at a safe distance from, a misfired hole to blast it out."),
    17: ("b", "1 acre = 0.4047 ha, so 30 acres = 12.14 ha."),
    20: ("c", "GPS stands for Global Positioning System."),
    21: ("d", "A tailings dam stores the fine waste (tailings) left after the valuable mineral is extracted in processing."),
    22: ("a", "Anthracite has the highest carbon content and rank of the coals listed."),
    27: ("c", "Holes needed = 1000 / 20.82 ≈ 48; one jackhammer drills 120 / 10 = 12 holes in 2 hours; 48 / 12 = 4 jackhammers."),
    25: ("d", "Preparing the promoter's FMFS report, mine plan changes and returns is the lessee's job, not the inspector's."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "For the same pit depth, making the overall pit slope angle steeper will usually", ["increase the stripping ratio and improve slope stability", "reduce the stripping ratio but reduce the factor of safety of the slope", "have no effect on the stripping ratio", "increase both the stripping ratio and the factor of safety"], "b",
            "A steeper slope removes less waste (lower stripping ratio) but lowers the factor of safety, so the angle is a balance between cost and stability."),
    new_mcq(2, T, "Emulsion explosives are preferred to ANFO in wet blast holes mainly because they", ["are cheaper than ANFO", "are water resistant", "do not need a detonator or primer", "produce no fumes at all"], "b",
            "ANFO dissolves and fails in water; emulsions are water resistant."),
    new_mcq(3, T, "A weighbridge at the exit of a mine or quarry is mainly used to", ["measure the moisture of the mineral", "record the quantity of mineral dispatched, for production and royalty records", "check the speed of trucks", "test the strength of the rock"], "b",
            "Weighing each loaded truck gives the dispatched tonnage used for production records and payment of royalty."),
    new_mcq(4, T, "Which of the following is the BEST way to protect workers from dust at a stone crusher?", ["Give workers longer breaks", "Control dust at source with water sprays and dust extraction, with dust masks as a last line of defence", "Work only at night", "Increase the crusher speed"], "b",
            "The hierarchy of controls puts engineering control at source before PPE."),
    new_mcq(5, T, "Sponge iron is produced by", ["melting iron ore in a blast furnace", "reducing iron ore in the solid state with coal or natural gas (direct reduction)", "electrolysis of iron ore", "roasting limestone"], "b",
            "Sponge iron (direct reduced iron) is made by removing oxygen from iron ore without melting it."),
    new_mcq(6, T, "Which mineral is the main ore of aluminium?", ["Bauxite", "Galena", "Chalcopyrite", "Cassiterite"], "a",
            "Bauxite is the aluminium ore; galena is lead, chalcopyrite copper, cassiterite tin."),
    new_mcq(7, T, "A booster (primer) is used when blasting with ANFO because", ["ANFO cannot be reliably initiated by a detonator alone", "it reduces the cost of drilling", "it makes ANFO water resistant", "it delays the blast by several minutes"], "a",
            "ANFO is not cap-sensitive, so a high-explosive primer or booster, set off by the detonator, is needed to start it."),
    new_mcq(8, T, "A mining lease normally gives the lessee the right to", ["own the land permanently", "extract the specified mineral within the leased area for the lease period, subject to its conditions", "mine any mineral anywhere in the country", "sell the lease without permission"], "b",
            "A lease grants the right to mine within its area and term, under the conditions set by the government."),
    new_mcq(9, T, "Before firing an electric blasting round, the continuity of the circuit is checked with a", ["blasting galvanometer or blasting ohmmeter", "crimper", "tamping rod", "measuring tape"], "a",
            "A blasting galvanometer/ ohmmeter safely checks continuity and resistance of the circuit."),
    new_mcq(10, T, "Which property of a rock deposit matters most for producing large dimension-stone slabs?", ["High content of clay", "Few joints and fractures, with uniform texture and colour", "Very high porosity", "Thin, closely spaced bedding"], "b",
            "Large sound blocks can only be cut from a massive, homogeneous deposit with widely spaced joints."),
    new_mcq(11, T, "Precipitated calcium carbonate, used in paper, paint, toothpaste and food, is made mainly from", ["high-purity limestone", "coal", "quartzite", "talc"], "a",
            "High-purity limestone is calcined, slaked and re-carbonated to give precipitated calcium carbonate."),
    saq(1, T, "Suppose you are a mining engineer working at Gidaphu Marble Mine in Thimphu Dzongkhag. Draw an imaginary mine plan of the mine for its 2nd year of operation, showing all the important features.",
        [("Title block, scale, north arrow, legend, contour lines with heights", 1),
         ("Lease boundary with demarcation pillars, buffer/ safety zones, nearby features (road, stream, houses, forest)", 1),
         ("Benches: year 1 worked area and year 2 working faces/ benches with height and width, ramps and haul road", 1.5),
         ("OB dump with toe wall, topsoil stockpile, drains and settling pond, stockyard, office, magazine, store/ workshop, first aid, check post/ weighbridge, reclaimed/ plantation area", 1.5)],
        """The drawing (an imaginary plan, not a real survey) should show:
- Title block (mine name, year of plan, scale e.g. 1:1000 or 1:2000), north arrow, legend and contour lines with their heights (the quarry is on a hillside).
- The lease boundary with numbered demarcation (boundary) pillars, and buffer/ safety zones from roads, streams, houses and forest.
- The area worked in year 1 and the benches planned for year 2: working faces with bench height (e.g. 5-6 m) and width, bench numbers and floor levels, working top-down.
- Access road, ramps and haul road with gradient, leading to the stockyard and the main road.
- Overburden dump on stable ground away from drainage, with a toe (retaining) wall; topsoil stockpile kept separately.
- Drains round the working area, catch drains and a settling pond before water leaves the lease.
- Infrastructure: site office, explosives magazine at a safe distance, store/ workshop, first-aid room, check post/ weighbridge, marble block stockyard.
- Areas already reclaimed or planted, and nearby features (road, stream, settlements).""", issues=DRAW),
    saq(3, T, "What are some of the major parameters you need to consider while preparing a Final Mine Feasibility Study (FMFS) report of a mine or quarry?",
        [("Geology and reserve: deposit type, quality/ grade, reserve estimate, overburden and stripping ratio", 1),
         ("Mining method and design: bench parameters, production schedule, mine life, equipment, drilling and blasting, OB/ waste dumps, infrastructure and access", 1.5),
         ("Environment and social: EIA/ EMP, drainage and pollution control, restoration/ closure plan and bond, community, land and forest", 1.5),
         ("Safety/ OHS and economics: capital and operating costs, royalty, market, cash flow/ NPV, viability; legal clearances", 1)],
        """An FMFS report sets out, in reasonable detail, the technical, financial, environmental and social analyses needed before a lease is approved. Main parameters:
1. Location, access, land use and ownership of the site.
2. Geology and reserve: type and quality (grade/ chemistry) of the deposit, extent, reserve estimate, overburden thickness and stripping ratio.
3. Mining method and mine design: bench height and width, slope angles, haul roads, production rate, schedule and mine life, drilling and blasting design, equipment selection.
4. Waste management: overburden and topsoil quantities, dump design and location.
5. Infrastructure: power, water, office, magazine, workshop, stockyard, processing/ crushing.
6. Environment: EIA findings and environmental management plan, drainage, dust, noise and vibration control, water protection, progressive restoration, closure plan and restoration bond.
7. Social: affected communities, consultation, employment and benefits.
8. Health and safety: hazards, safety plan, OHS and emergency arrangements.
9. Economics: capital and operating costs, royalty and taxes, market and price, cash flow, NPV/ IRR and payback.
10. Legal: lease conditions and the clearances required."""),
    saq(4, T, "What are some of the advantages of doing open cast mining?",
        [("Higher recovery of the deposit and less mineral lost in pillars", 1),
         ("Large machines: high production and productivity, lower cost per tonne", 1.5),
         ("Safer: no roof falls, gas or underground ventilation and lighting problems; easier supervision", 1.5),
         ("Faster development, simpler planning, flexible output, can work low-grade deposits", 1)],
        """Advantages of open cast (surface) mining:
- High recovery: almost the whole deposit can be extracted, with little left in pillars.
- High production and productivity, since large drills, excavators and dumpers can be used; cost per tonne is lower than underground.
- Safer working conditions: no roof falls, mine gases, or problems of underground ventilation, lighting and drainage; easier supervision.
- Quicker and cheaper development and start of production.
- Flexible: output can be increased or reduced easily; selective mining and grade control are easier.
- Low-grade and large deposits near the surface can be mined economically.
- Needs less specialised labour, and working conditions are better."""),
    dict(saq(5, T, "What is fly rock in bench blasting? Explain its main causes and the measures to control it.",
        [("Fly rock: rock fragments thrown far beyond the blast area, a major cause of blasting accidents", 1),
         ("Causes: too small burden or front face irregularities, too short or poor stemming, overcharging/ high powder factor, weak zones/ cavities, poor timing or delay sequence", 2),
         ("Control: correct burden and spacing (check face), enough good stemming, correct charge, proper delays, blast mats/ covering, clear and guard the danger zone (e.g. 500 m), warning signals", 2)],
        """Fly rock is rock thrown by a blast far beyond the normal throw of the muck pile. It is one of the main causes of blasting accidents and damage to property.
Causes: burden too small or uneven at the face (bulges, overhangs, back-break), so the explosive breaks through; stemming too short or of poor material (fines that blow out); overcharging or too high a powder factor; weak zones, cavities, mud seams or open joints that let gas escape; incorrect delay timing that leaves holes without relief; and holes drilled off line.
Control: survey the face and drill accurately to the designed burden and spacing; use enough stemming (about 0.7-1 times the burden) of crushed stone/ angular chips; use the correct charge and avoid charging into cavities; use proper delays and initiation sequence; cover blasts near roads or houses with blasting mats or earth; fire at fixed times, clear people and machines from the danger zone, post guards and sound warnings."""), real=False, new=True),
]

C1 = """CASE I
Assume that you are a consulting mining engineer. You are hired by a potential mining promoter to carry out a Pre-Feasibility Study (PFS) of a stone deposit located at Tading under Samtse Dzongkhag and prepare a PFS report for onward submission to the Department of Geology & Mines. Following the site visit with your associate geologist, the site is found feasible for operation as a stone quarry. The following assumptions are made:
- The construction material found in the area is grey quartzite.
- The mineable reserve of the quartzite deposit is 2.5 million MT.
- The average thickness of overburden is 5 m, distributed over an area of 300 m x 300 m.
- The site is accessible by a farm road up to its base, and an additional access road of 0.5 km must be constructed to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with dry depressions on both sides."""
C2 = """CASE II
The Government is widening the highway from west to east of Bhutan. The Department of Roads (DoR) is shortening curved stretches of highway on hill slopes, wherever possible, by excavating the rock and soil by the box-cut method (see the figure: the existing curved road, the proposed straight road alignment, contours in metres and section line A-A').
DoR can excavate within the Road Right of Way (RRoW), that is 50 feet from the centre of the road; any excavation beyond 50 feet, or any other heavy excavation, has to be forwarded to the Department of Geology & Mines for regularisation. Therefore, the whole operation of shortening the highway has to be considered and processed as quarrying by the box-cut method."""

Q += case("mining2020", 1, T, C1, issues=["PFS figures (overburden density, production rate, equipment and costs) are illustrative assumptions: check."], items=[
    ("1. Following the assumptions made above, prepare an imaginary PFS report for the deposit. You may make your own assumptions, other than those above, where applicable.", 30,
     [("Introduction and location: promoter, purpose, Tading (Samtse), access by farm road plus 0.5 km new road, land use/ ownership", 3),
      ("Geology and reserve: grey quartzite (hard, durable, suited to aggregate/ building stone), ridge topography, reserve 2.5 Mt; OB 300 x 300 x 5 = 4,50,000 m³ (about 0.9 Mt at an assumed 2.0 t/m³); stripping ratio about 0.48 : 1 by volume", 6),
      ("Mining plan: open-cast, top-down benching from the ridge crest, bench height/ width, drilling and blasting, production rate and mine life shown with a calculation (e.g. 2,00,000 t/yr -> 12.5 years; about 800 t/day at 250 days)", 6),
      ("Equipment, manpower and infrastructure: drills/ compressor, excavators, tippers, dozer, crusher, magazine, office, water, power", 4),
      ("OB and topsoil management: dumps in a stable place with toe walls and drains, topsoil stockpile for restoration", 3),
      ("Environment, social and safety: dust, noise, vibration, drainage and settling ponds, forests and streams, community consultation, OHS, restoration and closure plan, ERB", 5),
      ("Economics and conclusion: rough capital and operating cost, royalty, market/ price, profit; recommendation that the project is feasible and the next steps (FMFS, EIA, clearances)", 3)],
     """PRE-FEASIBILITY STUDY REPORT: TADING QUARTZITE QUARRY, SAMTSE (illustrative)
1. Introduction: the promoter proposes a stone quarry to produce crushed aggregate and building stone for construction in Samtse and the southern region. This PFS judges whether the project is technically, environmentally and economically feasible and is submitted to the Department of Geology & Mines.
2. Location and access: Tading, Samtse Dzongkhag. A farm road reaches the base of the deposit; a new 0.5 km access road (about 8% gradient, 6-7 m wide, with side drains) is needed to reach the top. Land ownership, forest cover and nearby settlements, streams and religious sites are to be confirmed.
3. Geology: grey quartzite forming a gently sloping, protruding ridge with dry depressions on both sides. Quartzite is hard and durable and suits aggregate, ballast and building stone. Dip and joints to be mapped; samples to be tested (crushing strength, aggregate impact value, water absorption).
4. Reserve and overburden: mineable reserve 2.5 million t. Overburden = 300 x 300 x 5 = 4,50,000 m³ (assumed density 2.0 t/m³: about 0.9 million t). Ore volume = 2.5 million / 2.65 ≈ 9,43,000 m³, so the stripping ratio ≈ 4,50,000 / 9,43,000 ≈ 0.48 : 1 (waste : ore by volume), about 0.18 m³ of OB per tonne - favourable.
5. Mining method: open-cast, mechanised, hillside benching from the ridge crest downwards, with benches about 6 m high, berms at least 6-8 m wide and bench face 60-70°. Drilling and blasting (quartzite is hard), with controlled blasting near the road and houses.
6. Production and life: assumed 2,00,000 t a year, 250 working days, one shift: about 800 t a day. Life = 2.5 million / 2,00,000 = 12.5 years.
7. Equipment and manpower: one crawler/ wagon drill or jackhammers with compressor, two hydraulic excavators (about 1-1.2 m³), four to six tippers (10-16 t), one dozer, a rock breaker, a crushing and screening plant (about 100 t/h), water tanker; manpower about 30-40 (mine manager, blaster, operators, drivers, workers).
8. Infrastructure: site office, explosives magazine at a safe distance, store/ workshop, first aid, weighbridge and check post, stockyard, water supply and power.
9. Overburden and topsoil: topsoil stripped and stored separately for restoration; OB placed in the dry depression on stable ground away from streams, in layers with a toe wall and drains, and used later for backfilling and road work.
10. Environment and social: dust control (water sprays, covered loads), noise and vibration limits, drains and settling ponds so no muddy water reaches streams, buffer zones, progressive plantation, restoration and closure plan, Environmental Restoration Bond; public consultation, local employment and community support; EIA and environmental clearance.
11. Safety: approved blasting procedure, PPE, safe benches and haul roads, signs, training, emergency plan and first aid.
12. Economics (indicative): capital cost (road, equipment, crusher, buildings) and operating cost per tonne compared with the selling price after royalty and taxes give the expected profit, payback and NPV; a market survey confirms demand.
13. Conclusion: the deposit has a good reserve, a low stripping ratio and easy access, so it is feasible as a quarry. Next steps: detailed exploration and testing, FMFS, EIA and the clearances needed for the lease."""),
    ("2. What type of mining method will you recommend, and why? Also mention the types of machinery and equipment you recommend, with justifications.", 15,
     [("Method: open-cast mechanised quarrying by hillside benching, top-down from the ridge crest", 3),
      ("Reasons: deposit forms a ridge above the access road, low overburden/ stripping ratio, hard quartzite needs drilling and blasting, natural drainage, safe, economical, standard practice", 4),
      ("Machinery with justification: drills and compressor, explosives/ controlled blasting, hydraulic excavators, tippers/ dumpers, dozer, rock breaker, crusher and screens, wheel loader, water tanker", 8)],
     """Method: open-cast, mechanised quarrying by the hillside (contour) benching method, working top-down from the crest of the ridge in benches about 6 m high with safety berms.
Reasons: the quartzite forms a protruding ridge above the road, so it can be worked from the surface with natural drainage; the overburden is thin (5 m) and the stripping ratio is low; quartzite is hard, so drilling and blasting with benches is needed; top-down benching keeps slopes stable and safe, allows progressive restoration and is the normal practice for stone quarries.
Machinery and justification:
- Crawler/ wagon drill (or jackhammers) with an air compressor: to drill blast holes in hard quartzite.
- Explosives with non-electric (shock tube) initiation and controlled blasting: safe, reduces fly rock and vibration.
- Hydraulic excavators (about 1-1.2 m³ bucket): to remove overburden and load blasted rock; versatile on narrow benches.
- Tippers/ dumpers (10-16 t): to haul rock to the crusher and OB to the dump; matched to the excavator (4-6 passes).
- Bulldozer: to strip topsoil, prepare benches, build and maintain the access road and spread dumps.
- Hydraulic rock breaker: to break boulders without secondary blasting.
- Crusher and screens: to produce graded aggregate for the market.
- Wheel loader: to load finished products at the stockyard.
- Water tanker/ sprinklers: for dust suppression on roads and at the crusher."""),
])

Q += case("mining2020", 2, T, C2, image=MAP, issues=DRAW + ["Section A-A' heights are read from the printed map (contours 715-735 m): check."], items=[
    ("1. What do you understand by the box-cut method of quarrying? Explain it with the help of a cross-sectional diagram showing all the important features. You can use the map to draw a cross-section along A-A' to illustrate your answer.", 12,
     [("Box cut: an excavation through the ground with walls (benches) on both sides and a floor at the required level, used to cut through a spur/ open access", 3),
      ("Section A-A' drawn from the contours: ground rising from road level (about 715 m) to the spur top (about 730-735 m) and falling again, with vertical and horizontal scales", 4),
      ("Features shown: road formation level (floor), side walls in benches with berms and safe slope angles, crest and toe, side drains and catch drains, RRoW limit, excavated material", 5)],
     """A box cut is an excavation driven through the ground with walls on both sides and a floor at the required level - like an open trench or 'box'. It is used to open access to a deposit or, as here, to cut straight through a spur so that the road no longer has to go round it. The material is removed top-down in benches, and both side walls are left at safe slope angles.
Cross-section A-A': draw a horizontal scale along A-A' and a vertical scale (e.g. 710-740 m). Where A-A' crosses each contour, plot its height: the ground rises from about road level (715 m) through 720, 725 and 730 m to the top of the spur (about 730-735 m) and falls again towards the road at the other end. Join the points to show the hill profile.
On the section show: the proposed road formation level (the box floor) at road level; the excavated area between the ground profile and the floor (hatched); the side walls cut in benches (e.g. 5-6 m high) with berms; the crest and toe of each bench and the overall slope angle; catch drains at the crest and side drains at the floor; the RRoW limit (50 ft from the road centre) and the part beyond it that is regularised as quarrying; and labels, scale and legend."""),
    ("2. What are the different types of mining methods adopted in the world? Explain each one briefly, with diagrams and sketches if possible.", 13,
     [("Surface methods: open pit, open cast/ strip mining, quarrying, placer/ dredging/ hydraulic mining, mountaintop removal, auger/ highwall mining - brief explanation", 5),
      ("Underground methods: room (bord) and pillar, longwall, stoping methods (open/ sublevel stoping, shrinkage, cut and fill), caving (block, sublevel caving) - brief explanation", 5),
      ("Special methods: in-situ/ solution leaching, borehole mining; sketches of at least two methods", 3)],
     """Mining methods are grouped as surface, underground and special methods.
Surface methods:
- Open-pit mining: a large, deepening pit with benches and ramps, for massive or steep ore bodies near the surface (copper, iron, gold).
- Open-cast/ strip mining: overburden removed in strips and cast into the mined-out area, for flat seams near the surface (coal).
- Quarrying: extraction of building stone, limestone, aggregate and dimension stone in benches; the usual method in Bhutan.
- Placer, hydraulic and dredging mining: water and floating dredges used to work loose alluvial deposits of gold, tin and gems.
- Mountaintop removal, and auger/ highwall mining, which drills into seams exposed in a highwall.
Underground methods:
- Room (bord) and pillar: rooms are mined, leaving pillars to support the roof (flat coal, salt, potash).
- Longwall: a long face is extracted by shearers under powered supports, and the roof caves behind (flat coal seams).
- Stoping: open stoping/ sublevel stoping (strong rock), shrinkage stoping (steep narrow veins; broken ore used as a working floor), cut and fill (weak walls; mined voids backfilled).
- Caving: block caving and sublevel caving, where the ore is undercut and caves under gravity (large low-grade ore bodies).
Special methods: in-situ (solution) leaching of uranium and copper, solution mining of salt and potash, and borehole mining.
Sketches: an open pit with benches, ramps and the ultimate pit slope; a strip mine with a dragline casting overburden; room and pillar in plan; and longwall in plan."""),
    ("3. If DoR intends to use the material found between the box cut and all along the curved road for road maintenance, by making that area flat down to road level, what method would you adopt to excavate the material?", 10,
     [("Method: open-cast top-down benching (slicing) of the spur from its top down to road level, never undercutting from the road", 3),
      ("Operations: clear vegetation, strip and store topsoil, bench height 3-6 m with berms, excavator/ rock breaker or controlled blasting for hard rock, load into tippers", 4),
      ("Safety and controls: traffic management on the highway, drains, dust control, stable final slopes, stockpile material for road maintenance, regularisation by DGM", 3)],
     """I would excavate the spur by open-cast, top-down benching (slicing): start from the top of the hill between the box cut and the curved road and remove the material in horizontal slices down to road level, never undercutting from the road at the toe. Steps: clear vegetation and strip and store the topsoil for later restoration; build a temporary access ramp to the top; work benches about 3-6 m high with berms, so that excavators can reach safely; dig soil and weathered rock with hydraulic excavators, and break hard rock with a rock breaker or controlled blasting (small charges, blast mats, fixed timings, road closed during blasts); load into tippers and stockpile the material by size at a safe place for road maintenance. Manage traffic on the highway with flag men, signs and fixed closure times; provide drains so that runoff does not damage the road; control dust with water spraying; leave the final edges at stable slope angles; and get the work regularised by the Department of Geology & Mines as quarrying."""),
    ("4. If you are asked to prepare the Mine Restoration Plan of the area after making it flat, what would you suggest to reclaim the excavated part of the area?", 5,
     [("Landform: grade and dress the flat area and cut slopes to stable angles, remove loose rock", 1.5),
      ("Drainage and soil: drains and outlets, spread stored topsoil", 1.5),
      ("Revegetation and after-use: native grasses, shrubs and trees, bioengineering on slopes, possible roadside use (lay-by, parking, plantation), maintenance and monitoring", 2)],
     """Restoration suggestions: grade the flattened area and dress the cut slopes to stable angles, removing loose rock and benching high slopes; build drains and safe outlets so water does not erode the area or flow onto the road; spread the stored topsoil and add organic matter; plant native grasses, shrubs and trees, using bioengineering (grass slips, brush layering, jute netting) on slopes; decide a suitable after-use, such as a roadside lay-by, parking or viewpoint, or a green belt; and maintain, water and monitor the plantation, replacing failed plants until it is self-sustaining."""),
    ("5. What precautionary or mitigation measures would you suggest to keep the slopes of the box-cut area stable? Explain with the help of a diagram wherever possible.", 5,
     [("Geometry: benching with berms, safe bench height and slope angle suited to the rock/ soil", 1.5),
      ("Water control: crest catch drains, berm drains, weep holes/ drain holes", 1.5),
      ("Support and protection: retaining/ gabion walls at the toe, rock bolts, wire mesh, shotcrete, bioengineering, controlled blasting, scaling, monitoring; diagram of a benched slope", 2)],
     """Measures for stable box-cut slopes:
- Cut the walls in benches with berms (e.g. 3-6 m high benches), with face angles suited to the material (gentler in soil and weathered rock, steeper in sound rock).
- Control water: catch drains above the crest, drains on each berm, and weep holes or drain holes to reduce water pressure.
- Support the toe with retaining walls or gabion walls; use rock bolts, wire mesh or shotcrete on jointed rock.
- Use controlled (smooth/ pre-split) blasting, and scale off loose rock.
- Protect the surface with bioengineering (grass, shrubs, jute netting).
- Monitor the slopes for cracks and movement, especially in the monsoon.
Diagram: a cross-section of a benched wall showing the crest drain, berms with drains, bench faces at their angles, the toe wall and the road with its side drain."""),
])

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 5, "answer_any": None},
    {"title": "Section B: Case study (answer either Option I or Option II)", "type": "passage", "count": 2, "marks_each": 45, "answer_any": 1},
]

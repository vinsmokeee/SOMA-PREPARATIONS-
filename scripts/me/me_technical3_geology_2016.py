"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2016 - real paper (PDF sent by the founder; exam date 2 October 2016).
Layout as printed: 30 MCQs x 1, four short answers x 5, two case options x 50 (answer one) - the same as the 2025
Geology paper (the latest), so it is ADDED to the pattern.
Repeats (already in the bank; recorded as 2016 appearances, NOT loaded and NOT padded):
  MCQ 4 (low-angle reverse fault = thrust), MCQ 6 (tungsten ore), MCQ 17 (porphyritic texture), MCQ 20 (contacts of
  horizontal beds parallel to contours), MCQ 22 (most destructive earthquake waves), MCQ 24 (ferro-silicon raw
  material, quartzite), MCQ 28 (epicentre), short answer 1 (large- vs small-scale mapping = 2022 short answer 3,
  regional to deposit-scale mapping) and the whole of Case 1 (report on the geological setting and mineral resources
  of Bhutan = the live Case II 'Bhutan, much like the rest of the Indian subcontinent...', same tasks).
  So this paper loads 22 real MCQs + 1 new, 3 short answers and Case 2 only.
Replaced by a new MCQ (marked new): 11 (metamorphic grade in Bhutan 'increases from south to north': the Tethyan
  rocks in the north and in the central klippen are low grade, so option d is also defensible - ambiguous).
Kept although similar to live items (different question/answer): MCQ 5 (retrograde; the live one asks prograde),
  MCQ 25 (ductile; the live 2018 one asks brittle), MCQ 27 (trace elements; the live one asks major elements),
  MCQ 7 (type of plate boundary; the live one asks which plates), MCQ 19 (dip direction vs slope; the 2021 one asks
  slope vs dip amount), short answer 4 (ore, gangue, tenor and reserve types; the live 2023 one asks only resource vs reserve).
Figure: MCQ 18's options are map symbols, cropped from the paper: public/papers/me/tech3-geology-2016-joint-symbols.png
  (all four drawn on a NE-SW strike line marked 45: a - short tick on the NW side; b - small filled triangle on the NW
  side; c - small filled rectangle/ bar on the NW side; d - double-headed arrow across the line). Key c by the usual
  convention (tick = bedding, filled triangle = foliation, bar/ rectangle = joint); a web check of the USGS FGDC
  symbol standard (https://ngmdb.usgs.gov/fgdc_gds/geolsymstd/) could not open the joint section, so an expert should
  confirm the symbol reading and key.
Small fixes: MCQ 10 'Tethyn' -> 'Tethyan'; MCQ 18 stem points to the figure.
Case 2 (Bagala-Idi limestone, Zhemgang, three exploration stages) is printed as one 50-mark report; it is laid out as
  five report sections 6/6/12/14/12 = 50 (introduction, geological setting, Stage I, Stage II, Stage III with references).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2016, batch 1"
GROUP_TAG = "geology2016"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2016 Main Examination, Technical Paper III, Geology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "The age of earth is estimated as",
"opts": [
"3.6 Ga",
"4.6 Ga",
"2.6 Ma",
"4.6 Ma"
]
},
{
"n": 2,
"stem": "In geological time scale, Miocene is",
"opts": [
"younger than Eocene.",
"younger than Holocene.",
"older than Jurassic.",
"older than Ordovician."
]
},
{
"n": 3,
"stem": "Oceanic crusts are relatively",
"opts": [
"thicker than continental crusts.",
"lighter than continental crusts.",
"similar in thicknesses and densities as continental crusts.",
"thinner and denser than continental crusts."
]
},
{
"n": 4,
"stem": "When the hanging wall moves upward relative to the footwall with angle of fault plane <45°, the fault is called",
"opts": [
"normal fault",
"strike-slip fault",
"thrust fault",
"reverse fault"
]
},
{
"n": 5,
"stem": "________________ is a phenomenon in which, mineral changes occur in rocks due to adjustments to conditions of dropped temperature and pressure.",
"opts": [
"Retrograde metamorphism",
"Prograde metamorphism",
"Solidification",
"Diagenesis"
]
},
{
"n": 6,
"stem": "Ore mineral of tungsten is______________.",
"opts": [
"chalcopyrite",
"pyrite",
"scheelite",
"galena"
]
},
{
"n": 7,
"stem": "The Himalayan orogeny is a typical example of",
"opts": [
"transform plate boundary",
"divergent plate boundary",
"continental-continental plate collision",
"continental-oceanic plate collision"
]
},
{
"n": 8,
"stem": "Bhutan geology represents a deformed (folded-thrusted) sedimentary rocks that were once deposited in",
"opts": [
"northern region of Indian plate and in the Tethys sea.",
"northern region of Indian plate.",
"Tethys sea.",
"southern region of Eurasian plate."
]
},
{
"n": 9,
"stem": "Thrust fault places",
"opts": [
"metamorphic rocks over the igneous rocks.",
"sedimentary rocks over the metamorphic rocks.",
"younger rocks on top of the older rocks.",
"older rocks on top of the younger rocks."
]
},
{
"n": 10,
"stem": "The fold-thrust belt of Bhutan Himalaya is divided into four major geo-tectonic zones bounded by major thrust faults. Which is the youngest geo-tectonic zone?",
"opts": [
"Greater Himalayan Section (GHS)",
"Lesser Himalayan Section (LHS)",
"Sub-Himalayan Zone",
"Tethyn Himalayan Zone"
]
},
{
"n": 11,
"stem": "In general, the grade of metamorphism in Bhutan",
"opts": [
"increases towards north from south.",
"increases towards south from north.",
"remains almost uniform from south to north.",
"increases in the central but decreases in south and north."
]
},
{
"n": 12,
"stem": "What is the average crustal abundance of gold?",
"opts": [
"4 ppm",
"4 ppb",
"1000 ppb",
"1000 ppm"
]
},
{
"n": 13,
"stem": "Arsenopyrite (FeAsS) is the “pathfinder mineral” to",
"opts": [
"copper",
"iron",
"tin",
"gold"
]
},
{
"n": 14,
"stem": "The azimuth dip of limestone bed 300/35 is same as",
"opts": [
"S30°W/35° SE",
"S30°E/35° SW",
"N30°E/35° NW",
"N30°W/35° NE"
]
},
{
"n": 15,
"stem": "To establish a litho-stratigraphy of an area, a geological traverses as far as possible must be planned in such a way that",
"opts": [
"it runs along the strike direction.",
"it runs across the strike direction.",
"it runs along the lithological contacts.",
"it runs across the topographic ridges."
]
},
{
"n": 16,
"stem": "Leucogranites are chiefly composed of",
"opts": [
"mafic minerals",
"felsic minerals",
"micas",
"plagioclase minerals"
]
},
{
"n": 17,
"stem": "___________________ is a rock texture that shows embedding of phenocrysts (large crystals) within groundmass (small crystals).",
"opts": [
"Poikilitic texture",
"Granoblastic texture",
"Aphanitic texture",
"Porphyritic texture"
]
},
{
"n": 18,
"stem": "Which one is the geological map symbol of joint with attitude N45°E/45°NW?",
"opts": [
"Symbol a)",
"Symbol b)",
"Symbol c)",
"Symbol d)"
]
},
{
"n": 19,
"stem": "Other causative factor conditions considered similar, the frequency and density of landslide occurrences will be high in areas where",
"opts": [
"dip direction of beddings or foliations of bedrocks are against the slope directions of the topography.",
"dip direction of beddings or foliations of bedrocks coincide with the slope directions of the topography.",
"strike of beddings or foliations of bedrocks are against the slope directions of the topography.",
"strike of beddings or foliations of bedrocks coincide with the slope directions of the topography."
]
},
{
"n": 20,
"stem": "The contacts of horizontal beds of sedimentary rocks if not faulted, thrusted or folded will",
"opts": [
"cut the contour lines with 90°.",
"cut the contour lines with low angle.",
"run parallel to contour lines.",
"‘V down’ along the depressions and ‘V up’ along the ridges."
]
},
{
"n": 21,
"stem": "Quartz vein embedded with chalcopyrite is cut across by calcite vein. The chalcopyrite mineralization is",
"opts": [
"older than calcite vein.",
"younger than calcite vein.",
"same age as calcite vein.",
"younger than quartz vein."
]
},
{
"n": 22,
"stem": "When the earthquake strikes, ______________ cause the loss of lives and properties.",
"opts": [
"primary waves or push-pull waves",
"secondary waves or shear waves",
"long waves or surface waves",
"body waves"
]
},
{
"n": 23,
"stem": "Sandstone is a typical example of",
"opts": [
"aquitard",
"aquiclude",
"aquifuge",
"aquifer"
]
},
{
"n": 24,
"stem": "Which rock is used as main raw material in Ferro-Silicon industry?",
"opts": [
"dolomite",
"talc",
"marble",
"quartzite"
]
},
{
"n": 25,
"stem": "A ductile deformation of rocks tends to occur in",
"opts": [
"low pressure-temperature environment.",
"high pressure-temperature environment.",
"mantle.",
"uppermost part of the crust or near earth’s surface."
]
},
{
"n": 26,
"stem": "Which mineral occur only in metamorphic rocks?",
"opts": [
"quartz",
"muscovite",
"kyanite",
"garnet"
]
},
{
"n": 27,
"stem": "Trace elements in rocks and minerals occur in concentration",
"opts": [
"<1000 ppm",
"> 1000 ppm",
"< 1 weight percent",
"> 1 weight percent"
]
},
{
"n": 28,
"stem": "The place that lies vertically above the origin of earthquake is known as",
"opts": [
"focus",
"hypocenter",
"epicenter",
"seismic shield area"
]
},
{
"n": 29,
"stem": "Breccias and/or linear arrangement of spring water are indication of",
"opts": [
"foliation",
"fold",
"bedding",
"fault"
]
},
{
"n": 30,
"stem": "Industrial minerals have been defined as",
"opts": [
"minerals which are used as raw materials in mineral-based industry.",
"rocks which are used as raw materials in mineral-based industry.",
"any rock or mineral of economic value, exclusive of metallic ores, mineral fuels and gemstones.",
"any rock or minerals of economic value, inclusive of metallic ores and gemstones but exclusive of mineral fuels."
]
}
]
"""
FIX = {
    10: {"opts": ["Greater Himalayan Section (GHS)", "Lesser Himalayan Section (LHS)", "Sub-Himalayan Zone", "Tethyan Himalayan Zone"]},
    18: {"stem": "Which one of the geological map symbols (see the figure) is the symbol of a joint with attitude N45°E/45°NW?",
         "image": "/papers/me/tech3-geology-2016-joint-symbols.png"},
}
KEY = {
    1: ("b", "Radiometric dating of meteorites and the oldest lunar rocks gives the Earth an age of about 4.54-4.6 billion years (Ga)."),
    2: ("a", "Miocene (about 23-5.3 Ma) comes after the Eocene (56-34 Ma), so it is younger; it is older than the Holocene and younger than the Jurassic and Ordovician."),
    3: ("d", "Oceanic crust (basaltic, about 5-10 km thick, density about 3.0 g/cm³) is thinner and denser than continental crust (granitic, 30-70 km, about 2.7 g/cm³)."),
    5: ("a", "Retrograde metamorphism is the re-equilibration of minerals as temperature and pressure fall (e.g. garnet altering to chlorite); prograde metamorphism happens as they rise."),
    7: ("c", "The Himalaya formed by the collision of the continental Indian plate with the continental Eurasian plate after the Tethys ocean closed."),
    8: ("a", "Bhutan's rocks were deposited on the northern margin of the Indian plate (Lesser and Greater Himalayan protoliths, Siwalik foreland sediments) and in the Tethys sea (Tethyan sequence)."),
    9: ("d", "A thrust is a low-angle reverse fault: the hanging wall is pushed up and over, so older rocks are placed on top of younger rocks."),
    10: ("c", "The Sub-Himalayan Zone (Siwalik Group, Miocene-Pliocene foreland sediments) is the youngest zone, at the southern front."),
    12: ("b", "Gold averages only a few parts per billion in the continental crust (about 1-4 ppb; 4 ppb in older estimates), so 4 ppb is the right order."),
    13: ("d", "Arsenic (arsenopyrite) commonly accompanies gold in hydrothermal deposits, so it is used as a pathfinder for gold."),
    14: ("c", "Dip direction 300°, dip 35°: strike is 300 - 90 = 210°/ 030°, i.e. N30°E, and the bed dips 35° towards the NW."),
    15: ("b", "Traverses across (perpendicular to) the strike cross the most units, showing their order and thickness; along-strike traverses stay in one unit."),
    16: ("b", "Leucogranites are light-coloured granites made mostly of felsic minerals (quartz, K-feldspar, sodic plagioclase) with little biotite or other mafic minerals."),
    18: ("c", "On the usual symbol sets a strike line with a tick is bedding, with a filled triangle is foliation, and with a small filled bar/ rectangle on the dip side is a joint; here it is on the NW side with dip 45."),
    19: ("b", "Where bedding or foliation dips in the same direction as the slope (dip slope), planes of weakness run out of the slope and sliding is much more frequent."),
    21: ("a", "The chalcopyrite came with the quartz vein, and the calcite vein cuts across it; by cross-cutting relationships the chalcopyrite mineralisation is older than the calcite vein."),
    23: ("d", "Porous, permeable sandstone stores and transmits water readily, so it is a typical aquifer; clay and shale are aquitards/ aquicludes."),
    25: ("b", "Rocks deform ductilely (fold and flow) at the high temperature and confining pressure of the deeper crust; near the surface they break (brittle)."),
    26: ("c", "Kyanite (Al2SiO5) forms by metamorphism of aluminous rocks; quartz, muscovite and garnet also occur in igneous rocks (granite, pegmatite)."),
    27: ("a", "Trace elements are those below about 0.1 wt% (1000 ppm); minor elements are 0.1-1 wt% and major elements above 1 wt%."),
    29: ("d", "Fault breccia and springs aligned along a line mark a fault zone: crushed rock and the fault plane act as a path for groundwater."),
    30: ("c", "The usual definition: industrial minerals are any rock or mineral of economic value, excluding metallic ores, mineral fuels and gemstones."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In many parts of the Himalaya, including Bhutan, the metamorphic grade increases structurally UPWARD through the Lesser Himalayan rocks towards the Main Central Thrust. This is known as",
            ["inverted metamorphism", "contact metamorphism", "burial metamorphism", "retrograde metamorphism"], "a",
            "Higher-grade rocks lying above lower-grade rocks, with grade rising upward towards the MCT, is called inverted metamorphism - a classic Himalayan feature linked to thrusting."),
    saq(2, T, "Answer the following on geological cross-sections.\na) What key elements are required for constructing a geological cross-section? (1 mark)\nb) Describe the procedure, in sequence, for its construction. (2 marks)\nc) Why is a geological cross-section important? Give one example where a cross-section is used. (2 marks)",
        [("a) Geological map with contacts and strike/ dip (attitude) data, topographic contours, scale, a chosen section line, structural symbols (faults, folds), and borehole/ thickness data where available", 1),
         ("b) Choose section line (perpendicular to strike); draw topographic profile from contours with the same vertical and horizontal scale", 1),
         ("b) Transfer contacts, faults and dip readings onto the profile; correct dips to apparent dips if the line is oblique; project units down-dip, keeping thicknesses; complete folds/ faults; add title, scale, orientation, legend", 1),
         ("c) Importance: shows the 3-D structure at depth - thickness, folds, faults, order of units - which the map alone does not", 1),
         ("c) One example: planning drill holes and calculating ore reserves (cross-sectional method), tunnel/ dam alignment, groundwater or landslide studies", 1)],
        "a) Key elements: a geological map showing rock units, contacts, faults and fold axes; strike and dip readings of bedding/ foliation; a topographic base map with contours (or a DEM); a chosen section line with its end points and orientation; the map scale; and, where available, borehole logs and unit thicknesses.\n"
        "b) Procedure: (1) Choose the section line, as far as possible perpendicular to the regional strike, through the area of interest. (2) Draw the topographic profile: lay a strip of paper along the line, mark where each contour crosses it, and plot the heights on a graph with the same vertical and horizontal scale (no vertical exaggeration, so dips are true). "
        "(3) Mark on the profile where each geological contact, fault and dip reading crosses the line. (4) Convert true dips to apparent dips if the line is not perpendicular to strike. (5) Draw the contacts down from the surface at the correct dip, keeping unit thicknesses consistent; connect units across folds and offset them across faults; use borehole data to control the subsurface. "
        "(6) Finish with colours/ patterns as in the map legend, title, section name (A-A'), scale, orientation (e.g. NW-SE) and legend.\n"
        "c) Importance: the cross-section shows the geology below the surface - the shape and depth of rock units, folds and faults and their relationships - which a map alone cannot show; it tests whether the map interpretation is geometrically possible and is the basis of many practical decisions. Example: in mineral exploration, sections through each line of boreholes show the ore body and are used to calculate its reserve by the cross-sectional method (also for dam and tunnel alignment, groundwater and landslide studies)."),
    saq(3, T, "Answer the following on faults.\na) Describe the four main types of faults with respect to the regional stress regime. (4 marks)\nb) Which one is the dominant major structure in Bhutan? (1 mark)",
        [("a) Normal fault: extensional (tensional) regime, σ1 vertical; hanging wall moves down; steep (about 60°) dip; e.g. rift valleys", 1),
         ("a) Reverse fault: compressional regime, σ3 vertical, σ1 horizontal; hanging wall moves up, dip above 45°", 1),
         ("a) Thrust fault: compressional regime, low-angle (below 45°) reverse fault; older rocks over younger", 1),
         ("a) Strike-slip fault: σ1 and σ3 horizontal, σ2 vertical (wrench/ shear regime); horizontal movement parallel to strike, dextral or sinistral; transform faults", 1),
         ("b) Thrust faults (MFT, MBT, MCT, Kakhtang Thrust, Shumar Thrust) - Bhutan is a compressional fold-thrust belt", 1)],
        "a) The type of fault depends on which principal stress is vertical (Anderson's theory). "
        "Normal fault: formed in an extensional (tensional) regime with the greatest stress σ1 vertical; the hanging wall moves down relative to the footwall on a steep plane (about 60°), lengthening the crust - e.g. rift valleys, horsts and grabens. "
        "Reverse fault: formed in a compressional regime with σ1 horizontal and the least stress σ3 vertical; the hanging wall moves up relative to the footwall on a plane steeper than 45°, shortening the crust. "
        "Thrust fault: also compressional; a reverse fault with a low dip (below 45°) along which sheets of older rock are pushed over younger rock for long distances - typical of collision belts. "
        "Strike-slip fault: formed when σ1 and σ3 are both horizontal and σ2 vertical; the blocks slide horizontally past each other parallel to the strike, either right-lateral (dextral) or left-lateral (sinistral); transform faults at plate boundaries are of this type.\n"
        "b) Thrust faults are the dominant major structures in Bhutan, which is part of the Himalayan compressional fold-thrust belt: the Main Frontal Thrust, Main Boundary Thrust, Shumar Thrust, Main Central Thrust and Kakhtang Thrust separate the main tectonostratigraphic zones (the South Tibetan Detachment is a normal-sense fault)."),
    saq(4, T, "Answer the following on ores and mineral reserves.\na) Explain the terms ore, gangue and tenor, and give one example of each. (2 marks)\nb) Write down the differences between a mineral reserve and a mineral resource. (2 marks)\nc) What are the three types of reserve? (1 mark)",
        [("a) Ore: rock/ mineral aggregate from which a metal or mineral can be extracted at a profit (e.g. galena for lead, chalcopyrite-bearing rock for copper)", 0.7),
         ("a) Gangue: worthless minerals in the ore that are separated and discarded (e.g. quartz, calcite, barite in a sulphide vein)", 0.7),
         ("a) Tenor: grade/ metal content of the ore (e.g. 2% Cu, 5 g/t Au)", 0.6),
         ("b) Resource: concentration with reasonable prospects of eventual economic extraction, estimated from geological evidence (inferred, indicated, measured), economics not yet proven", 1),
         ("b) Reserve: economically mineable part of a measured/ indicated resource after mining, processing, economic, legal, environmental (modifying) factors are applied; reserve is a subset of resource", 1),
         ("c) Proved (proven), probable and possible reserves (modern codes: proved and probable only; 'possible' corresponds to inferred resources)", 1)],
        "a) Ore: a natural aggregate of minerals from which a metal or useful mineral can be extracted at a profit under present conditions - e.g. galena-bearing rock mined for lead, or chalcopyrite-bearing rock for copper. "
        "Gangue: the valueless minerals that occur together with the ore minerals and are separated and thrown away during processing - e.g. quartz, calcite or barite in a lead-zinc vein. "
        "Tenor: the grade or metal content of an ore, usually as a percentage or grams per tonne - e.g. copper ore with a tenor of 2% Cu, or gold ore of 5 g/t.\n"
        "b) A mineral resource is a concentration of material in the earth in such form, grade and quantity that there are reasonable prospects for eventual economic extraction; it is estimated from geological evidence and sampling and is classed as inferred, indicated or measured by increasing geological confidence, but its economic mineability has not yet been demonstrated. "
        "A mineral reserve is the economically mineable part of a measured or indicated resource, shown by studies that apply the modifying factors - mining method, dilution and recovery, processing, costs and prices, legal, environmental and social factors. So every reserve is part of a resource, but not every resource is a reserve; reserves carry more certainty and are what a mine plan and investment are based on.\n"
        "c) Traditionally the three types of reserve are proved (proven), probable and possible reserves, in order of decreasing confidence. (Modern codes such as JORC, CRIRSCO and UNFC report only proved and probable reserves; the old 'possible' category corresponds to an inferred resource.)"),
]
C2 = """Case 2
Bhutan has huge limestone resource of ~181 million metric tonnes along the foothills. Limestone composes of more than 50% calcium carbonate (CaCO3). Based on the grade, limestone can be broadly categorized into two: (1) chemical grade limestone and (2) cement grade limestone. Those limestones that contain > 50% of CaO and < 1% of MgO are classified as chemical grade limestone. It is mainly used in the calcium carbide industry. The limestones that contain > 46% of CaO and 1-4% of MgO are classified as cement grade and used for cement production.
A team from Department of Geology & Mines (DGM) during the course of regional geological mapping in the 12th Five Year Plan has identified/located a limestone band in Bagala and Idi area under Zhemgang Dzongkhag. Assay value from the chemical analysis of two random grab samples carried out by Geochemical Laboratory of DGM indicated that the limestone is of chemical grade. DGM therefore intends to undertake the reconnaissance geological mapping first and then detailed exploration (if the results of reconnaissance mapping are found promising). You are assigned as a principal investigator for this project. Write a report outlining and describing various exploration stages (stage I, II, and III). A geological report is a scientific report and therefore its key components in chronological manner are: (1) Introduction, (2) Geological Setting, (3) Materials and Methods, (4) Results and Discussions, (5) Conclusions and Recommendations, and (6) References. Other important components are table of content, acknowledgement, appendices, figures, maps, photos, tables etc.
Describe the materials and methods, results, conclusions and recommendations in Stage I, II and III (no need to repeat the introduction and geological setting in these stages). Information that can be used:
1. Introduction: justify why the exploration is needed (gap or problem, with a clear link between problem and solution); state the objectives, aim and scope; describe the study area (location, accessibility, vegetation, climatic conditions, topography, drainage, flora and fauna). The prospect area falls within the sub-tropical zone and the nearest road head is about a 2.5-hour walk.
2. Geological setting (from regional mapping). Regional geology: Lesser Himalayan Sequence - Daling-Shumar Group and Baxa Group, low-grade to un-metamorphosed metasedimentary rocks; the Daling-Shumar Group is emplaced on top of the Baxa Group by the Shumar Thrust (ST); the Baxa Group is emplaced on top of the Siwalik Group by the Main Boundary Thrust (MBT); Baxa Group: Phuntsholing Formation, Manas Formation, Pangsari Formation; Siwalik Group: syn-orogenic, un-metamorphosed sedimentary rocks. Local geology: limestone within the Manas Formation; major rock types from footwall (bottom) to hanging wall (top): phyllite, dolomitic limestone, limestone, phyllite and quartzite; average regional strike and dip of bedding and foliation N20°W/15°NE.
3. Stage I - Reconnaissance mapping: preliminary mapping using existing topographic maps (decide the scale; traverse spacing and area coverage depend on it); grab sampling (representative samples from the bottom, middle and top sections); sketch of a geological map with structural data, rock types and sample locations and all mandatory map elements (e.g. legend). The decision to go to Stage II depends on the Stage I results: grade, thickness, strike length, possible reserve, feasibility of mining in terms of social and environmental impacts, and economic viability.
4. Stage II - Detailed mapping: large-scale mapping of the top, middle and bottom sections with surveying (decide the scale, traverse spacing and area coverage); accurate tracing of both concealed and exposed limestone contacts; widely spaced boreholes (diamond drilling); geochemical analyses; geological cross-sections; calculation of the probable reserve; sketch of a geological map with structural data, rock types, boreholes, borehole samples and cross-section lines and all mandatory map elements.
5. Stage III - Detailed exploration: closely spaced boreholes; improved geological cross-sections; calculation of the proven reserve; sketch of a geological map as in Stage II but with more boreholes and samples (the number and location of section lines may differ)."""
Q += case(GROUP_TAG, 2, T, C2, issues=DRAW, items=[
    ("Report section 1: Introduction (problem and justification, aim, objectives and scope, study area).", 6,
     [("Problem/ justification: limestone demand (calcium carbide, cement), only two random grab samples show chemical grade - grade, thickness, extent and reserve unknown; staged exploration links the gap to the solution", 2),
      ("Aim, objectives and scope: e.g. delineate the band, establish grade and reserve for possible lease/ auction; staged, go/ no-go after each stage; limits", 2),
      ("Study area: Bagala-Idi, Zhemgang Dzongkhag; access about 2.5 h walk from road head; subtropical climate, monsoon; steep topography, drainage; subtropical broadleaf forest, flora and fauna, protected-area/ community considerations", 2)],
     "Problem and justification: Bhutan has about 181 million t of limestone along the foothills, used for calcium carbide (chemical grade: CaO > 50%, MgO < 1%) and cement (CaO > 46%, MgO 1-4%). During 12th FYP regional mapping DGM found a limestone band at Bagala and Idi, Zhemgang, and two random grab samples were of chemical grade. Two random samples cannot show the grade, thickness, extent or reserve of the band, so it is not known whether a mineable deposit exists. Staged exploration closes this gap at the lowest cost: cheap reconnaissance first, and drilling only if the results are promising.\n"
     "Aim: to establish whether Bagala-Idi holds an economically mineable deposit of chemical-grade limestone. Objectives: map and delineate the limestone band; determine its grade, thickness and strike length; estimate possible, probable and finally proven reserves; assess social, environmental and economic feasibility; and recommend whether to proceed to mining/ auction. Scope: Stage I reconnaissance, Stage II detailed mapping with wide-spaced drilling, Stage III detailed exploration with close-spaced drilling, each with a go/ no-go decision; limits - access, monsoon season, budget.\n"
     "Study area: Bagala and Idi area, Zhemgang Dzongkhag, in the southern foothills; the nearest road head is about a 2.5-hour walk, so equipment must be carried by porters/ ponies or a track built for drilling. Subtropical climate with a hot, very wet summer monsoon and a dry winter (the field season); steep, forested ridges cut by streams draining south; subtropical broadleaf forest with rich flora and fauna, so impacts on forests, wildlife, water sources and nearby communities must be considered."),
    ("Report section 2: Geological setting (regional and local geology).", 6,
     [("Regional: Lesser Himalayan Sequence; Daling-Shumar Group over Baxa Group along the Shumar Thrust; Baxa Group over Siwalik Group along the MBT; Baxa Group = Phuntsholing, Manas, Pangsari formations; Siwalik syn-orogenic sediments", 3),
      ("Local: limestone within the Manas Formation; footwall to hanging wall - phyllite, dolomitic limestone, limestone, phyllite, quartzite; bedding/ foliation N20°W/15°NE (gentle NE dip), implications for mapping/ mining", 3)],
     "Regional geology: the area lies in the Lesser Himalayan Sequence of south-central Bhutan, made of low-grade to unmetamorphosed metasedimentary rocks. From structurally lowest to highest: the Siwalik Group (syn-orogenic, unmetamorphosed sandstone, siltstone, conglomerate) in the south; above it, along the Main Boundary Thrust, the Baxa Group (Phuntsholing, Manas and Pangsari formations - phyllite, quartzite, dolomite, limestone); and above that, along the Shumar Thrust, the Daling-Shumar Group (quartzite, phyllite, schist).\n"
     "Local geology: the limestone lies within the Manas Formation of the Baxa Group. From the footwall (bottom) to the hanging wall (top) the sequence is phyllite, dolomitic limestone, limestone, phyllite and quartzite. Bedding and foliation strike on average N20°W and dip gently (15°) to the NE, so the band crops out widely on slopes and its contacts wind along the contours; the dolomitic limestone at the base will have higher MgO and must be separated from the chemical-grade limestone."),
    ("Report section 3: Stage I - reconnaissance mapping (materials and methods, results, conclusions and recommendations, with a sketch geological map).", 12,
     [("Methods: desk study; mapping on existing topographic sheets at e.g. 1:25,000-1:10,000, traverses across strike about 250-500 m apart, area a few to tens of km²; GPS, compass-clinometer; grab samples from bottom, middle and top of the band; chemical analysis CaO, MgO, SiO2, Al2O3, Fe2O3, LOI", 4),
      ("Sketch map: title, scale, north arrow, grid/ coordinates, legend; phyllite, dolomitic limestone, limestone, phyllite, quartzite bands striking NNW-SSE, strike/ dip symbols (15° NE), sample locations, road head/ villages/ streams", 3),
      ("Results: approximate thickness, strike length, average grade compared with chemical grade (CaO > 50%, MgO < 1%); possible reserve = strike length x width/ depth x thickness x SG (about 2.6-2.7)", 3),
      ("Conclusion and go/ no-go: grade, thickness, strike length, possible reserve, social/ environmental feasibility, economics -> recommend Stage II if promising", 2)],
     "Materials and methods: desk study of the regional map, satellite images and the earlier assays; preliminary mapping on existing topographic sheets enlarged to about 1:10,000 (1:25,000 acceptable), with traverses across the NNW-SSE strike about 250-500 m apart over the whole band and its surroundings (a few to tens of km²), using GPS, Brunton/ compass-clinometer, hand lens, dilute HCl and hammer. Grab samples (2-3 kg) are taken from the bottom, middle and top of the limestone in each traverse and analysed for CaO, MgO, SiO2, Al2O3, Fe2O3, P and loss on ignition.\n"
     "Geological map (sketch): title ('Reconnaissance geological map of Bagala-Idi limestone prospect'), scale bar, north arrow, grid/ coordinates, legend and source; bands of phyllite, dolomitic limestone, limestone, phyllite and quartzite striking NNW-SSE and dipping about 15° NE, strike and dip symbols, sample numbers and locations, streams, villages, footpath and road head.\n"
     "Results: from the map and assays, an approximate true thickness, strike length and average grade are obtained. Example: a band 50 m thick, 1.5 km long, considered to 100 m down dip, with SG 2.65: 1,500 x 100 x 50 x 2.65 = about 20 million t possible reserve. Grade is compared with chemical grade (CaO > 50%, MgO < 1%) and cement grade.\n"
     "Conclusions and recommendations: if the band is of chemical (or at least cement) grade, thick and continuous enough to give a worthwhile possible reserve, and if mining is socially and environmentally acceptable (away from settlements, water sources and protected areas) and access can be built economically, proceed to Stage II; otherwise stop and record the results."),
    ("Report section 4: Stage II - detailed mapping (materials and methods, results, conclusions and recommendations, with a sketch geological map).", 14,
     [("Methods: topographic survey (total station/ DGPS) and large-scale mapping at 1:2000-1:5000 of bottom, middle and top sections, traverses about 50-100 m apart; tracing concealed and exposed contacts with pits/ trenches", 4),
      ("Wide-spaced diamond drilling (e.g. 200-400 m apart along strike), core logging, systematic channel and core sampling, geochemical analysis with QA/QC, SG tests", 3),
      ("Cross-sections along drill lines; probable reserve by cross-sectional method (area x zone of influence x SG); sketch map with structural data, units, boreholes, samples, section lines and map elements", 4),
      ("Results, conclusions and recommendations: grade and thickness variation, dolomitic/ phyllite dilution, probable reserve; go to Stage III if confirmed", 3)],
     "Materials and methods: topographic survey with total station/ DGPS to prepare a 1:2000 (up to 1:5000) contour base; detailed geological mapping of the bottom, middle and top parts of the limestone along traverses about 50-100 m apart across strike; accurate tracing of the footwall and hanging-wall contacts - exposed contacts mapped directly, concealed ones exposed by pits and trenches every 100-200 m; widely spaced diamond drill holes (for example one or two holes on section lines 200-400 m apart, drilled vertically or steeply to cut the gently dipping band) with core logging and recovery; channel samples in trenches and half-core samples at 1-2 m intervals analysed for CaO, MgO, SiO2, Al2O3, Fe2O3, LOI with duplicates and standards; specific gravity tests.\n"
     "Results: the limestone's true thickness, continuity along strike and down dip, grade variation (including the higher-MgO dolomitic limestone at the base and phyllite partings), and geological cross-sections along each drill line. Probable reserve by the cross-sectional method: on each section, limestone area x zone of influence (half the distance to the neighbouring sections) x SG; sum over all sections.\n"
     "Geological map (sketch): 1:2000 map with title, scale, north arrow, grid, legend; lithological units, contacts (solid where traced, dashed where inferred/ concealed), strike and dip symbols, pits/ trenches, borehole locations with numbers, borehole sample positions and section lines A-A', B-B' etc.\n"
     "Conclusions and recommendations: if the grade remains chemical grade and the probable reserve is large enough for a viable mine (and the impacts manageable), recommend Stage III detailed exploration; otherwise reassess (e.g. cement-grade use) or stop."),
    ("Report section 5: Stage III - detailed exploration (materials and methods, results, conclusions and recommendations, map), and the references.", 12,
     [("Methods: closely spaced boreholes (e.g. 50-100 m grid/ section spacing) to below planned mining depth, sampling and assays, improved cross-sections", 3),
      ("Proven reserve by cross-sectional method with tonnage per section and total; grade table; map as Stage II with more boreholes/ samples and revised section lines", 4),
      ("Conclusions and recommendations: proven reserve and grade, suitability for calcium carbide/ cement, feasibility study, EIA/ environmental and social management, access road, lease/ auction", 3),
      ("References in a consistent style (DGM regional mapping report, Gansser 1983, Long et al. 2011, BIS/ industry limestone specifications, UNFC)", 2)],
     "Materials and methods: infill diamond drilling at close spacing (for example sections 50-100 m apart with two or more holes each, to below the planned mining depth), continuous core sampling and assays, and improved geological cross-sections using all trenches and boreholes.\n"
     "Results: proven reserve by the cross-sectional method - on each section, area of limestone above the mining limit x zone of influence x SG (about 2.65), tabulated by section and summed; average grade and its variation (CaO, MgO, SiO2, etc.) by block. Geological map: as in Stage II but with the additional boreholes and samples and the revised section lines.\n"
     "Conclusions and recommendations: state the proven reserve and grade and whether the limestone meets chemical grade (calcium carbide) or cement grade; recommend a pre-feasibility/ feasibility study and mine plan (quarry benches suited to the gentle 15° NE dip, selective mining of dolomitic and phyllitic layers), access road from the road head, an EIA with environmental and social management (forest, wildlife, water, dust, local benefit), and allocation of the deposit by lease or auction.\n"
     "References (one consistent style), e.g.: Department of Geology and Mines (12th FYP) regional geological mapping report of the Zhemgang area; Gansser, A. (1983) Geology of the Bhutan Himalaya; Long, S. et al. (2011) Geologic map of Bhutan, Journal of Maps; McQuarrie, N. et al. (2008) on the Lesser Himalayan stratigraphy of Bhutan; Bureau of Indian Standards/ industry specifications for chemical- and cement-grade limestone; UNFC classification of resources and reserves."),
])
PATTERN = STANDARD

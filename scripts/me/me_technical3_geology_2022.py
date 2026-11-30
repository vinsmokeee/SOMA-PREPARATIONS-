"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Geology paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short answers
x 5, two case options x 50. No re-layout needed: both 2022 cases already total 50 (Case I report sections
5/5/10/20/5/5, Case II 5/5/10/15/10/5, kept as printed).
Figure: MCQ 11's options are map symbols - cropped from the paper: public/papers/me/tech3-geology-2022-fold-symbols.png
(a: line with open diamond, b: line with filled diamond, c: '45' with a line crossed by outward arrows, d: line crossed
by inward-pointing arrows; the symbols are small in the PDF, so an expert should confirm the reading).
Repeat (already in the bank; recorded as a 2022 appearance, not loaded again and not padded): MCQ 2 (epicentre).
Replaced by new MCQs (marked new): 6 (best aggregate rock - fine quartzite and fine granite both defensible),
17 (2019 GDP share of mining - Bhutan figure not confirmed), 18 (Mauree iron ore elements - not confirmed),
19 (formation with ferro-silicon quartzite - not confirmed), 20 (formation with predominant marble - not confirmed),
21 (rock not known in Bhutan - not confirmed), 25 (garnet and muscovite are both non-essential in granite),
27 (coal rank in Bhutan - not confirmed), 28 (gypsum-bearing formation - not confirmed), 30 (exploration guideline in
force - time-dependent, not confirmed).
SAQ 2 (Paro Formation) and the case model answers use Bhutan geology described in general terms; illustrative figures
in the case answers are labelled as assumptions. An expert should check them.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2022, batch 1"
GROUP_TAG = "geo2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Geology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Which among the following rocks have the lowest average density?",
"opts": [
"Schist",
"Dolomite",
"Slate",
"Limestone"
]
},
{
"n": 2,
"stem": "The location or point on the earth’s surface directly above the focus of an earthquake is called",
"opts": [
"Hypocenter",
"Focus",
"Epicenter",
"None of the above"
]
},
{
"n": 3,
"stem": "Which geo-tectonic zones in Bhutan commonly contain fossils?",
"opts": [
"Greater Himalayan Zone",
"Tethyan Zone",
"Sub-Himalayan Zone",
"Lesser Himalayan Zone"
]
},
{
"n": 4,
"stem": "What type of rock is the best natural source of construction-grade slab?",
"opts": [
"Closely jointed quartzite",
"Closely foliated Schist",
"Thin bedded, widely jointed quartzite",
"Massive granite"
]
},
{
"n": 5,
"stem": "Which industrial mineral of Bhutan is exported to Nepal and India for its use in manufacturing of cement as additive?",
"opts": [
"Gypsum",
"Limestone",
"Dolomite",
"Iron ore"
]
},
{
"n": 6,
"stem": "Which of the following rock type is likely to generate the best grade of stone aggregates?",
"opts": [
"Coarse grained granite",
"Fine grained quartzite",
"Fine grained granite",
"Fine grained, feldspathic quartzite"
]
},
{
"n": 7,
"stem": "Which of the following scale of geological mapping will contain the most detailed geological information of an area?",
"opts": [
"1:1000",
"1:2000",
"1:3000",
"1:5000"
]
},
{
"n": 8,
"stem": "________________ is the least susceptible to erosion and landsliding when all other conditions are same.",
"opts": [
"Colluvium",
"Alluvium",
"Phyllite bedrock",
"Gneiss bedrock"
]
},
{
"n": 9,
"stem": "The metamorphic grade of rocks of structurally-higher Greater Himalayan Zone are",
"opts": [
"same as rocks of structurally-lower Greater Himalayan Zone.",
"lower than rocks of Paro Formation.",
"higher than rocks of Tethyan Zone.",
"lower than rocks of Sub-Himalayan Zone."
]
},
{
"n": 10,
"stem": "Which of the following equipment is used for mapping groundwater resource anomaly?",
"opts": [
"Total Station",
"Drone with Lidar Sensor",
"Electrical Resistivity Tomography Equipment",
"Inclinometer"
]
},
{
"n": 11,
"stem": "Which of the following geological map symbols (see the figure) represents a synform?",
"opts": [
"Symbol a)",
"Symbol b)",
"Symbol c)",
"Symbol d)"
],
"image": "/papers/me/tech3-geology-2022-fold-symbols.png"
},
{
"n": 12,
"stem": "The contacts of shallow dipping beds of sedimentary rocks if not faulted, thrusted or folded will",
"opts": [
"cut the contour lines with high angle.",
"cut the contour lines with low angle.",
"cut the contour lines with 90°.",
"run parallel to contour lines."
]
},
{
"n": 13,
"stem": "Which of the following mapping scale is suitable for regional exploration?",
"opts": [
"1:50000",
"1:500",
"1:1000",
"1:100"
]
},
{
"n": 14,
"stem": "A dip and dip direction of a bedding 20/200 represents ______________strike and dip of the bed",
"opts": [
"N70°E/20°SE",
"N70°W/20°SW",
"N70°E/20°NW",
"S70°W/20°SE"
]
},
{
"n": 15,
"stem": "Which of the following mineral is NOT an industrial mineral?",
"opts": [
"Coal",
"Talc",
"Gypsum",
"Dolomite"
]
},
{
"n": 16,
"stem": "Main Frontal Thrust is a type of",
"opts": [
"Normal fault",
"Transform fault",
"Reverse fault",
"Fold-Thrust"
]
},
{
"n": 17,
"stem": "What was the GDP share of mining and quarrying sector of Bhutan in 2019?",
"opts": [
"8.81 percent",
"70.81 percent",
"4.81 percent",
"50.81 percent"
]
},
{
"n": 18,
"stem": "The iron ore deposit in Mauree area is known to contain following elevated elements",
"opts": [
"Copper and Magnesium",
"Tin and Tungsten",
"Gold and Molybdenum",
"Rare Earth Elements"
]
},
{
"n": 19,
"stem": "Which of the following Formation in Bhutan is known for ferro-silicon grade quartzite?",
"opts": [
"Shumar Formation",
"Surey Formation",
"Manas Formation",
"Phuentsholing Formation"
]
},
{
"n": 20,
"stem": "Crystalline limestone or marble is pre-dominant in ______________________.",
"opts": [
"Pangsari Formation",
"Paro Formation",
"Daling Formation",
"Manas Formation"
]
},
{
"n": 21,
"stem": "A rock type NOT known to occur in Bhutan is",
"opts": [
"Granite",
"Peridotite",
"Amphibolite",
"Conglomerate"
]
},
{
"n": 22,
"stem": "Specific gravity is useful in understanding",
"opts": [
"resistance to impact of aggregates.",
"crushing strength of aggregates.",
"strength or quality of aggregates.",
"water absorption of aggregates."
]
},
{
"n": 23,
"stem": "Which of the following element occurs as major element in a dolomite?",
"opts": [
"Ga",
"Sn",
"Ba",
"Ca"
]
},
{
"n": 24,
"stem": "When phyllite is subjected to higher degree of metamorphism, it melts and recrystallize to form",
"opts": [
"Schist",
"Migmatite",
"Gneiss",
"Slate"
]
},
{
"n": 25,
"stem": "____________ is NOT an essential mineral in a granite.",
"opts": [
"Quartz",
"Plagioclase",
"Garnet",
"Muscovite"
]
},
{
"n": 26,
"stem": "MgCO3 is a chemical composition of",
"opts": [
"Marble",
"Limestone",
"Dolomite",
"Magnesite"
]
},
{
"n": 27,
"stem": "What type of coal commonly occurs in Bhutan?",
"opts": [
"Lignite",
"Sub-bituminous",
"Anthracite",
"Peat"
]
},
{
"n": 28,
"stem": "Which Formation is known for occurrences of gypsum in Bhutan?",
"opts": [
"Gondwana Succession",
"Diuri Formation",
"Shumar Formation",
"Maneting Formation"
]
},
{
"n": 29,
"stem": "Foliation is a term relevant to",
"opts": [
"Metamorphic rocks",
"Igneous rocks",
"Sedimentary rocks",
"Physical weathering"
]
},
{
"n": 30,
"stem": "Which of the following Exploration Guideline is currently in force in Bhutan?",
"opts": [
"Mineral Exploration Guidelines 2019",
"Mineral Exploration Guidelines 2020",
"Mineral Exploration Guidelines 2021",
"Mineral Exploration Guidelines 2022"
]
}
]"""
FIX = {}
KEY = {
    1: ("d", "Limestone (calcite, about 2.6-2.7) is the least dense; slate and schist are about 2.7-2.9 and dolomite about 2.85."),
    3: ("b", "The Tethyan (Tibetan) Zone has weakly metamorphosed Paleozoic-Mesozoic sediments that commonly preserve fossils."),
    4: ("c", "Thin, evenly bedded, widely jointed quartzite splits into strong, flat slabs of usable size."),
    5: ("a", "Gypsum is added to cement clinker (about 3-5%) to control setting; Bhutan exports it to India and Nepal."),
    7: ("a", "1:1000 is the largest scale of those listed, so it shows the most detail."),
    8: ("d", "Hard, massive gneiss bedrock resists erosion far better than loose colluvium/ alluvium or weak, foliated phyllite."),
    9: ("c", "The Greater Himalaya is high-grade (amphibolite facies and above); the Tethyan Zone above it is low grade or unmetamorphosed."),
    10: ("c", "Electrical resistivity tomography maps resistivity contrasts, e.g. saturated, fractured zones that hold groundwater."),
    11: ("d", "A synform/ syncline axial trace is shown with arrows pointing inwards towards the trace (limbs dip towards the axis); outward arrows (c) show an antiform."),
    12: ("b", "Gently dipping contacts run nearly parallel to contours, crossing them at a low angle; only horizontal beds run exactly parallel."),
    13: ("a", "Regional (reconnaissance) exploration uses small scales such as 1:50 000."),
    14: ("b", "Dip direction 200° gives strike 110°/290° (S70°E/ N70°W) with the dip 20° towards SW (200°)."),
    15: ("a", "Coal is an energy (fuel) mineral; talc, gypsum and dolomite are industrial minerals."),
    16: ("c", "The Main Frontal Thrust is a thrust - a low-angle reverse fault - carrying the Siwaliks over the Indo-Gangetic plain."),
    22: ("c", "Specific gravity is an indirect indicator of aggregate strength and quality (low values suggest porous, weak rock)."),
    23: ("d", "Dolomite is CaMg(CO3)2: calcium and magnesium are major elements."),
    24: ("b", "Partial melting at high grade produces migmatite (mixed rock of melted and unmelted parts)."),
    26: ("d", "Magnesite is MgCO3 (dolomite is CaMg(CO3)2)."),
    29: ("a", "Foliation is the planar fabric of metamorphic rocks (slaty cleavage, schistosity, gneissic banding)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The resistance of road aggregate to wear in a rotating drum with steel balls is measured by the", ["Los Angeles abrasion test", "Aggregate impact value test", "Flakiness index test", "Specific gravity test"], "a",
            "The Los Angeles abrasion test measures wear/ abrasion resistance; impact value measures toughness."),
    new_mcq(2, T, "In the JORC/ CRIRSCO classification, the part of a mineral resource estimated with the highest geological confidence is the", ["Inferred resource", "Indicated resource", "Measured resource", "Probable reserve"], "c",
            "Resources rise in confidence from inferred to indicated to measured; reserves are a separate, economic category."),
    new_mcq(3, T, "Banded iron formations are mainly composed of alternating bands of chert and", ["hematite and magnetite", "galena and sphalerite", "chalcopyrite and bornite", "bauxite and gibbsite"], "a",
            "BIFs consist of iron oxides (hematite, magnetite) interbanded with chert/ jasper."),
    new_mcq(4, T, "Quartzite used as a raw material for ferro-silicon must above all have", ["very high SiO2 with low Al2O3, Fe2O3 and phosphorus", "high CaO and MgO", "high clay content", "abundant mica and feldspar"], "a",
            "Ferro-silicon smelting needs very pure quartz (SiO2 typically above about 97-98%) with low impurities."),
    new_mcq(5, T, "Marble is formed by the metamorphism of", ["sandstone", "shale", "limestone or dolomite", "granite"], "c",
            "Recrystallisation of carbonate rocks (limestone, dolomite) produces marble."),
    new_mcq(6, T, "Peridotite is an ultramafic rock composed mainly of", ["quartz and orthoclase", "olivine and pyroxene", "calcite and dolomite", "muscovite and garnet"], "b",
            "Peridotite (e.g. the upper mantle) is dominated by olivine with pyroxene."),
    new_mcq(7, T, "The essential minerals of a granite are", ["quartz and alkali feldspar (with some plagioclase)", "olivine and pyroxene", "calcite and dolomite", "garnet and kyanite"], "a",
            "Granite is defined by quartz and feldspars; micas, hornblende and garnet are accessory or varietal minerals."),
    new_mcq(8, T, "A coal with a high ash content will generally have", ["a higher calorific value", "a lower calorific value", "no effect on calorific value", "a higher fixed carbon content"], "b",
            "Ash is incombustible mineral matter, so more ash means less heat per tonne."),
    new_mcq(9, T, "Gypsum (CaSO4·2H2O) most commonly forms as", ["an evaporite, by evaporation of saline water", "a high-grade metamorphic mineral", "a primary mineral in basalt", "a placer mineral in river sands"], "a",
            "Gypsum and anhydrite precipitate when sea or lake water evaporates in restricted basins."),
    new_mcq(10, T, "Which stage normally comes first in a mineral exploration programme?", ["Detailed exploration with closely spaced drilling", "Reconnaissance (regional) survey", "Feasibility study", "Mine development"], "b",
            "Exploration proceeds from reconnaissance to prospecting, general and then detailed exploration before feasibility."),
    saq(1, T, "Discuss types of plates and plate boundaries. Briefly explain architecture or structures of the Himalaya. (5 marks)",
        [("Types of plates: oceanic and continental (and mixed) lithospheric plates; major and minor plates", 1),
         ("Boundaries: divergent (ridges, rifts), convergent (subduction - ocean-ocean, ocean-continent; collision - continent-continent), transform (strike-slip)", 2),
         ("Himalayan architecture south to north: Siwalik (Sub-Himalaya) - MFT/ MBT - Lesser Himalaya - MCT - Greater Himalaya - STD - Tethyan Himalaya - Indus-Tsangpo Suture; thrust (fold-thrust) belt, nappes, klippen, windows", 2)],
        "Plates: the lithosphere is divided into rigid plates that move over the asthenosphere - oceanic plates (thin, dense, basaltic, e.g. Pacific), continental plates (thick, light, granitic) and plates carrying both (e.g. the Indian plate). Boundaries: divergent - plates move apart, new crust forms at mid-ocean ridges and continental rifts; convergent - plates move together: an oceanic plate subducts beneath another oceanic or continental plate (trenches, volcanic arcs), or two continents collide (no subduction of the buoyant crust, so crust thickens into mountains); transform - plates slide past along strike-slip faults. Himalayan architecture: the Himalaya is a fold-thrust belt formed by the India-Eurasia collision, made of east-west belts separated by north-dipping fault zones. From south to north: the Main Frontal Thrust carries the Siwalik (Sub-Himalaya) foreland sediments over the plains; the Main Boundary Thrust places the Lesser Himalaya (low-grade metasediments) over the Siwaliks; the Main Central Thrust places the high-grade Greater Himalaya over the Lesser Himalaya; the South Tibetan Detachment (a normal fault) separates the Greater Himalaya from the Tethyan sedimentary sequence; the Indus-Tsangpo Suture marks the closed Neo-Tethys ocean. Thrust sheets form nappes, klippen and windows, with folds at many scales."),
    saq(2, T, "Briefly explain about Paro Formation such as its age range, spatial distribution, stratigraphic zone thickness, rock types and geological resources. (5 marks)",
        [("Age range: Precambrian (Proterozoic) to early Paleozoic metasediments (as given in published maps)", 1),
         ("Distribution: western Bhutan - Paro, Haa (Chele La), Thimphu area, as a belt/ klippe of metasediments within/ above the Greater Himalayan gneisses", 1),
         ("Stratigraphic zone and thickness: Greater Himalayan (Tectonic) Zone unit; thickness of the order of a few kilometres", 1),
         ("Rock types: low- to medium-grade metasediments - quartzite, schist (mica/ garnet/ graphitic schist), calc-silicate rocks, marble, phyllite", 1),
         ("Resources: marble and crystalline limestone, graphite (graphite schist, e.g. Chele La/ Khepchishi), quartzite, slate and building stone", 1)],
        "The Paro Formation is a sequence of metasedimentary rocks in western Bhutan, mapped as part of the Greater Himalayan (tectonic) zone. Age: its sedimentary protoliths are Precambrian (Proterozoic) to early Paleozoic, metamorphosed during the Himalayan orogeny. Distribution: it is exposed around Paro valley and extends to Haa (Chele La area) and towards the Thimphu area, lying as a belt of metasediments within and above the high-grade gneisses. Thickness: it is a few kilometres thick (published estimates vary). Rock types: quartzite, mica and garnet schist, graphitic schist, calc-silicate rocks, crystalline limestone/ marble and phyllite - lower in grade than the surrounding gneisses and migmatites. Resources: marble and crystalline limestone (building and lime), graphite in graphite schist (e.g. Khepchishi hill, Chele La, Haa), quartzite and building stone.",
        issues=["Paro Formation age, extent and thickness: check against current Department of Geology and Mines/ published maps."]),
    saq(3, T, "Explain regional to deposit scale of geological mapping in terms of its purpose, area coverage and information details. Give an example each. (5 marks)",
        [("Regional (reconnaissance) mapping: 1:250 000-1:50 000; large area (hundreds to thousands of km²); purpose - geological framework, identify favourable belts/ targets; broad lithology and major structures; example - 1:50 000 toposheet mapping of Bhutan/ GSI regional maps", 2),
         ("Prospect/ semi-detailed mapping: 1:25 000-1:10 000; a few to tens of km²; purpose - outline mineralised zones for pitting/ trenching and first drilling; more detailed lithology, structure, alteration; example - prospecting of a dolomite or graphite belt", 1.5),
         ("Deposit (detailed) mapping: 1:5000-1:500; less than a few km²; purpose - delineate ore body, plan drilling, estimate reserve, mine planning; every contact, attitude, pit/ trench, sample; example - 1:2000 mapping of a dolomite/ limestone deposit for a mine lease", 1.5)],
        "Regional mapping is done at small scales (1:250 000 to 1:50 000) over large areas of hundreds to thousands of square kilometres. Its purpose is to build the geological framework - main rock units, major faults and folds - and to pick out favourable belts for further work; the information is broad and generalised. Example: 1:50 000 geological mapping on topographic sheets by the Department of Geology and Mines or the GSI. Prospect (semi-detailed) mapping is done at 1:25 000 to 1:10 000 over a few to tens of square kilometres to outline mineralised or favourable zones, with more detail on lithology, structures and alteration, and to plan pitting, trenching and the first drill holes. Example: prospecting a dolomite or graphite belt. Deposit (detailed) mapping is done at large scales (1:5000 to 1:500, typically 1:2000 or 1:1000) over a small area (usually below a few square kilometres) to delineate the ore body exactly - every contact, strike and dip, joint, pit, trench, borehole and sample location - for reserve estimation and mine planning. Example: 1:2000 mapping of a dolomite or limestone deposit before granting a mining lease."),
    saq(4, T, "What are the geological hazard implications associated with the geo-tectonic and topographic setting of Bhutan? What can be done to reduce risks associated with these hazards? (5 marks)",
        [("Setting: active India-Eurasia collision, thrust faults (MFT, MBT, MCT), young steep mountains, high relief, heavy monsoon rain, weak/ fractured rocks, glaciers", 1),
         ("Hazards: earthquakes (e.g. 2009 Mongar, 2011 Sikkim), landslides and rockfalls, debris flows and flash floods, GLOFs, soil erosion, river bank erosion/ sedimentation, subsidence/ sinking areas", 2),
         ("Risk reduction: hazard mapping and zonation, land-use planning, seismic building codes, slope stabilisation/ drainage, early warning (GLOF/ flood), monitoring, awareness and preparedness, disaster management plans", 2)],
        "Bhutan lies on the active India-Eurasia collision zone, crossed by major thrust faults (Main Frontal, Main Boundary and Main Central Thrusts). The young mountains have steep slopes and high relief, highly fractured and weathered rocks such as phyllite and schist, heavy monsoon rainfall and glaciers and glacial lakes in the north. Hazards: strong earthquakes (e.g. the 2009 Mongar earthquake, the 2011 Sikkim earthquake felt in Bhutan) with ground shaking and earthquake-triggered landslides; landslides, rockfalls and road subsidence, especially along highways in the monsoon; debris flows and flash floods; glacial lake outburst floods (e.g. 1994 Lugge Tsho); riverbank erosion and sedimentation in the southern foothills; and soil erosion. Risk reduction: hazard and risk mapping and zonation; land-use planning that keeps settlements and infrastructure away from hazardous slopes and floodplains; enforcing seismic building codes and retrofitting; slope stabilisation with proper drainage, retaining walls, bioengineering and good road-cut design; GLOF and flood early-warning systems and lake lowering; monitoring of active landslides; and public awareness, drills and disaster management plans."),
]
C1 = """CASE I
The Khepchishi hill, Chele La area under Haa Dzongkhag is known for occurrence of graphite resource. Natural graphite is becoming strategically important due to high demand for its application in steel, foundries, refractories, batteries, lubricants, crucibles etc. and emergence of graphene product. In view of its strategic and economic importance, the Department of Geology and Mines, Ministry of Economic Affairs has classified graphite as "strategic mineral" and thus the State Mining Corporation Limited (SMCL), Druk Holding and Investments (DHI) shall be allocated with rights to undertake exploration and mining of graphite.
You were hired as an Exploration Consultant by SMCL to undertake detailed geological exploration of graphite at Khepchishi hill. Write a geological report for the detailed exploration carried out. The report must be written based on detailed geological map, cross-sections, chemical assay and drilling results.
Information that can be used: regional exploration by the Geological Survey of India (GSI) in the 1960s inferred a huge reserve of low-grade graphite ore occurring as graphite schist within the Paro Formation. The report should contain details of the study area; a brief description of regional geology; detailed description of methods, results and discussions (topographical survey; geological mapping and scale; sampling; drilling; chemical analysis; local geology such as lithological and structural characteristics - colour, grain size, ore characteristics, gangue mineralogy, shape, size, thickness and extent of the ore, strike and dip, overlying and underlying litho-units, overburden and interburden; geological maps and cross-sections; estimation of reserve and grade and its class); and a clear and concise abstract, conclusions and recommendations. Other important components are a large-scale geological map, cross-sections, table of contents, acknowledgement, appendices, figures, field pictures and tables."""
C2 = """CASE II
The mountain slopes of Bhutan are highly vulnerable to landslides. The Department of Roads, Ministry of Works and Human Settlement has identified Boxcut section on Gelephu to Trongsa highway as critical landslide area and requested Department of Geology and Mines to conduct detailed engineering geological and geotechnical study of Boxcut landslide to assess the hazard and risks associated with the landslide. The study area falls within Manas Formation.
DGM has deputed you as principal investigator. Prepare engineering geological and geotechnical report for Boxcut landslide study. The report must be written based on detailed interpretation of engineering geological map; hazard, vulnerability and risk maps; cross-sections; geotechnical test results, geophysical investigation results, drilling. Other important components to include are geomorphological and hydrogeological conditions, limitations of the study, short-term and long-term mitigation measures, abstract, table of contents, acknowledgement, appendices, figures, field pictures, tables."""
Q += case("geo2022", 1, T, C1, issues=DRAW + ["Site facts beyond the case text (dimensions, grades, tonnages) are illustrative assumptions in the model answer."], items=[
    ("Report section 1: Introduction.", 5,
     [("Background: graphite uses (steel, refractories, batteries, lubricants, graphene), strategic mineral status, SMCL rights, GSI 1960s inferred low-grade reserve", 2),
      ("Objectives and study area: location (Khepchishi hill, Chele La, Haa), access road, area, topography, drainage, climate, vegetation; abstract and scope", 3)],
     "Abstract and background: natural graphite is in growing demand for steel and foundries, refractories, crucibles, lubricants and especially lithium-ion battery anodes and graphene; the Department of Geology and Mines has declared it a strategic mineral, so SMCL (DHI) holds the rights to explore and mine it. GSI regional work in the 1960s inferred a large low-grade graphite resource in graphite schist of the Paro Formation at Khepchishi hill. Objectives: to delineate the graphite schist bodies, determine their grade (fixed carbon) and quality, estimate reserves/ resources with their class and recommend whether to proceed to mining and beneficiation. Study area: Khepchishi hill near Chele La, Haa Dzongkhag, reached by the Paro-Haa highway; high-altitude, steep terrain with temperate to alpine climate, heavy snow in winter and monsoon rain in summer; conifer forest and pasture; streams draining to the Haa and Paro rivers."),
    ("Report section 2: Regional Geology.", 5,
     [("Bhutan's tectonostratigraphic zones and the Greater Himalayan setting of the area", 2), ("Paro Formation: metasediments - quartzite, schist, graphitic schist, calc-silicate, marble; position, age, metamorphic grade; structures", 3)],
     "Bhutan is divided from south to north into the Siwalik, Lesser Himalayan, Greater Himalayan and Tethyan zones, separated by the MFT, MBT, MCT and South Tibetan Detachment. The Chele La area lies in the Greater Himalayan zone of western Bhutan, where the Paro Formation - a Proterozoic to early Paleozoic metasedimentary sequence of quartzite, mica and garnet schist, graphitic schist, calc-silicate rocks and marble - overlies or is infolded with high-grade gneisses. The rocks are metamorphosed to greenschist-amphibolite facies and are folded and foliated, with foliation generally dipping at moderate angles. The graphite formed by metamorphism of organic matter in the original shales."),
    ("Report section 3: Materials and Methods.", 10,
     [("Topographic survey (total station/ DGPS/ drone) to make a large-scale contour base map; geological mapping at 1:1000-1:2000 along traverses across strike", 3),
      ("Pitting and trenching across the graphite schist; diamond core drilling on section lines (spacing and depth stated, e.g. 50-100 m grid)", 3),
      ("Sampling: channel samples in trenches, core sampling at set intervals, sample preparation, QA/QC (duplicates, blanks, standards)", 2),
      ("Chemical analysis: fixed carbon (graphitic carbon), volatile matter, ash, moisture, sulphur; flake size and petrography; beneficiation tests", 2)],
     "1. Topographic survey with total station/ DGPS (or drone photogrammetry) to produce a 1:1000 or 1:2000 contour map. 2. Detailed geological mapping at 1:2000 along traverses 25-50 m apart across strike, recording lithology, foliation, folds, faults, joints and graphite zones. 3. Pits and trenches across the graphite schist every 50 m along strike to expose fresh rock below the soil and fix contacts. 4. Diamond core drilling on section lines 50-100 m apart, with two or more holes per section, inclined across the dip to intersect the full ore thickness at depth; core logging and recovery recorded. 5. Sampling: continuous channel samples (1 m) in trenches and half-core samples (1 m or by lithology), with duplicates, blanks and standards (QA/QC). 6. Analysis at an accredited laboratory for fixed carbon/ graphitic carbon, ash, volatile matter, moisture and sulphur; thin sections for flake size and gangue mineralogy; bench-scale flotation tests. 7. Plotting of geological maps and cross-sections, and reserve estimation by the cross-sectional method with bulk density measured on core."),
    ("Report section 4: Results and Discussions.", 20,
     [("Local geology: graphite schist - dark grey to black, fine to medium grained, soft, greasy, flaky/ amorphous graphite in quartz-mica schist; gangue quartz, mica, feldspar, pyrite; footwall and hanging wall litho-units (e.g. quartzite/ mica schist); overburden and interburden", 5),
      ("Ore body: lensoid/ tabular bands, thickness, strike length, depth extent, strike and dip, folding; geological map and cross-sections described (sketch with legend, title, scale, north, pits, trenches, boreholes, section lines)", 6),
      ("Grade: fixed carbon range and average (low grade), flake size; comparison with industrial requirements and beneficiation potential", 4),
      ("Reserve/ resource by cross-sectional method (area x influence x bulk density) with class (UNFC/ JORC: measured/ indicated/ inferred or G1-G3) and worked example", 5)],
     "Local geology: the graphite occurs in graphite schist - dark grey to black, fine to medium grained, soft, greasy to touch, staining the fingers - consisting of graphite flakes with quartz, muscovite/ biotite, minor feldspar and pyrite (gangue). It forms lensoid to tabular bands interlayered with quartz-mica schist and quartzite; the footwall is quartzite/ mica schist and the hanging wall mica schist with calc-silicate bands. Overburden is thin soil and scree (1-3 m); barren schist interbands form interburden. Ore body (illustrative): several bands, each 5-20 m thick, traced for about 1 km along strike, striking roughly NW-SE and dipping 30-40° to the NE, gently folded and cut by minor faults; drilling confirms continuity to about 100 m depth. Geological map (sketch): 1:2000 map with title, legend, scale, north arrow and grid showing the graphite schist bands, host rocks, foliation symbols, faults, pits, trenches, boreholes and section lines; cross-sections show the dipping bands with drill intersections. Grade (illustrative): fixed carbon 5-15%, average about 8-10% - low grade - with fine flaky to amorphous graphite; marketable concentrate (above about 85-95% fixed carbon) needs crushing, grinding and flotation. Reserve: by the cross-sectional method, tonnage per section = ore area x zone of influence x bulk density (e.g. 2,000 m² x 100 m x 2.4 t/m³ = 480,000 t); summing all sections gives the resource. Class: blocks with close drilling and trenching are indicated/ measured (UNFC G2-G1); deeper and wider-spaced parts remain inferred (G3); a reserve needs mining and beneficiation studies (modifying factors). Discussion: the deposit is large but low grade, so the beneficiation recovery, flake size and market price will decide viability; steep terrain, snow and environmental sensitivity add cost."),
    ("Report section 5: Conclusions and Recommendations.", 5,
     [("Conclusions: extent, grade, resource/ reserve and class; suitability", 2.5), ("Recommendations: further drilling at depth, beneficiation and market studies, pilot plant, environmental and social assessment, value addition, mine planning", 2.5)],
     "Conclusions: Khepchishi hill hosts continuous bands of graphite schist in the Paro Formation with a large low-grade resource (fixed carbon about 8-10%), partly at indicated/ measured and partly at inferred level. Recommendations: infill and deeper drilling to upgrade the resource; detailed beneficiation tests and a pilot flotation plant to prove a saleable concentrate; market and pre-feasibility studies including battery-grade products; an EIA and community consultation given the high-altitude setting; and, if viable, a mine plan with value addition in Bhutan."),
    ("Report section 6: References.", 5,
     [("Relevant references in a consistent style: GSI 1960s regional report, Department of Geology and Mines reports, Gansser 1983, published geological maps of Bhutan, UNFC/ JORC codes, BIS graphite specifications", 3),
      ("Report components: table of contents, acknowledgement, appendices (assay results, drill logs), figures, field pictures, tables", 2)],
     "A consistent reference list, for example: Geological Survey of India (1960s) report on graphite in Haa district; Gansser, A. (1983) Geology of the Bhutan Himalaya; Long, S. et al. (2011) Geologic map of Bhutan, Journal of Maps; Department of Geology and Mines reports and Mineral Exploration Guidelines; UNFC (2009)/ JORC (2012) codes; Bureau of Indian Standards specifications for graphite. The report also carries a title page, abstract, table of contents, acknowledgement, list of figures and tables, field photographs, and appendices with assay certificates and drill logs."),
])
Q += case("geo2022", 2, T, C2, issues=DRAW + ["Site facts beyond the case text are illustrative assumptions in the model answer."], items=[
    ("Report section 1: Introduction.", 5,
     [("Background: Boxcut landslide on Gelephu-Trongsa highway, request by Department of Roads, importance of the highway, history of failures", 2),
      ("Objectives and study area: location, access, climate (heavy monsoon), topography, drainage; abstract and scope", 3)],
     "Abstract and background: the Boxcut section of the Gelephu-Trongsa highway is a critical landslide that repeatedly blocks this vital north-south link, especially during the monsoon; the Department of Roads asked the Department of Geology and Mines to study it. Objectives: map the engineering geology, find the causes and mechanism of failure, test the soil and rock properties, assess hazard, vulnerability and risk, and propose short- and long-term mitigation. Study area: the Boxcut section in the southern foothills north of Gelephu (Sarpang), on steep slopes in a subtropical climate with very heavy monsoon rainfall, deeply incised streams and dense vegetation."),
    ("Report section 2: Regional Geology.", 5,
     [("Setting: Lesser Himalayan zone near the MBT/ MFT, active tectonics and seismicity", 2), ("Manas Formation (Baxa Group): quartzite, phyllite, slate, dolomite; weathered, sheared, highly jointed rocks; structures", 3)],
     "The area lies in the Lesser Himalayan zone just north of the Main Boundary Thrust, which places Lesser Himalayan rocks over the Siwaliks, in a seismically active belt. The Manas Formation (Baxa Group) consists of quartzite, phyllite, slate and dolomite, strongly folded and sheared near the thrust, highly jointed and deeply weathered. Weak phyllite with clayey weathering products, crushed fault zones and adverse foliation make the slopes prone to failure."),
    ("Report section 3: Materials and Methods.", 10,
     [("Desk study and remote sensing (satellite images, DEM, past events, rainfall data); topographic survey/ drone; engineering geological mapping at 1:1000-1:2000", 3),
      ("Discontinuity survey (orientation, spacing, persistence) and kinematic analysis; rock mass classification (RMR/ GSI/ Q)", 2),
      ("Geophysics (ERT, seismic refraction) and drilling with core logging, SPT, groundwater observation; inclinometers/ piezometers", 3),
      ("Laboratory tests (grain size, Atterberg limits, shear strength, UCS, density) and slope stability analysis (limit equilibrium/ numerical); hazard, vulnerability and risk mapping (GIS)", 2)],
     "1. Desk study: topographic maps, satellite images and DEM, past landslide records, rainfall data. 2. Topographic survey with total station/ drone to make a 1:1000 base map. 3. Engineering geological and geomorphological mapping: landslide boundaries, scarps, cracks, springs, seepage, rock and soil units. 4. Discontinuity survey and kinematic (stereonet) analysis; RMR/ GSI classification. 5. Geophysical surveys - electrical resistivity tomography and seismic refraction - to find the depth to bedrock, the slip surface and saturated zones. 6. Drilling with core logging, SPT and groundwater level measurement; inclinometers and piezometers installed for monitoring. 7. Laboratory tests: grain size, Atterberg limits, moisture content, density, direct shear/ triaxial strength of soils, UCS and point load of rocks. 8. Slope stability analysis (limit equilibrium, e.g. Bishop/ Morgenstern-Price, with dry, saturated and seismic cases). 9. Hazard, vulnerability and risk mapping in GIS."),
    ("Report section 4: Results and Discussions.", 15,
     [("Engineering geological map and cross-sections described (sketch with legend, title, scale): landslide type (e.g. rotational/ complex debris slide), dimensions, slip surface depth, materials", 4),
      ("Geomorphology and hydrogeology: steep slopes, drainage, springs/ seepage, high groundwater, toe erosion by stream", 3),
      ("Test results: weak, weathered phyllite and colluvium, low shear strength, adverse discontinuities; geophysical/ drilling results; factor of safety below 1 when saturated", 4),
      ("Hazard, vulnerability and risk maps: zones, elements at risk (road, vehicles, settlements, utilities)", 4)],
     "Engineering geological map (sketch): a 1:1000 map with title, legend, scale and north arrow showing the landslide boundary, main scarp, cracks, springs, drainage, rock outcrops and soil units, boreholes and section lines; cross-sections show colluvium and weathered phyllite over jointed quartzite/ phyllite bedrock with the slip surface. Findings (illustrative): a complex, slow-moving rotational-translational slide about 300 m wide with a slip surface 10-20 m deep in weathered phyllite and colluvium. Geomorphology and hydrogeology: steep slopes (35-45°), a stream eroding the toe, numerous springs and seepage, and groundwater close to the surface in the monsoon, shown by low-resistivity zones in ERT. Tests: the colluvium is silty-clayey gravel of low plasticity to medium plasticity with low shear strength; phyllite is weak (low UCS, poor RMR); foliation and joints dip out of the slope. Stability analysis gives a factor of safety slightly above 1 when dry but below 1 when saturated or under earthquake loading, explaining the monsoon failures. Hazard, vulnerability and risk: high hazard over the active slide and its crown, moderate around it; elements at risk are the highway, vehicles and travellers, power and communication lines and nearby houses; the risk map combines these to show high-risk road stretches."),
    ("Report section 5: Conclusions and Recommendations.", 10,
     [("Conclusions: causes (weak, weathered, sheared rocks, adverse discontinuities, groundwater, heavy rain, toe erosion, road cutting, seismicity) and mechanism", 3),
      ("Short-term measures: surface drainage, sealing cracks, removing loose material, warning signs, traffic control, monitoring", 3),
      ("Long-term measures: subsurface drainage (horizontal drains), retaining/ toe walls, gabions, soil nails/ anchors, check dams and river training, bioengineering, re-alignment if needed, monitoring and early warning", 4)],
     "Conclusions: the Boxcut landslide is caused by weak, weathered and sheared phyllite and colluvium of the Manas Formation, discontinuities dipping out of the slope, high groundwater and very heavy monsoon rain, toe erosion by the stream, road cutting and seismic shaking. Short-term measures: lined surface drains and catch drains, sealing tension cracks, removing loose debris, warning signs, traffic control and stand-by machinery during the monsoon, and regular monitoring. Long-term measures: subsurface drainage with horizontal drains, retaining and toe walls, gabion walls, soil nailing and rock anchors, check dams and river training to protect the toe, bioengineering with grasses and shrubs, slope re-grading, and re-alignment of the road if the slide cannot be stabilised economically; continued instrumented monitoring with an early warning system."),
    ("Report section 6: Limitations and References.", 5,
     [("Limitations: limited time and budget, few boreholes/ tests, seasonal access, data gaps (rainfall, seismic), assumptions in analysis", 2.5),
      ("References in a consistent style (DGM/ DoR reports, geological maps of Bhutan, landslide/ slope stability texts, codes) and report components (abstract, contents, acknowledgement, appendices, figures, photos, tables)", 2.5)],
     "Limitations: limited time and budget, only a few boreholes and laboratory tests, short monitoring period, difficult access in the monsoon, gaps in long-term rainfall and seismic data, and simplifying assumptions in the stability analysis; results should be updated with monitoring. References, for example: Department of Geology and Mines and Department of Roads reports on the Gelephu-Trongsa highway; Gansser, A. (1983) Geology of the Bhutan Himalaya; Long, S. et al. (2011) Geologic map of Bhutan; Varnes (1978)/ Hungr et al. (2014) landslide classification; Hoek and Bray, Rock Slope Engineering; relevant IS/ IRC codes. The report also contains an abstract, table of contents, acknowledgement, figures, field photographs, tables and appendices (borehole logs, test results)."),
])
PATTERN = STANDARD

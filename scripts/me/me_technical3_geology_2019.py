"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2019 - real paper (PDF sent by the founder; exam date 13 October 2019).
Standard pattern, same as the 2025 Geology paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short answers
x 5, two case options x 50 (as printed in 2019). Case I (detailed exploration report, Chunaikhola dolomite) is laid out
as six report sections 5/5/10/15/10/5 = 50, the same way as the 2023 Sunargaon case (a different deposit with its own
data, so it is NOT a repeat). Case II (essay on geoscience for society) is one 50-mark essay, as printed.
Figure: MCQ 18's options are map symbols - cropped from the paper: public/papers/me/tech3-geology-2019-fold-symbols.png
(a: axial trace crossed by arrows pointing in towards the trace, b: arrows pointing out, away from the trace, c: line with
an open diamond, d: line with a filled diamond; the symbols are small in the PDF, so an expert should confirm the reading).
Repeats (already in the bank; recorded as 2019 appearances, NOT loaded and NOT padded): MCQ 16 (exfoliation),
MCQ 19 (shallow-dipping bed contacts and contours = 2022 MCQ 12), MCQ 29 (coal in the Gondwana formation),
short answer 1 (rock deformation in the Himalaya = 2023 short answer 4) and short answer 4 (geological hazards of
Bhutan and risk reduction = live hazard short answer). So this paper loads 27 MCQs and 2 short answers.
Replaced by new MCQs (marked new): 3 (factors increasing the driving force: 'increase of discontinuities' and 'rise in
water table' mainly lower the resisting strength too, so more than one option is defensible) and 6 (highest Fe, Mg
and Ca: peridotite has the most Fe + Mg, basalt the most Ca - ambiguous).
Small fixes: MCQ 5 'powered' -> 'powdered'.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2019, batch 1"
GROUP_TAG = "geology2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Geology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Lithosphere is about ___________ km thick.",
"opts": [
"100000 km",
"10000 km",
"1000 km",
"100 km"
]
},
{
"n": 2,
"stem": "The inner core of earth is in a _____________ form.",
"opts": [
"Solid",
"Liquid",
"Gas",
"Solid + Liquid"
]
},
{
"n": 3,
"stem": "For slope stability, which of the following factors is NOT responsible for increase of driving force?",
"opts": [
"Rise in water table",
"Increase of geological discontinuities",
"Increase in cohesion",
"Increase in seepage forces"
]
},
{
"n": 4,
"stem": "Which of the following minerals has highest specific gravity?",
"opts": [
"Hematite",
"Talc",
"Corundum",
"Kyanite"
]
},
{
"n": 5,
"stem": "Which of the following minerals or rocks will react with dilute hydrochloric acid ONLY in powered form?",
"opts": [
"Limestone",
"Marble",
"Dolomite",
"Calcite"
]
},
{
"n": 6,
"stem": "Which of the following rocks has highest content of Fe, Mg and Ca?",
"opts": [
"Granite",
"Diorite",
"Basalt",
"Peridotite"
]
},
{
"n": 7,
"stem": "The mass of debris which slide along a planar surface is classified as",
"opts": [
"rotational landslide.",
"translational landslide.",
"lateral spread.",
"debris flow."
]
},
{
"n": 8,
"stem": "Alteration of feldspar to clay minerals is due to",
"opts": [
"mechanical weathering.",
"freezing and thawing.",
"chemical weathering.",
"sedimentation."
]
},
{
"n": 9,
"stem": "Which of the following rocks has been subjected to the lowest metamorphism grade?",
"opts": [
"Schist",
"Migmatite",
"Gneiss",
"Phyllite"
]
},
{
"n": 10,
"stem": "In Bhutan geological setting, Daling-Shumar Group of rocks are part of",
"opts": [
"GHS",
"LHS",
"TH Zone",
"Sub-Himalaya"
]
},
{
"n": 11,
"stem": "Which of the following geomaterials has the highest cohesion?",
"opts": [
"Clay",
"Gravel",
"Sand",
"Silt"
]
},
{
"n": 12,
"stem": "______________ is an ore of aluminum.",
"opts": [
"Magnetite",
"Bauxite",
"Chalcopyrite",
"Bornite"
]
},
{
"n": 13,
"stem": "When the structural discontinuity plane dips towards the valley at an angle less than slope face angle, it is known as",
"opts": [
"angle of repose.",
"creep.",
"head scarp.",
"daylighting slope."
]
},
{
"n": 14,
"stem": "The azimuth dip and dip direction of foliation of schist 30/290 is same as",
"opts": [
"S20°E/30° SW",
"S20°W/30° SE",
"N20°E/30° NW",
"N20°W/30° NE"
]
},
{
"n": 15,
"stem": "Mg3Si4O10(OH)2 is a chemical composition of",
"opts": [
"Muscovite",
"Biotite",
"Phlogopite",
"Talc"
]
},
{
"n": 16,
"stem": "Exfoliation is a form of",
"opts": [
"physical weathering.",
"biochemical weathering.",
"chemical weathering.",
"mass wasting."
]
},
{
"n": 17,
"stem": "Which of the following is NOT a metamorphic rock?",
"opts": [
"Amphibolite",
"Rhyolite",
"Greenschist",
"Slate"
]
},
{
"n": 18,
"stem": "Which of the following geological map symbols represents antiform?",
"opts": [
"b)",
"",
"d)",
""
]
},
{
"n": 19,
"stem": "The stratigraphic contact of a tilted sandstone bed with shallow dip will",
"opts": [
"cut the contour lines with low angle.",
"cut the contour lines with high angle.",
"cut the contour lines with 90°.",
"run parallel to contour lines."
]
},
{
"n": 20,
"stem": "The Tethys Sea was located between",
"opts": [
"North America and South America.",
"North America and Eurasia.",
"Antarctica and Australia.",
"Eurasia and Africa."
]
},
{
"n": 21,
"stem": "Which of the following earth materials has the lowest permeability?",
"opts": [
"Gravel",
"Silt",
"Clay",
"Sand"
]
},
{
"n": 22,
"stem": "Major elements in a rock are usually the elements with concentration of",
"opts": [
"< 10000 ppm",
">10000 ppm",
"<1000 ppm",
">1000 ppm"
]
},
{
"n": 23,
"stem": "Which of the following rocks is the main raw material for production of ferro-silicon in Bhutan?",
"opts": [
"Limestone",
"Sandstone",
"Quartzite",
"Granite"
]
},
{
"n": 24,
"stem": "Which stress is responsible for normal fault?",
"opts": [
"Compressional stress",
"Tensional stress",
"Shear stress",
"None of the above"
]
},
{
"n": 25,
"stem": "Which of the following instruments is used for positioning purpose during regional mapping?",
"opts": [
"Clinometer",
"Inclinometer",
"Piezometer",
"Handheld GPS"
]
},
{
"n": 26,
"stem": "________________ scale is relevant for mine-scale mapping.",
"opts": [
"1:1000",
"1:50000",
"1:100000",
"1:250000"
]
},
{
"n": 27,
"stem": "Sieve analysis is a geotechnical test for determining the _______________ of the rock.",
"opts": [
"angle of internal friction",
"particle size distribution",
"cohesion",
"porosity"
]
},
{
"n": 28,
"stem": "MCT lies ___________________.",
"opts": [
"below Sub-Himalaya",
"below LHS",
"above GHS",
"below GHS"
]
},
{
"n": 29,
"stem": "In Bhutan, coal is found within",
"opts": [
"surey formation.",
"shumar formation.",
"gondwana formation.",
"quaternary."
]
},
{
"n": 30,
"stem": "The location below the earth’s surface where an earthquake rupture begins is known as",
"opts": [
"Hypocenter",
"Epicenter",
"Foreshock",
"Mainshock"
]
}
]"""
FIX = {
    5: {"stem": "Which of the following minerals or rocks will react with dilute hydrochloric acid ONLY in powdered form?"},
    18: {"stem": "Which of the following geological map symbols (see the figure) represents an antiform?",
         "opts": ["Symbol a)", "Symbol b)", "Symbol c)", "Symbol d)"], "image": "/papers/me/tech3-geology-2019-fold-symbols.png"},
}
KEY = {
    1: ("d", "The lithosphere (crust + uppermost mantle) is on average about 100 km thick (thinner under oceans, thicker under continents)."),
    2: ("a", "The inner core is solid iron-nickel because of the enormous pressure; the outer core is liquid."),
    4: ("a", "Hematite has a specific gravity of about 5.3; corundum about 4.0, kyanite about 3.6 and talc about 2.7."),
    5: ("c", "Dolomite fizzes with cold dilute HCl only when powdered; calcite, limestone and marble fizz readily as pieces."),
    7: ("b", "A translational slide moves along a roughly planar surface; a rotational slide moves on a curved (concave) surface."),
    8: ("c", "Hydrolysis of feldspar to clay minerals (e.g. kaolinite) is chemical weathering."),
    9: ("d", "Slate - phyllite - schist - gneiss - migmatite is the order of increasing grade; phyllite is the lowest of those listed."),
    10: ("b", "The Daling-Shumar Group belongs to the Lesser Himalayan Sequence."),
    11: ("a", "Clay has the highest cohesion; gravel and sand are cohesionless and silt has little cohesion."),
    12: ("b", "Bauxite is the main ore of aluminium; magnetite is an iron ore, chalcopyrite and bornite are copper ores."),
    13: ("d", "A discontinuity dipping out of the slope at less than the slope-face angle 'daylights' in the face, so planar sliding is possible."),
    14: ("c", "Dip 30° towards 290° (WNW): strike is 290 - 90 = 200°/ 020°, i.e. N20°E, dipping 30° to the NW."),
    15: ("d", "Mg3Si4O10(OH)2 is talc."),
    17: ("b", "Rhyolite is a volcanic (extrusive felsic igneous) rock; amphibolite, greenschist and slate are metamorphic."),
    18: ("b", "An antiform's axial trace is shown with arrows pointing outwards, away from the trace (limbs dip away from the axis); inward arrows (a) show a synform."),
    20: ("d", "The Tethys lay between Eurasia (Laurasia) to the north and Africa/ India (Gondwana) to the south."),
    21: ("c", "Clay has the lowest permeability (very fine pores), even though its porosity is high."),
    22: ("b", "Major elements are those above about 1 wt% (10,000 ppm); minor 0.1-1%, trace below 0.1% (1,000 ppm)."),
    23: ("c", "Quartzite (high-purity silica) is the main raw material for ferro-silicon in Bhutan."),
    24: ("b", "Normal faults form under tension (extension), with the hanging wall moving down."),
    25: ("d", "A handheld GPS gives the position; a clinometer measures dip, an inclinometer measures subsurface movement and a piezometer water pressure."),
    26: ("a", "Mine-scale mapping is done at large scales such as 1:1000-1:2000."),
    27: ("b", "Sieve analysis gives the particle (grain) size distribution."),
    28: ("d", "The MCT is the thrust at the base of the Greater Himalayan Sequence: it lies below the GHS and above the LHS."),
    30: ("a", "The hypocentre (focus) is where rupture starts; the epicentre is the point on the surface above it."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The factor of safety (FoS) of a slope in limit-equilibrium analysis is the ratio of",
            ["driving forces to resisting forces", "resisting forces (shear strength) to driving forces (shear stress)", "cohesion to the angle of internal friction", "slope height to slope length"], "b",
            "FoS = resisting/ driving; FoS < 1 means failure is expected, and a higher pore-water pressure lowers it by reducing the resisting strength."),
    new_mcq(2, T, "Which of the following lists igneous rocks in order of INCREASING silica content?",
            ["Rhyolite - andesite - basalt - peridotite", "Peridotite - basalt - andesite - rhyolite", "Basalt - peridotite - rhyolite - andesite", "Andesite - rhyolite - peridotite - basalt"], "b",
            "Ultramafic peridotite (<45% SiO2) - mafic basalt (45-52%) - intermediate andesite (52-63%) - felsic rhyolite (>63%); Fe and Mg fall as silica rises."),
    saq(2, T, "Briefly discuss the tectono-stratigraphy of Bhutan with examples of common rocks found within each formation or group. (5 marks)",
        [("Four zones from south to north separated by major faults: Sub-Himalaya (Siwalik), Lesser Himalaya, Greater Himalaya, Tethyan Himalaya; MFT, MBT, MCT, STD (Kakhtang Thrust within GHS)", 1),
         ("Siwalik Group (Miocene-Pliocene): sandstone, siltstone, shale, conglomerate", 1),
         ("Lesser Himalaya: Daling-Shumar Group (quartzite, phyllite, schist, orthogneiss), Jaishidanda Formation, Baxa Group/ Manas Formation (dolomite, quartzite, phyllite), Diuri/ Gondwana (diamictite, sandstone, coal)", 1.2),
         ("Greater Himalaya: high-grade gneiss, schist, migmatite, quartzite, marble, Miocene leucogranite; Paro Formation (metasediments) at its base/ in the west", 1),
         ("Tethyan Himalaya: low-grade/ unmetamorphosed sediments - limestone, shale, sandstone, quartzite (e.g. Chekha Formation, Tang Chu/ Lingshi outliers)", 0.8)],
        "Bhutan's rocks fall into four east-west tectono-stratigraphic zones, stacked by north-dipping thrusts as India collided with Asia. "
        "Sub-Himalaya (Siwalik Group, Miocene-Pliocene) in the southern foothills, thrust over the plains along the Main Frontal Thrust: soft sandstone, siltstone, shale and conglomerate. "
        "Lesser Himalayan Sequence, above the Main Boundary Thrust: the Daling-Shumar Group (quartzite, phyllite, schist and orthogneiss), the Jaishidanda Formation (schist, quartzite), "
        "the Baxa Group with the Manas Formation (dolomite, quartzite, phyllite - the dolomite of Samtse and Pemagatshel) and the Diuri Formation/ Gondwana rocks (diamictite, sandstone, shale and coal). "
        "Greater Himalayan Sequence, above the Main Central Thrust and covering most of central and northern Bhutan: high-grade paragneiss and orthogneiss, schist, migmatite, quartzite and marble, intruded by Miocene leucogranites; "
        "the Kakhtang Thrust lies within it, and the Paro Formation (schist, quartzite, marble) is a metasedimentary unit at its base in western Bhutan. "
        "Tethyan Himalayan Sequence, above the South Tibetan Detachment in the north and in klippen (e.g. Chekha Formation, Tang Chu and Lingshi areas): low-grade to unmetamorphosed sediments such as limestone, shale, sandstone and quartzite, often with fossils."),
    saq(3, T, "What industrial mineral resources are found in Bhutan and discuss their economic uses? (5 marks)",
        [("Dolomite (Samtse, Pemagatshel, Samdrup Jongkhar): steel/ ferroalloy flux, refractories, glass, fertiliser - main mineral export", 1),
         ("Limestone (Gomtu/ Samtse, Pemagatshel/ Nganglam): cement (Penden, Dungsam), lime, flux", 1),
         ("Gypsum (Khothakpa, Pemagatshel): cement additive (set retarder), plaster, exported to India/ Nepal", 1),
         ("Quartzite (silica): ferro-silicon industries (Pasakha), glass; talc (Samtse): paper, ceramics, cosmetics, paint", 1),
         ("Coal (Samdrup Jongkhar), marble, slate, stone/ sand: fuel for industry, construction; economic role: revenue, royalties, jobs, exports, import substitution, value addition", 1)],
        "Bhutan's main industrial minerals and their uses: "
        "Dolomite, from the Manas Formation in Samtse, Pemagatshel and Samdrup Jongkhar - used as a flux in iron and steel and ferroalloy making, for refractories, glass, fertiliser and magnesium compounds; it is the largest mineral export. "
        "Limestone, from Gomtu/ Samtse and Nganglam/ Pemagatshel - the raw material for cement at Penden and Dungsam cement plants, for lime and as a flux. "
        "Gypsum, from Khothakpa in Pemagatshel - added to cement clinker to control setting, used for plaster and plaster of Paris; much is exported to India and Nepal. "
        "Quartzite (silica) - the main raw material for the ferro-silicon plants of Pasakha, and for glass. Talc, from Samtse - used in paper, paint, ceramics, plastics and cosmetics. "
        "Coal from the Gondwana rocks of Samdrup Jongkhar - fuel for cement and ferroalloy industries; marble and slate - building, flooring and roofing; stone, boulders and sand - construction aggregates, also exported. "
        "Economically these minerals feed domestic industries, earn export revenue and royalties, create jobs in rural southern Bhutan and reduce imports; value addition in Bhutan (rather than raw export) increases their benefit."),
]
C1 = """CASE I
In Bhutan, occurrences of huge dolomite deposits are well known within Manas Formation of Lesser Himalayan Sequence (LHS). The dolomites are one of the important raw materials for iron and steel, ferroalloys, glass, alloy steels, fertilizer industry. The dolomite deposit at Chunaikhola under Phuntshopelri Geog (formerly Pugli), Samtse Dzongkhag is located about 5 km north of Pugli mining town, which was explored in detail by Geological Survey of India (GSI) between 1975 and 1976 is currently being mined by Jigme Mining Corporation Limited (JMCL) under 15 years auction lease term (till 14th May 2020).
In view of the need to reauction the mine in May 2020 to maintain business continuity and reap more socio-economic benefits, the Department of Geology and Mines has planned to undertake detailed exploration of the dolomite deposit at Chunaikhola from 1st November 2019 to 31st January 2020 to prove grade and reserve for re-auctioning.
You are assigned as a principal investigator for this exploration. Write a report outlining detailed exploration. A geological report is a scientific report and therefore its key components in chronological manner are: (1) Introduction, (2) Geological Setting, (3) Materials and Methods, (4) Results and Discussions, (5) Conclusions and Recommendations, and (6) References. Other important components are table of content, acknowledgement, appendices, figures, maps, photos, tables etc.
Information that can be used:
1. Introduction: concise background of the problem and the significance, scope and limits of your work, including previous exploratory works; clear aims and objectives; description of the study area (location, accessibility, topography, drainage, climate, flora and fauna). The study area is within the subtropical zone and is about 500 acres between Pugli stream (west) and Titti stream (east). GSI report key findings: covered 98.84 acres on the scale of 1:2000 and drilled 21 boreholes; reserve 27.47 million metric tons of dolomite (16.72 million metric tons proven and 10.76 million metric tons probable); average grade 2.31% acid insoluble, 0.94% R2O3, 30.05% CaO and 20.49% MgO.
2. Geological setting: Regional geology - study area within Manas Formation (Baxa Group of rocks). Local geology - major rock types from bottom to hanging wall: carbonaceous phyllite (15-60 m thick); massive dolomite (346 m thick); carbonaceous to green phyllite (20-50 m thick). Dolomite: light grey to white and grey to creamy, fine-grained, feebly crystalline, thin to moderate bedded, highly jointed and fractured, massive with minor carbonaceous and dark grey dolomite interbeds; strike NW-SE, strike length 2.06 km, dip 50° to 55°, dip direction NE.
3. Detailed exploration: accurate delineation of an identified deposit; topographical survey and geological mapping in large scale (decide mapping scale and traverse spacing based on the scope of work and area of the site); pitting and trenching (decide numbers and spacing); diamond drilling (decide number and spacing of boreholes); sampling of dolomite outcrops and cores, and geochemical analysis; construction of geological cross-sections; calculation of geological reserve (proven) using the cross-sectional method, taking the specific gravity of dolomite as 2.85; sketch of a geological map containing structural data, rock types, pits, trenches, boreholes, samples or sampling lines and cross-section lines, with all mandatory map elements (legend, title etc.)."""
C2 = """CASE II
Write an essay on the importance of geoscience for society. You may focus on role of geoscience in finding solutions to the challenges in the following areas:
- Geological hazards and land-use development (e.g. civil engineering or infrastructures).
- Management of natural resources (e.g. food resources and food security, energy or hydrocarbon resources, mineral resources, groundwater resources).
- Environmental protection (e.g. ecosystems and biodiversity, climate change, waste disposal)."""
Q += case("geology2019", 1, T, C1, issues=DRAW, items=[
    ("Report section 1: Introduction.", 5,
     [("Background and significance: dolomite demand (steel, ferroalloys, glass, fertiliser); GSI 1975-76 exploration (98.84 acres, 1:2000, 21 boreholes, 27.47 Mt reserve, grade); JMCL lease ends 14 May 2020, re-auction needs proven grade and reserve", 2),
      ("Aims/ objectives and scope/ limits (three-month field season, Nov 2019 - Jan 2020)", 1),
      ("Study area: Chunaikhola, Phuntshopelri Gewog, Samtse, about 5 km north of Pugli; about 500 acres between Pugli (west) and Titti (east) streams; access, topography, drainage, subtropical climate, flora and fauna", 2)],
     "Background: dolomite is a key raw material for iron and steel, ferroalloys, alloy steel, glass and fertiliser industries. The Chunaikhola deposit was explored in detail by GSI in 1975-76: 98.84 acres were mapped at 1:2000 and 21 boreholes drilled, giving a reserve of 27.47 million t (16.72 Mt proven and 10.76 Mt probable) with average CaO 30.05%, MgO 20.49%, acid insolubles 2.31% and R2O3 0.94%. "
     "The mine is operated by Jigme Mining Corporation Limited under a 15-year auction lease that ends on 14 May 2020; to re-auction it, the remaining grade and reserve must be proved again after decades of mining. "
     "Aim: to delineate the remaining deposit, re-establish its grade and proven reserve and recommend terms for re-auction. Scope and limits: three months of field work (1 Nov 2019 - 31 Jan 2020, the dry season) plus laboratory work. "
     "Study area: Chunaikhola, Phuntshopelri Gewog (formerly Pugli), Samtse Dzongkhag, about 5 km north of Pugli mining town by the mine road; about 500 acres between the Pugli stream (west) and Titti stream (east); steep foothill terrain with streams draining south to the plains; subtropical climate with a hot, very wet monsoon; subtropical broadleaf forest with associated wildlife."),
    ("Report section 2: Geological Setting (regional and local geology).", 5,
     [("Regional: Lesser Himalayan Sequence, Baxa Group - Manas Formation (dolomite, quartzite, phyllite), north of the MBT, south Bhutan", 2),
      ("Local: footwall carbonaceous phyllite (15-60 m) - massive dolomite (346 m) - hanging-wall carbonaceous to green phyllite (20-50 m); dolomite description; strike NW-SE, strike length 2.06 km, dip 50-55° NE", 3)],
     "Regional geology: the area lies in the Lesser Himalayan Sequence of southern Bhutan, in the Manas Formation of the Baxa Group (dolomite with quartzite and phyllite), just north of the Main Boundary Thrust which carries the Lesser Himalaya over the Siwaliks. "
     "Local geology, from the footwall up: carbonaceous phyllite (15-60 m), massive dolomite (about 346 m) and carbonaceous to green phyllite (20-50 m) in the hanging wall. "
     "The dolomite is light grey to white and grey to creamy, fine grained, feebly crystalline, thin to moderately bedded, highly jointed and fractured, with minor carbonaceous and dark grey dolomite interbeds. The beds strike NW-SE over a strike length of 2.06 km and dip 50-55° to the NE."),
    ("Report section 3: Materials and Methods (detailed exploration plan).", 10,
     [("Topographic survey (total station/ DGPS) and geological mapping at 1:1000-1:2000 with traverses (e.g. 20-50 m apart) across strike, structural data", 3),
      ("Pits and trenches across strike (e.g. every 50-100 m along the 2.06 km strike) to expose both contacts", 2),
      ("Diamond drilling on section lines (e.g. 100-200 m apart, two or more holes per section, below the lowest mining level), core logging, RQD", 2),
      ("Sampling: channel/ chip samples and half-core at 1-2 m intervals; analysis for CaO, MgO, AI, R2O3, SiO2 with QA/QC; specific gravity", 1.5),
      ("Cross-sections along drill lines; proven reserve by cross-sectional method (area x zone of influence x SG 2.85)", 1.5)],
     "1. Topographic survey of the area with total station/ DGPS to make a 1:1000 (or 1:2000) contour base map, also showing the existing quarry faces, dumps and roads. "
     "2. Geological mapping at the same scale along traverses 20-50 m apart, perpendicular to the NW-SE strike, recording lithology, both phyllite contacts, interbeds, bedding, joints and faults, with GPS positions. "
     "3. Pitting and trenching across the strike every 50-100 m (about 20-40 trenches over 2.06 km) to expose fresh dolomite and the footwall and hanging-wall contacts where they are covered. "
     "4. Diamond core drilling on section lines 100-200 m apart along strike (about 10-20 sections, 2-3 holes each, inclined to cut the NE-dipping dolomite at a good angle) to below the planned mining depth, to confirm thickness, continuity and grade at depth; core logging, recovery and RQD. "
     "5. Sampling: channel or chip samples at 1-2 m intervals across the full width in trenches and outcrops, and half-core samples; chemical analysis for CaO, MgO, acid insolubles, R2O3 and SiO2 at an accredited laboratory, with duplicates, standards and blanks; specific gravity checks. "
     "6. Geological cross-sections along each drill line, and the proven reserve by the cross-sectional method: tonnage on each section = area of dolomite on the section x zone of influence (half the distance to the neighbouring sections on each side) x specific gravity 2.85; the reserve is the sum over all sections, less material already mined."),
    ("Report section 4: Results and Discussions.", 15,
     [("Geological map sketch (title, legend, scale, north arrow, grid; phyllite - dolomite - phyllite bands, strike/ dip symbols, pits, trenches, boreholes, sample lines, section lines) and cross-sections described", 5),
      ("Grade: averages compared with GSI (CaO ~30%, MgO ~20.5%, AI ~2.3%, R2O3 ~0.9%) and with industry specifications (MgO > ~19-20%, low AI)", 4),
      ("Reserve by cross-sectional method with SG 2.85: worked calculation and total proven reserve, compared with GSI 16.72 Mt proven/ 27.47 Mt total less material mined since", 4),
      ("Discussion: jointing/ fracturing, carbonaceous interbeds/ dilution, structure, slope stability, uncertainty", 2)],
     "Geological map (sketch): a 1:1000-1:2000 map with title, legend, scale bar, north arrow and grid, showing the footwall carbonaceous phyllite, a band of massive dolomite about 346 m thick and the hanging-wall phyllite, all striking NW-SE and dipping 50-55° NE, with strike and dip symbols, joints, quarry outlines, pits, trenches, boreholes, sampling lines and section lines A-A', B-B' etc. Cross-sections show the dolomite as a continuous NE-dipping band confirmed by drilling. "
     "Grade: average CaO about 30% and MgO about 20.5%, with acid insolubles about 2.3% and R2O3 about 0.9% (GSI averages; the new assays should be compared with them). Pure dolomite contains 30.4% CaO and 21.7% MgO, so this is good-quality dolomite suitable for steel, ferroalloy and glass use, where MgO above about 19-20% and low acid insolubles are needed. "
     "Reserve: on each section, area x zone of influence x 2.85. Example: a section with 20,000 m² of dolomite above the mining limit and a 100 m zone of influence gives 20,000 x 100 x 2.85 = 5.7 million t; adding all sections and subtracting the tonnage mined by JMCL gives the remaining proven reserve. GSI estimated 16.72 Mt proven and 10.76 Mt probable (27.47 Mt in total; the parts add to 27.48 Mt because of rounding). "
     "Discussion: the strong jointing makes quarrying easy but creates fines; dark carbonaceous interbeds lower the grade and need selective mining; steep 50-55° dips and fractured rock need careful bench and slope design; reserves at depth carry more uncertainty where drill spacing is wider."),
    ("Report section 5: Conclusions and Recommendations.", 10,
     [("Conclusions: continuous, thick, good-grade dolomite over 2.06 km strike, proven remaining reserve and grade established, deposit fit for re-auction", 5),
      ("Recommendations: re-auction with an approved mine plan (benches, slope design, selective mining, grade control), EIA/ EMP (dust, runoff, Pugli and Titti streams, reclamation), further drilling at depth, value addition, community benefits", 5)],
     "Conclusions: Chunaikhola contains a continuous, about 346 m thick band of good-grade dolomite over a 2.06 km strike length; detailed mapping, trenching, drilling and assays have re-established its average grade (CaO about 30%, MgO about 20.5%, low impurities) and its remaining proven reserve, so the deposit can support continued mining and is ready for re-auction. "
     "Recommendations: re-auction the mine with a scientific mine plan (bench height and width, safe slope angles for the NE dip, grade control and selective handling of carbonaceous interbeds); carry out an EIA and environmental management plan to protect the Pugli and Titti streams, control dust and runoff and plan progressive reclamation; drill deeper holes to turn probable reserves into proven ones; encourage value addition in Bhutan; and ensure local jobs and community benefits."),
    ("Report section 6: References.", 5,
     [("Relevant references in one consistent style: GSI 1975-76 Chunaikhola report, Department of Geology and Mines/ JMCL reports, geological maps of Bhutan (Gansser 1983; Long et al. 2011), standards (UNFC, BIS specifications for dolomite)", 5)],
     "A consistent reference list, for example: Geological Survey of India (1976) report on detailed exploration of dolomite at Chunaikhola, Samtse; Gansser, A. (1983) Geology of the Bhutan Himalaya; Long, S. et al. (2011) Geologic map of Bhutan, Journal of Maps; Department of Geology and Mines and JMCL mine reports for Chunaikhola; Bureau of Indian Standards specifications for dolomite; UNFC classification of resources and reserves."),
])
Q += case("geology2019", 2, T, C2, items=[
    ("Write the essay. It should cover: (i) geological hazards and land-use development; (ii) management of natural resources; (iii) environmental protection; with an introduction and a conclusion.", 50,
     [("Introduction: what geoscience is (earth materials, processes, history) and why society depends on it; Bhutan context (young Himalaya, hydropower, minerals)", 5),
      ("(i) Hazards and land use: hazard mapping (landslides, earthquakes, GLOFs, floods), site investigation for roads, dams, tunnels, buildings; seismic zoning/ codes, early warning, land-use planning, Bhutan examples", 15),
      ("(ii) Natural resources: soils and food security, groundwater exploration and protection, mineral exploration and sustainable mining, energy (hydropower geology, coal, hydrocarbons, geothermal), construction materials", 15),
      ("(iii) Environment: protecting ecosystems (mine reclamation, erosion control), climate change (glacier/ GLOF monitoring, past-climate records, carbon storage), waste disposal (landfill siting, groundwater contamination), EIA", 10),
      ("Conclusion and quality of essay: role of geoscientists, policy, public awareness; organisation and clarity", 5)],
     "Introduction: geoscience studies the earth's materials, processes and history. Almost everything society needs - safe ground to build on, water, soil, minerals and energy - and many of the threats it faces come from the earth. Bhutan, in the young and active Himalaya, with hydropower, mining and fragile slopes, depends on geoscience more than most countries.\n"
     "(i) Geological hazards and land-use development: geoscientists map and monitor landslides, earthquakes, glacial lake outburst floods (GLOFs), floods and debris flows, and produce hazard and risk maps that guide where towns, roads and schools should or should not be built. Seismic hazard studies give the seismic zones and design forces used in building codes. Site investigations (mapping, drilling, geophysics, rock and soil testing) are essential for hydropower dams and tunnels, highways, bridges and buildings: they find weak zones, faults and groundwater so that designs are safe and economical, and they help repair landslides such as those on the national highways. Monitoring and early warning systems for glacial lakes and landslides save lives.\n"
     "(ii) Management of natural resources: soil science and geology explain soil formation, fertility and erosion, supporting food security. Hydrogeology locates and protects groundwater and springs, which are drying in parts of Bhutan, and guides recharge measures. Mineral exploration finds and evaluates deposits (dolomite, limestone, gypsum, quartzite, coal) so they can be mined efficiently and sustainably, providing raw materials, jobs and revenue. Energy resources depend on geoscience - geological studies for hydropower sites, coal, oil and gas exploration elsewhere, geothermal energy and the minerals needed for renewable technologies. Construction materials (stone, sand, aggregate) must be found close to projects without damaging rivers.\n"
     "(iii) Environmental protection: geoscience helps reduce the impacts of mining and construction through EIA, slope and drainage design, mine reclamation and erosion control that protect ecosystems and biodiversity. It helps understand climate change through records in rocks, ice and sediments, and by monitoring retreating glaciers and growing glacial lakes; it studies geological carbon storage. It guides safe waste disposal - siting landfills on low-permeability ground away from aquifers, and studying how pollutants move in soil and groundwater - and supports clean-up of contaminated land.\n"
     "Conclusion: geoscience gives society the knowledge to live safely with natural hazards, to use resources wisely and to protect the environment for future generations. For Bhutan it underpins safe infrastructure, hydropower, mineral development and disaster risk reduction, so investment in geological mapping, monitoring, skilled geoscientists and public awareness is an investment in sustainable development and Gross National Happiness."),
])
PATTERN = STANDARD

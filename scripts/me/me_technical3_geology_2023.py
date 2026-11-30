"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2023 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2025 Geology paper (the latest), so it is ADDED to the pattern.
Case II is one 50-mark report (as printed). Case I keeps its six report sections (5/5/10/15/10/5).
Repeat (already in the bank; recorded as a 2023 appearance): MCQ 9 (normal fault).
Replaced by new MCQs (marked new): 16 (Lesser Himalaya: two options defensible), 21 (contact vs unconformity),
22 (stem says 'through the interior' but the most damaging waves are surface waves), 27 (vertical beds cut contours
straight, not necessarily at 90°), 29 (quartz and feldspar - feldspar is usually most abundant).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2023, batch 1"
GROUP_TAG = "geology2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Geology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
{
"n": 1,
"stem": "Who is known as the Father of Geology?",
"opts": [
"Alfred Wegener",
"Charles Lyell",
"James Hutton",
"Nicolas Steno"
]
},
{
"n": 2,
"stem": "The process of mountain building is known as:",
"opts": [
"Weathering",
"Subduction",
"Volcanism",
"Orogenesis"
]
},
{
"n": 3,
"stem": "In the northern hemisphere, morning shadows point to the west direction while shadows right before the sunset point to the east direction. At noon, shadow will point:",
"opts": [
"South",
"North",
"East",
"None of the above"
]
},
{
"n": 4,
"stem": "The type of magma that contains the least silica is:",
"opts": [
"Felsic",
"Intermediate",
"Mafic",
"None of the above"
]
},
{
"n": 5,
"stem": "How many tectonostratigraphic zones are there in Bhutan?",
"opts": [
"Two",
"Three",
"Four",
"Five"
]
},
{
"n": 6,
"stem": "The coal in Bhutan is found in which formation?",
"opts": [
"Phuntsholing formation",
"Manas formation",
"Gondwana formation",
"Siwalik formation"
]
},
{
"n": 7,
"stem": "Which of the following is/are Principle of stratigraphy?",
"opts": [
"Law of superposition",
"Principle of cross cutting relationship",
"Principle of lateral continuity",
"All of the above"
]
},
{
"n": 8,
"stem": "Protolith of orthogneiss is a ___________________.",
"opts": [
"Sedimentary rock",
"Metamorphic rock",
"Igneous rock",
"All of the above"
]
},
{
"n": 9,
"stem": "In the normal fault, the hanging wall",
"opts": [
"moves horizontally relative to the foot wall.",
"moves downwards relative to the foot wall.",
"does not move relative to the foot wall.",
"None of the above"
]
},
{
"n": 10,
"stem": "The process of chemical alteration of minerals due to exposure to water and air is called:",
"opts": [
"Weathering",
"Erosion",
"Volcanism",
"Metamorphism"
]
},
{
"n": 11,
"stem": "Which geological era is known as the \"Age of Reptiles\"?",
"opts": [
"Paleozoic Era",
"Mesozoic Era",
"Cenozoic Era",
"Proterozoic Era"
]
},
{
"n": 12,
"stem": "Which one of the following minerals is the hardest?",
"opts": [
"Calcite",
"Quartz",
"Apatite",
"Talc"
]
},
{
"n": 13,
"stem": "Which geological eon is the most recent one, representing the time since complex life forms appeared?",
"opts": [
"Archean Eon",
"Proterozoic Eon",
"Phanerozoic Eon",
"Hadean Eon"
]
},
{
"n": 14,
"stem": "The process of soil formation is known as:",
"opts": [
"Weathering",
"Erosion",
"Pedogenesis",
"Cementation"
]
},
{
"n": 15,
"stem": "The region where Indian Plate is getting subducted beneath the Eurasian Plate is known as:",
"opts": [
"Main Frontal Thrust",
"South Tibetan Detachment",
"Indus-Tshangpo suture zone",
"Main Central Thrust"
]
},
{
"n": 16,
"stem": "The Lesser Himalayas are composed mainly of:",
"opts": [
"Granite and gneiss",
"Sandstone and shale",
"Limestone and dolomite",
"Basalt and andesite"
]
},
{
"n": 17,
"stem": "The Himalayan Mountain range was formed as a result of the collision between which two tectonic plates?",
"opts": [
"Indo-Australian Plate and Pacific Plate",
"Eurasian Plate and African Plate",
"Indian Plate and Eurasian Plate",
"North American Plate and South American Plate"
]
},
{
"n": 18,
"stem": "The process by which sediments are converted into rock through compaction and cementation is called:",
"opts": [
"Weathering",
"Erosion",
"Lithification",
"Metamorphism"
]
},
{
"n": 19,
"stem": "The Mohs scale is used to measure:",
"opts": [
"Density of minerals",
"Cleavage of minerals",
"Hardness of minerals",
"Lustre of minerals"
]
},
{
"n": 20,
"stem": "The process of magma solidification that occurs beneath the Earth's surface is called:",
"opts": [
"Intrusion",
"Extrusion",
"Erosion",
"Weathering"
]
},
{
"n": 21,
"stem": "The boundary between two rock layers where there is a marked change in lithology is known as:",
"opts": [
"Fault",
"Unconformity",
"Joint",
"Contact"
]
},
{
"n": 22,
"stem": "Which type of seismic wave travels through the Earth's interior and causes the most damage during an earthquake?",
"opts": [
"P-waves",
"S-waves",
"L-waves",
"All of the above"
]
},
{
"n": 23,
"stem": "The process of changing one rock type into another through heat and pressure without melting is called:",
"opts": [
"Metamorphism",
"Weathering",
"Diagenesis",
"Fusion"
]
},
{
"n": 24,
"stem": "The azimuth reading of 330/50 (dip direction and dip amount) is same as:",
"opts": [
"S30°E/50°",
"N30°W/50°",
"S60°E/50°",
"N60°W/50°"
]
},
{
"n": 25,
"stem": "The largest and deepest ocean on Earth is:",
"opts": [
"Indian Ocean",
"Atlantic Ocean",
"Pacific Ocean",
"Arctic Ocean"
]
},
{
"n": 26,
"stem": "The geologic eon that represents the largest span of time in Earth's history is the ___________ Eon.",
"opts": [
"Archean",
"Proterozoic",
"Phanerozoic",
"Hadean"
]
},
{
"n": 27,
"stem": "The contacts of vertical beds of sedimentary rocks will",
"opts": [
"run parallel to contour lines.",
"cut the contour lines with low angle.",
"cut the contour line with 90°.",
"‘V down’ along the depression and ‘V up‘along the ridges."
]
},
{
"n": 28,
"stem": "The point on the Earth's surface directly above the origin of an earthquake is called the:",
"opts": [
"Epicenter",
"Focus",
"Seismic zone",
"Seismometer"
]
},
{
"n": 29,
"stem": "Which mineral is the primary constituent of granite?",
"opts": [
"Quartz",
"Calcite",
"Feldspar",
"Mica"
]
},
{
"n": 30,
"stem": "The layer of the Earth's interior that lies directly beneath the lithosphere is called the:",
"opts": [
"Mantle",
"Asthenosphere",
"Outer core",
"Inner core"
]
}
]"""
FIX = {}
KEY = {
    1: ("c", "James Hutton is called the father of (modern) geology."), 2: ("d", "Orogenesis = mountain building."),
    3: ("b", "North of the tropics the noon sun is in the south, so shadows point north."), 4: ("c", "Mafic magma has the least silica (about 45-52%)."),
    5: ("c", "Four: Siwalik (Sub-Himalaya), Lesser Himalaya, Greater Himalaya and Tethyan Himalaya."), 6: ("c", "Bhutan's coal is in the Gondwana (Diuri) formation of the Lesser Himalaya."),
    7: ("d", "Superposition, cross-cutting relationships and lateral continuity are all stratigraphic principles."), 8: ("c", "Orthogneiss forms from an igneous protolith."),
    10: ("a", "Chemical weathering."), 11: ("b", "The Mesozoic."),
    12: ("b", "Quartz (Mohs 7)."), 13: ("c", "The Phanerozoic Eon (541 Ma to present)."), 14: ("c", "Pedogenesis."), 15: ("c", "The Indus-Tsangpo Suture Zone."),
    17: ("c", "India-Eurasia collision."), 18: ("c", "Lithification."), 19: ("c", "Hardness."), 20: ("a", "Intrusion (plutonic rocks)."),
    23: ("a", "Metamorphism."), 24: ("b", "Dip direction 330° = N30°W, dip 50°."), 25: ("c", "The Pacific."),
    26: ("b", "The Proterozoic (2,500-541 Ma, about 1.96 billion years) is the longest eon."), 28: ("a", "Epicentre."), 30: ("b", "The asthenosphere."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A fault in which the hanging wall moves up relative to the footwall at a low angle (less than about 45°) is a", ["normal fault", "thrust fault", "strike-slip fault", "transform fault"], "b",
            "Low-angle reverse faults are thrusts, formed by compression (e.g. MBT, MCT)."),
    new_mcq(2, T, "A surface of erosion or non-deposition separating younger rocks from older rocks is called", ["a joint", "an unconformity", "a fold axis", "a dyke"], "b",
            "An unconformity represents a gap in the geological record."),
    new_mcq(3, T, "The Richter (local magnitude) scale is", ["linear: magnitude 6 is twice magnitude 3", "logarithmic: each whole number is about ten times larger amplitude", "a measure of damage intensity only", "measured in kilometres"], "b",
            "Each unit increase means ten times the wave amplitude and about 32 times more energy."),
    new_mcq(4, T, "In a geological map, horizontal beds have contacts that", ["run parallel to contour lines", "cut straight across contour lines", "V downstream in valleys", "form circles regardless of topography"], "a",
            "Horizontal contacts follow the contours because they stay at one elevation."),
    new_mcq(5, T, "Granite is an example of a", ["coarse-grained felsic intrusive rock", "fine-grained mafic extrusive rock", "clastic sedimentary rock", "foliated metamorphic rock"], "a",
            "Granite is plutonic, coarse-grained and rich in quartz and feldspar."),
    new_mcq(6, T, "Which mineral fizzes readily with cold dilute hydrochloric acid?", ["Dolomite", "Calcite", "Quartz", "Gypsum"], "b",
            "Calcite reacts with cold dilute HCl; dolomite reacts only when powdered or with warm acid."),
    saq(1, T, "What is the difference between Geological Resource and Geological Reserve? (5 marks)",
        [("Resource: concentration of naturally occurring material in such form, grade and quantity that has reasonable prospects for eventual economic extraction; inferred/ indicated/ measured", 2),
         ("Reserve: economically mineable part of measured/ indicated resource after modifying factors (mining, metallurgy, economic, legal, environmental, social); probable/ proved", 2), ("Classification framework (UNFC/ JORC) and example", 1)],
        "A geological (mineral) resource is a concentration of naturally occurring material in or on the earth's crust of such form, grade and quantity that there are reasonable prospects for eventual economic extraction; it is classed by increasing geological confidence as inferred, indicated and measured. A reserve is the part of a measured or indicated resource that can be mined economically and legally at present, after applying modifying factors - mining method, recovery, processing, market price, legal, environmental and social factors; it is classed as probable or proved. So all reserves are resources, but not all resources are reserves (JORC/UNFC frameworks). Example: a dolomite body may contain a large resource, but only the accessible, good-grade part with a lease and market is a reserve."),
    saq(2, T, "Explain about the Geological Time Scale. (5 marks)",
        [("Definition: system dividing earth's 4.6 billion-year history into eons, eras, periods, epochs based on rock record/ fossils and radiometric dating", 2),
         ("Divisions: Hadean, Archean, Proterozoic (Precambrian), Phanerozoic - Paleozoic, Mesozoic, Cenozoic with key events (life, extinctions)", 2), ("Use: correlation, dating rocks, relative and absolute age", 1)],
        "The geological time scale divides the earth's 4.6-billion-year history into units - eons, eras, periods and epochs - based on major changes in the rock and fossil record, calibrated by radiometric dating. The Precambrian comprises the Hadean, Archean and Proterozoic eons (about 88% of earth history, simple life). The Phanerozoic eon (541 Ma to present) is divided into the Paleozoic (ancient life, ends with the Permian mass extinction), Mesozoic (age of reptiles, ends with the dinosaur extinction at 66 Ma) and Cenozoic (age of mammals, including the Himalayan uplift). Geologists use it to describe the relative and absolute ages of rocks and to correlate events worldwide."),
    saq(3, T, "Explain the concept of plate boundaries and the geological phenomena associated with each type. (5 marks)",
        [("Concept: lithosphere divided into plates; boundaries where they interact", 1), ("Divergent: plates move apart - mid-ocean ridges, rift valleys, basaltic volcanism, shallow earthquakes", 1.3),
         ("Convergent: ocean-ocean/ ocean-continent subduction (trenches, volcanic arcs, deep earthquakes); continent-continent collision (Himalaya: folding, thrusting, crustal thickening)", 1.4), ("Transform: plates slide past - strike-slip faults, shallow earthquakes (San Andreas)", 1.3)],
        "The lithosphere is broken into rigid plates moving over the asthenosphere; their edges are plate boundaries. Divergent boundaries: plates move apart, magma rises - mid-ocean ridges, rift valleys (East Africa), basaltic volcanism and shallow earthquakes. Convergent boundaries: plates move together - oceanic plates subduct forming trenches, volcanic arcs and deep earthquakes (Andes, Japan); where two continents collide, as India and Eurasia, there is intense folding, thrust faulting, crustal thickening, metamorphism and high mountains such as the Himalaya, with frequent earthquakes. Transform boundaries: plates slide past each other along strike-slip faults with shallow earthquakes but little volcanism (San Andreas Fault)."),
    saq(4, T, "Briefly explain the concept of rock deformation and provide examples of different types of folds and faults observed in Bhutan/Himalayas. (5 marks)",
        [("Deformation: change in shape/ volume/ position of rocks under stress; elastic, ductile (folding) and brittle (faulting) behaviour depending on temperature, pressure, strain rate", 2),
         ("Folds: anticlines, synclines, overturned/ recumbent folds, nappes (e.g. folded Lesser Himalayan quartzites, Paro/ Thimphu folds)", 1.5), ("Faults: thrusts - MFT, MBT, MCT, Kakhtang thrust; normal - South Tibetan Detachment; strike-slip/ transverse faults", 1.5)],
        "Rock deformation is the change in shape, volume or position of rocks caused by stress. Rocks deform elastically at first; under high temperature and pressure deep in the crust they deform in a ductile way (folding), while near the surface they break (brittle faulting). In the Himalaya, compression from the India-Eurasia collision produced folds - anticlines, synclines, overturned and recumbent folds and nappes, e.g. folded quartzites and phyllites of the Lesser Himalaya and the Shumar/Daling sequences - and faults: major thrust faults such as the Main Frontal Thrust (Siwaliks over the plains), Main Boundary Thrust, Main Central Thrust and the Kakhtang Thrust in Bhutan; the South Tibetan Detachment, a normal fault, at the top of the Greater Himalaya; and transverse strike-slip faults."),
]
C1 = """CASE I
Bhutan has a huge deposit of dolomite across the country dominantly within the Manas Formation of Lesser Himalayan Sequence (LHS). The dolomites are one of the important raw materials for iron and steel, ferroalloys, glass, alloy steels, fertilizer and cement industry. One such dolomite deposit is located at Sunargaon under Phuntshopelri Gewog, Samtse Dzongkhag and it is located 8 km from Gomtu town and about 3 km from Pugli town. The occurrence of dolomite at Sunargaon is first identified by Geological Survey of India (GSI) during the regional mapping of Dolomite in 1965. Given the demand of dolomite from the industries in India, the Department of Geology and Mines plans to undertake detailed exploration of dolomite at Sunargaon. For this exploration you are assigned as the Exploration Geologist. Write a geological report for the detailed exploration carried out. The report must be written based on detailed geological map, cross-sections, chemical assay.
Information that can be used: the study area falls within the subtropical zone, about 145 acres, between Sukti stream (west) and Pugli stream (east); mapping scale 1:2000; geological reserve 20.7 million metric tons; average grade CaO 30.09%, MgO 20.71%, AI (acid insoluble) 1.15%, R2O3 1.50%. Regional geology: Manas Formation (Baxa Group). Local geology, lower to upper: dull white quartzite (15-50 m), dolomite (350 m), carbonaceous phyllite (20-30 m). Dolomite: light grey to white and grey to creamy, fine grained, feebly crystalline, thin to moderate bedded, highly jointed and fractured, massive with minor carbonaceous and dark grey dolomite interbeds. Strike NW-SE, strike length 1.5 km, dip 45-50° towards NE. Detailed exploration: accurate delineation of the deposit; large-scale topographic survey and geological mapping (decide scale and traverse spacing); pitting and trenching and diamond drilling (decide numbers and spacing); sampling and geochemical analysis; geological cross-sections; proven reserve by the cross-sectional method (specific gravity of dolomite 2.7); sketch geological map with structural data, rock types, pits, trenches, boreholes, sample lines, section lines, legend and title."""
C2 = """CASE II
Bhutan, much like the rest of the Indian subcontinent, was influenced by the Earth's tectonic forces. The country's formation can be attributed to the collision between the Indian and Asian tectonic plates that occurred millions of years ago. The geological landscape of Bhutan is characterized by the thickening of the Earth's crust and the folding and thrusting of metamorphic, metasedimentary, and sedimentary rocks. This type of geological setting exemplifies a continental-continental convergent plate boundary. As a result, Bhutan possesses valuable geological resources, including rocks and minerals, which play a crucial role in the country's industrialization and infrastructural development."""
Q += case("geology2023", 1, T, C1, issues=DRAW, items=[
    ("Report section 1: Introduction.", 5,
     [("Background and significance (dolomite demand for steel, ferroalloy, cement industries; GSI 1965 discovery)", 2), ("Aim/ objectives; study area: location, access (8 km from Gomtu, 3 km from Pugli), 145 acres, topography, drainage (Sukti and Pugli streams), subtropical climate, flora/ fauna", 3)],
     "Background: dolomite is a key raw material for iron and steel, ferroalloys, glass, fertiliser and cement, with strong demand from Indian industries; the Sunargaon occurrence was first identified by GSI in 1965. Aim: detailed exploration to delineate the deposit, establish its grade and proven reserve and recommend it for mining. Study area: Sunargaon, Phuntshopelri Gewog, Samtse, 8 km from Gomtu and 3 km from Pugli by road; about 145 acres between the Sukti stream (west) and Pugli stream (east); hilly southern foothill terrain with streams draining south; subtropical climate with heavy monsoon rain; subtropical broadleaf forest with associated wildlife."),
    ("Report section 2: Regional Geology (with local geology).", 5,
     [("Regional: Lesser Himalayan Sequence, Baxa Group - Manas Formation (dolomite, quartzite, phyllite), bounded by MBT to the south; tectonic setting", 2.5), ("Local: quartzite - dolomite (350 m) - carbonaceous phyllite succession, dolomite description, strike NW-SE, dip 45-50° NE, strike length 1.5 km", 2.5)],
     "Regional geology: the area lies in the Lesser Himalayan Sequence of southern Bhutan, in the Manas Formation of the Baxa Group - a sequence of dolomite, quartzite and phyllite - just north of the Main Boundary Thrust that separates it from the Siwaliks. Local geology from bottom to top: dull white quartzite (15-50 m), dolomite (about 350 m) and carbonaceous phyllite (20-30 m). The dolomite is light grey to white and creamy, fine grained, feebly crystalline, thin to moderately bedded, highly jointed and fractured, with minor carbonaceous and dark grey dolomite interbeds. The beds strike NW-SE for about 1.5 km and dip 45-50° towards the NE."),
    ("Report section 3: Material and Methods.", 10,
     [("Topographic survey (total station/ DGPS) and geological mapping at 1:2000 with traverses (e.g. 25-50 m spacing) across strike; structural measurements", 3), ("Pits and trenches across strike (e.g. 50-100 m spacing) to expose contacts; diamond drilling on section lines (e.g. 100-200 m grid, depth below planned pit)", 3),
      ("Sampling: channel/ chip samples at regular intervals, core sampling; chemical analysis (CaO, MgO, AI, R2O3, SiO2) at accredited lab; QA/QC", 2), ("Cross-sections along drill lines; reserve by cross-sectional method (area × influence distance × SG 2.7)", 2)],
     "1. Topographic survey of the 145-acre area with total station/DGPS to prepare a 1:2000 contour base map. 2. Geological mapping at 1:2000 along traverses about 25-50 m apart, perpendicular to strike, recording lithology, contacts, bedding, joints and faults. 3. Pitting and trenching across the strike every 50-100 m to expose fresh rock and the quartzite/dolomite/phyllite contacts. 4. Diamond core drilling on section lines (e.g. 100-200 m apart along strike) to depths below the planned mining level, to confirm thickness, continuity and grade at depth. 5. Sampling: channel or chip samples at 1-2 m intervals in trenches and outcrops, and core samples; analysis for CaO, MgO, acid insolubles, R2O3, SiO2 at an accredited laboratory with duplicates and standards. 6. Construction of geological cross-sections along drill lines and calculation of the proven reserve by the cross-sectional method: tonnage = area of dolomite on each section × half the distance to neighbouring sections (zone of influence) × specific gravity 2.7."),
    ("Report section 4: Results and Discussions.", 15,
     [("Geological map and cross-sections described (sketch: map with legend, title, scale, north, structural data, pits/ trenches/ boreholes, section lines)", 5), ("Grade: CaO 30.09%, MgO 20.71%, AI 1.15%, R2O3 1.50% - compares with industrial specifications (steel/ ferroalloy grade MgO > 19-20%, low AI)", 4),
      ("Reserve: 20.7 million t proven by cross-sectional method, worked example of calculation", 4), ("Discussion: jointing/ fracturing (good for quarrying but fines), interbeds/ dilution, structural control, overburden", 2)],
     "Geological map (sketch): 1:2000 map with title, legend, scale, north arrow and coordinates, showing the quartzite at the base, a 350 m band of dolomite and carbonaceous phyllite at the top, all striking NW-SE and dipping 45-50° NE, with strike and dip symbols, joints, pits, trenches, boreholes, sample lines and section lines A-A', B-B' etc. Cross-sections show the dolomite as a continuous NE-dipping band confirmed by drilling. Grade: average CaO 30.09%, MgO 20.71%, acid insolubles 1.15% and R2O3 1.50% - close to theoretical dolomite (CaO 30.4%, MgO 21.7%), with low impurities, so it meets specifications for steel-melting shop/ferroalloy and refractory grades (MgO above about 19-20%, AI low). Reserve: by the cross-sectional method, e.g. a section with 10,000 m² of dolomite and a 100 m zone of influence gives 10,000 × 100 × 2.7 = 2.7 million t; summing all sections gives a proven geological reserve of about 20.7 million t. Discussion: the strong jointing eases quarrying but produces fines; dark carbonaceous interbeds may need selective mining; overburden is thin; slope stability and drainage need care."),
    ("Report section 5: Conclusions and Recommendations.", 10,
     [("Conclusions: high-grade dolomite, 20.7 Mt proven, continuous along 1.5 km strike, suitable for industries", 5), ("Recommendations: grant lease/ mine plan with benches, selective mining of interbeds, EIA and environmental management (dust, drainage, Sukti/ Pugli streams, reclamation), further drilling at depth, value addition, community benefits", 5)],
     "Conclusions: Sunargaon contains a continuous, 350 m thick, high-grade dolomite band over a 1.5 km strike length with a proven geological reserve of about 20.7 million tonnes averaging CaO 30.09% and MgO 20.71% with low impurities, suitable for steel, ferroalloy, glass and fertiliser industries. Recommendations: allot the deposit for mining with a scientific mine plan (benches, slope design, selective handling of carbonaceous interbeds); carry out an EIA and EMP to protect the Sukti and Pugli streams, control dust and runoff and plan progressive reclamation; further deep drilling to upgrade inferred resources; consider value addition in Bhutan rather than raw export; and ensure local employment and community benefits."),
    ("Report section 6: Reference.", 5,
     [("Relevant references in a consistent style: GSI 1965 report, Department of Geology and Mines reports, geological maps of Bhutan (e.g. Long et al. 2011, Gansser 1983), standards (UNFC/ IS specifications)", 5)],
     "A consistent reference list, for example: Geological Survey of India (1965) report on regional mapping of dolomite, Samtse; Gansser, A. (1983) Geology of the Bhutan Himalaya; Long, S. et al. (2011) Geologic map of Bhutan, Journal of Maps; Department of Geology and Mines reports on Samtse dolomite deposits; Bureau of Indian Standards specifications for dolomite; UNFC (2009) classification of resources and reserves."),
])
Q += case("geology2023", 2, T, C2, issues=DRAW, items=[
    ("Write a report on geological setting and mineral resources of Bhutan. The report should include, but not limited to, the following: (i) Orogenesis of Bhutan Himalaya - you may write down the continental drifting event since split of Gondwana till present. (ii) Sketch of Bhutan map showing geological setting - four major tectonostratigraphic zones, Paro Formation and major structures. (iii) Description of the geological setting from south to north, with rock types and relative age of each tectonostratigraphic zone. (iv) Sketch of Bhutan map showing mineral resources distribution. (v) Description of non-metallic and metallic mineral resources of Bhutan: names of major deposits and construction materials, their locations (zone, dzongkhag or region), currently mined deposits, and major uses.", 50,
     [("(i) Orogenesis: Gondwana break-up (~130 Ma), India drifts north, Neo-Tethys closes by subduction, collision ~50-55 Ma, crustal thickening, thrust sequence MCT-MBT-MFT, uplift continuing", 10),
      ("(ii) Geological map sketch: Siwaliks, Lesser Himalaya, Greater Himalaya, Tethyan zones; Paro Formation; MFT, MBT, MCT, Kakhtang Thrust, STD; legend, title", 8),
      ("(iii) South to north: Siwalik (Miocene-Pliocene sandstone, shale, conglomerate); Lesser Himalaya (Proterozoic-Paleozoic quartzite, phyllite, dolomite, Gondwana, Baxa, Daling-Shumar); Greater Himalaya (Proterozoic gneiss, schist, migmatite, Miocene leucogranite); Tethyan (Paleozoic-Mesozoic sediments, e.g. Chekha Fm)", 12),
      ("(iv) Mineral distribution map sketch", 5), ("(v) Non-metallic: dolomite (Samtse, Pemagatshel), limestone (Samtse, Pemagatshel, Gomtu - cement), gypsum (Pemagatshel), quartzite (ferrosilicon), talc, coal (Samdrup Jongkhar), marble, slate, stone/ sand/ boulders; metallic: iron ore, copper, lead-zinc, tungsten, gold (minor); uses", 15)],
     "(i) Orogenesis: about 130 million years ago India separated from Gondwana and drifted rapidly northwards; the Neo-Tethys ocean between India and Asia was consumed by subduction beneath Asia (Indus-Tsangpo suture). India collided with Eurasia about 50-55 million years ago; continued convergence thickened the crust and stacked rock slices southwards along thrusts - first the Main Central Thrust (about 20-25 Ma), then the Main Boundary Thrust and finally the Main Frontal Thrust - while the South Tibetan Detachment allowed the Greater Himalaya to be extruded. Convergence (about 4-5 cm/year) continues, raising the mountains and causing earthquakes.\n(ii) Sketch map: four east-west belts - Siwaliks along the southern border, Lesser Himalaya, Greater Himalaya across most of central Bhutan, and Tethyan Himalayan sediments in the north and in klippen (e.g. the Paro Formation near Paro and the Tang Chu/Chekha outliers) - with the MFT, MBT, MCT, Kakhtang Thrust and STD marked, plus legend, scale and title.\n(iii) South to north: Siwalik Group (Miocene-Pliocene) - sandstone, siltstone, shale and conglomerate; Lesser Himalaya (Proterozoic to Paleozoic, with Permian Gondwana rocks) - quartzite, phyllite, schist, dolomite and limestone (Baxa Group, Daling-Shumar Group, Jaishidanda Formation), coal-bearing Gondwana beds; Greater Himalaya (Proterozoic protoliths metamorphosed in the Miocene) - high-grade gneisses, schists, migmatites, intruded by Miocene leucogranites; Tethyan Himalaya (Paleozoic-Mesozoic) - low-grade sedimentary rocks (limestone, shale, quartzite) such as the Chekha Formation; the Paro Formation is a metasedimentary unit (schist, marble, quartzite) within the Greater Himalaya.\n(iv) Sketch of mineral distribution: dolomite and limestone belts in Samtse and Pemagatshel, gypsum in Pemagatshel, coal in Samdrup Jongkhar, quartzite near Phuentsholing, talc in Samtse/Gomtu, marble and slate in central Bhutan, stone and sand quarries along rivers.\n(v) Non-metallic: dolomite (Samtse, Pemagatshel, Samdrup Jongkhar - steel, ferroalloys, glass; mined and exported); limestone (Gomtu, Pemagatshel/Nganglam, Samtse - cement at Penden and Dungsam); gypsum (Khothakpa, Pemagatshel - cement, plaster); quartzite (Phuentsholing/Chukha - ferrosilicon); talc (Samtse - cosmetics, paper); coal (Samdrup Jongkhar - small mines for industry); marble and slate (Thimphu, Paro, Haa - construction, roofing); construction stone, boulders, gravel and sand (rivers across the country). Metallic: small occurrences of iron ore, copper, lead-zinc (Gongkhola), tungsten and gold, not currently mined commercially."),
])
PATTERN = STANDARD

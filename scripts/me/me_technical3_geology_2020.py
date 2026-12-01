"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2020 - real paper (examination held 27 February
2021; PDF sent by the founder).
Standard pattern, same as the 2025 Geology paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short answers
x 5, two case options x 50. No re-layout needed: Part II is 4 x 5 as printed (no part marks printed - marks split in the
key points); each case is one 50-mark report question (as printed: the paper gives the report headings but no marks per
heading, so the marks are split in the key points).
Figure: MCQ 15 (four contour-and-bed sketches, options a-d) cropped from the paper:
public/papers/me/tech3-geology-2020-contour-beds.png; options re-written as "Figure a)" to "Figure d)".
Fixed: MCQ 12 non-standard hyphen in "trough-shaped".
Repeats: none (checked against the live Geology bank). Similar but kept (different question): MCQ 11 (not a sedimentary
rock - the live item with the same idea is a Claude-written new MCQ with different options), MCQ 15 (the live item on
horizontal beds is a new text MCQ; this is the real figure question), MCQ 20 (where the STDS lies; the live 2021 item asks
what kind of fault it is), MCQ 24 (mountain pass with graphite; the live 2021 item asks the formation), SAQ 1 (plate
tectonics and Himalayan geology; live items ask about plate boundaries or orogeny), SAQ 4 (landslide classification and
remedies; the live 2021 case is a landslide essay with different parts), Case II (regional mapping report; the live 2025
case is base-metal mapping).
Replaced by new MCQs (marked new): 1 ("relatively low silica" - basic and ultrabasic both defensible), 8 (main scarp - it
is the visible part of the surface of rupture at the crown, so two options defensible), 10 (lowest cohesion - silty
gravels and silty sands both non-plastic, no single answer), 17 (dzongkhag with tungsten), 18 (formation with elevated
rare earths), 19 (main rock of the Manas Formation - quartzite and dolostone both reported), 21 (GSI deposit at Chakula),
22 (metal explored at Gongkhola) - Bhutan facts not confirmed; 26 (discontinuity not common in Bhutan - flawed, all four
occur), 28 (current mineral policy), 29 (governing Act) and 30 (latest geological map) - time-dependent, the law and
policy have changed since 2020.
For an expert: SAQ 2 (Lesser Himalayan units, ages and rock types follow Long et al. 2011 in general terms), SAQ 3
(metallic minerals - described without reserve figures, which could not be confirmed), Case I reserve figures and Case II
Paro Formation description (tectonic position debated) are illustrative/ general and labelled as such.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2020, batch 1"
GROUP_TAG = "geo2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Geology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
 {
  "n": 1,
  "stem": "An igneous rock that has a relatively low silica content is called",
  "opts": [
   "Ultrabasic rock",
   "Basic rock",
   "Acidic rock",
   "Intermediate rock"
  ]
 },
 {
  "n": 2,
  "stem": "A condition of gravitational balance (similar to floating) in which a mass of lighter crustal rocks are buoyantly supported from below by denser mantle rocks is known as",
  "opts": [
   "Plate Tectonics",
   "Orogeny",
   "Isograd",
   "Isostasy"
  ]
 },
 {
  "n": 3,
  "stem": "Which one of the following elements does not occur as major oxides element in a rock?",
  "opts": [
   "Al",
   "La",
   "Fe",
   "Mn"
  ]
 },
 {
  "n": 4,
  "stem": "Which of the following mineral is an ore of rare earth elements?",
  "opts": [
   "Goethite",
   "Wolframite",
   "Monazite",
   "Sphalerite"
  ]
 },
 {
  "n": 5,
  "stem": "Amphibolite is a",
  "opts": [
   "Metamorphic rock",
   "Igneous rock",
   "Sedimentary rock",
   "Mafic mineral"
  ]
 },
 {
  "n": 6,
  "stem": "What is the streak of pyrite?",
  "opts": [
   "Yellow",
   "Brass",
   "Greenish Black",
   "Reddish Brown"
  ]
 },
 {
  "n": 7,
  "stem": "A soil creep is classified under which one of the following type of movement?",
  "opts": [
   "Fall",
   "Slump",
   "Topple",
   "Slope Deformation"
  ]
 },
 {
  "n": 8,
  "stem": "Main Scarp of landslide is a feature seen at",
  "opts": [
   "Toe",
   "Crown",
   "Surface of Rupture",
   "Main Body"
  ]
 },
 {
  "n": 9,
  "stem": "Which of the following measure is most effective for eliminating rockfall problems?",
  "opts": [
   "Retaining Wall",
   "Drainage",
   "Installing Wire Mesh",
   "Rip-Rap at the slope toe"
  ]
 },
 {
  "n": 10,
  "stem": "Which of the following geomaterials has the lowest cohesion?",
  "opts": [
   "Silty Gravels",
   "Silty Sands",
   "Clayey Sands",
   "Clayey Gravels"
  ]
 },
 {
  "n": 11,
  "stem": "Which of the following rock is NOT a sedimentary rock?",
  "opts": [
   "Limestone",
   "Shale",
   "Sandstone",
   "Slate"
  ]
 },
 {
  "n": 12,
  "stem": "A trough-shaped fold with youngest strata in the center is known as",
  "opts": [
   "Syncline",
   "Anticline",
   "Synform",
   "Antiform"
  ]
 },
 {
  "n": 13,
  "stem": "A preexisting rock that has been incorporated into magma without melting. When the magma crystallizes, the preexisting rock fragment is known as a",
  "opts": [
   "Phenocryst",
   "Porphyry",
   "Xenolith",
   "Xenoblast"
  ]
 },
 {
  "n": 14,
  "stem": "The name of the Geological tool used for strike and dip measurement is",
  "opts": [
   "Inclinometer",
   "Brunton Compass",
   "Piezometer",
   "Total Station"
  ]
 },
 {
  "n": 15,
  "stem": "The following figures represent relationship between topography (contours lines) and stratigraphic bed (filled polygon). Which of the following figure represent a horizontal bed?",
  "opts": [
   "Figure a)",
   "Figure b)",
   "Figure c)",
   "Figure d)"
  ]
 },
 {
  "n": 16,
  "stem": "In Bhutan, sandstones are commonly found in",
  "opts": [
   "TH Zone",
   "GHS",
   "LHS",
   "Sub-Himalaya"
  ]
 },
 {
  "n": 17,
  "stem": "Which dzongkhag is known for tungsten deposit?",
  "opts": [
   "Sarpang Dzongkhag",
   "Samtse Dzongkhag",
   "Samdrup Jongkhar Dzongkhag",
   "Wangdue Phodrang Dzongkhag"
  ]
 },
 {
  "n": 18,
  "stem": "Which Formation/Group in Bhutan is known to host elevated rare earth elements?",
  "opts": [
   "Chekha Formation",
   "Shumar-Daling Group",
   "Siwalik Group",
   "Naspe Formation"
  ]
 },
 {
  "n": 19,
  "stem": "Which of the following rock type is a major rock type of Manas Formation?",
  "opts": [
   "Quartzite",
   "Marble",
   "Schist",
   "Dolostone"
  ]
 },
 {
  "n": 20,
  "stem": "South Tibetan Detachment System (STDS) is a fault that lies between",
  "opts": [
   "GHS and Tethys Sedimentary Zone",
   "LHS and Tethys Sedimentary Zone",
   "GHS and LHS",
   "LHS and Sub-Himalaya"
  ]
 },
 {
  "n": 21,
  "stem": "Which ore deposit was explored by Geological Survey of India (GSI) at Chakula under Genekha Geog, Thimphu Dzongkhag?",
  "opts": [
   "Iron Ore",
   "Galena-Sphalerite",
   "Chalcopyrite",
   "Scheelite"
  ]
 },
 {
  "n": 22,
  "stem": "Metal that was explored in Gongkhola under Trongsa Dzongkhag by Geological Survey of India (GSI) is",
  "opts": [
   "Tungsten",
   "Lead-zinc",
   "Iron",
   "Copper"
  ]
 },
 {
  "n": 23,
  "stem": "What CaO and MgO contents of limestone are required for cement manufacturing?",
  "opts": [
   "CaO 42 to 45% and MgO 5% (maximum)",
   "CaO 42 to 45% and MgO 10% (maximum)",
   "CaO 35 to 40% and MgO 5% (maximum)",
   "CaO 35 to 40% and MgO 10% (maximum)"
  ]
 },
 {
  "n": 24,
  "stem": "Which mountain pass in Bhutan is known for graphite deposit?",
  "opts": [
   "Yotong La",
   "Pele La",
   "Chele La",
   "Dochu La"
  ]
 },
 {
  "n": 25,
  "stem": "Which among the following rock type is a source for the best quality stone aggregates?",
  "opts": [
   "Quartzite",
   "Schist",
   "Sandstone",
   "Marble"
  ]
 },
 {
  "n": 26,
  "stem": "Which geological discontinuity is NOT commonly seen in Bhutan?",
  "opts": [
   "Bedding Planes",
   "Foliation",
   "Joints",
   "Unconformity"
  ]
 },
 {
  "n": 27,
  "stem": "When was “Geology of the Bhutan Himalaya by Augusto Gansser” published?",
  "opts": [
   "1963",
   "1973",
   "1983",
   "1985"
  ]
 },
 {
  "n": 28,
  "stem": "The Current Policy for mineral development in Bhutan is",
  "opts": [
   "Mineral Development Policy 2011",
   "Mineral Development Policy 2013",
   "Mineral Development Policy 2015",
   "Mineral Development Policy 2017"
  ]
 },
 {
  "n": 29,
  "stem": "Act that governs the management of geoscientific and mining activities in Bhutan is",
  "opts": [
   "Mines Act of Bhutan 1995",
   "Mines and Minerals Management Act of the Kingdom of Bhutan 1995",
   "Geoscience and Mines Act of Bhutan 1995",
   "Mines and Minerals Act of the Kingdom of Bhutan 2020"
  ]
 },
 {
  "n": 30,
  "stem": "Which principal author published the latest Geological map of Bhutan?",
  "opts": [
   "Augusto Gansser",
   "O.N. Bhargava",
   "Sean Long",
   "Djordje Grujic"
  ]
 }
]"""

KEY = {
    2: ("d", "Isostasy is the gravitational balance in which lighter crust 'floats' on the denser mantle."),
    3: ("b", "Lanthanum is a rare earth (trace) element; Al, Fe and Mn are reported as major/ minor oxides (Al2O3, Fe2O3, MnO)."),
    4: ("c", "Monazite ((Ce,La,Nd,Th)PO4) is a principal ore of rare earth elements; goethite is iron, wolframite tungsten and sphalerite zinc."),
    5: ("a", "Amphibolite is a metamorphic rock made mainly of hornblende and plagioclase, usually from basalt or gabbro."),
    6: ("c", "Pyrite is brassy yellow but its streak is greenish black to brownish black."),
    7: ("d", "Creep is very slow, continuous movement and is classed as slope deformation (Hungr et al. 2014), not a fall, slump or topple."),
    9: ("c", "Wire mesh (drapery) holds or guides falling blocks on the rock face; retaining walls and toe rip-rap deal with slides and river erosion."),
    11: ("d", "Slate is a low-grade metamorphic rock formed from shale; limestone, shale and sandstone are sedimentary."),
    12: ("a", "A syncline is a trough-shaped fold with the youngest beds in the core; 'synform' describes the shape only, without age."),
    13: ("c", "A xenolith is a fragment of older country rock enclosed in an igneous rock."),
    14: ("b", "The Brunton (or Silva/ Freiberg) compass-clinometer measures strike, dip and dip direction."),
    15: ("a", "Contacts of a horizontal bed stay at one elevation, so they run parallel to the contour lines (figure a); a vertical bed cuts straight across the contours (figure b)."),
    16: ("d", "The Sub-Himalaya (Siwalik Group) in southern Bhutan consists mainly of sandstone with siltstone, mudstone and conglomerate."),
    20: ("a", "The South Tibetan Detachment System separates the Greater Himalayan Sequence (below) from the Tethyan Himalayan (Tethys sedimentary) zone (above)."),
    23: ("a", "Cement-grade limestone needs high CaO (about 42-45% or more) and low MgO (about 5% at most), since excess MgO causes unsound cement."),
    24: ("c", "Graphite (graphite schist) occurs around Chele La, e.g. the Khepchishi hill area, Haa (Paro Formation)."),
    25: ("a", "Quartzite is hard, dense, strong and resistant to abrasion and weathering - a good aggregate; schist splits, sandstone is often weak and marble is soft."),
    27: ("c", "Augusto Gansser's 'Geology of the Bhutan Himalaya' was published in 1983 (Birkhauser, Basel)."),
}
FIX = {15: {"image": "/papers/me/tech3-geology-2020-contour-beds.png"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX) + [
    new_mcq(1, T, "An igneous rock with less than about 45% SiO2 is classified as", ["Acidic", "Intermediate", "Basic", "Ultrabasic"], "d",
            "Silica classes: acidic > 63-66%, intermediate 52-63%, basic 45-52%, ultrabasic < 45% SiO2 (e.g. peridotite, dunite)."),
    new_mcq(2, T, "In landslide nomenclature, the lower, usually curved margin of the displaced material, most distant from the main scarp, is the", ["Crown", "Toe", "Flank", "Head"], "b",
            "The toe is the lowest margin of the displaced mass; the crown is the undisturbed ground just above the main scarp."),
    new_mcq(3, T, "In the Unified Soil Classification System (USCS), the symbol GW stands for", ["Well-graded gravel", "Gravel with water", "Gravelly silt", "Poorly graded gravel"], "a",
            "G = gravel and W = well graded; GP is poorly graded gravel, GM silty gravel and GC clayey gravel."),
    new_mcq(4, T, "Hematite and magnetite are ores of", ["Aluminium", "Iron", "Manganese", "Chromium"], "b",
            "Hematite (Fe2O3) and magnetite (Fe3O4) are the main iron ores; bauxite is aluminium, pyrolusite manganese and chromite chromium."),
    new_mcq(5, T, "Rare earth elements are most strongly enriched in which igneous rock type?", ["Carbonatite", "Dunite", "Basalt", "Rhyolite"], "a",
            "Carbonatites and related alkaline rocks host most of the world's REE deposits (e.g. Bayan Obo, Mountain Pass)."),
    new_mcq(6, T, "A clastic sedimentary rock made of rounded, gravel-sized clasts in a finer matrix is called", ["Breccia", "Conglomerate", "Siltstone", "Chert"], "b",
            "Conglomerate has rounded clasts (transported); breccia has angular clasts; siltstone is fine grained and chert is chemical."),
    new_mcq(7, T, "Which mineral is the principal ore of zinc?", ["Galena", "Sphalerite", "Cinnabar", "Chalcopyrite"], "b",
            "Sphalerite (ZnS) is the main zinc ore; galena is lead, cinnabar mercury and chalcopyrite copper."),
    new_mcq(8, T, "Malachite and azurite are secondary (oxidised) minerals of", ["Lead", "Zinc", "Copper", "Iron"], "c",
            "Malachite and azurite are copper carbonates formed by weathering of copper sulphides; their green and blue colours guide prospectors."),
    new_mcq(9, T, "An unconformity in which younger sedimentary beds rest on eroded igneous or metamorphic rocks is a", ["Disconformity", "Angular unconformity", "Nonconformity", "Paraconformity"], "c",
            "A nonconformity separates sedimentary rocks above from older crystalline (igneous or metamorphic) rocks below."),
    new_mcq(10, T, "The main purpose of reclamation of a mined-out area is to", ["leave the pit open for future use", "return the land to a safe, stable and productive use", "increase the royalty paid to the state", "store mine waste on the slopes"], "b",
            "Reclamation (stabilising slopes, backfilling, topsoil and planting, drainage) restores the land to a safe, stable and useful condition."),
    new_mcq(11, T, "An Environmental Impact Assessment (EIA) for a new mine is carried out", ["after the mine is closed", "before the project is approved, to predict impacts and plan mitigation", "only if an accident happens", "only for underground mines"], "b",
            "EIA is done at the planning stage, before approval, to identify impacts and set mitigation and monitoring measures."),
    new_mcq(12, T, "On a geological map, a strike line with a short tick and a number (e.g. 35) shows", ["the strike and dip of a bed", "the trend of a fold axis only", "the elevation of the point", "the location of a borehole"], "a",
            "The long line is the strike, the tick points in the dip direction and the number is the dip angle."),
    saq(1, T, "Briefly discuss Plate Tectonics and Geology of the Himalaya. (5 marks)",
        [("Plate tectonics: rigid lithospheric plates moving over the asthenosphere, driven by mantle convection, slab pull and ridge push; divergent, convergent and transform boundaries", 1.5),
         ("Formation of the Himalaya: northward drift of the Indian plate, closure of the Tethys Ocean, India-Asia collision about 50-55 Ma, continued convergence (~4-5 cm/yr), crustal thickening, uplift and earthquakes", 1.5),
         ("Geology/ zones of the Himalaya from south to north: Sub-Himalaya (Siwaliks) - MFT/ MBT; Lesser Himalaya - MCT; Greater Himalaya (high-grade gneiss, migmatite, leucogranite) - STD; Tethyan Himalaya (fossiliferous sediments); Indus-Tsangpo suture zone", 2)],
        "Plate tectonics: the lithosphere is broken into rigid plates that move over the weak asthenosphere, driven by mantle convection, slab pull and ridge push. Plates meet at divergent boundaries (spreading ridges), convergent boundaries (subduction or continental collision) and transform boundaries; most earthquakes, volcanoes and mountain belts lie along these boundaries.\nThe Himalaya is the classic example of continent-continent collision. After breaking away from Gondwana, the Indian plate moved rapidly northwards and the Tethys Ocean between India and Asia was subducted beneath Asia. India collided with Asia about 50-55 million years ago; because continental crust is too buoyant to subduct, the crust was folded, thrust and thickened, raising the Himalaya and the Tibetan Plateau. Convergence continues at about 4-5 cm per year, so the Himalaya is still rising and seismically active.\nGeology: from south to north the Himalaya is divided into tectonostratigraphic zones separated by major north-dipping faults: the Sub-Himalaya (Siwalik molasse - sandstone, mudstone, conglomerate) thrust over the foreland along the Main Frontal Thrust; the Lesser Himalaya (low-grade Proterozoic metasediments - quartzite, phyllite, schist, dolomite) above the Main Boundary Thrust; the Greater Himalaya (high-grade gneiss, schist, migmatite and Miocene leucogranites) above the Main Central Thrust; and the Tethyan Himalaya (fossiliferous Paleozoic-Mesozoic sediments) above the South Tibetan Detachment, a normal fault; the Indus-Tsangpo Suture marks the line where the Tethys closed. All these zones are present in Bhutan except the suture, which lies in Tibet."),
    saq(2, T, "Briefly discuss the tectono-stratigraphy of Lesser Himalayan Zone with examples of common rocks found within each formation or group. (5 marks)",
        [("Position: Lesser Himalayan zone lies between the Main Boundary Thrust (south, over the Siwaliks) and the Main Central Thrust (north, below the Greater Himalaya); low-grade (greenschist to lower amphibolite) Proterozoic-Paleozoic rocks, repeated by thrust sheets/ duplex", 1),
         ("Daling-Shumar Group (Paleoproterozoic): Shumar Formation - quartzite, phyllite, metavolcanics/ orthogneiss; Daling Formation - phyllite, chlorite schist, thin quartzite", 1.5),
         ("Baxa Group (Neoproterozoic-Cambrian; Phuntsholing, Pangsari and Manas Formations): quartzite, dolomite/ dolostone, phyllite, slate, limestone", 1),
         ("Jaishidanda Formation (below the MCT): garnet-biotite schist, quartzite; Diuri Formation: diamictite; Gondwana Succession (Permian): sandstone, carbonaceous shale and coal", 1.5)],
        "The Lesser Himalayan zone (Lesser Himalayan Sequence) of Bhutan lies between the Main Boundary Thrust in the south, where it is thrust over the Siwalik Group, and the Main Central Thrust in the north, where it is overlain by the Greater Himalaya. Its rocks are Proterozoic to Paleozoic sediments of the northern Indian margin, metamorphosed to greenschist to lower amphibolite facies and stacked in thrust sheets (a duplex), so units are repeated. Main units (after Gansser 1983 and Long et al. 2011; names and ages to be checked against the latest DGM map):\n1. Daling-Shumar Group (Paleoproterozoic, the oldest): Shumar Formation - quartzite (often white, thick-bedded), phyllite, metavolcanic rocks and orthogneiss; Daling Formation above - phyllite, chlorite schist and thin quartzite.\n2. Baxa Group (Neoproterozoic to Cambrian): Phuntsholing Formation - phyllite, slate, quartzite and limestone/ dolomite; Pangsari Formation - phyllite and dolomite; Manas Formation - quartzite and thick dolomite (dolostone), the source of Bhutan's dolomite.\n3. Jaishidanda Formation (Neoproterozoic-Ordovician, just below the MCT): garnet-biotite schist and quartzite.\n4. Diuri Formation (late Paleozoic): diamictite (glacial-marine pebbly mudstone).\n5. Gondwana Succession (Permian): sandstone, siltstone, carbonaceous shale and coal seams, e.g. in Samdrup Jongkhar.\nThe zone hosts important industrial minerals - dolomite, limestone, quartzite, coal, gypsum and talc."),
    saq(3, T, "What metallic mineral resources are found in Bhutan and discuss their reserve and grade potential? (5 marks)",
        [("Metallic minerals reported: base metals (lead-zinc as galena-sphalerite, copper as chalcopyrite), tungsten (scheelite/ wolframite), iron ore (hematite/ magnetite), gold (placer/ vein) and minor others", 2),
         ("Geological setting: mostly in the Lesser Himalaya (Daling-Shumar and Baxa groups) and some in the Greater Himalaya; vein, stratabound and placer types", 1),
         ("Reserve and grade: mostly small, low to moderate grade prospects and occurrences found by GSI/ DGM; few proven reserves; none mined at large scale - quoting DGM figures where known", 1),
         ("Potential and needs: most of the country mapped only at small scale; detailed (1:50,000 and larger) mapping, geochemistry, drilling and beneficiation tests needed; strategic minerals, environmental limits", 1)],
        "Bhutan's mineral industry is based on industrial minerals (dolomite, limestone, gypsum, coal, quartzite, talc), but several metallic minerals have been reported by the Geological Survey of India and the Department of Geology and Mines (DGM):\n1. Base metals - lead and zinc (galena-sphalerite) and copper (chalcopyrite with pyrite and pyrrhotite), mainly in the Lesser Himalayan Daling-Shumar and Baxa rocks, as veins and stratabound lenses.\n2. Tungsten - scheelite and wolframite in quartz veins and skarns.\n3. Iron ore - hematite and magnetite bands and lenses.\n4. Gold - in placers and quartz veins, and minor other metals.\nReserve and grade: most of these are occurrences and prospects explored at a preliminary stage. The known deposits are generally small, with low to moderate grades, and have not been proven by enough drilling to be classed as reserves; none is mined on a large scale. (A full answer quotes the DGM's estimates for the main deposits.)\nPotential: geological mapping has mostly been at country scale (1:500,000), with regional 1:50,000 mapping covering only part of the country, so there is real potential for new discoveries. Proving reserves needs detailed mapping, geochemical and geophysical surveys, trenching and drilling, assays and beneficiation tests, classification under UNFC/ JORC, and economic studies that also consider steep terrain, access, environmental limits and the 60% forest-cover rule."),
    saq(4, T, "Define landslide? Discuss classification of landslide (based on type of movement and velocity) and most-effective remedial measures for each type of landslide? (5 marks)",
        [("Definition: movement of a mass of rock, debris or earth down a slope under gravity", 1),
         ("Classification by type of movement (Varnes 1978/ Cruden and Varnes 1996, Hungr et al. 2014): falls, topples, slides (rotational, translational), spreads, flows, slope deformation/ creep; material rock/ debris/ earth", 1.5),
         ("Classification by velocity (Cruden and Varnes 1996): extremely slow (< 16 mm/yr), very slow, slow, moderate, rapid, very rapid, extremely rapid (> 5 m/s)", 1),
         ("Most effective remedies per type: falls/ topples - scaling, rock bolts, wire mesh, catch fences/ ditches; slides - drainage, regrading/ unloading, toe buttress, retaining walls, anchors/ piles; flows - check dams, debris basins, channel works, early warning; creep/ spreads - drainage, vegetation, avoidance", 1.5)],
        "A landslide is the movement of a mass of rock, debris or earth down a slope under the influence of gravity (Cruden 1991).\nClassification by type of movement (Varnes 1978; Cruden and Varnes 1996; Hungr et al. 2014), combined with the material (rock, debris or earth): falls - free fall, bouncing and rolling from steep faces; topples - forward rotation of blocks about a pivot; slides - movement on distinct surfaces, rotational (slumps) or translational (planar, wedge); spreads - lateral extension of a mass over a weak layer; flows - movement like a viscous fluid (debris flow, mudflow, earthflow); and slope deformation/ creep - very slow, distributed movement.\nClassification by velocity (Cruden and Varnes 1996): 7 extremely rapid (> 5 m/s); 6 very rapid (3 m/min to 5 m/s); 5 rapid (1.8 m/h to 3 m/min); 4 moderate (13 m/month to 1.8 m/h); 3 slow (1.6 m/yr to 13 m/month); 2 very slow (16 mm/yr to 1.6 m/yr); 1 extremely slow (< 16 mm/yr). Falls and debris flows are usually very to extremely rapid; creep is extremely slow.\nMost effective remedial measures: falls and topples - scaling of loose blocks, rock bolts and dowels, wire mesh/ drapery, shotcrete, catch fences and ditches, rock sheds; rotational and translational slides - surface and subsurface drainage (the most effective single measure), regrading and unloading the head, toe buttress or berm, retaining/ gabion walls, soil nails, anchors and piles; flows - check dams, debris basins, deflection walls, channel lining and early warning, and avoiding the flow path; creep and spreads - drainage, vegetation/ bioengineering, light structures and avoidance; for all types - monitoring and land-use planning."),
]
C1 = """CASE I
In Bhutan, coal occur in a narrow belt within a basal part of Gondwana Succession in southeast under Samdrup Jongkhar Dzongkhag. The Coal Mines from this region form an important source of fuel energy to the domestic industries and therefore coal is considered as a strategic mineral. The Rishore Coal Mine, located about 1.5 km southwest of Dewathang town, is one of the biggest coal mines in Bhutan. Upon expiry of lease with S.D. Eastern Bhutan Coal Company Limited (SDEBCCL) in 2019, the operation of the Rishore Coal Mine was handed over to State Mining Corporation Limited (SMCL). However, coal resources within the current mine and vicinity area need reassessment to deduce geological and mining feasibility for long-term mining.
Preliminary study conducted by a team from Department of Geology and Mines (DGM) in November 2019 show good indication of coal bearing sandstones within and in the vicinity area of the current mining demarcation area. The area is occupied by two coal bearing sandstones: upper and lower of 250 m and 60 m thickness, respectively, that are separated by 300 m thick argillite. The possible geological reserve of coal (i) within the current mining demarcation, and (ii) in the area between west of mine and restored Lungbagtang Coal Mine is 0.54 million tonnes and 1.63 million tonnes, respectively. The total potential of coal within and area extension till restored Lungbagtang Coal Mine is 2.17 million tonnes. Based on analytical results of few random samples collected, the average grade of the coal has been reported as follows: Moisture Content 3.15%, Volatile Matter 28.57%, Ash Content 16.25%, Fixed Carbon 52.03%.
Based on the above geological knowledge, DGM team recommended a detailed geological exploration in the area to increase the geological knowledge and confidence on coal and its reserve and grade for long term mining. In this respect, you are assigned by SMCL to lead a team to conduct detailed coal exploration project in and around Rishore Coal Mining area.
A geological report is a scientific report and therefore its key components in chronological manner are: (1) Introduction, (2) Geological Setting, (3) Materials and Methods, (4) Results and Discussions, (5) Conclusions and Recommendations, and (6) References. Other important components are table of content, acknowledgement, appendices, figures, maps, photos, tables etc.
The following information can be used to write the report:
1. Introduction: concise and appropriate background discussion of the problem and the significance, scope, and limits of your work including previous exploratory works; clear aims, objectives or purpose of the study; detailed description on study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Gondwana Succession. Local geology (coal characteristics): soft, friable and vitreous lustre, laminated and mostly lensoidal; numbers of coal lenses or bands, occurring along the bedding planes of highly sheared sandstones; thickness range 0.2 m to 5 m, mostly associated with carbonaceous shale; strike variable but dominantly NE-SW, dip variable but average 55-60 degrees, dip direction variable but dominantly NW.
3. Detailed exploration (methodology and results): topographical survey and geological mapping at an appropriate large scale; pitting and trenching (decide pitting and trenching numbers and spacing based on scope of work and scale of mapping); diamond drilling (decide number and spacing of boreholes based on characteristics of coal seams, scope of work and scale of mapping); sampling of coal seams and cores, and geochemical analysis; construction of geological cross-sections; calculation of geological reserve (proven) using the cross-sectional method, taking the specific gravity of coal as 1.25; sketch of a geological map containing structural data, delineation of rock types, location of pits, trenches, boreholes, samples or sampling lines, and cross-section lines, including all mandatory elements of a map (for example legend, title etc.).
4. Conclusion and recommendations: here you can justify whether to further invest in the area or abandon it completely."""
C2 = """CASE II
Geological mapping process in Bhutan started as early as 1960s by Swiss geologist Gansser and geologists from Geological Survey of India (GSI). More such recent work includes a collaborative mapping carried out by Princeton University and Department of Geology and Mines (DGM). But focus of these works was on generation of geological information or map on country scale (i.e. 1:500000). These works led to publications of Geological Map of Bhutan. Geological information at this scale is very coarse, and therefore understanding of geology is very basic and there is also scope for discovery of more minerals in the country.
For this reason, DGM initiated geological mapping on regional scale (1:50000), mainly through field-based mapping since 9th FYP. So far, about 40% of the country is covered. You are assigned to carry out regional or toposheet wise geological mapping in Paro Formation in and around Chele La."""
Q += case(GROUP_TAG, 1, T, C1, issues=DRAW + ["Section areas, seam thicknesses, borehole numbers and tonnages in the model answer are illustrative assumptions (the case gives no section data)."], items=[
    ("Write a geological exploration report for the detailed exploratory works carried out, following the report components and the information given above.", 50,
     [("Introduction: background (Gondwana coal belt, strategic mineral, lease handed to SMCL 2019, DGM 2019 preliminary study and possible reserves 0.54 + 1.63 = 2.17 Mt), significance, scope and limits; aims and objectives; study area (location near Dewathang, access, topography, drainage, subtropical climate, flora and fauna)", 7),
      ("Geological setting: regional - Lesser Himalayan Gondwana Succession (Permian sandstone, shale, coal) between MBT and thrust sheets; local - upper (250 m) and lower (60 m) coal-bearing sandstones separated by 300 m argillite, lensoidal friable coal 0.2-5 m in sheared sandstone with carbonaceous shale, strike NE-SW, dip 55-60° NW", 7),
      ("Materials and methods: topographic survey and large-scale mapping (1:1000-1:2000); pits and trenches with numbers and spacing justified (e.g. trenches across strike every 25-50 m); diamond drilling with number, spacing and inclination justified (e.g. boreholes on section lines 50-100 m apart, two levels); core logging, sampling and proximate analysis with QA/QC", 10),
      ("Results: description of the sketch geological map (title, scale, north arrow, legend, grid, units, strike/ dip, pits, trenches, boreholes, samples, section lines) and cross-sections showing seams down dip; coal quality interpreted (VM daf ~35% - high-volatile bituminous, ash 16% moderate, low moisture)", 10),
      ("Reserve by cross-sectional method: coal area on each section x distance of influence (or average-end-area between sections) x specific gravity 1.25, worked example and total, classification (proven/ probable)", 8),
      ("Conclusions and recommendations: decision with justification (invest/ further exploration/ abandon), mine planning (underground vs open cast, safety in sheared steep seams), washing/ beneficiation, environment and rehabilitation; references and report components (table of contents, acknowledgement, appendices)", 8)],
     """GEOLOGICAL EXPLORATION REPORT - DETAILED COAL EXPLORATION, RISHORE COAL MINE AND SURROUNDINGS, SAMDRUP JONGKHAR
(Title page, abstract, table of contents, acknowledgement, list of figures and tables.)
1. Introduction
Background: coal in Bhutan occurs in a narrow belt in the basal Gondwana Succession of Samdrup Jongkhar and is a strategic mineral supplying domestic industries. The Rishore Coal Mine, about 1.5 km south-west of Dewathang, was operated by SDEBCCL until its lease expired in 2019 and is now operated by SMCL. The DGM preliminary study (November 2019) found coal-bearing sandstones in and around the mine, with possible geological reserves of 0.54 Mt within the demarcation and 1.63 Mt between the mine and the restored Lungbagtang mine (2.17 Mt in total), and recommended detailed exploration. Previous work: Gansser (1983), GSI investigations of the Gondwana coal and earlier mine records.
Aim: to establish the extent, thickness, structure, quality and proven reserve of coal for long-term mining. Objectives: large-scale mapping; pitting, trenching and drilling to trace seams along strike and down dip; sampling and analysis; cross-sections and reserve estimation; recommendations on feasibility. Scope and limits: the mine lease and its westward extension to Lungbagtang; limited by steep terrain, dense forest and the lensoidal nature of the coal.
Study area: near Dewathang, reached by the Samdrup Jongkhar-Trashigang highway and mine roads; steep, forested foothill terrain drained by southward-flowing streams; subtropical climate with a hot, very wet monsoon (heavy rainfall June-September) and mild winters; subtropical broadleaf forest with associated wildlife.
2. Geological setting
Regional: the area lies in the Lesser Himalayan zone of south-eastern Bhutan, in the Gondwana Succession (Permian sandstone, siltstone, carbonaceous shale and coal), bounded to the south by the Main Boundary Thrust over the Siwaliks and repeated by thrusts, so the rocks are strongly sheared.
Local: two coal-bearing sandstones - an upper unit 250 m thick and a lower unit 60 m thick - separated by 300 m of argillite. The coal is soft, friable, vitreous, laminated and lensoidal, occurring as several lenses or bands 0.2-5 m thick along bedding planes of highly sheared sandstone, mostly with carbonaceous shale. Attitude: strike dominantly NE-SW, dip 55-60° towards NW.
3. Materials and methods
(a) Topographic survey by total station/ DGPS (or drone) to make a 1:1000 contour base map; geological mapping at 1:1000 along traverses perpendicular to strike (NW-SE), recording lithology, coal outcrops, structures and old workings.
(b) Pitting and trenching: because the seams are thin, lensoidal and steep, trenches across strike at about 25-50 m intervals along the coal-bearing sandstones (e.g. 20 trenches over about 1 km strike) to expose and measure seams; pits at 50 m spacing where soil cover is thick.
(c) Diamond drilling: boreholes on section lines about 100 m apart (closer, 50 m, in the mine area), drilled towards the SE to cut the NW-dipping seams near-perpendicularly, at two levels down dip (e.g. 50 m and 100 m vertical depth) - for example 10-12 holes of 100-150 m; core logging with recovery (NQ/HQ core), RQD and seam depths.
(d) Sampling: channel samples across every seam in trenches and core samples of each seam, with QA/QC (duplicates, standards); proximate analysis (moisture, volatile matter, ash, fixed carbon), calorific value, sulphur and specific gravity.
(e) Cross-sections along each section line, perpendicular to strike, correlating seams between trenches and boreholes; reserve estimation by the cross-sectional method.
4. Results and discussion
Geological map (sketch, drawing answer): 1:1000 map with title, scale bar, north arrow, grid coordinates, legend, the upper sandstone, argillite and lower sandstone units with coal seams, strike-dip symbols (NE-SW, 55-60° NW), faults/ shear zones, pits (P1...), trenches (T1...), boreholes (BH1...), sample locations and section lines (A-A', B-B' ...) drawn NW-SE.
Cross-sections: show topography, coal lenses dipping 55-60° NW within the sandstones, borehole traces with seam intersections and correlation, faults and the weathered zone.
Coal quality: average moisture 3.15%, volatile matter 28.57%, ash 16.25%, fixed carbon 52.03% (total 100%). On a dry, ash-free basis volatile matter is about 28.57 / (28.57 + 52.03) = 35%, so the coal is of high-volatile bituminous rank; ash is moderate (washing may improve it); the friable coal suits industrial use (e.g. cement, ferro-alloy and other domestic industries).
Reserve (illustrative): on each cross-section the coal area is measured (true thickness x down-dip extent proved by drilling). Example: section A, 3 seams totalling 4 m true thickness proved to 120 m down dip = 480 m²; section B = 400 m², 100 m apart. Volume between them = (480 + 400) / 2 x 100 = 44,000 m³; tonnage = 44,000 x 1.25 = 55,000 t. Summing all section pairs along about 1 km of strike gives the proven reserve (e.g. about 0.5 Mt in the mine area), with areas proved only by trenches classed as probable and the deeper extension as possible, compared with the DGM estimate of 2.17 Mt.
5. Conclusions and recommendations
The exploration confirms coal seams in both coal-bearing sandstones with good continuity along strike but lensoidal down dip; the coal is high-volatile bituminous with moderate ash. If the proven reserve and quality support long-term supply (as in the illustrative estimate), SMCL should invest: prepare a mine plan (underground or open-cast benches designed for steep 55-60° dips and sheared, weak roof rocks; support and ventilation), install coal washing to cut ash, and carry out infill drilling in the extension towards Lungbagtang to upgrade probable and possible reserves. If drilling shows the lenses pinch out at depth, operations should be limited to the proven blocks and the extension abandoned. Obtain environmental clearance, manage drainage and slope stability in the high-rainfall area, and rehabilitate mined-out areas.
6. References: e.g. Gansser A. (1983) Geology of the Bhutan Himalaya; Long S. et al. (2011) Geologic map of Bhutan; DGM preliminary report (2019); UNFC/ JORC codes; standard proximate analysis methods (ASTM/ IS). Appendices: borehole logs, trench logs, assay certificates, reserve tables, photographs."""),
])
Q += case(GROUP_TAG, 2, T, C2, issues=DRAW + ["Paro Formation details in the model answer are general; its tectonic position and units should be checked by an expert."], items=[
    ("Write a report on regional geological mapping containing the following information: 1. Introduction (including Aim and Objectives); 2. Methodology; 3. Geology; 4. Economic Geology (mineral resources); 5. Geological Hazards; 6. Conclusions and Recommendations. The report must be accompanied with (i) a geological map at a proper scale with tectono-stratigraphic units, structural data, structures, location of potential mineral resources, identified geological hazards, landmarks and map elements, and (ii) geological cross-sections.", 50,
     [("Introduction: background (Gansser, GSI, Princeton-DGM country-scale 1:500,000 maps; DGM 1:50,000 mapping since the 9th FYP, ~40% covered), study area (Chele La, between Paro and Haa; toposheet, access, relief, climate, vegetation); aim and objectives", 6),
      ("Methodology: desk study (old maps, imagery, DEM), reconnaissance, traverses across strike, GPS, structural measurements, sampling (petrography, geochemistry, stream sediments), photographs, digitising in GIS, lab work, compilation", 8),
      ("Geology: tectono-stratigraphic setting and Paro Formation rock units (quartzite, schist, graphitic schist, marble/ calc-silicate, gneiss), structures (foliation, folds, faults/ shear zones, lineations), metamorphism, relationship with surrounding Greater Himalayan rocks", 10),
      ("Economic geology: graphite (graphite schist, Khepchishi hill area), marble/ limestone, quartzite, building stone, other occurrences; description, extent and recommendation for detailed exploration", 8),
      ("Geological hazards: landslides and rockfalls on road cuts, debris flows, slope instability in weathered schist, earthquakes, frost action/ snow; hazard locations", 6),
      ("Map and cross-sections (drawing answer): scale 1:50,000 map with title, north arrow, scale bar, grid, legend, units, strike/ dip, folds and faults, mineral and hazard locations, landmarks (Chele La, roads, settlements); cross-section(s) perpendicular to strike", 8),
      ("Conclusions and recommendations: summary of findings, mineral potential, hazard-prone areas for planners, further detailed mapping and exploration, data sharing", 4)],
     """REGIONAL GEOLOGICAL MAPPING REPORT - PARO FORMATION IN AND AROUND CHELE LA (1:50,000 TOPOSHEET)
1. Introduction
Background: geological mapping of Bhutan began in the 1960s with Augusto Gansser and the Geological Survey of India, and more recently Princeton University and the DGM mapped the country at 1:500,000, resulting in the Geological Map of Bhutan. Such maps are too coarse for mineral discovery and planning, so since the 9th Five Year Plan the DGM has been mapping at 1:50,000 by toposheet (about 40% covered). Study area: the toposheet covering Chele La, the pass on the Paro-Haa road, and its surroundings - steep high mountain terrain from about 2,500 m to over 4,000 m, drained by tributaries of the Paro Chhu and Haa Chhu, with a cool temperate to alpine climate, snow in winter, and conifer forest, rhododendron and alpine pastures.
Aim: to produce a 1:50,000 geological map of the Paro Formation around Chele La. Objectives: map rock units and contacts; measure and interpret structures; locate mineral occurrences (especially graphite); identify geological hazards; and provide data for development planning and further exploration.
2. Methodology
Desk study of the 1:500,000 maps, earlier reports, satellite imagery and the DEM to plan traverses; reconnaissance; systematic traverses across the regional strike along roads, ridges and streams, using GPS, topographic sheets and a compass-clinometer; recording lithology, contacts, foliation, bedding, lineations, fold axes, joints and faults at each station; collecting oriented rock samples for thin sections, samples of mineralised zones for assay and stream-sediment samples for geochemistry; photographs and field notes; digitising all data in GIS; laboratory work (petrography, XRD, assays); compiling the map, cross-sections and report.
3. Geology
Regional setting: the Paro Formation is a metasedimentary sequence in western Bhutan (Paro-Haa-Thimphu region) associated with the high-grade Greater Himalayan gneisses; its exact tectonic position (part of the Greater Himalaya or a Lesser Himalayan unit exposed beneath the Main Central Thrust) has been debated and should be described from the field relationships.
Lithology: interlayered quartzite, mica (garnet) schist, graphitic schist, marble and calc-silicate rocks, with paragneiss and some intrusive leucogranite or orthogneiss bodies near the contacts. Structures: penetrative foliation, mineral lineation, tight to isoclinal folds refolded by later open folds, shear zones and faults, joints. Metamorphism: amphibolite facies (garnet, staurolite/ kyanite where present). Contacts with the surrounding gneiss are described and drawn on the map.
4. Economic geology
Graphite occurs in graphitic schist bands around Chele La (e.g. the Khepchishi hill area of Haa) - each occurrence is located, its thickness, strike extent and graphite content (by sampling) recorded. Other resources: marble and limestone for lime and building stone, quartzite and schist for construction stone, and any sulphide or other mineral occurrences found by mapping and stream-sediment geochemistry. Promising occurrences are recommended for detailed (large-scale) exploration.
5. Geological hazards
Landslides and rockfalls along the Paro-Haa road cuts in weathered, foliated schist, especially where foliation and joints dip out of the slope; debris flows and gully erosion in streams during the monsoon; frost weathering, snow and ice affecting the pass road in winter; and earthquake shaking, since Bhutan lies in a high seismic zone. Each hazard site is mapped and described.
6. Conclusions and recommendations
The mapping provides a 1:50,000 geological map of the area, refines the units and structure of the Paro Formation, confirms graphite and other industrial mineral potential, and identifies hazard-prone slopes. Recommendations: detailed mapping, trenching and drilling of the graphite occurrences; geotechnical attention and slope protection at landslide sites on the road; use of the map in land-use and infrastructure planning; and integration of the data into the national geoscience database.
Accompanying map (drawing answer): a 1:50,000 geological map with title, north arrow, scale bar, grid/ coordinates, legend, tectono-stratigraphic units of the Paro Formation and surrounding rocks, strike/ dip and foliation symbols, fold axes and faults, mineral occurrence symbols (graphite, marble), hazard sites, landmarks (Chele La, road, villages, rivers), source and date. Cross-section(s): drawn perpendicular to the regional strike through Chele La, at the same horizontal and vertical scale, showing topography, units, dips, folds and faults."""),
])
PATTERN = STANDARD

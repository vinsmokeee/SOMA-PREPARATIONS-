"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2018 - real paper (PDF sent by the founder; exam date 7 October 2018).
Standard pattern, same as the latest Geology paper (2025), so it is ADDED to the pattern: 30 MCQs, four short answers x 5,
two case options x 50 (as printed). Case I (detailed exploration report, Dongkola marble) has no marks printed per part:
it is laid out as five report sections 8/6/16/12/8 = 50, the way the 2019 and 2023 exploration cases were.
Repeats (already live; recorded as 2018 appearances, NOT loaded and NOT padded, so this paper loads 28 MCQs, 3 short
answers and one case): MCQ 10 (youngest structure = Main Frontal Thrust, 2025 MCQ 28), MCQ 23 (protolith of marble =
live "Marble is formed by the metamorphism of"), short answer 2 (geological hazards of Bhutan and risk reduction = live hazard
short answer) and Case II (geological setting and mineral resources of Bhutan = the live 50-mark case with the same text).
Replaced by new MCQs (marked new): 18 (options are tiny map symbols that cannot be read with certainty in the PDF), 20 (contact
of a vertically tilted bed: none of the options is exactly right - a vertical contact is a straight line along the strike
and does not follow the contours), 21 (which mine is not auctioned: a Bhutan fact that changes and cannot be confirmed),
29 (1:50000 'large/camp/small/deposit scale': the terms are not standard) and 30 (which formation is a tectonic window:
sources do not agree). MCQ 13 (highest dolomite resource = Manas Formation) is keyed from the live RCSC case text that says
"huge dolomite deposits ... within Manas Formation of Lesser Himalaya" and is flagged; MCQ 11 (metamorphic rock covers more than
half of Bhutan) and MCQ 19 (Plaster of Paris from gypsum) are keyed from general geology and flagged for an expert.
MCQ 26 (Chekha Formation = Tethyan zone): checked on the web - the Chekha Formation is the lowest psammitic unit of the
Tethyan Sedimentary Series (Greenwood et al. 2016, J. Geol. Soc., "The geology and tectonics of central Bhutan",
https://oro.open.ac.uk/44725 ; Paro/Chekha notes at https://indplex.geolex.org/formations/Paro Fm).
Drawing answer: short answer 4 (Bowen's reaction series) asks for a drawing - students sketch it and upload a photo.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2018, batch 1"
GROUP_TAG = "geo2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
CHECK = "Answer key not verified: Bhutan-specific fact - a Bhutanese geologist must confirm it before publishing."

MCQ = r"""[
 {
  "n": 1,
  "stem": "Asthenosphere is a part of _______________________.",
  "opts": [
   "Crust",
   "Core",
   "Upper Mantle",
   "Lower Mantle"
  ]
 },
 {
  "n": 2,
  "stem": "In geological time scale, Devonian is:",
  "opts": [
   "Younger than Miocene",
   "Younger than Permian",
   "Older than Silurian",
   "Older than Jurassic"
  ]
 },
 {
  "n": 3,
  "stem": "Which class of rock is the most dominant near earth’s surface?",
  "opts": [
   "Metamorphic rock",
   "Igneous rock",
   "Sedimentary rock",
   "Sedimentary and Metamorphic rocks"
  ]
 },
 {
  "n": 4,
  "stem": "Which of the following is an evidence of metamorphism?",
  "opts": [
   "Joints",
   "Foliation",
   "En echelon veins",
   "Striations"
  ]
 },
 {
  "n": 5,
  "stem": "________________ is a phenomenon, in which, mineral changes occur in rocks due to adjustments to conditions of increased temperature and pressure.",
  "opts": [
   "Solidification",
   "Diagenesis",
   "Retrograde metamorphism",
   "Prograde metamorphism"
  ]
 },
 {
  "n": 6,
  "stem": "Which of the following is the ore mineral of copper?",
  "opts": [
   "Bornite",
   "Galena",
   "Sphalerite",
   "Pyrite"
  ]
 },
 {
  "n": 7,
  "stem": "Folds and Thrust Faults are dominantly formed in ________________________.",
  "opts": [
   "Convergent plate boundary",
   "Transform plate boundary",
   "Divergent plate boundary",
   "Back-arc tectonic setting"
  ]
 },
 {
  "n": 8,
  "stem": "Which process is responsible for producing phaneritic textured igneous rock?",
  "opts": [
   "Very rapid cooling of lava on surface",
   "Quick and then slow cooling of lava at near surface",
   "Slow and then rapid cooling of magma at near surface",
   "Slow cooling of magma at depth"
  ]
 },
 {
  "n": 9,
  "stem": "Which of the following rock comprise of the most calcium-rich plagioclase feldspars?",
  "opts": [
   "Granite",
   "Rhyolite",
   "Basalt",
   "Shale"
  ]
 },
 {
  "n": 10,
  "stem": "In Himalayan geological setting, which of the following is the youngest major thrust fault?",
  "opts": [
   "Main Central Thrust (MCT)",
   "Main Himalayan Sole Thrust",
   "Main Boundary Thrust (MBT)",
   "Main Frontal Thrust (MFT)"
  ]
 },
 {
  "n": 11,
  "stem": "Which class of rock occupies more than 50 percent of Bhutan?",
  "opts": [
   "Igneous rock",
   "Metamorphic rock",
   "Sedimentary rock",
   "Alluvium"
  ]
 },
 {
  "n": 12,
  "stem": "______________ is an industrial mineral.",
  "opts": [
   "Dolomite",
   "Coal",
   "Chalcopyrite",
   "Hematite"
  ]
 },
 {
  "n": 13,
  "stem": "Which geological Formation in Bhutan has the highest dolomite resource?",
  "opts": [
   "Paro Formation",
   "Shumar Formation",
   "Manas Formation",
   "Surey Formation"
  ]
 },
 {
  "n": 14,
  "stem": "The azimuth dip and dip direction of sandstone bed 60/045 is same as:",
  "opts": [
   "N45°W/60° NE",
   "S45°E/60° SW",
   "N45°E/60° NW",
   "N60°W/45° NE"
  ]
 },
 {
  "n": 15,
  "stem": "Shear bands within schist are typical example of ____________________.",
  "opts": [
   "Brittle deformation",
   "Ductile deformation",
   "Diagenesis",
   "Low P & T deformation"
  ]
 },
 {
  "n": 16,
  "stem": "CaSO4.2H2O is a chemical composition of _________________.",
  "opts": [
   "Anhydrite",
   "Talc",
   "Gypsum",
   "Dolomite"
  ]
 },
 {
  "n": 17,
  "stem": "Which of the following mineral is NOT index metamorphic mineral?",
  "opts": [
   "Staurolite",
   "Kyanite",
   "Sillimanite",
   "Calcite"
  ]
 },
 {
  "n": 18,
  "stem": "Which of the following geological map symbol represents foliation with attitude N45°E/45°NW?",
  "opts": [
   "b)",
   "",
   "d)",
   ""
  ]
 },
 {
  "n": 19,
  "stem": "Which of the following rock or mineral is the main raw material for production of Plaster of Paris (PoP) in Bhutan?",
  "opts": [
   "Limestone",
   "Talc",
   "Gypsum",
   "Dolomite"
  ]
 },
 {
  "n": 20,
  "stem": "The contact of a vertically tilted sedimentary rock bed if not faulted, thrusted or folded will:",
  "opts": [
   "cut the contour lines with 90°",
   "cut the contour lines with low angle",
   "run parallel to contour lines",
   "‘V down’ along the depressions and ‘V up’ along the ridges"
  ]
 },
 {
  "n": 21,
  "stem": "Which of the following current mine in Bhutan is NOT auctioned mine?",
  "opts": [
   "Khothakpa Gypsum Mine under Pemagatshel Dzongkhag",
   "Chunaikhola Dolomite Mine at Pagli under Samtse Dzongkhag",
   "Rishore Coal Mine under Samdrupjongkhar",
   "Omchina Quartzite Mine at Kamji under Chukha Dzongkhag"
  ]
 },
 {
  "n": 22,
  "stem": "Which of the following mineral is non-silicate mineral?",
  "opts": [
   "Muscovite",
   "Ilmenite",
   "Talc",
   "Orthoclase"
  ]
 },
 {
  "n": 23,
  "stem": "What is the sedimentary protholith of marble?",
  "opts": [
   "Sandstone",
   "Mudstone",
   "Shale",
   "Limestone"
  ]
 },
 {
  "n": 24,
  "stem": "Point Load Test is a geotechnical test for determining the _______________ of the rock.",
  "opts": [
   "Moisture content",
   "Specific gravity",
   "Strength Index",
   "Porosity"
  ]
 },
 {
  "n": 25,
  "stem": "Brittle deformation of rocks tends to occur in which of the following condition or environment?",
  "opts": [
   "Low pressure-temperature environment",
   "High pressure-temperature environment",
   "Deeper than 20 km depth of earth",
   "Lower mantle"
  ]
 },
 {
  "n": 26,
  "stem": "Chekha Formation in Bhutan falls under ___________________.",
  "opts": [
   "LHS",
   "Baxa Group",
   "Tethyn Zone",
   "Daling-Shumar Group"
  ]
 },
 {
  "n": 27,
  "stem": "Which of the following element is a trace element in a barren leucogranite?",
  "opts": [
   "Na",
   "Si",
   "Al",
   "Sn"
  ]
 },
 {
  "n": 28,
  "stem": "At epicenter, which of the following earthquake is most likely to result in highest intensity?",
  "opts": [
   "7.0 magnitude with deep source",
   "7.0 magnitude with shallow depth source",
   "4.0 magnitude with shallow depth source",
   "4.0 magnitude with deep source"
  ]
 },
 {
  "n": 29,
  "stem": "A geological mapping in a scale of 1:50000 is classified as:",
  "opts": [
   "Large scale mapping",
   "Camp scale mapping",
   "Small scale mapping",
   "Deposit scale mapping"
  ]
 },
 {
  "n": 30,
  "stem": "Which geological Formation in Bhutan is referred as tectonic window?",
  "opts": [
   "Paro Formation",
   "Jaishidanda Formation",
   "Shumar Formation",
   "Phuentsholing Formation"
  ]
 }
]"""

KEY = {
    1: ("c", "The asthenosphere is the weak, ductile part of the upper mantle below the lithosphere."),
    2: ("d", "Devonian (about 419-359 Ma) is older than the Jurassic; it is younger than Silurian and older than Permian."),
    3: ("c", "Sedimentary rocks cover about three quarters of the land surface, a thin layer over igneous and metamorphic rocks."),
    4: ("b", "Foliation (planar fabric from aligned minerals) is the typical sign of metamorphism."),
    5: ("d", "Prograde metamorphism: mineral changes as temperature and pressure increase."),
    6: ("a", "Bornite (Cu5FeS4) is a copper ore; galena is lead, sphalerite zinc, pyrite iron sulphide."),
    7: ("a", "Folds and thrusts form by compression, mainly at convergent plate boundaries."),
    8: ("d", "Phaneritic (coarse, visible crystals) texture forms by slow cooling of magma at depth."),
    9: ("c", "Basalt contains calcium-rich plagioclase (labradorite-bytownite); granite and rhyolite have sodic plagioclase."),
    11: ("b", "Metamorphic rocks (gneiss, schist, phyllite, quartzite, marble of the Higher and Lesser Himalaya) cover most of Bhutan."),
    12: ("a", "Dolomite is an industrial mineral (cement, flux, ferro-alloys); coal is a fuel, chalcopyrite and hematite are ores."),
    13: ("c", "Huge dolomite deposits of Bhutan occur in the Manas Formation of the Lesser Himalaya (e.g. Pagli, Samtse)."),
    14: ("a", "Dip 60 towards 045 (NE) means strike is 045 - 90 = 315 = N45 W, so N45W/60 NE."),
    15: ("b", "Shear bands in schist form by ductile flow at depth, not by fracturing."),
    16: ("c", "Gypsum is CaSO4.2H2O; anhydrite is CaSO4 without water."),
    17: ("d", "Calcite is not an index metamorphic mineral; staurolite, kyanite and sillimanite are."),
    19: ("c", "Plaster of Paris is made by heating gypsum (calcium sulphate dihydrate)."),
    22: ("b", "Ilmenite (FeTiO3) is an oxide; muscovite, talc and orthoclase are silicates."),
    24: ("c", "The point load test gives the point load strength index of rock, used to estimate its strength."),
    25: ("a", "Brittle deformation occurs at shallow depth, low pressure and temperature."),
    26: ("c", "The Chekha Formation belongs to the Tethyan Sedimentary Series (Tethyan zone) of Bhutan."),
    27: ("d", "Si, Al and Na are major elements in granite; tin (Sn) is only a trace element in barren granite."),
    28: ("b", "A shallow-focus earthquake of the same magnitude gives stronger shaking at the epicentre than a deep one."),
}
FLAG = {11, 13, 19}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if int(q["key"][1:]) in FLAG: q["issues"] = [CHECK]
Q += [
    new_mcq(1, T, "On a geological map, the outcrop of a vertical bed appears as:", ["A straight line along the strike that does not bend with the topography", "A V pointing in the dip direction", "A closed circle", "A line that always follows the contour lines"], "a",
            "A vertical bed has no horizontal spread, so its trace is a straight line along the strike, whatever the relief."),
    new_mcq(2, T, "On a geological map, a thick line with small triangles (teeth) along one side usually represents a:", ["Normal fault", "Thrust fault, teeth on the upper (hanging wall) side", "Syncline axis", "Bedding strike line"], "b",
            "The sawtooth symbol marks a thrust; the teeth point to the side of the overriding block."),
    new_mcq(3, T, "Which instrument records the ground motion of an earthquake?", ["Seismograph", "Barometer", "Clinometer", "Hygrometer"], "a",
            "A seismograph records ground shaking; a clinometer measures dip."),
    new_mcq(4, T, "On a map of scale 1:50,000, 1 cm on the map represents what distance on the ground?", ["50 m", "500 m", "5 km", "50 km"], "b",
            "1 cm x 50,000 = 50,000 cm = 500 m."),
    new_mcq(5, T, "A \"window\" (fenster) in a thrust sheet is an area where:", ["Erosion has cut through the thrust sheet and exposed the rocks below it", "The thrust sheet is thickest", "A volcano has erupted", "The rocks are the youngest of the thrust sheet"], "a",
            "A tectonic window forms where erosion removes the upper thrust sheet, exposing the footwall rocks beneath."),
    saq(1, T, "Landslides are very common in southern Bhutan. Explain the main causative factors of landslides in this region.",
        [("Natural: intense monsoon rainfall, steep slopes, weak weathered rocks (Siwalik sandstone, shale, phyllite), thick colluvium/ soil, discontinuities and faults (MBT/ MFT), seismicity, river undercutting", 3),
         ("Human: road construction and slope cutting, poor drainage, deforestation, irrigation/ water seepage, settlements and construction on unstable ground", 2)],
        """Southern Bhutan has some of the highest rainfall in the country and very steep, young terrain, so landslides are common. The main causes are:
Natural factors: (i) Intense and prolonged monsoon rain (several thousand mm a year in the foothills) that saturates soil and weathered rock, raises pore-water pressure and adds weight; (ii) steep slopes carved by fast rivers; (iii) weak, weathered and poorly cemented rocks - Siwalik sandstone, mudstone and shale, and phyllite/ schist of the Lesser Himalaya - and thick soil and colluvium cover; (iv) structure: joints, foliation and bedding that dip out of the slope, and faults and shear zones such as the Main Boundary Thrust and Main Frontal Thrust that crush the rock; (v) earthquakes; and (vi) river and stream undercutting of the toe of the slope.
Human factors: (vii) road cutting and benching that remove slope support and change drainage; (viii) poor drainage and water leakage from irrigation, canals and settlements; (ix) loss of vegetation through deforestation, fire and overgrazing; and (x) construction and dumping on unstable slopes.
Usually it is a combination - heavy rain acting on weak rock and a cut slope - that triggers failure."""),
    saq(3, T, "Explain the main types of rock weathering with an example each. Why is weathering important?",
        [("Physical (mechanical) weathering with example: frost wedging, thermal expansion/ exfoliation, salt crystal growth, root wedging", 1.5),
         ("Chemical weathering with example: hydrolysis (feldspar to clay), oxidation (pyrite/ iron minerals to rust), solution/ carbonation (limestone), hydration; biological weathering example", 1.5),
         ("Importance: soil formation, sediment supply, landforms, ore enrichment (laterite, bauxite), nutrient release, but also slope failure and damage to structures", 2)],
        """Types of weathering:
1. Physical (mechanical) weathering breaks rock into smaller pieces without changing its chemistry - for example frost wedging (water freezes in cracks and expands, common at high altitude in Bhutan), exfoliation or thermal expansion in granite, salt crystal growth and root wedging.
2. Chemical weathering changes the minerals - for example hydrolysis of feldspar to clay minerals, oxidation of iron-bearing minerals and pyrite to iron oxides (rust), dissolution of limestone and marble by acidic rainwater (carbonation) that forms caves and karst, and hydration of anhydrite to gypsum.
3. Biological weathering is by living things - for example lichens and plant roots that produce acids or split rock.
Importance: weathering produces soil, which supports agriculture and forests; it supplies sediment that forms sedimentary rocks; it shapes landscapes; it concentrates some ores (laterite, bauxite, residual deposits); it releases nutrients; and it controls slope stability and the durability of buildings and construction materials, since weathered rock is weaker."""),
    saq(4, T, "Draw Bowen's Reaction Series and explain its relevance in terms of crystallisation of minerals from magma and the formation of different types of igneous rock.",
        [("Drawing: two branches (discontinuous: olivine, pyroxene, amphibole, biotite; continuous: Ca-plagioclase to Na-plagioclase) merging to K-feldspar, muscovite, quartz; temperature falls downward", 2),
         ("Explanation: order of crystallisation as magma cools; early high-temperature Fe-Mg minerals, later silica-rich minerals; reaction relation", 1.5),
         ("Relevance: ultramafic/ mafic/ intermediate/ felsic rocks (peridotite, gabbro/ basalt, diorite/ andesite, granite/ rhyolite); magmatic differentiation, fractional crystallisation; weathering stability", 1.5)],
        """Drawing (students sketch on paper): a "Y" shaped diagram. The left branch (discontinuous series) runs down from olivine to pyroxene to amphibole to biotite; the right branch (continuous series) runs down from calcium-rich plagioclase to sodium-rich plagioclase; both branches join into one line leading to potassium feldspar, muscovite and finally quartz at the bottom. Temperature (about 1200 deg C at the top to about 600 deg C at the bottom) is shown falling downwards.
Explanation and relevance: Bowen showed that as a magma cools, minerals crystallise in a fixed order. At high temperature, olivine, pyroxene and Ca-rich plagioclase form first and are rich in iron, magnesium and calcium; as cooling continues, earlier minerals react with the melt and change (discontinuous series) or change composition gradually (continuous series), and the remaining melt becomes richer in silica, sodium, potassium and aluminium, so that K-feldspar, muscovite and quartz crystallise last.
The series explains the types of igneous rock: ultramafic and mafic rocks (peridotite, gabbro, basalt) are made of early minerals; intermediate rocks (diorite, andesite) from the middle of the series; and felsic rocks (granite, rhyolite) from the last minerals. It explains magmatic differentiation and fractional crystallisation (early crystals settle out, leaving a more silica-rich melt), why quartz and olivine are rarely found together, and the common mineral associations in rocks. It also relates to weathering: minerals that crystallise first at high temperature (olivine, Ca-plagioclase) are the least stable at the surface, and quartz the most stable.""",
        issues=DRAW),
]
C1 = """Case I: Detailed exploration of the Dongkola marble deposit
The occurrence of marble bands in Thimphu and Paro Dzongkhags is well known. Marble is currently mined at places like Gidaphu and Khariphu under Thimphu Dzongkhag and exported in raw form to Bangladesh and India for industrial uses. The demand for marble has increased significantly in recent years, mainly from Bangladesh for the production of chicken feed. Regional geological mapping on a 1:50000 scale between Gidaphu (Thimphu) and Shaba (Paro) was therefore carried out as part of the 2016-17 plan (11th FYP) of the Department of Geology and Mines, covering about 70 km2.
During this mapping three potential mineable sites (Kariphu Site-1 and 2 in Thimphu; Dongkola Site-3 in Paro) were identified. Site-3 at Dongkola is the most promising in grade (CaO 52.39%, MgO 1.07%) and reserve (10.5 million metric tons), so the Department plans detailed exploration of this site in 2018-19 to prove grade and reserve for auctioning. You are assigned as the principal investigator. Write a report outlining the detailed exploration, with these components: (1) Introduction, (2) Geological setting, (3) Materials and methods, (4) Results and discussion, (5) Conclusions and recommendations, and (6) References, plus table of contents, figures, maps and tables as needed.
Information you can use:
Introduction: background, significance, scope and limits, clear aims and objectives, and a description of the study area (location, access, topography, drainage, climate, flora, fauna). Site 3 is in the temperate zone, about 2 km SE of Dongkola Goenpa, two and a half hours' walk from Khariphu village.
Geological setting: the regional geology is the Paro Formation, with marble in the Paro Formation. From footwall (bottom) to hanging wall (top): micaceous quartzite with mica-schist; crystalline marble; massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact. In the Dongkola area it trends N80E to E-W with a 20 to 25 degree dip towards NW to N.
Detailed exploration shall involve accurate delineation of the deposit: topographic survey and large-scale geological mapping (choose the scale yourself), pitting and trenching, diamond drilling (choose numbers and spacing), sampling of outcrops and cores with geochemical analysis, geological cross-sections, calculation of proven reserve by the cross-sectional method (specific gravity of marble 2.5) and a sketch geological map with structural data, rock types, pits, trenches, boreholes, sample lines, cross-section lines and all mandatory map elements (legend, title, etc.)."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("geo2018", 1, T, C1, issues=DRAW + ["The drilling, spacing and reserve figures in the model answer are an illustrative design (the paper leaves them to the candidate); the reserve example is built to agree with the 10.5 Mt given."], items=[
    it("Introduction: Write the introduction of the report - background, significance, scope, aims and objectives, and a description of the study area.", 8,
       [("Background and significance: marble demand (chicken feed, industry), export in raw form, need to prove grade and reserve for auction, results of 1:50000 regional mapping", 2), ("Aims and objectives (delineate deposit, prove grade and reserve, recommend mine plan) and scope/ limits", 3),
        ("Study area: location (about 2 km SE of Dongkola Goenpa, Paro; 2.5 h walk from Khariphu), access, topography, drainage, climate (temperate), flora and fauna", 3)],
       """Background: marble bands of the Paro Formation are mined at Gidaphu and Khariphu and exported in raw form, mostly to Bangladesh and India, where demand is rising (for example as a calcium source for chicken feed). Regional mapping at 1:50000 (about 70 km2, 2016-17) identified three potential sites; Dongkola Site-3 has the best grade (CaO 52.39%, MgO 1.07%) and an estimated 10.5 million tonnes. Detailed exploration is needed to prove grade and reserve so that the site can be auctioned.
Aim and objectives: to delineate the Dongkola marble deposit accurately; to prove its grade and geological reserve; to assess its suitability for mining; and to recommend a mine plan or further work. Scope and limits: the work covers surface mapping, pits, trenches and drilling within the licence area only, and the reserve is limited by the number of drill holes and accessibility.
Study area: Site-3 lies about 2 km south-east of Dongkola Goenpa in Paro Dzongkhag, a two-and-a-half-hour walk from Khariphu village (no vehicle road yet). It lies in the temperate zone, with steep forested slopes drained by small streams that flow to the Paro Chhu; cool temperate climate with monsoon rain and winter snow; vegetation of blue pine, mixed conifer and broadleaf forest with rhododendron, and wildlife typical of temperate forest, which must be considered for environmental clearance."""),
    it("Geological setting: Describe the regional and local geology of the area.", 6,
       [("Regional: Paro Formation (Lesser/ Higher Himalaya setting, metasedimentary succession of quartzite, schist, marble), tectonic position", 2), ("Local: footwall to hanging wall - micaceous quartzite with mica-schist; crystalline marble; massive quartzite", 2), ("Marble properties and structure: greyish white, medium to coarse, hard and compact; N80E to E-W, 20-25 degree dip NW to N", 2)],
       """Regional geology: the area lies in the Paro Formation, a package of garnet-mica schist, quartzite, marble and calc-silicate rock in western Bhutan that is flanked by Higher (Greater) Himalayan rocks; it is metamorphosed to medium-high grade and its exact tectonic correlation is still debated.
Local geology: the succession from the footwall (bottom) to the hanging wall (top) is micaceous quartzite with mica-schist, then crystalline marble, then massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact, which indicates good quality for industrial use. In the Dongkola area the beds trend N80E to E-W and dip 20 to 25 degrees towards the north-west to north (gentle dip), so the marble band forms a gently dipping layer between quartzites; the outcrop will form a wide belt on the slope and its thickness can be found from cross-sections. Folds, faults and joints should be mapped because they affect reserve continuity and mining."""),
    it("Materials and methods: Outline the exploration programme you will undertake (mapping, pitting and trenching, drilling, sampling and analysis), with scales, numbers and spacings you decide.", 16,
       [("Topographic survey (total station/ DGPS) and large-scale geological mapping (e.g. 1:2000 over about 1 km2, traverses 50-100 m apart)", 4), ("Pitting and trenching: trenches across strike every 50-100 m, pits on the outcrop; logging and channel sampling", 4),
        ("Diamond drilling: e.g. 8-10 holes on a 100 m grid, inclined to cut the 20-25 degree dipping beds, core recovery above 90%, logs, photos, storage", 4), ("Sampling and lab analysis: channel/ core samples (1 m), QA/QC, XRF/ chemical analysis of CaO, MgO, SiO2, LOI; density and petrography", 4)],
       """1. Topographic survey and geological mapping: set out a grid with a total station or DGPS and make a topographic map at 1:1000 to 1:2000; map the deposit at the same large scale (for example 1:2000) over about 1 km2 along traverses 50 m apart across the strike, recording rock type, contacts, strike and dip, folds, faults, joints, weathering and sample points.
2. Pitting and trenching: dig trenches across strike every 50 to 100 m (for example 10 trenches 20-30 m long) and shallow pits where cover is thick, to expose the marble and its contacts; log, photograph and channel-sample them.
3. Diamond drilling: drill about 8 to 10 inclined holes on a grid of about 100 m x 100 m (spacing to be tightened if the continuity is poor), designed to cut the 20-25 degree north-west dipping beds at a high angle and to reach the footwall quartzite; use triple tube or wireline to get at least 90% core recovery, then log, photograph, split and store the core.
4. Sampling and analysis: collect channel samples from trenches and 1 m (or lithology-based) core samples, with duplicates, standards and blanks; analyse CaO, MgO, SiO2, Al2O3, Fe2O3 and loss on ignition (XRF or wet chemistry) at an accredited laboratory, plus whiteness, density (specific gravity 2.5) and thin-section petrography.
5. Cross-sections and modelling: construct geological cross-sections from the map, trenches and boreholes, then estimate the reserve. Health, safety, environmental management and community consultation continue throughout."""),
    it("Results and discussion: Explain how you will calculate the proven reserve by the cross-sectional method (specific gravity 2.5) and what the geological map and sections should show.", 12,
       [("Method: area of marble on each section; volume between sections = mean of two areas x distance (end sections by cone/ wedge rule); tonnage = volume x SG 2.5", 4), ("Worked illustration: 8 sections 100 m apart, mean area 6000 m2 gives 4.2 million m3 x 2.5 = 10.5 Mt (agrees with the given reserve)", 4),
        ("Geological map and sections: structure, rock types, pits, trenches, boreholes, sample lines and section lines; legend, title, scale, north arrow, coordinates, reference; grade discussion (CaO above 52%, MgO low, suitable for chicken feed, lime, filler)", 4)],
       """Reserve calculation (cross-sectional method): draw cross-sections across strike through the boreholes and trenches; measure the area of marble (A) on each section; the volume between two adjacent sections a distance d apart is V = d x (A1 + A2) / 2, and the end blocks are taken as wedges, V = d x A / 2 (or a cone); then tonnage = volume x specific gravity (2.5). Use only proven (drill-intersected) blocks for the proven reserve and apply a mining loss factor if required.
Illustration (to show the working; not measured data): with 8 sections 100 m apart there are 7 blocks; if the mean section area is 6000 m2, volume = 7 x 100 x 6000 = 4.2 million m3, and tonnage = 4.2 million x 2.5 = 10.5 million tonnes, which is the reserve estimated by the regional mapping. Real values must come from the measured sections.
Geological map and sections: the sketch map should show the three rock units (micaceous quartzite and mica-schist, marble, massive quartzite), the strike and dip symbols (N80E to E-W, 20-25 degrees NW to N), faults and folds, the locations of pits, trenches, boreholes and sample lines, and the section lines; it must include title, legend, scale bar, north arrow, grid coordinates, author and date. The cross-sections should show the marble band between the quartzites, the borehole traces and the topography.
Discussion: with CaO of about 52% and MgO about 1%, the marble is a high-purity calcium marble suitable for chicken feed and animal-feed grade calcium carbonate, lime, filler and chemical use; variation of grade across the deposit, silica from quartzite, waste thickness and slope stability should be discussed."""),
    it("Conclusions and recommendations: State the conclusions, recommendations (including the mining plan, environment and auction) and the references you will cite.", 8,
       [("Conclusions: deposit extent, thickness, grade, proven reserve", 2), ("Recommendations: auction after approval, mine plan (bench mining), road access, environmental clearance/ EIA, community and safety, further drilling for deeper parts", 3), ("References: DGM regional mapping report, Gansser (1983), Long et al. papers on Paro Formation, laboratory reports, JORC/ national code guidelines", 3)],
       """Conclusions: the Dongkola Site-3 marble is a continuous, gently dipping band of high-purity crystalline marble between micaceous quartzite and massive quartzite; detailed exploration has delineated its extent and thickness and proved the grade (CaO about 52%, MgO about 1%) and a reserve of about 10.5 million tonnes (specific gravity 2.5), subject to the measured data.
Recommendations: report the reserve in a recognised code (JORC or the national guideline) and submit it to the Department of Geology and Mines for approval; auction the site; plan bench mining with safe slopes and waste dumping away from streams; build an access road with proper drainage; carry out environmental clearance (EIA) and community consultation, since the site is in a temperate forest and watershed; drill deeper and further along strike to extend the reserve; and monitor grade control during mining.
References: Department of Geology and Mines regional mapping report (2016-17); Gansser (1983) Geology of the Bhutan Himalaya; published papers on the Paro Formation (for example Long et al. 2011); the laboratory assay certificates; and the national mineral reporting guidelines."""),
])
PATTERN = STANDARD

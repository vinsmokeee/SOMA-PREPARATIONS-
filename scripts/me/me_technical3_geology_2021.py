"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2021 - real paper (PDF sent by the founder,
30 Nov 2026).
Standard pattern, same as the 2025 Geology paper (the latest), so it is ADDED to the pattern: 30 MCQs, four short answers
x 5, two case options x 50. No re-layout needed: Part II is 4 x 5 as printed (no part marks printed - marks split in the
key points); both cases already total 50 and keep their printed marks (Case I report sections 5/5/10/20/5/5, Case II
essay parts 5/10/10/15/10).
Figures: none in the paper (Case I asks students to draw a map and cross-sections - drawing answers).
Repeats: none (checked against the live Geology bank). Similar but kept (different question): MCQ 1 (uniformitarianism,
asked the other way round), MCQ 29 (fossiliferous limestones; a 2022 MCQ asks which zones commonly contain fossils),
Case II (landslide essay; the 2022 and 2024 landslide cases ask for site reports).
Replaced by new MCQs (marked new): 9 (highest friction angle - limestone and sandstone ranges overlap, no single
answer), 10 (not effective for flow-type landslides - retaining wall, shotcrete and pile walls are all weak against flows),
16 (electrical insulator - muscovite and talc (steatite) both used), 23 (regulations in force - time-dependent, the law
has been under revision), 24 (formation hosting Bhurkhola and Dolpani tungsten - not confirmed), 26 (rock type of the
Surey Formation - not confirmed), 27 (cement raw material mined at Mauree, Dagana - not confirmed).
SAQ 2 (Tethyan Himalayan Zone) and SAQ 3 (policies and laws, as at 2021) use Bhutan geology and law described in general
terms; formation names, ages and thicknesses should be checked by an expert. Case I reserve figures are illustrative
(the paper gives no section areas) and labelled as assumptions.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2021, batch 1"
GROUP_TAG = "geo2021"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]

MCQ = r"""[
 {
  "n": 1,
  "stem": "Geologic principle that states that the physical, chemical and biological laws that operate today were also operated in the geologic past is known as",
  "opts": [
   "Superposition",
   "Original Horizontality",
   "Uniformitarianism",
   "Lateral Continuity"
  ]
 },
 {
  "n": 2,
  "stem": "The property of mineral’s toughness or its resistance to breaking or deforming is called",
  "opts": [
   "Hardness",
   "Tenacity",
   "Fracture",
   "Cleavage"
  ]
 },
 {
  "n": 3,
  "stem": "Which of the following is NOT a common rock-forming mineral?",
  "opts": [
   "Orthoclase",
   "Albite",
   "Hornblende",
   "Kyanite"
  ]
 },
 {
  "n": 4,
  "stem": "An extrusive equivalent of granite is",
  "opts": [
   "Granodiorite",
   "Rhyolite",
   "Granite gneiss",
   "Monzogranite"
  ]
 },
 {
  "n": 5,
  "stem": "Which of the following is NOT a principal ore of copper?",
  "opts": [
   "Cassiterite",
   "Chalcopyrite",
   "Chalcocite",
   "Bornite"
  ]
 },
 {
  "n": 6,
  "stem": "Metal ore commonly occur as banded sedimentary formation is called",
  "opts": [
   "Bauxite",
   "Magnetite",
   "Sphalerite",
   "Molybdenite"
  ]
 },
 {
  "n": 7,
  "stem": "Host rock of diamond is known as",
  "opts": [
   "Basalt",
   "Pegmatite",
   "Andesite",
   "Kimberlite"
  ]
 },
 {
  "n": 8,
  "stem": "A weathered bedrock which still retains the original lithic fabric is called",
  "opts": [
   "Regolith",
   "Pedolith",
   "Saprolite",
   "Colluvium"
  ]
 },
 {
  "n": 9,
  "stem": "Which one of the following rocks has the highest friction angle?",
  "opts": [
   "Shale",
   "Limestone",
   "Schist",
   "Sandstone"
  ]
 },
 {
  "n": 10,
  "stem": "Which one of the following measures is NOT effective for eliminating flow type of landslide?",
  "opts": [
   "Retaining Wall",
   "Drainage",
   "Shotcreting",
   "Pile Walls"
  ]
 },
 {
  "n": 11,
  "stem": "Which slope condition is likely to experience higher probability of slope failure?",
  "opts": [
   "Topographic slope in different direction but with lower slope amount than dip of bedrock.",
   "Topographic slope in same direction but with lower slope amount than dip of bedrock.",
   "Topographic slope in different direction but with same slope amount as dip of bedrock.",
   "Topographic slope in same direction and with same slope amount as dip of bedrock."
  ]
 },
 {
  "n": 12,
  "stem": "The dipping rock units between the crest of an anticline and the trough of a syncline is called",
  "opts": [
   "Plunge",
   "Fold axis",
   "Limb",
   "Lineation"
  ]
 },
 {
  "n": 13,
  "stem": "The location where Earth’s Magnetic field dips vertically into the Earth is known as",
  "opts": [
   "True North",
   "Magnetic North",
   "Equator",
   "Tropic of Cancer"
  ]
 },
 {
  "n": 14,
  "stem": "Thrust Fault is related to",
  "opts": [
   "Compressional Stress Regime.",
   "Shear Stress Regime.",
   "Tensional Stress Regime.",
   "None of the above"
  ]
 },
 {
  "n": 15,
  "stem": "Which one of the following is a type of coal?",
  "opts": [
   "Illite",
   "Smectite",
   "Kaolin",
   "Lignite"
  ]
 },
 {
  "n": 16,
  "stem": "Which one of the following mineral is used as insulator in electrical applications?",
  "opts": [
   "Apatite",
   "Fluorite",
   "Muscovite",
   "Talc"
  ]
 },
 {
  "n": 17,
  "stem": "Which of the following scale of mapping is recommended in exploration to prove reserve and grade of a mineral deposit/",
  "opts": [
   "1:1000",
   "1:25000",
   "1:50000",
   "1:100000"
  ]
 },
 {
  "n": 18,
  "stem": "_________________ is the softest mineral among the following minerals.",
  "opts": [
   "Quartz",
   "Fluorite",
   "Orthoclase",
   "Apatite"
  ]
 },
 {
  "n": 19,
  "stem": "The attitude of bed N45°W/30°SW can be represented by azimuth dip and dip direction as",
  "opts": [
   "30/315",
   "30/135",
   "30/225",
   "30/045"
  ]
 },
 {
  "n": 20,
  "stem": "Which type of evaporite mineral deposit is found in Bhutan?",
  "opts": [
   "Halite",
   "Marble",
   "Shale",
   "Gypsum"
  ]
 },
 {
  "n": 21,
  "stem": "South Tibetan Detachment (STD) between GHS and Tethyan Himalayan Zone is a",
  "opts": [
   "Normal Fault",
   "Thrust Fault",
   "Reverse Fault",
   "Unconformity"
  ]
 },
 {
  "n": 22,
  "stem": "Which Formation in Bhutan is known for graphite deposit?",
  "opts": [
   "Gondwana Formation",
   "Paro Formation",
   "Phuentsholing Formation",
   "Chekha Formation"
  ]
 },
 {
  "n": 23,
  "stem": "Regulations that govern the management of geoscientific and mining activities in Bhutan is",
  "opts": [
   "Mines and Minerals Management Act of the Kingdom of Bhutan 1995",
   "Mines and Minerals Management Act of the Kingdom of Bhutan 2002",
   "Mines and Minerals Management Regulations 1995",
   "Mines and Minerals Management Regulations 2002"
  ]
 },
 {
  "n": 24,
  "stem": "Which of the following Formation host Bhurkhola and Dolpani tungsten mineralization?",
  "opts": [
   "Jaishidanda Formation",
   "Pangsari Formaiton",
   "Chekha Formation",
   "Shumar Formation"
  ]
 },
 {
  "n": 25,
  "stem": "Kaktang Thrust separates",
  "opts": [
   "Tethyan Himalayan Zone from GHS",
   "Tethyan Himalayan Zone from LHS",
   "Structurally-Lower GHS from Structurally-Higher GHS",
   "Structurally-Lower LHS from Structurally-Higher LHS"
  ]
 },
 {
  "n": 26,
  "stem": "The Rock type which is pre-dominantly found in Surey Formation is",
  "opts": [
   "Schist",
   "Shale",
   "Slate",
   "Phyllite"
  ]
 },
 {
  "n": 27,
  "stem": "Which of the following raw material for cement manufacturing is mined from Mauree under Lhamoi Dzingkha Dungkhag, Dagana Dzongkhag?",
  "opts": [
   "Limestone",
   "Iron Ore",
   "Silica Sand",
   "Gypsum"
  ]
 },
 {
  "n": 28,
  "stem": "In Bhutan, highest metamorphic grade or granulite facies of rocks are found in",
  "opts": [
   "Tethyan Himalayan Zone",
   "Sub-Himalayan Zone",
   "LHS",
   "GHS"
  ]
 },
 {
  "n": 29,
  "stem": "Fossiliferous limestones are found in",
  "opts": [
   "GHS",
   "LHS",
   "Tethyan Himalayan Zone",
   "Gondwana Formation"
  ]
 },
 {
  "n": 30,
  "stem": "Which of the geological hazards in Bhutan is commonly triggered by heavy precipitation?",
  "opts": [
   "Glacial Lake Outburst Floods",
   "Landslide Dammed Outburst Floods",
   "Earthquakes",
   "Landslides"
  ]
 }
]"""

KEY = {
    1: ("c", "Uniformitarianism (Hutton, Lyell): the same natural laws and processes operating today operated in the past - 'the present is the key to the past'."),
    2: ("b", "Tenacity is a mineral's resistance to breaking, bending or deforming (brittle, malleable, sectile, flexible, elastic)."),
    3: ("d", "Kyanite is a metamorphic index mineral, not a common rock-forming mineral; orthoclase, albite and hornblende are."),
    4: ("b", "Rhyolite is the fine-grained volcanic (extrusive) rock with granite's composition."),
    5: ("a", "Cassiterite (SnO2) is the ore of tin; chalcopyrite, chalcocite and bornite are copper ores."),
    6: ("b", "Banded iron formations are chemical sedimentary iron ores of magnetite and hematite bands with chert."),
    7: ("d", "Diamonds are brought up from the mantle in kimberlite (and lamproite) pipes."),
    8: ("c", "Saprolite is chemically weathered bedrock that still keeps the original rock fabric (texture and structure)."),
    11: ("d", "When the slope faces the same way as the bedding and is as steep as the dip, beds are parallel to the slope (dip slope) and slide easily once undercut."),
    12: ("c", "The limb is the part of a fold between the hinge of an anticline and the hinge of the adjacent syncline."),
    13: ("b", "At the magnetic north (dip) pole the field lines point vertically into the Earth (inclination 90°)."),
    14: ("a", "Thrust (low-angle reverse) faults form under horizontal compression."),
    15: ("d", "Lignite (brown coal) is a low-rank coal; illite, smectite and kaolin are clay minerals."),
    17: ("a", "Proving reserves and grade needs detailed deposit-scale mapping, e.g. 1:1000-1:2000."),
    18: ("b", "Mohs hardness: fluorite 4, apatite 5, orthoclase 6, quartz 7 - fluorite is the softest."),
    19: ("c", "Strike N45°W = 315°; dip towards SW means dip direction 315° - 90° = 225°; so 30/225."),
    20: ("d", "Gypsum is mined in Bhutan (Khothakpa, Pema Gatshel); marble and shale are not evaporites and no halite deposits are known."),
    21: ("a", "The South Tibetan Detachment is a north-dipping low-angle normal fault system (extensional) above the Greater Himalaya."),
    22: ("b", "Graphite occurs as graphite schist in the Paro Formation (e.g. Khepchishi hill, Chele La, Haa)."),
    25: ("c", "The Kakhtang Thrust lies within the Greater Himalayan Sequence, placing structurally higher GHS rocks over structurally lower GHS."),
    28: ("d", "The highest-grade rocks (upper amphibolite to granulite facies, with migmatites and leucogranites) are in the Greater Himalayan Sequence."),
    29: ("c", "Fossiliferous limestones occur in the weakly metamorphosed Paleozoic-Mesozoic sediments of the Tethyan Himalayan Zone."),
    30: ("d", "Most landslides in Bhutan are triggered by intense or prolonged monsoon rainfall."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "In the Mohr-Coulomb shear strength equation τ = c + σn tan φ, the symbol φ stands for", ["Cohesion", "Angle of internal friction", "Pore water pressure", "Unit weight"], "b",
            "φ is the angle of internal (shearing) friction; c is cohesion and σn the normal stress on the failure plane."),
    new_mcq(2, T, "Which measure is most effective in lowering pore water pressure within a landslide mass?", ["Shotcreting the slope face", "Horizontal (sub-horizontal) drains", "Loading the crest of the slope", "Removing vegetation"], "b",
            "Horizontal drains drilled into the slope lower the groundwater table and pore pressure, increasing effective stress and shear strength."),
    new_mcq(3, T, "Which mineral is the principal ore of lead?", ["Sphalerite", "Galena", "Pyrite", "Magnetite"], "b",
            "Galena (PbS) is the main lead ore; sphalerite is zinc sulphide, pyrite iron sulphide and magnetite an iron oxide."),
    new_mcq(4, T, "Under the UNFC/ JORC classification, which mineral resource category has the highest geological confidence?", ["Inferred", "Indicated", "Measured", "Reconnaissance"], "c",
            "Measured resources are the best known (closely spaced sampling); then indicated and inferred."),
    new_mcq(5, T, "Tungsten is mainly obtained from which minerals?", ["Wolframite and scheelite", "Cassiterite and rutile", "Chromite and ilmenite", "Bauxite and gibbsite"], "a",
            "Wolframite ((Fe,Mn)WO4) and scheelite (CaWO4) are the tungsten ores."),
    new_mcq(6, T, "Phyllite is a low-grade metamorphic rock formed mainly from", ["Granite", "Shale or mudstone", "Limestone", "Basalt"], "b",
            "Shale/ mudstone becomes slate, then phyllite, then schist with increasing metamorphic grade."),
    new_mcq(7, T, "In cement manufacture, which mineral is ground with the clinker to control the setting time?", ["Gypsum", "Quartz", "Dolomite", "Halite"], "a",
            "About 3-5% gypsum is added to clinker to retard the rapid setting of tricalcium aluminate."),
    saq(1, T, "Discuss two forces which drive geological processes with examples. (5 marks)",
        [("Internal (endogenic) force: Earth's internal heat (radioactive decay, primordial heat) driving mantle convection and plate tectonics", 1.5),
         ("Examples: mountain building/ folding and faulting (Himalaya), earthquakes, volcanism, metamorphism, magmatism", 1),
         ("External (exogenic) force: solar energy driving the atmosphere and water cycle, acting with gravity", 1.5),
         ("Examples: weathering, erosion and transport by rivers, glaciers, wind, mass movement (landslides), deposition and formation of sedimentary rocks", 1)],
        "Geological processes are driven by two main forces (energy sources).\n1. Internal (endogenic) forces come from the Earth's internal heat - heat left from the planet's formation and heat produced by radioactive decay of uranium, thorium and potassium. This heat drives mantle convection, which moves lithospheric plates (plate tectonics). Examples: collision of the Indian and Eurasian plates building the Himalaya by folding and thrusting; earthquakes along faults such as the Main Frontal Thrust; volcanism and magmatism at plate boundaries and hotspots; regional metamorphism; and uplift of land.\n2. External (exogenic) forces come from solar energy, which drives the atmosphere and the water cycle, acting together with gravity at the surface. Examples: physical and chemical weathering of rocks; erosion and transport by rivers, glaciers, wind and waves; mass movements such as landslides and rockfalls under gravity; deposition of sediments in valleys, lakes and the sea and their lithification into sedimentary rocks.\nInternal forces build relief (constructive), while external forces wear it down (destructive and levelling); together they drive the rock cycle."),
    saq(2, T, "Briefly explain about Tethyan Himalayan Zone such as age range, spatial distribution, stratigraphic zone thickness, rock types and its petrogenesis, and mineral resources. (5 marks)",
        [("Age range: Neoproterozoic/ Cambrian to Mesozoic (Cretaceous; Eocene in the wider Himalaya)", 1),
         ("Spatial distribution: northernmost zone above the South Tibetan Detachment along the northern border; outliers (klippen/ synforms) on the Greater Himalaya in central and western Bhutan (e.g. Tang Chu/ Bumthang, Lingshi)", 1),
         ("Thickness: a thick sedimentary pile, several kilometres (up to about 10 km across the Himalaya)", 1),
         ("Rock types and petrogenesis: sandstone/ quartzite, shale/ slate, phyllite, limestone (fossiliferous), dolomite, marble at the base (Chekha Formation); deposited on the passive northern margin of the Indian plate in the Tethys Ocean, weakly metamorphosed during Himalayan collision", 1.5),
         ("Mineral resources: limestone, dolomite, marble/ building stone; minor base metals and others reported", 0.5)],
        "The Tethyan Himalayan Zone (Tethyan Himalayan Sequence) is the uppermost tectonic unit of the Himalaya, separated from the Greater Himalayan Sequence below by the South Tibetan Detachment (a normal fault system).\nAge range: Neoproterozoic to Mesozoic sediments (Cambrian to Cretaceous in most of the Himalaya, locally up to Eocene); in Bhutan the sequence starts with the Neoproterozoic-Cambrian Chekha Formation and includes Paleozoic and Mesozoic units.\nSpatial distribution: it forms the northernmost belt along the border with Tibet, and in Bhutan is also preserved as large outliers (klippen or synformal remnants) resting on the Greater Himalaya, for example in the Tang Chu/ Bumthang area of central Bhutan and around Lingshi in the north-west.\nThickness: a thick sedimentary pile of several kilometres (up to about 10 km in the Himalaya as a whole).\nRock types and petrogenesis: quartzite and sandstone, shale, slate and phyllite, limestone (often fossiliferous) and dolomite, with marble and schist near the base where metamorphism was higher. They were deposited in shallow-marine to shelf environments on the passive northern margin of the Indian plate facing the Tethys Ocean, and were folded, thrust and weakly metamorphosed (low grade) during the India-Asia collision; the fossils preserve their ages.\nMineral resources: mainly carbonate rocks - limestone, dolomite and marble - and building stone; minor base-metal occurrences are reported. Remote, high and protected locations limit exploitation."),
    saq(3, T, "Briefly discuss Policies and Laws that govern Geoscience and Mining Sector in Bhutan. (5 marks)",
        [("Constitution: mineral resources vest in the State (Article 1); environment and 60% forest cover (Article 5)", 1),
         ("Mines and Minerals Management Act 1995 and Mines and Minerals Management Regulations 2002: licences for exploration and mining, leases, royalties, mine closure and reclamation, safety; administered by the Department of Geology and Mines", 1.5),
         ("Mineral Development Policy 2017: strategic minerals to state-owned enterprises, value addition, sustainable and equitable use, environment and community benefits", 1),
         ("Related environmental and land laws: National Environment Protection Act 2007, Environmental Assessment Act 2000 (environmental clearance), Forest and Nature Conservation Act, Land Act 2007, Water Act 2011, Waste Prevention and Management Act 2009; local government and community consultation", 1.5)],
        "The geoscience and mining sector in Bhutan (as at 2021) is governed by:\n1. The Constitution of the Kingdom of Bhutan (2008): Article 1 vests rights over mineral resources in the State, to be regulated by law; Article 5 requires protection of the environment and at least 60% forest cover, which mining must respect.\n2. The Mines and Minerals Management Act 1995: the main law; the State owns all minerals; it provides for licences for exploration and mining leases, royalties and fees, environmental protection, mine reclamation and safety, and gives the Department of Geology and Mines (Ministry of Economic Affairs) the role of regulator.\n3. The Mines and Minerals Management Regulations 2002 (with later amendments): detailed procedures for applications, exploration licences, mining leases, royalty and mineral rent, mine plans, environmental restoration and closure, inspection, safety and penalties.\n4. The Mineral Development Policy 2017: aims at sustainable, equitable and efficient use of minerals; strategic minerals (e.g. coal, gypsum, dolomite, limestone, graphite) to be developed by state-owned enterprises; value addition within the country; benefit sharing with communities; and environmental safeguards.\n5. Related laws: the National Environment Protection Act 2007 and the Environmental Assessment Act 2000 (environmental clearance and EIA for mines and quarries, with the National Environment Commission); the Forest and Nature Conservation Act 1995 (forestry clearance); the Land Act 2007 (lease of state land); the Water Act 2011; the Waste Prevention and Management Act 2009; and labour and occupational safety rules. Geoscience work is also guided by DGM standards and guidelines for exploration, geological mapping and hazard assessment. (The mining law has since been under revision; candidates should state the law in force at the time of answering.)"),
    saq(4, T, "Explain Prospecting and Exploration. (5 marks)",
        [("Prospecting: first stage - searching a large area for signs of mineralisation (outcrops, float, gossans, alteration, old workings), with regional mapping, stream sediment/ soil geochemistry, remote sensing and reconnaissance geophysics", 2),
         ("Exploration: detailed investigation of a prospect to establish size, shape, grade, quality and continuity of a deposit - detailed mapping (1:1000-1:2000), pitting, trenching, drilling, systematic sampling and assay, geophysics, beneficiation tests", 2),
         ("Outcome/ difference: prospecting finds targets (low cost, large area); exploration proves resources/ reserves (UNFC/ JORC categories) for feasibility and mining decisions", 1)],
        "Prospecting is the first stage in the search for minerals: the systematic search of a relatively large area for signs that a mineral deposit may exist. It uses regional and reconnaissance geological mapping (e.g. 1:50,000-1:25,000), study of old reports and workings, satellite imagery, panning and stream-sediment and soil geochemical sampling, examination of outcrops, float, gossans and alteration zones, and reconnaissance geophysics. It is relatively cheap, covers large areas and ends with the identification of promising targets (prospects).\nExploration is the detailed investigation of a prospect to find out whether it is a deposit worth mining. It establishes the size, shape, depth, grade, quality and continuity of the mineralisation by detailed topographic survey and geological mapping (1:5,000-1:1,000), pitting and trenching, systematic channel and core sampling with assays, detailed geophysics, drilling on a planned grid, mineralogical and beneficiation tests and reserve/ resource estimation (e.g. under UNFC or JORC as inferred, indicated and measured). It is more costly and ends with a resource estimate and feasibility study on which mining decisions are based.\nIn short, prospecting finds where a deposit may be; exploration proves how much is there and whether it can be mined economically."),
]
C1 = """CASE I
Bhutan Himalaya is blessed with huge geological potential of construction material resources. The demand for construction materials (stones and aggregates) from our neighbouring countries like India and Bangladesh are significant. Considering its economic potential, the Ministry of Economic Affairs has identified prospective stone quarry sites of quartzite and amphibolite within Daling-Shumar Group in southern Bhutan.
You are assigned as Team Leader to conduct detailed geological assessment of a prospective stone quarry site at Kamji area under Geling Gewog, Chhukha Dzongkhag.
Write a geological report for the detailed assessment works carried out. The report must be written based on detailed geological map, cross-sections, geotechnical and geochemical assay results. Other important components to include are large-scale geological map, cross-sections, table of content, acknowledgement, appendices, figures, field pictures, tables etc.
The following information can be used to write the report.
1. Introduction: background including literature review, desktop planning and purpose of the study; concise description of the study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Daling-Shumar Group. Local geology: Quartzite - closely jointed, some are milky white with a possibility of ferro-silicon grade; thickness 100 to 200 m; strike variable but dominantly NW-SE, average dip 45°, dip direction variable but dominantly NE. Amphibolite - widely jointed, occurs as sills within quartzite bands; thickness 15 to 20 m; strike and dip similar to the quartzite.
3. Detailed geological assessment (methodology and results): topographical survey and geological mapping at a large scale; pitting and trenching (decide their numbers and spacing based on the scope of work and the scale of mapping); diamond drilling (decide whether it is required based on the nature of the deposit; if required, decide the number and spacing of boreholes based on the characteristics of the target rocks, scope of work and scale of mapping; if not required, justify why); sampling of target rocks for different geotechnical tests for their use in various civil engineering works; decide whether geochemical analysis of the samples is required and define its purpose (if not required, justify why); construction of a detailed geological map containing structural data, rock types, location of pits, trenches, boreholes (if any), samples or sampling lines and cross-section lines, with all mandatory map elements (scale bar, legend, title etc.); construction of geological cross-sections; calculation of the geological (proven) reserve by the cross-sectional method, taking the specific gravity of quartzite and amphibolite as 2.65 and 2.85 respectively.
4. Conclusions and recommendations."""
C2 = """CASE II
Landslide Inventory carried out by the Department of Geology and Mines in four southern Dzongkhags of Bhutan show dense spatial distribution of landslides. These landslides pose great threats to lives and properties of people of Bhutan.
Write an essay on landslide covering the topics below."""
Q += case(GROUP_TAG, 1, T, C1, issues=DRAW + ["Site facts beyond the case text (section areas, dimensions, test values, tonnages) are illustrative assumptions in the model answer."], items=[
    ("Report section 1: Introduction.", 5,
     [("Background and literature: demand for stones/ aggregates in India and Bangladesh, MoEA identification of quartzite/ amphibolite sites in the Daling-Shumar Group, previous work (GSI/ DGM maps); desktop planning (imagery, toposheets)", 2),
      ("Purpose/ objectives and study area: location (Kamji, Geling Gewog, Chhukha), access, topography, drainage, subtropical climate, flora and fauna", 3)],
     "Background: Bhutan has large resources of construction stone, and demand for stone and aggregates from India and Bangladesh is significant; the Ministry of Economic Affairs has identified prospective quartzite and amphibolite quarry sites in the Daling-Shumar Group of southern Bhutan. Literature review: regional geological maps and reports (Gansser 1983; GSI and Department of Geology and Mines mapping; Long et al. 2011) describe the Daling-Shumar Group. Desktop planning: satellite imagery, topographic sheets and the DEM were studied to plan traverses, pits, trenches and boreholes. Purpose: to map the deposit in detail, characterise the rocks for use as construction material (and possible ferro-silicon grade quartzite), estimate the proven reserve and recommend whether a quarry can be developed. Study area: Kamji area, Geling Gewog, Chhukha Dzongkhag, reached by road from the Phuentsholing-Thimphu highway (distance to be stated); steep hill slopes drained by small streams flowing to the main river; subtropical climate with hot, wet summers and heavy monsoon rain; subtropical broadleaf forest with associated wildlife."),
    ("Report section 2: Geological Setting.", 5,
     [("Regional geology: Lesser Himalayan zone; Daling-Shumar Group (Shumar Formation quartzite, Daling Formation phyllite/ schist), position relative to the MBT and MCT, Proterozoic age, low-grade metamorphism", 2),
      ("Local geology: quartzite (closely jointed, milky white bands, 100-200 m thick, NW-SE strike, 45° NE dip) with amphibolite sills (widely jointed, 15-20 m, same attitude); soil cover and structures", 3)],
     "Regional geology: Bhutan is divided from south to north into the Sub-Himalaya (Siwaliks), Lesser Himalaya, Greater Himalaya and Tethyan Himalaya, separated by the MFT, MBT, MCT and the South Tibetan Detachment. The study area lies in the Lesser Himalaya, in the Proterozoic Daling-Shumar Group: the Shumar Formation of quartzite with phyllite and metabasic (amphibolite) bodies, and the overlying Daling Formation of phyllite and schist, metamorphosed to greenschist-lower amphibolite facies and folded and thrust during the Himalayan collision.\nLocal geology: the deposit consists of quartzite, closely jointed, white to grey, with some milky white bands that may be of ferro-silicon grade, 100-200 m thick, striking dominantly NW-SE and dipping on average 45° to the NE (attitude locally variable). Amphibolite occurs as sills within the quartzite, dark green to black, medium grained, widely jointed, 15-20 m thick, with the same strike and dip as the quartzite. Thin soil and colluvium cover the lower slopes."),
    ("Report section 3: Materials and Methods.", 10,
     [("Topographic survey (total station/ DGPS/ drone) and large-scale geological mapping (1:1000-1:2000) along traverses across strike", 2),
      ("Pitting and trenching: numbers and spacing decided and justified (e.g. trenches across strike every 50 m, pits where cover is thick)", 2),
      ("Diamond drilling: decision with justification (e.g. a few inclined holes on section lines to prove depth continuity, jointing and weathering, or not required where outcrop and quarry depth are well exposed)", 2),
      ("Sampling for geotechnical tests (specific gravity, water absorption, aggregate crushing/ impact values, Los Angeles abrasion, soundness, UCS, flakiness, alkali-silica reactivity)", 2),
      ("Geochemical analysis: decision and purpose (SiO2, Fe2O3, Al2O3, etc. for ferro-silicon grade quartzite; deleterious constituents) and QA/QC", 2)],
     "1. Topographic survey with total station/ DGPS (or drone photogrammetry) to make a 1:1000 contour base map of the lease area.\n2. Detailed geological mapping at 1:1000 along traverses about 25 m apart across the NW-SE strike, recording lithology, contacts, foliation and bedding (strike/ dip), joint sets (orientation, spacing, aperture), weathering and overburden.\n3. Pitting and trenching: trenches across strike at about 50 m intervals along the deposit (e.g. 6-8 trenches over 300-400 m strike length) to expose contacts and the amphibolite sills; pits at about 50 m spacing where soil cover is thick, to measure overburden thickness.\n4. Diamond drilling: a building-stone deposit of thick, uniform, well-exposed quartzite needs much less drilling than a metallic ore. A few inclined holes (e.g. 3-4 holes, one or two per main section line about 100 m apart, 40-60 m deep, drilled to the SW to cut the NE-dipping beds) are justified to prove continuity and quality at depth, the thickness of the amphibolite sills, depth of weathering and joint frequency (RQD) for the proven reserve. (If exposure on steep slopes proves the full quarry depth, drilling can be reduced, with the justification stated.)\n5. Sampling for geotechnical tests: fresh rock and core samples from each rock type for specific gravity and water absorption, aggregate crushing value, aggregate impact value, Los Angeles abrasion value, soundness, uniaxial compressive strength, flakiness and elongation indices, and alkali-silica reactivity, following IS/ BS/ ASTM methods, to judge suitability for concrete, road and rail ballast and riprap.\n6. Geochemical analysis: required for the milky white quartzite to check ferro-silicon grade (SiO2 content, about 97-98% or more, and low Fe2O3, Al2O3, CaO, P and S) and useful for aggregates to detect deleterious constituents (sulphides, reactive silica); channel and core samples analysed by XRF or wet chemistry, with QA/QC (duplicates, blanks, standards). For the amphibolite, geochemistry is not essential as it is used only as stone; petrography is sufficient.\n7. Compilation in GIS: geological map, cross-sections, and reserve calculation."),
    ("Report section 4: Results and Discussions.", 20,
     [("Geological map described (sketch with title, scale bar, north arrow, legend, grid/ coordinates, quartzite and amphibolite units, strike/ dip and joint symbols, pits, trenches, boreholes, sample lines, cross-section lines)", 5),
      ("Cross-sections across strike showing NE-dipping quartzite with amphibolite sills, overburden, topography, boreholes and quarry limit", 4),
      ("Geotechnical and geochemical results interpreted against specifications (e.g. AIV/ ACV < 30%, LA abrasion < 30-40%, water absorption < 2%; SiO2 for ferro-silicon)", 5),
      ("Reserve by the cross-sectional method: area on each section x distance of influence x specific gravity (2.65 quartzite, 2.85 amphibolite), with a worked example and total", 6)],
     "Geological map (sketch, drawing answer): a 1:1000 map with title, scale bar, north arrow, legend, grid coordinates, the quartzite unit and the amphibolite sills, strike and dip symbols (NW-SE strike, 45° NE dip) and joint symbols, soil cover, pits (P1, P2 ...), trenches (T1, T2 ...), boreholes, sample locations and cross-section lines A-A', B-B' ... drawn perpendicular to strike (NE-SW).\nCross-sections: drawn along the section lines, showing the hill topography, overburden, quartzite beds dipping 45° NE with one or more amphibolite sills parallel to them, borehole traces with logs, the weathered zone and the planned quarry floor and benches.\nResults (illustrative): quartzite - hard, fresh, fine to medium grained, closely jointed (blocky), giving aggregate; amphibolite - massive, widely jointed, suitable for dimension stone, riprap and aggregate. Geotechnical results compared with specifications for concrete and road aggregate, for example aggregate impact and crushing values below 30%, Los Angeles abrasion below 30-40%, water absorption below 2%, specific gravity 2.6-2.9, sound and non-reactive - indicating good construction material. Geochemistry of the milky white quartzite (e.g. SiO2 above about 97%, low iron and alumina) would show whether part of it is of ferro-silicon grade and should be mined separately.\nReserve by the cross-sectional method: on each section, the area of each rock type above the planned quarry floor is measured; volume = area x distance of influence (half the distance to the neighbouring sections on each side); tonnage = volume x specific gravity. Illustrative example (assumed figures): four sections 50 m apart over 200 m strike length; average quartzite area per section 6,000 m² -> volume 6,000 x 200 = 1,200,000 m³ -> 1,200,000 x 2.65 = 3.18 million tonnes; average amphibolite area 700 m² -> 140,000 m³ x 2.85 = 0.40 million tonnes. Total proven geological reserve about 3.6 million tonnes, from which overburden, weathered rock and pillars/ safety benches are deducted to get the mineable reserve.\nDiscussion: the deposit is large and accessible; close jointing of quartzite reduces block size (suits aggregate, not dimension stone); the dip of 45° NE means quarry faces on the SW side would be dip slopes - bench design and slope stability must consider joint and bedding orientation; drainage and dust control are needed."),
    ("Report section 5: Conclusions and Recommendations.", 5,
     [("Conclusions: rock types, quality and suitability for construction (and possible ferro-silicon grade), proven reserve, quarry feasibility", 2.5),
      ("Recommendations: quarry design (benches, safe slope angles against NE dip and joints), separate handling of high-silica quartzite, further tests/ drilling, environmental and social clearance, reclamation, dust/ drainage control, market/ transport", 2.5)],
     "Conclusions: the Kamji site contains a thick quartzite unit (100-200 m) with amphibolite sills (15-20 m), both of good geotechnical quality for construction aggregate and stone, with an estimated proven reserve of several million tonnes (about 3.6 Mt in the illustrative calculation); part of the milky white quartzite may be ferro-silicon grade. Recommendations: develop the quarry with benches about 6-10 m high and safe face angles designed against the 45° NE dip and the joint sets; mine high-silica quartzite separately if confirmed; complete further tests (ASR, petrography) and infill drilling if required; obtain environmental and forestry clearance and consult the community; plan drainage, dust and noise control, safe blasting, waste dumping and progressive reclamation; and assess transport routes and markets in India and Bangladesh."),
    ("Report section 6: References.", 5,
     [("References in a consistent style: Gansser 1983; Long et al. 2011 geologic map of Bhutan; DGM/ GSI reports on the Daling-Shumar Group; aggregate test standards (IS 2386/ BS 812/ ASTM); UNFC/ JORC reserve codes; quarry design texts", 3),
      ("Report components: title page, table of contents, acknowledgement, list of figures/ tables, field pictures, appendices (test results, assay certificates, borehole logs, reserve tables)", 2)],
     "A consistent reference list, for example: Gansser, A. (1983) Geology of the Bhutan Himalaya; Long, S. et al. (2011) Geologic map of Bhutan, Journal of Maps; Department of Geology and Mines and Geological Survey of India reports on the Daling-Shumar Group of southern Bhutan; IS 2386 / BS 812 / ASTM standards for testing aggregates; UNFC (2009)/ JORC (2012) codes for reporting reserves; a standard text on surface mining and quarry design. The report also carries a title page, abstract, table of contents, acknowledgement, list of figures and tables, field photographs, the geological map and cross-sections, and appendices with laboratory test results, assay certificates, borehole logs and reserve calculation tables."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("Definition of Landslide, Landslide Hazard and Risk.", 5,
     [("Landslide: downslope movement of a mass of rock, debris or earth under gravity", 2), ("Hazard: probability of a landslide of a given size occurring in a given area within a given period", 1.5), ("Risk: expected losses (lives, property, services) = hazard x vulnerability x elements at risk", 1.5)],
     "A landslide is the movement of a mass of rock, debris or earth down a slope under the influence of gravity (Cruden 1991). Landslide hazard is the probability that a landslide of a given magnitude will occur in a given area within a given period of time. Landslide risk is the expected degree of loss - deaths, injuries, damage to property and disruption of services - due to a landslide; it combines the hazard with the elements at risk (people, houses, roads, farmland) and their vulnerability (degree of damage, 0-1): Risk = Hazard x Vulnerability x Elements at risk."),
    ("Types of landslides.", 10,
     [("Classification by type of movement and material (Varnes 1978/ Hungr et al. 2014)", 2), ("Falls and topples", 2), ("Slides: rotational and translational (planar, wedge)", 2), ("Spreads and flows (debris flow, mudflow, earthflow, creep)", 2), ("Complex landslides; examples from Bhutan (rockfalls on highways, debris flows in southern streams)", 2)],
     "Landslides are classified by type of movement and material - rock, debris or earth (Varnes 1978, updated by Hungr et al. 2014):\n1. Falls - free fall of rock or soil from steep cliffs (rockfall on road cuts).\n2. Topples - forward rotation of blocks about a point at their base, on steep slopes with joints dipping into the slope.\n3. Slides - movement along one or more distinct surfaces: rotational slides (slumps) on curved surfaces in thick soils and weak rocks; translational slides on planar surfaces such as bedding, foliation or joints, including planar and wedge failures in rock.\n4. Lateral spreads - extension of a cohesive mass over a weak (often liquefied) layer on gentle slopes.\n5. Flows - movement like a viscous fluid: debris flows and mudflows in steep channels during heavy rain, earthflows in clayey soils, and slow creep.\n6. Complex landslides - combinations, e.g. a slide that turns into a debris flow.\nIn southern Bhutan, rockfalls and slides on road cuts, deep-seated slides in weathered phyllite and debris flows in steep streams during the monsoon are common."),
    ("Causes and Triggers of Landslides (Natural and Human).", 10,
     [("Distinguish causes (preparatory factors) from triggers", 1), ("Natural causes: steep slopes, weak/ weathered/ sheared rocks (phyllite, schist), adverse discontinuities, thick soil/ colluvium, groundwater, toe erosion by rivers, tectonic activity", 3),
      ("Natural triggers: intense or prolonged monsoon rainfall, earthquakes, rapid snowmelt, GLOF/ flash floods", 2.5), ("Human causes and triggers: road cutting and slope excavation, blasting, quarrying/ mining, deforestation, poor drainage/ irrigation leakage, loading slopes with buildings or spoil, hydropower works", 3.5)],
     "Causes (preparatory factors) make a slope susceptible over time; a trigger is the event that starts the movement.\nNatural causes: steep slopes and high relief of the young Himalaya; weak, weathered, fractured and sheared rocks (phyllite, schist, Siwalik sandstone and mudstone in the south) near major thrusts (MBT, MFT); discontinuities dipping out of the slope; thick colluvium and residual soils; high groundwater and springs; toe erosion by rivers and streams; tectonic uplift.\nNatural triggers: intense or prolonged monsoon rainfall (the most common in Bhutan, especially in the southern dzongkhags with very high rainfall), earthquakes, rapid snowmelt, flash floods and GLOFs eroding the slope toe.\nHuman causes and triggers: road construction and widening (cutting the toe, side-casting spoil), blasting, quarrying and mining, deforestation and shifting cultivation, poorly planned settlements loading slopes, leaking irrigation channels and water pipes, poor road drainage concentrating water, and hydropower tunnels and reservoirs changing groundwater levels."),
    ("Mitigation or Treatments for different Types of Landslides.", 15,
     [("Drainage (all types): surface drains, catch drains, horizontal drains, wells, sealing cracks", 3), ("Falls/ topples: scaling, rock bolts, wire mesh/ drapery, shotcrete, rockfall barriers, catch ditches, rock sheds", 3),
      ("Slides: regrading/ benching, unloading the head, toe buttressing, retaining walls, gabions, soil nails, anchors, piles", 3), ("Flows: check dams, debris basins, deflection walls, channel lining, early warning, avoidance", 3),
      ("Non-structural: bioengineering/ vegetation, hazard zonation and land-use planning, relocation, monitoring and early warning, awareness", 3)],
     "Mitigation is chosen according to the landslide type and its causes.\n1. Drainage, useful for nearly all types: surface and catch drains above the crown, lined drains on benches, sealing tension cracks, horizontal drains and drainage wells or galleries to lower groundwater.\n2. Falls and topples: scaling of loose blocks, rock bolts and dowels, wire mesh or drapery, shotcrete on weak, weathered zones, rockfall catch fences and barriers, catch ditches at the toe and rock sheds over roads.\n3. Rotational and translational slides: regrading or flattening the slope and benching, removing load from the head and adding a toe berm or buttress, retaining walls, gabion walls, crib walls, soil nailing, ground anchors, pile walls and shear keys; river training to stop toe erosion.\n4. Flows (debris flows, mudflows): check dams and sabo dams in channels, debris retention basins, deflection walls, lined channels and adequate bridge openings, keeping settlements out of flow paths, and rainfall-based early warning.\n5. Non-structural and biological measures: bioengineering with grasses, shrubs, bamboo and trees, brush layering and live check dams; landslide hazard zonation and land-use planning to avoid high-hazard zones; relocation of houses at high risk; monitoring and early warning; and community awareness and preparedness."),
    ("Investigation and Monitoring of Landslides.", 10,
     [("Desk study and remote sensing (imagery, DEM, inventory), field engineering geological/ geomorphological mapping, discontinuity survey", 3),
      ("Subsurface investigation: drilling, test pits, geophysics (ERT, seismic refraction), laboratory tests, stability analysis", 3),
      ("Monitoring: surface (survey prisms, GNSS, extensometers, crack meters, InSAR/ drone), subsurface (inclinometers, piezometers), rainfall gauges, early warning thresholds", 4)],
     "Investigation: (1) desk study of topographic and geological maps, satellite imagery, aerial photographs and DEMs, landslide inventory and rainfall records; (2) field engineering geological and geomorphological mapping of the landslide boundary, scarps, cracks, springs and seepage, rock and soil types, and discontinuity surveys; (3) subsurface investigation with boreholes, test pits and trenches, and geophysics (electrical resistivity tomography, seismic refraction) to find the slip surface and groundwater; (4) laboratory tests on soil and rock (grain size, Atterberg limits, shear strength, density, UCS); (5) stability analysis (limit equilibrium or numerical) to find the factor of safety and design remedial works; (6) hazard and risk mapping with GIS.\nMonitoring: surface displacement by repeated total-station or GNSS surveys of prisms and pegs, extensometers and crack meters across cracks, drone and satellite (InSAR) imagery; subsurface movement by inclinometers and groundwater by piezometers; rain gauges; with thresholds for automatic early warning systems linked to road closure and evacuation plans."),
])
PATTERN = STANDARD

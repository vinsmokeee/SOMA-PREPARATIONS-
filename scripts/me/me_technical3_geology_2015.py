"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2015 - real paper (PDF sent by the founder; exam date 11 October 2015).
Layout as printed: 30 MCQs x 1, four short answers x 5, two case options x 50 (answer one) - the same as the 2025
Geology paper (the latest), so it is ADDED to the pattern.
Repeats (already live; recorded as 2015 appearances, NOT loaded and NOT padded, so this paper loads 27 real MCQs + 1 new
and 3 short answers): MCQ 2 (principle of uniformitarianism = 2024 MCQ "According to the principle of
uniformitarianism"), MCQ 29 (coal in the Gondwana Formation = 2023 MCQ) and short answer 1 (stratigraphy of Bhutan from
youngest to oldest = 2019 short answer 2, tectono-stratigraphy of Bhutan with common rocks).
Kept although similar to live items (asked the other way round or a different point): MCQ 6 (diagenesis; the live one
asks the term lithification), MCQ 9 (most silica; the live one asks least), MCQ 14 (product of metamorphosed
limestone; the live one asks the protolith of marble), MCQ 16 (term for the steepest stable slope; the live one asks
what the angle of repose is), MCQ 26 (temperature and brittleness; the live ones ask where ductile/ brittle deformation
occurs), short answer 3 (ferro-silicon raw material AND its host formation; the live 2019 MCQ asks only the rock).
Replaced (marked new): MCQ 28 (Thimphu Formation "consists of" quartzite or gneisses: the unit holds gneiss with
quartzite, schist and marble, and its lithology could not be confirmed on the web, so two options are defensible);
short answer 2 (how many cement plants there are: a Bhutan figure that has changed since 2015 and could not be
confirmed) -> new short answer on cement raw materials; short answer 4 (number, names and places of auctioned mines:
out of date - mines have been re-allocated since 2015 and could not be confirmed) -> new short answer on mine closure.
Small fixes: MCQ 1 "logis" -> "logos"; MCQs 1, 7 and 8 options written as "(1) ..., (2) ..."; MCQ 13 dash; informal
distractors reworded (MCQ 15 d "human stupidity" -> "human activity", MCQ 19 a, MCQ 21 d "morons" -> "muons"; still
wrong answers); MCQ 30 place-name spellings; short answer 3 "Martanga" -> Motanga.
Re-layout: both cases are printed as one 50-mark report. Case 1 (dolomite, Samtse) is laid out as its six report
sections 8/7/5/7/10/13 = 50; Case 2 (gypsum, Khothakpa) as its five sections 8/10/8/10/14 = 50.
Flagged for a geologist: short answer 3 (host formation of ferro-silicon quartzite) and both cases (host rocks of the
Samtse dolomite and Khothakpa gypsum, previous work) - written from general and web knowledge.
Web checks (founder rule, 1 Dec 2026): Dungsam Cement at Nganglam, Pemagatshel, the largest cement plant (BBS
https://www.bbs.bt/21124/ ; CemNet "A new dragon rises" https://www.cemnet.com/Articles/story/159350/a-new-dragon-rises.html);
Bhutan Ferro Alloys quartzite from the Pakchina mine, Chukha (USGS Minerals Yearbook 2016
https://pubs.usgs.gov/myb/vol3/2016/myb3-2016-bhutan-nepal.pdf); Khothakpa gypsum mine, Shumar Gewog, first found by
GSI in the 1980s, proven reserve about 25.9 Mt (The Bhutanese, "Department of Geology and Mines on Gypsum expansion and
Talc finds" https://thebhutanese.bt/?p=44108); Thimphu Formation lithology - no source found (MCQ 28 replaced).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2015, batch 1"
GROUP_TAG = "geology2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"

MCQ = r"""[
 {
  "n": 1,
  "stem": "The word “geology” is derived from the Greek words “geo”, meaning (1) _____ and “logos”, meaning (2) _____.",
  "opts": [
   "(1) planetary, (2) study",
   "(1) Earth, (2) science",
   "(1) rock, (2) logic",
   "(1) rock, (2) perception"
  ]
 },
 {
  "n": 2,
  "stem": "Most modern geologic study is based on the precept of the Principle of Uniformitarianism, which states:",
  "opts": [
   "the present is the key to the past",
   "the past is the key to the future",
   "the past repeats itself",
   "the past’s future is the same as the future’s past"
  ]
 },
 {
  "n": 3,
  "stem": "A short break in time during sediment deposition, or a small change in the sedimentary facies, results in the creation of a/an:",
  "opts": [
   "unconformity",
   "angular unconformity",
   "bedding plane",
   "nonconformity"
  ]
 },
 {
  "n": 4,
  "stem": "In sedimentary rock types, the term clastic means the same thing as:",
  "opts": [
   "chemical",
   "biochemical",
   "biogenic",
   "detrital"
  ]
 },
 {
  "n": 5,
  "stem": "Which of the following is NOT a mineral commonly produced by evaporation of seawater?",
  "opts": [
   "halite",
   "limestone",
   "gypsum",
   "calcite"
  ]
 },
 {
  "n": 6,
  "stem": "Which of the following correctly describes the process that occurs during lithification?",
  "opts": [
   "partial melting",
   "diagenesis",
   "metamorphism",
   "metasomatism"
  ]
 },
 {
  "n": 7,
  "stem": "The three main classes of rocks are classified by how they formed. (1) _________ rocks form from molten rock. (2)_________ rocks form by surface processes. (3) _________ rocks form from existing rocks that are changed by pressure and temperature.",
  "opts": [
   "(1) igneous, (2) sedimentary, (3) metamorphic",
   "(1) igneous, (2) metamorphic, (3) sedimentary",
   "(1) sedimentary, (2) metamorphic, (3) igneous",
   "none of the above combinations"
  ]
 },
 {
  "n": 8,
  "stem": "Molten rock inside the earth is called (1) _____ but on the surface it is called (2) _____.",
  "opts": [
   "(1) lava, (2) magma",
   "(1) lava, (2) extrusive",
   "(1) intrusive, (2) magma",
   "(1) magma, (2) lava"
  ]
 },
 {
  "n": 9,
  "stem": "The type of magma that contains the most silica is:",
  "opts": [
   "felsic",
   "intermediate",
   "mafic",
   "it depends on the temperature"
  ]
 },
 {
  "n": 10,
  "stem": "Which of the following types of lava has the lowest viscosity and therefore flows the fastest and furthest?",
  "opts": [
   "intermediate",
   "mafic",
   "ultrafelsic",
   "intermafic"
  ]
 },
 {
  "n": 11,
  "stem": "What controls the size of crystals that form an igneous rock?",
  "opts": [
   "magma chemistry",
   "rate of cooling",
   "types of minerals",
   "Bowen’s reaction series"
  ]
 },
 {
  "n": 12,
  "stem": "A foliation develops in a metamorphic rock because:",
  "opts": [
   "platy minerals always align with each other during any type of metamorphism",
   "differential stress causes minerals to align parallel to each other",
   "high temperatures during metamorphism always cause minerals to recrystallize with a foliation",
   "this is what defines a metamorphic rock in the first place"
  ]
 },
 {
  "n": 13,
  "stem": "In the lists of metamorphic rocks below, which one shows rocks in the correct order from lowest to highest metamorphic grade for an initially clay-rich rock?",
  "opts": [
   "slate - phyllite - schist - gneiss",
   "slate - schist - phyllite - gneiss",
   "schist - phyllite - slate - gneiss",
   "gneiss - schist - phyllite - slate"
  ]
 },
 {
  "n": 14,
  "stem": "Metamorphism of limestone produces:",
  "opts": [
   "granulite",
   "hornfels",
   "quartzite",
   "marble"
  ]
 },
 {
  "n": 15,
  "stem": "The main driving force behind mass wasting is:",
  "opts": [
   "ice",
   "wind",
   "gravity",
   "human activity"
  ]
 },
 {
  "n": 16,
  "stem": "The steepest slope that can be produced by a pile of unconsolidated sediment is called the:",
  "opts": [
   "angle of concern",
   "angle of repose",
   "angle of mass wasting",
   "angle of cohesion"
  ]
 },
 {
  "n": 17,
  "stem": "The type of landslide that involves slow sliding of sediment above a concave slip surface is called:",
  "opts": [
   "a slump",
   "a rock slide",
   "a mudflow",
   "a debris avalanche"
  ]
 },
 {
  "n": 18,
  "stem": "A rock with a density that is five times greater than the density of water would have a density of:",
  "opts": [
   "5 kg",
   "5 g/cm3",
   "500 lbs",
   "water has no density"
  ]
 },
 {
  "n": 19,
  "stem": "The lithosphere is made up of:",
  "opts": [
   "solid rock that behaves in a soft, plastic manner",
   "the crust and the uppermost part of the mantle",
   "the highest density rocks of all the Earth's internal layers",
   "continental crust and oceanic crust only"
  ]
 },
 {
  "n": 20,
  "stem": "The three primary types of tectonic plate boundaries are:",
  "opts": [
   "normal, reverse, and strike-slip",
   "active, passive, and extinct",
   "divergent, convergent and transform",
   "seismic, volcanic, and sub ducting"
  ]
 },
 {
  "n": 21,
  "stem": "In an atom, the particles with negative, positive, and neutral charges (in that order) are:",
  "opts": [
   "electrons, protons, neutrons",
   "protons, electrons, neutrons",
   "neutrons, electrons, protons",
   "positrons, negatrons, muons"
  ]
 },
 {
  "n": 22,
  "stem": "If all minerals MUST be inorganically formed, which of the following substances cannot possibly be a mineral?",
  "opts": [
   "ice",
   "mica",
   "quartz",
   "coal"
  ]
 },
 {
  "n": 23,
  "stem": "What type of chemical weathering is analogous to rusting, causing the iron in rocks to turn reddish?",
  "opts": [
   "oxidation",
   "hydrolysis reactions",
   "dissolution",
   "exhumation"
  ]
 },
 {
  "n": 24,
  "stem": "An example of a trace fossil:",
  "opts": [
   "leaf imprint",
   "fossils of marine organism shells",
   "fossilized bird bones",
   "dinosaur footprint"
  ]
 },
 {
  "n": 25,
  "stem": "Which of the following metamorphic rocks is most likely to be produced by intermediate-grade metamorphism of shale?",
  "opts": [
   "schist",
   "quartzite",
   "slate",
   "gneiss"
  ]
 },
 {
  "n": 26,
  "stem": "For rocks that are being deformed inside the crust, as the temperature increases:",
  "opts": [
   "the rocks get more brittle",
   "the rocks get less brittle",
   "the rocks get less ductile",
   "the strain rate increases"
  ]
 },
 {
  "n": 27,
  "stem": "The southernmost part of Bhutan is occupied by rocks of:",
  "opts": [
   "Surey Gneissic complex",
   "Buxa Group of Rocks",
   "Shumar Formations",
   "Siwalik Formation"
  ]
 },
 {
  "n": 28,
  "stem": "The Thimphu Formation consist of:",
  "opts": [
   "Quartzite",
   "Dolomite",
   "Phyllite",
   "Gneisses"
  ]
 },
 {
  "n": 29,
  "stem": "In Bhutan Coal is obtained from:",
  "opts": [
   "Tethyan Sequence",
   "Chekha Formation",
   "Gondwana Formation",
   "Tirkhola Formation"
  ]
 },
 {
  "n": 30,
  "stem": "The largest Cement plant in Bhutan is located in:",
  "opts": [
   "Samtse Dzongkhag",
   "Chukha Dzongkhag",
   "Pemagatshel Dzongkhag",
   "Punakha Dzongkhag"
  ]
 }
]"""

KEY = {
    1: ("b", "Geo = Earth and logos = study, discourse or science: geology is the science of the Earth."),
    3: ("c", "A short pause in deposition or a small change in sediment produces a bedding plane; an unconformity represents a long gap with erosion."),
    4: ("d", "Clastic (detrital) rocks are made of fragments (clasts) of older rocks and minerals."),
    5: ("b", "Limestone is a rock, not a mineral; halite, gypsum and calcite are minerals that precipitate when seawater evaporates."),
    6: ("b", "Lithification (compaction and cementation) is part of diagenesis, the low-temperature changes that turn sediment into rock."),
    7: ("a", "Igneous rocks form from molten rock, sedimentary rocks by surface processes and metamorphic rocks by changes under pressure and temperature."),
    8: ("d", "Molten rock below the surface is magma; when it erupts onto the surface it is called lava."),
    9: ("a", "Felsic magma (granite/ rhyolite) has the most silica, about 65-75% SiO2."),
    10: ("b", "Mafic (basaltic) lava has low silica, high temperature and low viscosity, so it flows fastest and furthest."),
    11: ("b", "Slow cooling gives large crystals (phaneritic); fast cooling gives small crystals or glass."),
    12: ("b", "Foliation forms when differential (directed) stress aligns platy and elongate minerals perpendicular to the main stress."),
    13: ("a", "With rising grade a shale becomes slate, then phyllite, then schist and finally gneiss."),
    14: ("d", "Limestone (calcite) recrystallises to marble."),
    15: ("c", "Gravity is the driving force of all mass wasting; water and other factors only help."),
    16: ("b", "The angle of repose is the steepest angle at which loose material stays stable."),
    17: ("a", "A slump is a rotational slide that moves slowly on a concave-up (curved) slip surface."),
    18: ("b", "Water has a density of 1 g/cm3, so five times greater is 5 g/cm3 (kg and lbs are units of mass)."),
    19: ("b", "The lithosphere is the rigid outer layer: the crust plus the uppermost mantle."),
    20: ("c", "Plate boundaries are divergent, convergent and transform."),
    21: ("a", "Electrons are negative, protons positive and neutrons neutral."),
    22: ("d", "Coal is formed from plant remains (organic), so it cannot be a mineral under this definition; ice, mica and quartz are inorganic."),
    23: ("a", "Oxidation of iron in minerals forms reddish iron oxides, like rust."),
    24: ("d", "A trace fossil records the activity of an organism (footprint, burrow, track); a leaf imprint, shells and bones are body fossils."),
    25: ("a", "Intermediate-grade metamorphism of shale produces schist; slate is low grade and gneiss high grade; quartzite comes from sandstone."),
    26: ("b", "Rising temperature makes rocks less brittle and more ductile."),
    27: ("d", "The southernmost belt of Bhutan is the Siwalik Group (Sub-Himalaya), south of the Main Boundary Thrust."),
    30: ("c", "Dungsam Cement at Nganglam, Pemagatshel Dzongkhag, is the largest cement plant in Bhutan (about 1.36 Mt a year)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
EXPERT = "Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."
Q += [
    new_mcq(1, T, "In gneiss, the alternating light (quartz-feldspar) and dark (biotite-hornblende) mineral layers are called:",
            ["Slaty cleavage", "Gneissic banding", "Cross-bedding", "Graded bedding"], "b",
            "Gneissic banding (gneissosity) is the coarse compositional layering of high-grade metamorphic rocks; slaty cleavage is low grade, and cross- and graded bedding are sedimentary structures."),
    dict(saq(2, T, "Answer the following on cement.\na) Name the main raw materials used to make ordinary Portland cement and state the role of each. (3 marks)\nb) Why must the magnesium oxide (MgO) content of cement-grade limestone be kept low? (2 marks)",
        [("a) Limestone (CaCO3, main source of lime, about 75-80% of the raw mix); clay/ shale or other argillaceous material (silica, alumina, iron oxide); correctives such as iron ore/ laterite, sand or bauxite; gypsum ground with the clinker (about 3-5%) to control setting time; coal or other fuel for the kiln", 3),
         ("b) MgO above about 4-5% in the clinker forms free periclase that hydrates slowly and expands after the concrete has set, causing cracking (unsoundness); standards limit MgO, so dolomitic limestone is avoided or blended", 2)],
        """a) Ordinary Portland cement is made by heating a raw mix in a kiln at about 1,450°C to form clinker, which is then ground with gypsum.
- Limestone (calcium carbonate) is the main raw material, about three-quarters of the mix; it supplies the lime (CaO) that forms the calcium silicates which give cement its strength.
- Clay, shale or other argillaceous rock supplies silica, alumina and iron oxide, which combine with lime in the kiln.
- Correctives such as iron ore or laterite, sand or bauxite are added to adjust the chemistry of the mix.
- Gypsum (about 3-5%) is ground with the clinker to slow down the setting of the cement (it controls the flash set of tricalcium aluminate).
- Coal or other fuel heats the kiln (and its ash becomes part of the clinker).
b) Magnesium in limestone ends up as free magnesium oxide (periclase) in the clinker. Periclase reacts with water very slowly, long after the concrete has hardened, and expands as it forms magnesium hydroxide; this causes cracking and loss of strength (unsoundness). Cement standards therefore limit MgO (about 4-6% in the cement), so cement-grade limestone must have low MgO, and dolomite or dolomitic limestone is avoided or carefully blended."""),
        real=False, new=True),
    saq(3, T, "There are a number of ferro-silicon plants in Bhutan, mostly clustered in Pasakha Industrial Estate, Phuentsholing Dungkhag, Chukha Dzongkhag, and one ferro-silicon plant is located in Motanga, Samdrup Jongkhar Dzongkhag. What is the main raw material for ferro-silicon, and in which geological formation in Bhutan is this material found?",
        [("Main raw material: quartzite (high-purity silica, SiO2 above about 97-98%, low Fe2O3, Al2O3, P), smelted with a reductant (coal/ coke, charcoal) and iron (steel scrap/ mill scale) in a submerged arc furnace", 2.5),
         ("Host: quartzite of the Lesser Himalayan Sequence - mainly the Shumar Formation of the Daling-Shumar Group (e.g. eastern Bhutan, Samdrup Jongkhar), and quartzite bands of the Baxa Group (Phuntsholing Formation) in the south-west (e.g. quarries in Chukha such as Pakchina); answers naming the Shumar/ Lesser Himalayan quartzites accepted", 2.5)],
        """The main raw material for ferro-silicon is quartzite - a hard, high-purity silica rock (SiO2 above about 97-98%, with low iron oxide, alumina and phosphorus). In the ferro-silicon plants the quartzite is smelted in submerged-arc furnaces with a carbon reductant (coal, coke or charcoal) and a source of iron (steel scrap or mill scale) to give an alloy of iron and silicon.
In Bhutan good quartzite occurs in the Lesser Himalayan Sequence of the southern foothills. The main source is the Shumar Formation of the Daling-Shumar Group, which is made largely of thick quartzite with phyllite (well exposed in eastern Bhutan, for example around Samdrup Jongkhar, which supplies the Motanga plant). Quartzite bands of the Baxa Group (Phuntsholing Formation) in south-western Bhutan, with captive quarries in Chukha Dzongkhag such as Pakchina, supply the Pasakha plants.""",
        issues=[EXPERT]),
    dict(saq(4, T, "Answer the following on mine closure.\na) Why should every mine have a mine closure plan before mining starts? (2 marks)\nb) Describe the main steps in reclaiming an open-cast (quarry) mine on a hill slope after mining ends. (3 marks)",
        [("a) Ensures the land is left safe, stable and usable; costs are planned and funded (closure bond/ fund) instead of left to government; reduces long-term pollution and hazards; required by law and the environmental clearance; community expectations met", 2),
         ("b) Make safe and stable: remove plant and structures, re-grade benches and dumps to stable slopes, drainage (catch drains, check dams, settling ponds); spread stored topsoil; revegetate with native grasses, shrubs and trees (bioengineering); monitor slope stability, water quality and plant survival; hand over for agreed land use", 3)],
        """a) A mine closure plan sets out, before mining starts, how the site will be left when mining ends. It is needed because: it makes sure the land is left safe, physically stable and usable (for forest, grazing or farming) and not as a hazard of open pits, unstable dumps and polluted water; it allows the cost of closure to be estimated and secured through a bond or closure fund, so the public does not pay; it lets reclamation be done progressively during mining, which is cheaper and more effective; and it is a requirement of the environmental clearance and mining law and builds trust with nearby communities.
b) Main steps in reclaiming a hillside quarry: (1) remove machinery, sheds and waste and make the site safe (fence or fill dangerous faces); (2) re-shape benches, pit faces and overburden dumps to stable slopes, and build drainage - catch drains, check dams and settling ponds - so that runoff does not erode the slope or carry silt to streams; (3) spread the topsoil that was stored at the start of mining; (4) revegetate with native grasses, shrubs and trees, using bioengineering (brush layers, wattles, jute mats) on steep slopes; and (5) monitor slope stability, water quality and plant survival for several years, repair failures, and hand the land over for the agreed use."""),
        real=False, new=True),
]
C1 = """CASE 1
Our country Bhutan is blessed with huge deposits of dolomite. The mineral dolomite is used as raw material for the production of magnesium metal, for making dolomite bricks and as a soil conditioner in tea gardens. The Department of Geology and Mines has a plan to explore dolomite deposits region-wise. You are assigned as the principal prospector for dolomite deposits in southern Bhutan. Write a geological exploration report of the dolomite deposit in the Samtse area. Your report should contain: Introduction, Physiography, Flora and Fauna, Previous Work, Regional Geology and Geology of the Deposit Area."""
C2 = """CASE 2
Bhutan also has large gypsum deposits in the Khothakpa area, Pemagatshel Dzongkhag. You have been assigned to take up the geological exploration work of the gypsum deposit. Write an interim geological report on the gypsum deposit. The contents of the report should be as follows: Introduction, The Gypsum Occurrence, Uses of Gypsum, Methodology and Objectives, Mapping and Geology of the Area."""
Q += case(GROUP_TAG, 1, T, C1, issues=[EXPERT], items=[
    ("Report section 1: Introduction (background and need for exploration, aim and objectives, location and accessibility of the Samtse dolomite area).", 8,
     [("Background: dolomite CaMg(CO3)2 - uses (magnesium metal, refractory bricks, flux for steel and ferro-alloys, glass, soil conditioner/ liming in tea gardens, fertiliser); Bhutan's main mineral export; DGM region-wise programme", 3),
      ("Aim and objectives: locate and delineate dolomite bands, establish grade (CaO, MgO about 30/ 21%, low SiO2, Fe2O3, Al2O3), thickness, strike length and possible reserve; recommend further work", 3),
      ("Location and access: Samtse Dzongkhag, south-western Bhutan, bordering West Bengal; coordinates/ toposheet, road head, nearest town and rail head in India", 2)],
     "Background: dolomite (CaMg(CO3)2) is an important industrial mineral. It is used to make magnesium metal, refractory (dolomite) bricks for furnaces, as a flux in iron, steel and ferro-alloy making, in glass, and in agriculture as a soil conditioner and liming material in tea gardens and acid soils. Dolomite is one of Bhutan's main mineral exports, and the Department of Geology and Mines (DGM) is exploring deposits region by region so that they can be allotted and used wisely.\n"
     "Aim: to find and evaluate the dolomite deposits of the Samtse area. Objectives: (1) map and delineate the dolomite bands and their contacts; (2) sample and analyse them to establish the grade (pure dolomite has about 30.4% CaO and 21.7% MgO; industry needs low silica, iron and alumina); (3) estimate thickness, strike length and possible reserve; (4) note environmental and social constraints; and (5) recommend whether detailed exploration is justified.\n"
     "Location and accessibility: the area lies in Samtse Dzongkhag in south-western Bhutan, along the border with West Bengal, India, and is covered by the relevant Survey of Bhutan toposheets (with coordinates of the block given in the report). It is reached by road from Samtse town and Phuentsholing; the nearest railheads are in India, which matters for transporting the mineral."),
    ("Report section 2: Physiography (topography, drainage and climate).", 7,
     [("Topography: southern foothills rising steeply from the plains (about 200 m) to ridges of 1,000-2,000 m, steep slopes, narrow valleys, landslide-prone", 3),
      ("Drainage: south-flowing rivers and streams (e.g. Amochhu/ Torsa, Dhamdum and other streams) to the plains, flashy monsoon flow, braided channels at the foothills", 2),
      ("Climate: subtropical, hot and humid, very heavy south-west monsoon rain (June-September), dry cool winter - field season October-April", 2)],
     "Topography: the area forms the first foothills of the Himalaya, rising abruptly from the Indian plains (about 200 m) to ridges of roughly 1,000-2,000 m. Slopes are steep and dissected by narrow V-shaped valleys, and landslides and debris flows are common in the monsoon.\n"
     "Drainage: streams and rivers flow south (such as the Amochhu/ Torsa and smaller local streams) and leave the hills onto the plains in wide, braided channels; they are flashy, with sudden floods in the monsoon and low flow in winter. The drainage pattern is mostly dendritic, partly controlled by the east-west strike of the rocks.\n"
     "Climate: subtropical, hot and humid, with very heavy south-west monsoon rainfall from June to September and a cool, dry winter. Field work is best from October to April."),
    ("Report section 3: Flora and fauna.", 5,
     [("Flora: subtropical broadleaved forest - sal (Shorea robusta), Schima, Terminalia, Bombax, Duabanga, bamboo, cane; riverine and secondary forest, tea gardens and farms nearby", 2.5),
      ("Fauna: elephant, gaur, deer, wild pig, leopard, primates, hornbills and many birds, reptiles; nearby protected areas/ corridors and human-wildlife conflict; impacts to consider in exploration", 2.5)],
     "Flora: the area is covered by subtropical broadleaved forest with sal (Shorea robusta), Schima wallichii, Terminalia, Bombax ceiba, Duabanga grandiflora and Lagerstroemia, with bamboo, cane and climbers, riverine forest along streams and secondary scrub near villages; tea gardens and farmland lie nearby on the plains.\n"
     "Fauna: Asian elephant, gaur, sambar and barking deer, wild pig, leopard, primates, many birds including hornbills, and reptiles such as pythons and monitor lizards. The area is part of wildlife movement routes between Bhutan and India, so exploration and any later mining must avoid sensitive habitats and reduce disturbance."),
    ("Report section 4: Previous work.", 7,
     [("Regional mapping: Geological Survey of India (GSI) work in the southern foothills from the 1960s-70s, Gansser (1983) Geology of the Bhutan Himalaya; later DGM and international mapping (e.g. Bhargava 1995, McQuarrie et al. 2008, Long et al. 2011 geological map)", 3),
      ("Mineral work: earlier dolomite/ limestone investigations and exploration in Samtse (e.g. GSI exploration of dolomite blocks in the 1970s with drilling and reserves), existing leases and mines; DGM reports", 2),
      ("Gaps: old data, small scale, grades and reserves for new blocks unknown - why this work is needed; references cited properly", 2)],
     "Regional geological work in the southern foothills began with the Geological Survey of India (GSI) in the 1960s and 1970s, followed by Augusto Gansser's 'Geology of the Bhutan Himalaya' (1983), Bhargava's stratigraphy of Bhutan (1995) and modern mapping of the Lesser Himalaya (for example McQuarrie et al. 2008 and the geological map of Long et al. 2011), together with DGM regional mapping reports.\n"
     "Mineral investigations: GSI and later DGM explored the dolomite belt of Samtse in the 1970s and afterwards, including mapping, trenching and drilling of some blocks and reserve estimates, and several dolomite mines have operated in the dzongkhag. These reports give useful geology and grade data.\n"
     "Gaps: much of the earlier data is old or at small scale, and the grade, extent and reserves of other parts of the belt are not known; this exploration fills that gap. (All works are cited in a reference list.)"),
    ("Report section 5: Regional geology.", 10,
     [("Tectonic zones of Bhutan from south: Siwalik Group (Sub-Himalaya) - MBT - Lesser Himalayan Sequence - MCT - Greater Himalaya - STD - Tethyan; Samtse lies in the Lesser Himalaya just north of the MBT (Siwaliks thin/ absent in parts of Samtse)", 4),
      ("Lesser Himalayan units: Baxa Group (Phuntsholing Formation - phyllite, quartzite, limestone; Manas Formation - dolomite, quartzite; Pangsari Formation - phyllite, dolomite, talc) overlain along the Shumar Thrust by the Daling-Shumar Group (quartzite, phyllite, schist); Gondwana/ Diuri rocks locally", 4),
      ("Structure and metamorphism: north-dipping thrust sheets, east-west strike, folding, low-grade (greenschist) metamorphism; dolomite bands repeated by thrusts", 2)],
     "Bhutan is divided from south to north into the Sub-Himalaya (Siwalik Group), the Lesser Himalayan Sequence, the Greater Himalayan Sequence and the Tethyan Himalaya, separated by the Main Frontal Thrust, Main Boundary Thrust (MBT), Main Central Thrust and South Tibetan Detachment. The Samtse area lies in the Lesser Himalaya just north of the MBT; the Siwaliks are narrow or missing along parts of this front.\n"
     "The Lesser Himalayan rocks of Samtse belong mainly to the Baxa Group of Proterozoic to Cambrian age: the Phuntsholing Formation (phyllite, quartzite and limestone), the Manas Formation (thick dolomite with quartzite and phyllite - the main dolomite host in Bhutan) and the Pangsari Formation (phyllite and dolomite, with talc). Further north the Daling-Shumar Group (quartzite, phyllite and schist) is thrust over the Baxa Group along the Shumar Thrust; Gondwana rocks occur locally along the thrust front.\n"
     "Structure: the rocks strike roughly east-west, dip north and are stacked in thrust sheets and folds, so the same dolomite band may be repeated. Metamorphism is low grade (greenschist facies), so the dolomite is recrystallised but keeps its composition."),
    ("Report section 6: Geology of the deposit area (rock units, structure, dolomite bands, grade and possible reserve; conclusion and recommendations).", 13,
     [("Local succession and map: phyllite, quartzite and dolomite of the Baxa Group (Manas Formation); dolomite description (grey to white, massive to bedded, fine to medium grained, cherty/ siliceous layers, fizzes only in powdered form with dilute HCl)", 4),
      ("Structure: strike, dip (attitude), folds, faults/ thrusts, joints; thickness and strike length of dolomite bands; contacts with phyllite/ quartzite; map and cross-section", 3),
      ("Sampling and grade: channel/ grab samples, CaO, MgO, SiO2, Al2O3, Fe2O3, LOI; compare with grades for refractory, flux, glass, agriculture", 3),
      ("Possible reserve = strike length x depth considered x thickness x SG (about 2.85); conclusions and recommendations (detailed mapping, trenching, drilling, EIA, mining plan)", 3)],
     "Local geology: the deposit area exposes a north-dipping succession of the Baxa Group, with phyllite and quartzite in the footwall, the dolomite of the Manas Formation, and phyllite and quartzite above. The dolomite is light grey to white, massive to thickly bedded, fine to medium grained, with thin siliceous or cherty layers and phyllite partings in places; it fizzes only weakly, and only when powdered, with cold dilute HCl, which distinguishes it from limestone.\n"
     "Structure: the beds strike about east-west and dip moderately north (attitudes measured at each outcrop), with minor folds, joints and small faults; a thrust may repeat the band. Mapping gives the true thickness (for example 80-150 m) and strike length (for example 2-3 km) of the dolomite, shown on a geological map with legend, scale, north arrow, sample locations and a cross-section.\n"
     "Sampling and grade: channel and grab samples across the band are analysed for CaO, MgO, SiO2, Al2O3, Fe2O3 and loss on ignition. Pure dolomite contains about 30.4% CaO, 21.7% MgO and 47.7% CO2; samples with MgO above about 19-20% and low silica and iron suit refractory, flux and glass use, and lower grades suit agricultural lime.\n"
     "Possible reserve: strike length x depth considered x thickness x specific gravity (about 2.85). Example: 2,000 m x 100 m x 100 m x 2.85 = about 57 million t (possible category).\n"
     "Conclusions and recommendations: if the grade and size are good, carry out detailed large-scale mapping, trenching and diamond drilling to prove the reserve, followed by an EIA, a mining plan with safeguards for forests, wildlife, streams and communities, and allocation of the deposit."),
])
Q += case(GROUP_TAG, 2, T, C2, issues=[EXPERT], items=[
    ("Report section 1: Introduction (background, location and accessibility, physiography and climate of the Khothakpa area).", 8,
     [("Background: gypsum CaSO4.2H2O, Bhutan's main gypsum deposit at Khothakpa, Shumar Gewog, Pemagatshel; first found by GSI in the 1980s; demand from cement industry in Bhutan and India; need for interim evaluation", 3),
      ("Location and access: eastern Bhutan, Pemagatshel Dzongkhag, road link to Nganglam/ Samdrup Jongkhar and Indian railheads; toposheet and coordinates", 2.5),
      ("Physiography and climate: steep subtropical-warm temperate hills, south-flowing streams, heavy monsoon, landslide-prone; vegetation and settlements nearby", 2.5)],
     "Background: gypsum (hydrated calcium sulphate, CaSO4·2H2O) is an important industrial mineral. Bhutan's main gypsum deposit is at Khothakpa in Shumar Gewog, Pemagatshel Dzongkhag, first identified by the Geological Survey of India in the 1980s. It supplies cement plants in Bhutan and India and has been mined for many years; this interim report presents the progress of exploration to establish the extent, grade and reserve of the deposit.\n"
     "Location and accessibility: Khothakpa lies in Pemagatshel Dzongkhag, south-eastern Bhutan, reached by road from Pemagatshel and Nganglam and connected south to Samdrup Jongkhar and the railheads in Assam, India. The block is located on the relevant Survey of Bhutan toposheet with its coordinates.\n"
     "Physiography and climate: the area is hilly, with steep slopes and narrow valleys drained by south-flowing streams; the climate is subtropical to warm temperate with heavy monsoon rain from June to September and a dry winter, the main field season. Slopes are landslide-prone, and villages and farmland lie close to the deposit."),
    ("Report section 2: The gypsum occurrence.", 10,
     [("Mineralogy and forms: gypsum (selenite, satin spar, alabaster/ massive), anhydrite at depth; white to grey, soft (hardness 2), SG 2.3; impurities clay, carbonate, quartz", 3),
      ("Mode of occurrence: lensoid bodies/ bands within Lesser Himalayan metasediments (carbonate rocks and phyllite), deformed by thrusting and folding; evaporite origin (evaporation of restricted marine basin) with later hydration of anhydrite and remobilisation", 4),
      ("Size and grade so far: extent, thickness, purity (CaSO4.2H2O %, SO3), previous reserve estimate (about 26 Mt proven by GSI); parts mined", 3)],
     "Mineralogy: gypsum occurs as massive, fine-grained white to grey rock (alabaster), with veins of fibrous satin spar and clear selenite crystals; at depth it may pass into anhydrite (CaSO4). It is soft (hardness 2, scratched by a fingernail) with a specific gravity of about 2.3. Impurities are clay, carbonate (dolomite, calcite) and quartz.\n"
     "Mode of occurrence: the gypsum forms large lens-shaped bodies and bands within the Lesser Himalayan metasedimentary sequence, associated with carbonate rocks and phyllite. It is an evaporite: calcium sulphate was precipitated when seawater evaporated in a restricted basin, later buried (as anhydrite), and then hydrated back to gypsum near the surface. Himalayan thrusting and folding have deformed, thickened and remobilised the gypsum bodies, so their shapes are irregular.\n"
     "Size and grade: earlier GSI work reported a proven reserve of about 26 million t, and part of the deposit has been mined. The present work records the dimensions (strike length, width, thickness) and purity (CaSO4·2H2O content, SO3, insolubles) of the bodies."),
    ("Report section 3: Uses of gypsum.", 8,
     [("Cement: 3-5% ground with clinker to control setting (main use, Bhutan and Indian cement plants)", 2),
      ("Plaster of Paris (calcined gypsum) and gypsum boards/ wallboard, building plasters, moulds, medical casts", 2),
      ("Agriculture: soil amendment for sodic/ alkaline soils, source of calcium and sulphur, groundnut and tea; fertiliser industry (ammonium sulphate)", 2),
      ("Others: filler in paper, paint, plastics, food and pharmaceuticals; chalk; economic benefit - export, revenue, jobs", 2)],
     "1. Cement: the main use - about 3-5% of gypsum is ground with cement clinker to control the setting time; the cement plants in Bhutan and India depend on it.\n"
     "2. Plaster and building products: heating gypsum to about 150°C gives plaster of Paris, used for building plaster, false ceilings and gypsum boards, moulds, sculpture and medical casts.\n"
     "3. Agriculture: gypsum is used to reclaim sodic (alkaline) soils, to improve soil structure and as a source of calcium and sulphur for crops such as groundnut, oilseeds and tea; it is also used in making some fertilisers.\n"
     "4. Other uses: filler and whitener in paper, paint and plastics, in food and pharmaceuticals, in blackboard chalk and as a flux. Economically, gypsum brings export earnings, royalties and local jobs."),
    ("Report section 4: Methodology and objectives.", 10,
     [("Objectives: delineate gypsum bodies and host rocks; establish grade, thickness, extent; estimate reserves (possible/ probable); assess mining conditions and environmental/ social issues; recommend further work", 4),
      ("Methods: desk study (previous GSI/ DGM reports, maps, imagery); topographic survey (total station/ DGPS); geological mapping at 1:5,000-1:2,000 with traverses across strike; pitting and trenching; channel/ grab sampling; drilling (diamond core) where needed", 4),
      ("Laboratory: chemical analysis (CaSO4.2H2O/ SO3, CaO, insolubles, MgO, Cl), XRD/ petrography, SG; QA/QC; data compilation and reserve estimation by cross-section method", 2)],
     "Objectives: (1) map and delineate the gypsum bodies and their host rocks; (2) determine the grade, thickness and extent of the gypsum; (3) estimate possible and probable reserves; (4) describe mining conditions (overburden, slope stability, water) and environmental and social constraints; and (5) recommend further exploration or mine development.\n"
     "Methodology: desk study of earlier GSI and DGM reports, geological maps and satellite images; a topographic survey with total station or DGPS to make a large-scale base map; detailed geological mapping at 1:5,000 to 1:2,000 along traverses across the strike, recording rock types, contacts and structures (strike/ dip, folds, faults, joints); pits and trenches to expose concealed contacts; systematic channel and grab sampling; and diamond drilling at selected sections to test the depth extent.\n"
     "Laboratory work and analysis: chemical analysis for CaSO4·2H2O (or SO3), CaO, MgO, acid insolubles and chloride; XRD and thin sections to identify gypsum, anhydrite and impurities; specific gravity tests; quality control with duplicates and standards. Data are compiled into maps and cross-sections, and reserves are estimated by the cross-sectional method."),
    ("Report section 5: Mapping and geology of the area (regional and local geology, structure, results, map, conclusions and recommendations).", 14,
     [("Regional geology: Lesser Himalayan Sequence of eastern Bhutan between the MBT (Siwaliks to the south) and the Shumar/ Main Central thrusts; Daling-Shumar and Baxa Group rocks (quartzite, phyllite, dolomite/ limestone); low-grade metamorphism", 4),
      ("Local geology and structure: gypsum bodies with associated dolomite/ limestone, phyllite and quartzite; attitude, folding, faults, solution cavities/ karst; contacts traced by pits and trenches; geological map with legend, scale, north arrow, samples, section lines and cross-sections", 5),
      ("Results: dimensions and grade of bodies, reserve = area of section x zone of influence x SG (about 2.3); interim conclusions", 3),
      ("Recommendations: further drilling at depth (anhydrite), detailed exploration, slope stability and drainage, EIA, community concerns (land, water, dust), mine plan", 2)],
     "Regional geology: Khothakpa lies in the Lesser Himalayan Sequence of eastern Bhutan, north of the Main Boundary Thrust (with the Siwaliks to the south) and below the higher thrust sheets. The Lesser Himalayan rocks here are low-grade metasediments of the Daling-Shumar and Baxa groups - quartzite, phyllite and carbonate rocks (dolomite and limestone) - stacked in north-dipping thrust sheets and folded.\n"
     "Local geology and structure: mapping shows gypsum bodies enclosed in and interbanded with carbonate rocks and phyllite, with quartzite nearby. The bodies are lens-shaped, strike roughly east-west with northerly dips, and are folded and cut by faults; the gypsum near the surface may show solution cavities and collapse features because gypsum dissolves in water. Contacts were traced with pits and trenches. The geological map (title, scale, north arrow, grid, legend) shows the rock units, gypsum bodies, strike/ dip symbols, faults, pits, trenches, sample points and section lines, with cross-sections.\n"
     "Results: each body's length, width and thickness and its average purity are tabulated; the reserve on each section = area of gypsum x zone of influence x specific gravity (about 2.3), summed over sections. Example: a section area of 5,000 m2 x 100 m x 2.3 = 1.15 million t.\n"
     "Conclusions and recommendations: the interim results confirm the continuity of the gypsum bodies; recommend diamond drilling to test depth and the gypsum-anhydrite transition, closer sampling of high-grade zones, geotechnical study of slopes and drainage (gypsum is soluble and weak), an EIA with attention to land, water sources, dust and nearby villages, and a mining plan with progressive reclamation."),
])
PATTERN = STANDARD

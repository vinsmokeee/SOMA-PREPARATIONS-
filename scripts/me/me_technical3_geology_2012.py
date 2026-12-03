"""ME Technical Paper III (Subject Specialisation Paper), Geology, BCSE 2012 - real paper (PDF sent by the founder; exam held
14 October 2012). The PDF is a scan with no text layer: every question was typed from the page images. All nine pages
are present (the paper says nine pages).
Layout as printed: 30 MCQs x 1, four short answers x 5, Case 1 or Case 2 x 50 (answer one) - the same as the 2025
Geology paper (the latest), so it is ADDED to the pattern (PATTERN = STANDARD).
Repeats (already live; recorded as 2012 appearances, NOT loaded and NOT padded, so this paper loads 27 real MCQs):
MCQ 4 (noon shadows in the northern hemisphere = 2023 MCQ, same stem), MCQ 21 (Himalaya = collision of the Indian and
Eurasian plates = 2023 MCQ "The Himalayan Mountain range was formed as a result of the collision between which two
tectonic plates?") and MCQ 23 (age of the Earth 4.6 Ga = 2016 MCQ "The age of earth is estimated as").
Kept although similar to live items: MCQ 2 (fossiliferous limestone is a sedimentary rock; the live one asks where
fossiliferous limestones are found), MCQ 7 (protolith of paragneiss; the live one asks the name of gneiss formed from
sedimentary rock), MCQ 19 (softest mineral among calcite, talc, gypsum, apatite = talc; the live 2021 one has a different
option set and answer, fluorite), MCQ 14 (strike-slip fault: hanging wall moves horizontally; the live ones ask about a
normal fault's hanging wall and a strike-slip fault's movement relative to the strike), MCQ 7 also differs from the live
"Protolith of orthogneiss", MCQ 28 (Barrovian sequence of shale; the live ones ask single rocks).
Replaced: none. Small fix: MCQ 11 "Good example" -> "A good example".
Keys checked: MCQ 5 keyed 10 km (oceanic crust is about 5-10 km, average about 7 km - 10 km is the only option in range);
MCQ 17 keyed c (pressure, temperature AND composition of the parent rock; a lists only two of the factors); MCQ 18 keyed
metamorphic rock (foliation is the defining fabric of metamorphic rocks).
Re-layout: both cases are printed as one 50-mark report with an outline and no marks. Case 1 (REE in Siwalik iron-stone,
exploration stages) is laid out as its six outline sections 6/10/8/10/8/8 = 50; Case 2 (seismic hazard assessment) as its
five methods i)-v), 10 marks each = 50. No figures.
Flagged for a geologist: Case 1 (location and host of the REE-bearing iron-stone, previous work) and Case 2 (Bhutan seismic
network, GPS and palaeoseismic results) - written from general and web knowledge.
Web checks (founder rule, 1 Dec 2026): 21 September 2009 Mongar earthquake, USGS Mw 6.1 (the paper says 6.3, a local
magnitude) and 18 September 2011 Sikkim earthquake Mw 6.9 (USGS event pages, https://earthquake.usgs.gov/); great 1714
Bhutan earthquake and surface ruptures on the Main Frontal Thrust in Bhutan (Hetenyi et al. 2016, Geophysical Research
Letters, "Joint approach combining damage and paleoseismology observations constrains the 1714 A.D. Bhutan earthquake at
magnitude 8 +/- 0.5", https://doi.org/10.1002/2016GL071033; Le Roux-Mallouf et al. 2016, JGR, "First paleoseismic evidence
for great surface-rupturing earthquakes in the Bhutan Himalayas", https://doi.org/10.1002/2015JB012733); India-Asia
convergence across the Bhutan Himalaya about 15-20 mm/yr (Vernant et al. 2014, JGR, "Clockwise rotation of the Brahmaputra
Valley relative to India", https://doi.org/10.1002/2014JB011196).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Geology): BCSE 2012, batch 1"
GROUP_TAG = "geology2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2025 is the latest Geology paper: its layout stays
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Geology"

MCQ = r"""[
{"n": 1, "stem": "Polymorphism in minerals means:", "opts": ["same chemical formula but different crystal structures", "same crystal structure but different chemical formulas", "biotite, muscovite, and phlogopite", "none of the above"]},
{"n": 2, "stem": "Fossiliferous limestone is a:", "opts": ["sedimentary rock", "igneous rock", "metamorphic rock", "none of the above"]},
{"n": 3, "stem": "Ophiolites are pieces of:", "opts": ["continental crust", "oceanic crust", "island arc", "none of the above"]},
{"n": 5, "stem": "The average thickness of an oceanic crust is:", "opts": ["10 km", "20 km", "30 km", "40 km"]},
{"n": 6, "stem": "Gneiss is a textural term that indicates:", "opts": ["low temperature metamorphism", "rocks experienced temperature high enough to segregate felsic and mafic minerals", "nothing to do with metamorphism", "relics of sedimentary features"]},
{"n": 7, "stem": "Protolith of paragneiss is:", "opts": ["sedimentary rock", "igneous rock", "metamorphic rock", "none of the above"]},
{"n": 8, "stem": "Foliation and lineation are examples of:", "opts": ["rock fabrics", "sedimentary structure", "igneous texture", "metamorphic reaction texture"]},
{"n": 9, "stem": "According to the law of original horizontality:", "opts": ["sedimentary rocks form horizontal or near horizontal layers", "sedimentary rocks do not form horizontal or near horizontal layers", "sedimentary rocks are inclined", "sedimentary rocks are bent"]},
{"n": 10, "stem": "Composition zoning in minerals tells us:", "opts": ["minerals are homogeneous", "multiple stages of mineral growth", "one stage of mineral growth", "none of the above"]},
{"n": 11, "stem": "A good example of oceanic-continental collision is:", "opts": ["the Himalayas", "the Andes", "Mariana trench", "Appalachian mountains"]},
{"n": 12, "stem": "The statement \"The summit of Mt. Everest is marine limestone\" tells us that:", "opts": ["Mt. Everest was once under the sea", "Mt. Everest was never under the sea", "Mt. Everest was always at its elevation", "none of the above"]},
{"n": 13, "stem": "Joints and faults are distinguished by:", "opts": ["offset", "veins", "folds", "none of the above"]},
{"n": 14, "stem": "In a strike-slip fault, the hanging wall:", "opts": ["moves horizontally relative to the foot wall", "moves downwards relative to the foot wall", "does not move relative to the foot wall", "none of the above"]},
{"n": 15, "stem": "The correct order of ages (oldest-youngest) in geologic time scale is:", "opts": ["Devonian, Silurian, Ordovician, Cambrian", "Cambrian, Ordovician, Silurian, Devonian", "Permian, Carboniferous, Devonian, Silurian", "Silurian, Devonian, Ordovician, Cambrian"]},
{"n": 16, "stem": "CaMg(CO3)2 is a chemical formula for the mineral:", "opts": ["gypsum", "talc", "dolomite", "limestone"]},
{"n": 17, "stem": "Key factors determining metamorphism are:", "opts": ["pressure and temperature", "grain size and crystal structure", "pressure, temperature, and composition", "none of the above"]},
{"n": 18, "stem": "The term foliation is applied to a:", "opts": ["sedimentary rock", "metamorphic rock", "igneous rock", "none of the above"]},
{"n": 19, "stem": "The softest mineral is:", "opts": ["calcite", "talc", "gypsum", "apatite"]},
{"n": 20, "stem": "360° azimuth is same as ..............:", "opts": ["270°", "090°", "000°", "180°"]},
{"n": 22, "stem": "In sillimanite zone, mineral assemblages include:", "opts": ["quartz, muscovite, biotite, garnet, plagioclase", "quartz, muscovite, biotite, garnet, staurolite, plagioclase", "quartz, muscovite, biotite, garnet, kyanite, plagioclase", "quartz, muscovite, biotite, garnet, sillimanite, plagioclase"]},
{"n": 24, "stem": "Earth's radius is approximately:", "opts": ["6,378 km", "6378 miles", "6500 km", "6500 miles"]},
{"n": 25, "stem": "The concept that rocks at the bottom of a sedimentary sequence are the oldest is the basis for:", "opts": ["the principle of original horizontality", "Newton's law of gravity", "the principle of superposition", "the principle of inclusions"]},
{"n": 26, "stem": "The principle of cross-cutting relationships states that, if rock A cuts across the boundaries of rock B, then:", "opts": ["A is older than B", "B is older than A", "A and B are of the same age", "no conclusions about the relative age can be made"]},
{"n": 27, "stem": "The principle of inclusions states that, if a fragment of rock A is included in another rock B, then:", "opts": ["A is older than B", "B is older than A", "A and B are of the same age", "no conclusions about the relative age can be made"]},
{"n": 28, "stem": "In a Barrovian sequence, a shale parent rock undergoing full sequence of metamorphism is:", "opts": ["phyllite, slate, schist, gneiss", "slate, phyllite, schist, and gneiss", "schist, phyllite, slate, gneiss", "gneiss, slate, phyllite, schist"]},
{"n": 29, "stem": "The Mg-endmember garnet is:", "opts": ["Almandine", "Pyrope", "Spessartine", "Grossular"]},
{"n": 30, "stem": "Undulose extinction and serrate grain boundaries of quartz crystals indicate:", "opts": ["plastic deformation", "brittle deformation", "recovery of quartz crystals", "none of the above"]}
]
"""

KEY = {
    1: ("a", "Polymorphs have the same chemical composition but different crystal structures, e.g. diamond and graphite, or kyanite, andalusite and sillimanite (Al2SiO5)."),
    2: ("a", "Limestone is a sedimentary rock; fossiliferous limestone is made largely of shells and other fossil remains."),
    3: ("b", "Ophiolites are slices of oceanic crust and upper mantle (peridotite, gabbro, sheeted dykes, pillow basalt, deep-sea sediment) thrust onto a continent."),
    5: ("a", "Oceanic crust is thin, about 5-10 km (average about 7 km); continental crust averages 30-40 km. 10 km is the closest option."),
    6: ("b", "Gneiss (gneissic banding) forms in high-grade metamorphism, when temperatures are high enough for light felsic and dark mafic minerals to segregate into bands."),
    7: ("a", "A paragneiss is a gneiss formed from a sedimentary protolith (an orthogneiss comes from an igneous rock)."),
    8: ("a", "Foliation (planar) and lineation (linear) are rock fabrics - the preferred orientation of grains and structures in a rock."),
    9: ("a", "Steno's law of original horizontality: sediments are deposited in horizontal or nearly horizontal layers; tilted beds were deformed later."),
    10: ("b", "Compositional zoning (e.g. in plagioclase or garnet) records changing conditions during growth - several stages of mineral growth."),
    11: ("b", "The Andes formed where the oceanic Nazca Plate subducts under continental South America; the Himalayas are continent-continent and the Mariana Trench ocean-ocean."),
    12: ("a", "Marine limestone with marine fossils at the summit shows that the rocks were deposited in a sea (Tethys) and later uplifted."),
    13: ("a", "A fault is a fracture along which the rocks have been displaced (offset); a joint is a fracture with no appreciable offset."),
    14: ("a", "In a strike-slip fault movement is horizontal, parallel to the strike, so one block moves sideways relative to the other."),
    15: ("b", "Palaeozoic periods from oldest: Cambrian, Ordovician, Silurian, Devonian, Carboniferous, Permian."),
    16: ("c", "CaMg(CO3)2 is dolomite; gypsum is CaSO4.2H2O, talc Mg3Si4O10(OH)2, and limestone is a rock, not a mineral."),
    17: ("c", "Metamorphism is controlled by pressure, temperature and the composition of the parent rock (with fluids and time); option c is the most complete."),
    18: ("b", "Foliation - parallel alignment of platy minerals or banding (slaty cleavage, schistosity, gneissic banding) - is the typical fabric of metamorphic rocks."),
    19: ("b", "Talc is 1 on the Mohs scale; gypsum is 2, calcite 3 and apatite 5."),
    20: ("c", "An azimuth of 360 degrees is the same direction as 000 degrees - true north."),
    22: ("d", "The sillimanite zone, the highest-grade Barrovian zone in pelites, is marked by sillimanite with quartz, micas, garnet and plagioclase."),
    24: ("a", "The Earth's equatorial radius is about 6,378 km (mean radius 6,371 km)."),
    25: ("c", "The law of superposition: in an undisturbed sedimentary sequence the oldest beds are at the bottom and the youngest at the top."),
    26: ("b", "A rock or fault that cuts across another must be younger than the rock it cuts, so B is older than A."),
    27: ("a", "Fragments (inclusions) must exist before they are enclosed, so the included rock A is older than the host rock B."),
    28: ("b", "With increasing metamorphic grade, shale becomes slate, then phyllite, then schist, then gneiss."),
    29: ("b", "Pyrope is the Mg end-member, Mg3Al2(SiO4)3; almandine is Fe, spessartine Mn and grossular Ca."),
    30: ("a", "Undulose extinction (bent, strained lattice) and serrated (sutured) grain boundaries show crystal-plastic deformation of quartz with dynamic recrystallisation."),
}
FIX = {11: {"stem": "A good example of oceanic-continental collision is:"}}
T = TOPIC
EXPERT = "Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."

Q = mcqs(MCQ, KEY, T, FIX) + [
    saq(1, T, "How would you map shear zone in the field?",
        [("Recognise the zone: high-strain belt with mylonite/ phyllonite, strong foliation and stretching lineation, grain-size reduction, possibly cataclasite or breccia (brittle) in its upper part", 1),
         ("Trace and mark its boundaries on a base/ topographic map with GPS; measure the strain gradient from wall rock into the zone; note width and continuity along strike", 1),
         ("Measure the orientation of the shear-zone foliation (strike/dip) and the stretching (mineral) lineation, which gives the slip direction", 1),
         ("Determine the sense of shear from kinematic indicators on the surface parallel to lineation and perpendicular to foliation: S-C fabrics, sigma/ delta porphyroclasts, mica fish, shear bands, asymmetric folds, drag of markers, offset markers", 1),
         ("Collect oriented samples for thin sections (microstructures, deformation temperature), plot data on stereonets, draw cross-sections and record associated mineralisation/ alteration", 1)],
        """A shear zone is a tabular zone of concentrated deformation. To map it in the field:
1. Recognise it: look for a belt of strongly deformed rock - mylonite or phyllonite with grain-size reduction, an intense foliation and a strong stretching lineation (ductile shear zone), or gouge, breccia and cataclasite in a brittle fault zone. Wall rocks outside show much lower strain, so the zone is marked by a strain gradient (e.g. pebbles or feldspars become progressively flattened and stretched).
2. Locate and trace it: walk traverses across and along the zone, mark its boundaries and width on a topographic base map (with GPS points), and follow it along strike; use aerial photos or satellite images to trace its trend between outcrops.
3. Measure its geometry: record the strike and dip of the mylonitic foliation and of the zone boundaries, and the trend and plunge of the stretching lineation, which shows the direction of movement.
4. Find the sense of shear: on outcrop faces cut parallel to the lineation and perpendicular to the foliation, use kinematic indicators - S-C and C' (shear band) fabrics, sigma and delta porphyroclasts, mica fish, asymmetric folds, rotated veins and the drag or offset of marker layers - to decide whether the movement was dextral/ sinistral, thrust or normal.
5. Sample and analyse: collect oriented samples for thin sections (microstructures and deformation temperature), plot the data on stereonets, draw cross-sections, and note any mineralisation, veining or alteration along the zone."""),
    saq(2, T, "Differentiate pure shear from simple shear.",
        [("Pure shear: coaxial strain - principal strain axes do not rotate (stay parallel to the same material lines); flattening in one direction, stretching at right angles, with no volume change", 2),
         ("Simple shear: non-coaxial strain - like shearing a deck of cards; displacement parallel to one plane, principal strain axes (and material lines) rotate with progressive strain", 2),
         ("Examples/ products: pure shear gives symmetric fabrics (e.g. symmetric boudins, flattening); simple shear gives asymmetric fabrics (S-C, sigma clasts) typical of shear zones; a sketch of a square becoming a rectangle vs a parallelogram", 1)],
        """Pure shear and simple shear are the two end-member types of homogeneous plane strain (both with no change in volume):
Pure shear is coaxial deformation: a body is shortened in one direction and extended at right angles to it, like squeezing a square into a rectangle. The principal axes of strain stay parallel to the same material lines throughout - they do not rotate - so the resulting fabrics (foliation, boudinage) are symmetrical.
Simple shear is non-coaxial deformation: layers slide past each other parallel to one plane (the shear plane), like pushing a deck of cards, so a square becomes a parallelogram. The principal strain axes and the material lines rotate as strain increases, which produces asymmetric structures such as S-C fabrics, sigma and delta porphyroclasts, mica fish and rotated folds, used to read the sense of shear.
Natural shear zones commonly show simple shear (often combined with some pure shear, i.e. general shear)."""),
    saq(3, T, "How are stress, strain, and deformation related?",
        [("Stress: force per unit area acting on a rock (normal and shear components; principal stresses sigma1 > sigma2 > sigma3); units Pa/ MPa", 1),
         ("Strain: the change in shape and/or size of the rock (change in length, angle, volume) as a result of stress; dimensionless", 1),
         ("Deformation: the overall change of the rock - translation, rotation, distortion (strain) and dilation - and the structures produced (folds, faults, foliation)", 1),
         ("Relationship: stress is the cause, strain/ deformation the response; how a rock responds depends on its rheology - elastic, ductile (plastic) or brittle - controlled by temperature, confining pressure, strain rate, fluids and rock type; stress-strain curve (elastic limit, yield, rupture)", 2)],
        """Stress is the force acting per unit area on a surface in a rock (measured in pascals, usually MPa). It has normal and shear components and is described by three principal stresses (sigma1 > sigma2 > sigma3); it can be compressional, tensional or shear.
Strain is the change in shape and/or size (length, angles, volume) of the rock caused by the stress; it is dimensionless (e.g. extension = change in length / original length).
Deformation is the whole change a rock body undergoes - translation and rotation of the body plus distortion (strain) and volume change - and it is seen in structures such as folds, faults, joints, cleavage and foliation.
They are related as cause and effect: stress causes strain, and the strain accumulated over time makes the deformation we see. How a rock deforms under a given stress depends on its rheology: at first it deforms elastically (recoverable, stress proportional to strain - Hooke's law); beyond the elastic limit it either fails by fracturing (brittle - joints, faults, at low temperature and pressure and high strain rate) or flows permanently (ductile/ plastic - folds, foliation, at high temperature and confining pressure, slow strain rate and with fluids). A stress-strain curve shows this: elastic region, yield point, plastic region and rupture."""),
    saq(4, T, "Besides pressure and temperature conditions, what are the other important factors that control metamorphism in rocks?",
        [("Composition of the parent rock (protolith) - decides which minerals can form (e.g. shale gives micas, garnet, aluminosilicates; limestone gives marble, calc-silicates)", 1.5),
         ("Chemically active fluids (H2O, CO2) - speed up reactions and transport ions; metasomatism; hydration/ dehydration reactions", 1.5),
         ("Differential stress/ deformation - produces foliation and lineation (slaty cleavage, schistosity) and enhances recrystallisation", 1),
         ("Time (duration and rate of heating) - longer time allows reactions to complete and grains to grow coarser; also grain size/ permeability of the rock", 1)],
        """Apart from temperature and (confining) pressure, metamorphism is controlled by:
1. Composition of the parent rock (protolith): the bulk chemistry decides which new minerals can grow - a shale becomes slate, phyllite, mica schist with garnet, staurolite, kyanite or sillimanite; a limestone becomes marble; a basalt becomes greenschist or amphibolite; a pure quartz sandstone becomes quartzite.
2. Chemically active fluids: water and carbon dioxide in pores and along grain boundaries act as catalysts, speed up reactions and recrystallisation, and carry dissolved ions in and out of the rock, which can change its composition (metasomatism, e.g. skarns).
3. Differential stress (directed pressure) and deformation: unequal stress during metamorphism aligns platy and elongate minerals, producing foliation and lineation (slaty cleavage, schistosity, gneissic banding), and deformation helps recrystallisation.
4. Time: metamorphic reactions are slow; a long duration of heating lets reactions go to completion and grains grow larger, while short events (e.g. contact metamorphism) may leave reactions incomplete.
(Grain size and permeability of the rock also affect how readily it reacts.)"""),
]

C1 = """CASE 1
The Geological Survey of India (GSI) reports high enrichment of rare earth elements (REEs) in south-central Bhutan hosted within iron-stone band of the Siwalik Group. The REE content inside the iron-stone band is anomalously high (ca. 2600-10,000 ppm) compared to its average crustal abundance (ca. 6-8 ppm). To cross-check this unique enrichment of REEs within the synorogenic sediments and evaluate economic viability, the Department of Geology and Mines intends to undertake reconnaissance mapping first and then detailed exploration involving various stages. You are assigned as a principal investigator of this exploration project, outline and describe various stages (I, II, III, and even development phase) of exploration.
Your report should follow the outline below:
1. Introduction - what is the purpose of this project? why your department wants to undertake this project? where is the mineralized zone/area?
2. Geologic Setting (based on previous work) - Regional Geology: the Main Boundary thrust (MBT) that emplaces the Baxa Group atop the Siwalik Group; Baxa Group; Siwalik Group: synorogenic sediments. Local Geology: dominated by Siwalik Group; contains iron-stone bands (remember this is not banded iron formation); iron-stone bands host REEs.
3. Stage I: Reconnaissance study - preliminary mapping; grab iron-stone sample (at least three representative samples from bottom, middle, and top of the section).
Now whether to continue with next stages will depend on several things such as grade, thickness, strike extension of mineralized bands, proximity to the existing infrastructure, and so on.
4. Stage II: Detailed Mapping - stratigraphic section (bottom section, middle section, top section); surveying, geologic cross-section, tracing of iron-stone band; widely spaced boreholes (drilling); geochemical analyses (sampling).
5. Stage III - closely spaced boreholes; improved geologic cross section based on bore hole data; calculation of reserve (proven).
6. Stage IV: Developmental Phase"""

Q += case(GROUP_TAG, 1, T, C1, issues=[EXPERT], items=[
    ("Report section 1: Introduction - the purpose of the project, why the department wants to undertake it, and where the mineralised zone is.", 6,
     [("Purpose: verify (cross-check) the GSI-reported REE enrichment in the Siwalik iron-stone bands and evaluate grade, tonnage and economic viability through staged exploration", 2),
      ("Why: REEs are critical/ strategic metals (magnets, electronics, batteries, wind turbines, EVs) with high value and growing demand; 2600-10,000 ppm is several hundred to over a thousand times crustal abundance; possible new mineral revenue and diversification of Bhutan's economy; DGM's mandate to assess national mineral resources", 2),
      ("Where: Siwalik foothills of south-central Bhutan, in iron-stone bands of the Siwalik Group just south of the MBT; location by dzongkhag, coordinates/ toposheet and access (from the GSI report)", 2)],
     """Purpose: The project will verify the high rare earth element (REE) values reported by the Geological Survey of India in iron-stone bands of the Siwalik Group, and then, step by step, establish the extent, grade and tonnage of the mineralised bands to decide whether the deposit could be mined economically.
Why the department wants it: REEs (the lanthanides plus Y and Sc) are critical and strategic raw materials for permanent magnets, electronics, batteries, catalysts, wind turbines and electric vehicles; supply is concentrated in a few countries and demand and prices are high. The reported 2600-10,000 ppm total REE is about 300 to over 1,000 times the average crustal abundance quoted (6-8 ppm for a single element), so the find could be significant. A viable deposit would add a high-value mineral to Bhutan's resource base and diversify revenue, and the Department of Geology and Mines is mandated to assess national mineral resources. Because the host (synorogenic Siwalik sediments) is unusual for REEs, the anomaly must be confirmed before any investment.
Where: the mineralised zone lies in the Siwalik Group of the southern foothills of south-central Bhutan, in the frontal belt just south of the Main Boundary Thrust. The report gives the dzongkhag, the toposheet and coordinates of the area (from the GSI report), and access by road from the nearest town."""),
    ("Report section 2: Geologic setting based on previous work - regional geology (the MBT, the Baxa Group and the Siwalik Group) and local geology (iron-stone bands that host the REEs).", 10,
     [("Regional: Bhutan's tectonic zones from south - Siwalik Group (Sub-Himalaya) bounded by the Main Frontal Thrust to the south and the MBT to the north; Lesser Himalaya; MCT; Greater Himalaya; STD; Tethyan", 2),
      ("MBT: north-dipping thrust that carries the older Lesser Himalayan Baxa Group over (atop) the younger Siwalik Group", 2),
      ("Baxa Group: Neoproterozoic-early Palaeozoic Lesser Himalayan sediments - quartzite, phyllite, dolomite/ limestone (Phuntsholing, Manas, Pangsari Formations), low-grade metamorphism", 2),
      ("Siwalik Group: Miocene-Pliocene synorogenic molasse - sandstone, mudstone/ siltstone, conglomerate (Lower, Middle, Upper), eroded from the rising Himalaya and deposited in the foreland basin", 2),
      ("Local: area dominated by Siwalik rocks; iron-stone bands = sedimentary/ diagenetic iron-rich (siderite/ goethite/ hematite) beds or concretionary layers in mudstone/ sandstone - NOT banded iron formation (BIF is Precambrian chemical sediment of alternating chert and iron oxide); REE probably in phosphate/ heavy minerals or adsorbed on iron oxides - to be determined", 2)],
     """Regional geology: from south to north Bhutan is divided into the Sub-Himalaya (Siwalik Group), the Lesser Himalayan Sequence, the Greater Himalayan Sequence and the Tethyan Himalaya, separated by the Main Frontal Thrust (MFT), the Main Boundary Thrust (MBT), the Main Central Thrust and the South Tibetan Detachment. Previous work: GSI mapping, Gansser (1983), Bhargava (1995) and later structural studies (e.g. McQuarrie and others, Long and others).
The MBT is a major north-dipping thrust fault along which the older Lesser Himalayan rocks of the Baxa Group have been pushed southwards on top of the younger Siwalik Group.
Baxa Group: Lesser Himalayan rocks of Neoproterozoic to early Palaeozoic age, made of quartzite, phyllite and slate with thick dolomite and limestone (in Bhutan divided into the Phuntsholing, Manas and Pangsari Formations), weakly metamorphosed and folded; it hosts Bhutan's dolomite, limestone and talc deposits.
Siwalik Group: Miocene to Pliocene synorogenic (molasse) sediments - sandstone, siltstone, mudstone and, higher up, conglomerate - eroded from the rising Himalaya and deposited by rivers in the foreland basin, then folded and thrust along the MFT. It is commonly divided into Lower, Middle and Upper Siwaliks.
Local geology: the project area is dominated by Siwalik rocks, which contain iron-stone bands. These are iron-rich sedimentary or diagenetic layers and concretions (siderite, goethite, hematite, limonite) in mudstone and sandstone; they are NOT banded iron formation, which is a Precambrian chemical sediment of alternating chert and iron oxide bands. The iron-stone bands carry the REE enrichment; the REE may sit in detrital heavy minerals (monazite, xenotime), in phosphates, or adsorbed on iron oxides and clays - which must be established by mineralogical study, because it controls processing."""),
    ("Report section 3: Stage I - reconnaissance study (preliminary mapping and grab sampling), and the factors that decide whether to go on to the next stages.", 8,
     [("Desk study: GSI report, maps, satellite images; plan traverses", 1),
      ("Preliminary (reconnaissance) geological mapping at small scale (e.g. 1:50,000/ 1:25,000) along roads, streams and ridges: lithology, iron-stone bands, attitude, structure, GPS locations", 2),
      ("Grab sampling: at least three representative iron-stone samples from the bottom, middle and top of the section; proper labelling, chain of custody; analysis of REE by ICP-MS/ XRF at an accredited lab; check samples", 2),
      ("Go/no-go decision: grade (TREO %), thickness, strike extent and continuity of bands, mineralogy, proximity to infrastructure (roads, power, water), environment/ forest/ protected areas and communities, rough potential tonnage", 3)],
     """Stage I is a quick, low-cost check of the reported anomaly.
Desk study: collect and study the GSI report, existing geological maps, topographic sheets and satellite images, and plan field traverses.
Preliminary mapping: map the area at a small scale (about 1:50,000 to 1:25,000) along roads, streams and ridges, recording rock types, the position and attitude (strike and dip) of the iron-stone bands, structures (faults, folds) and GPS locations.
Grab sampling: collect at least three representative iron-stone samples from the bottom, middle and top of the Siwalik section (more where bands are thick), label them properly, and analyse them for the full REE suite (by ICP-MS or XRF) at a reliable laboratory, with duplicate and standard samples for quality control. A few samples go for mineralogy (XRD, microscopy).
Decision: the project moves to Stage II only if the results justify it - the grade (total REE oxide) confirms the anomaly, the bands are thick enough and continue along strike, the REE minerals are recoverable, and the area is reasonably close to roads, power and water, with no major environmental or social constraints (forest, protected areas, settlements)."""),
    ("Report section 4: Stage II - detailed mapping (stratigraphic sections, surveying, geological cross-sections, tracing of the iron-stone band, widely spaced boreholes and geochemical sampling).", 10,
     [("Detailed large-scale mapping (1:5,000-1:2,000) with topographic survey (total station/ DGPS); measured stratigraphic sections in bottom, middle and top parts of the Siwaliks; log each iron-stone band", 3),
      ("Trace the iron-stone bands along strike by pitting, trenching and outcrop mapping; measure thickness and continuity; geological cross-sections", 2),
      ("Widely spaced boreholes (e.g. 200-400 m grid/ on section lines) to test the down-dip continuation; core logging and recovery", 2),
      ("Systematic channel/ core sampling and geochemical analysis (REE, Fe, P, Th/U - radioactivity), QA/QC; mineralogy and preliminary beneficiation tests", 2),
      ("Output: inferred/ indicated resource estimate and recommendation for Stage III", 1)],
     """Stage II gives a reliable picture of the mineralised bands.
Detailed mapping and surveying: prepare a large-scale topographic base (1:5,000 to 1:2,000) with total station or DGPS, and map the area in detail. Measure stratigraphic sections through the bottom, middle and top parts of the Siwalik succession and log every iron-stone band (thickness, lithology, contacts).
Tracing the bands: follow each iron-stone band along strike by outcrop mapping, pits and trenches, measure its thickness and continuity, and locate faults that cut or repeat it; draw geological cross-sections across the bands.
Drilling: drill widely spaced boreholes (for example on section lines a few hundred metres apart) to test how far the bands continue down dip and whether the grade holds at depth; log the cores carefully.
Sampling and analysis: take systematic channel samples from trenches and core samples at regular intervals, analyse them for REE and associated elements (Fe, P, Th and U - REE deposits are often slightly radioactive), with blanks, duplicates and standards; carry out mineralogical studies and preliminary beneficiation tests.
Output: an inferred (and partly indicated) resource estimate and a recommendation whether Stage III is justified."""),
    ("Report section 5: Stage III - closely spaced boreholes, improved geological cross-sections from borehole data and calculation of the proven reserve.", 8,
     [("Closely spaced drilling (infill, e.g. 50-100 m grid) to define the ore body boundaries, thickness and grade continuity; down-hole surveys", 3),
      ("Improved cross-sections and longitudinal sections from borehole data; 3D geological model; bulk density measurement", 2),
      ("Reserve calculation: cross-section/ polygon or block-model method (volume x density x grade); cut-off grade; classification proven/ probable (UNFC G1/ JORC); pilot beneficiation and pre-feasibility/ feasibility study", 3)],
     """Stage III is detailed exploration to prove the reserve.
Closely spaced drilling: drill infill boreholes on a close grid (for example 50-100 m, depending on how continuous the bands are) to define the exact boundaries, thickness and grade continuity of the mineralised bands; survey each hole.
Improved geological sections: use the borehole data to redraw cross-sections and longitudinal sections and build a three-dimensional model of the ore body, including faults; measure bulk density of the ore.
Reserve calculation: calculate tonnage and grade by the cross-section, polygon or block-model method (tonnage = area x thickness (volume) x bulk density; contained REE = tonnage x grade), above a chosen cut-off grade. Classify the result as proven (and probable) reserve according to a standard code (UNFC G1 detailed exploration, or JORC/ NI 43-101). Carry out pilot-scale beneficiation tests and a feasibility study (mining method, processing, costs, market prices, environment)."""),
    ("Report section 6: Stage IV - the development phase.", 8,
     [("Feasibility study and decision to mine; mine planning (open pit likely for near-surface bands), design, infrastructure (road, power, water)", 2),
      ("Approvals under Bhutan's mining law and regulations: mining lease, environmental clearance (EIA, environmental management plan), forest clearance, community consultation", 2),
      ("Development work: access roads, benches/ adits, overburden removal, processing (beneficiation/ separation) plant, tailings management; radioactivity (Th/U) and waste handling", 2),
      ("Mine closure and reclamation plan, monitoring, safety; grade control/ production drilling and continued exploration", 2)],
     """Stage IV prepares the deposit for production if the feasibility study is positive.
Mine planning: choose the mining method (most likely open-pit benches for near-surface bands, or underground for deeper ones), design the pit or workings, and plan roads, power, water and the processing plant.
Approvals: obtain the mining lease and clearances under Bhutan's mines and minerals law and rules, including environmental clearance based on an environmental impact assessment and environmental management plan, forestry clearance, and consultation with local communities.
Development work: build access roads, remove overburden, open benches or adits, build the beneficiation plant (REE minerals are concentrated and later separated), and design safe tailings storage. Because REE ores may contain thorium and uranium, radiation and waste management are needed.
Closure and monitoring: prepare a mine closure and land reclamation plan with a financial guarantee, monitor water, air and slope stability, and continue grade-control drilling and exploration to extend the reserve."""),
])

C2 = """CASE 2
Two recent seismic events (September 21, 2009 and September 18, 2011) were a wake-up call for Bhutan and a reminder that the country is located within an active seismic zone. Considering the scale of damage inflicted to lives and infrastructure by these moderate-sized earthquakes (magnitudes of 6.3 and 6.9, respectively), the Royal Government of Bhutan has realized the urgent need for seismic hazard assessment and zonation to re-evaluate building codes. The Department of Geology and Mines is instructed to take up seismic hazard assessment as a project of national urgency. The department has nominated you as a team leader to undertake this project immediately.
Describe methods you are going to adopt;
i) Installation of seismic network - present seismotectonic characterization; future historical record; crustal deformation
ii) Geodetic (GPS) measurement - monitor India-Asia convergence rate; decreasing convergence rate and seismic hazard
iii) Paleoseismologic study - date past earthquakes for estimating recurrence interval; seismic gap
iv) Mapping of active faults - presence of active faults increases seismic hazard; necessary for seismic zonation
v) Tectonic geomorphology - geomorphic indices"""

Q += case(GROUP_TAG, 2, T, C2, issues=[EXPERT], items=[
    ("Describe method (i): installation of a seismic network - for present seismotectonic characterisation, a future historical record and crustal deformation.", 10,
     [("Network design: broadband seismometers and strong-motion accelerographs at well-spread stations across the country (bedrock sites, power/ telemetry), linked to a national data centre; cooperation with neighbouring networks", 3),
      ("Present seismotectonic characterisation: locate earthquakes (epicentre, depth), magnitudes, focal mechanisms - identify active structures (MFT, MBT, MHT, transverse faults), seismicity rates (Gutenberg-Richter a and b values)", 3),
      ("Future historical record: a continuous, homogeneous earthquake catalogue for Bhutan (until then the record is sparse); strong-motion data for attenuation/ ground-motion models and site amplification", 2),
      ("Crustal deformation: depth distribution and mechanisms show how the crust is deforming and where strain is released; input to probabilistic seismic hazard assessment and building codes", 2)],
     """A dense, modern seismic network is the backbone of seismic hazard assessment.
Design and installation: install broadband seismometers (to record small and distant earthquakes) and strong-motion accelerographs (to record strong shaking) at stations spread over the whole country, on bedrock where possible, with reliable power and real-time telemetry to a national data centre in the Department of Geology and Mines. Share data with neighbouring and international networks (India, Nepal, global networks) and train staff to run it.
Present seismotectonic characterisation: the network locates earthquakes accurately (epicentre and depth), gives their magnitudes and focal mechanisms, and so shows which structures are active today - the Main Himalayan Thrust and its splays (MFT, MBT), and transverse faults such as those in eastern Bhutan where the 2009 event occurred - and how often earthquakes of each size occur (magnitude-frequency relation).
Future historical record: Bhutan's instrumental record is short and incomplete; a continuous, uniform catalogue built over the coming decades becomes the historical record future engineers and scientists will rely on. Strong-motion records also give the ground-motion attenuation relations and site-amplification data needed for zonation.
Crustal deformation: the distribution of seismicity with depth and the focal mechanisms show how and where the crust is deforming and releasing strain, which areas are locked or creeping, and feed directly into probabilistic seismic hazard maps and revised building codes."""),
    ("Describe method (ii): geodetic (GPS) measurement - to monitor the India-Asia convergence rate, and how the convergence rate relates to seismic hazard.", 10,
     [("Network of permanent (continuous) GPS/ GNSS stations and campaign benchmarks across Bhutan, from the foothills to the north, tied to reference frames (ITRF) and stations in India/ Tibet", 3),
      ("Measure velocities (mm/yr) and the convergence/ shortening rate across the Himalaya (India-Asia about 40-50 mm/yr overall; about 15-20 mm/yr absorbed across the Bhutan Himalaya)", 3),
      ("Interpret: strain accumulation on the locked Main Himalayan Thrust (interseismic coupling, locking width); slip deficit = convergence rate x time since last great earthquake -> potential earthquake size", 2),
      ("Lower convergence rate across a segment means slower strain build-up and longer recurrence, but not no hazard - the deficit still accumulates; local rates/ rotations (e.g. Shillong Plateau absorbing part) must be measured; InSAR as a complement", 2)],
     """GPS (GNSS) geodesy measures how the ground moves, to a few millimetres per year.
Method: set up permanent continuous GPS stations and a denser set of campaign benchmarks re-measured every year or two, along profiles from the southern foothills to the high north, tied to the international reference frame (ITRF) and to stations in India and Tibet. Process the data to obtain the velocity of each site.
India-Asia convergence: India moves north-north-east towards Asia at about 40-50 mm/yr; part of this convergence is absorbed across the Himalaya. In Bhutan GPS studies show roughly 15-20 mm/yr of shortening across the range, lower than in Nepal, partly because the Shillong Plateau to the south absorbs some of it and the region rotates.
Convergence rate and seismic hazard: the velocities show where the Main Himalayan Thrust is locked (stuck) and building up elastic strain that will be released in future earthquakes. The slip deficit (convergence rate x years since the last great earthquake) estimates how much slip, and therefore what magnitude, a future earthquake could have. A decreasing (lower) convergence rate across a segment means strain builds up more slowly and great earthquakes recur less often, but the hazard is not removed: strain still accumulates and can be released in large events, so lower rates must not be read as safety. GPS can be complemented by InSAR (satellite radar) to map deformation in space."""),
    ("Describe method (iii): palaeoseismological study - dating past earthquakes to estimate the recurrence interval, and the seismic gap.", 10,
     [("Identify sites on active faults (e.g. MFT scarps in the foothills) and excavate trenches across fault scarps; log faulted and folded layers, colluvial wedges, liquefaction features", 3),
      ("Date the events: radiocarbon (charcoal, organic matter), OSL, also historical records and damage to old dzongs/ buildings; event horizons -> dates of past large earthquakes and slip per event", 3),
      ("Recurrence interval from the dated events and slip/ slip rate; probability of the next event; magnitude from rupture length/ displacement (e.g. Bhutan evidence of great surface-rupturing events, 1714 earthquake ~M8)", 2),
      ("Seismic gap: segment of an active fault/ plate boundary with no large earthquake for a long time relative to its recurrence interval - high strain stored, high future hazard; Bhutan Himalaya long regarded as a gap", 2)],
     """Palaeoseismology studies prehistoric and historic earthquakes from the geological record, extending the short instrumental record back thousands of years.
Method: find places where active faults (for example the Main Frontal Thrust at the foot of the hills) have offset young sediments or created scarps; dig trenches across the scarps and log the walls in detail - faulted and folded layers, colluvial wedges shed after each rupture, and liquefaction features. Historical documents and earthquake damage to old dzongs, monasteries and buildings are also used.
Dating: date the layers just below and above each event horizon with radiocarbon (charcoal, organic soil) and optically stimulated luminescence (OSL) to bracket the date of each past earthquake, and measure the slip per event.
Recurrence interval: from the sequence of dated events and the slip per event (or slip rate) estimate the average recurrence interval of large earthquakes, their likely magnitudes (from rupture length and displacement) and the probability of the next one. In Bhutan, trenching has found evidence of great surface-rupturing earthquakes, and studies place the great 1714 earthquake at about magnitude 8.
Seismic gap: a segment of an active plate boundary or fault that has not had a large earthquake for a long time compared with its recurrence interval. Such a segment is storing strain and is considered likely to produce a future large earthquake; the Bhutan Himalaya has long been treated as such a gap, which is why this study is urgent."""),
    ("Describe method (iv): mapping of active faults - why active faults increase seismic hazard and why their mapping is necessary for seismic zonation.", 10,
     [("Definition: fault that has moved in recent geological time (e.g. Holocene/ late Quaternary) and may move again", 1),
      ("Methods: remote sensing (satellite images, DEM/ LiDAR), aerial photographs, field mapping of scarps, offset terraces/ streams, deformed young deposits, trenching and dating; seismicity and GPS data", 3),
      ("Why they increase hazard: sources of future earthquakes, surface rupture, strong shaking near the fault (near-field), triggered landslides", 3),
      ("Use in zonation: fault location, length, slip rate and maximum magnitude are inputs to seismic source models and hazard maps; setback zones (no critical structures - dams, hospitals - across active faults); building code zones", 3)],
     """An active fault is a fault that has moved in recent geological time (late Quaternary to Holocene) and is expected to move again.
Mapping methods: study satellite images, high-resolution digital elevation models (and LiDAR where possible) and aerial photographs for linear scarps, offset streams, ridges and river terraces, sag ponds and deformed alluvial fans; check them in the field, map them at large scale, and confirm and date movement by trenching (see palaeoseismology). Combine with seismicity and GPS data.
Why active faults increase hazard: they are the sources of future earthquakes; ground very close to them suffers the strongest shaking and, in large events, surface rupture that can tear apart buildings, roads, bridges, tunnels and dams; they also cause landslides and liquefaction in their vicinity.
Need for seismic zonation: the location, length, geometry, slip rate and maximum magnitude of each active fault are the basic input to seismic source models and probabilistic hazard maps, which define the seismic zones of the building code. Mapped faults also allow setback zones so that critical facilities (hydropower dams, hospitals, schools) are not built across or right next to them, and land-use planning in towns."""),
    ("Describe method (v): tectonic geomorphology - the use of geomorphic indices.", 10,
     [("Tectonic geomorphology: study of landforms produced/ modified by active tectonics to find where and how fast uplift and faulting occur", 2),
      ("Geomorphic indices (any four with meaning): stream length-gradient index (SL), mountain-front sinuosity (Smf), valley floor width-to-height ratio (Vf), hypsometric integral (HI), drainage basin asymmetry factor (AF), steepness index (ksn)/ river longitudinal profiles and knickpoints, basin elongation (Bs)", 4),
      ("Interpretation: straight mountain fronts, low Vf (V-shaped valleys), high SL/ ksn, high HI indicate active uplift; tilting from AF; uplifted and deformed river terraces dated to give uplift rates", 2),
      ("Output: map of relative tectonic activity (index of active tectonics) using GIS/ DEM, combined with other methods for zonation", 2)],
     """Tectonic geomorphology studies landforms that are created or changed by active tectonics, to find where the crust is rising or being faulted and how fast. It is quick and inexpensive using digital elevation models, satellite images and GIS, followed by field checks.
Geomorphic indices commonly used:
- Mountain-front sinuosity (Smf = length of the mountain front along its foot / straight-line length): values near 1 mean straight, active fault-bounded fronts.
- Valley floor width-to-height ratio (Vf): low values mean narrow V-shaped valleys cut by rivers in rapidly uplifting areas.
- Stream length-gradient index (SL) and channel steepness (ksn) with river longitudinal profiles: anomalously steep reaches and knickpoints mark active faults or uplift.
- Hypsometric integral (HI): high values indicate young, little-eroded, uplifting landscapes.
- Drainage basin asymmetry factor (AF): shows tectonic tilting of a basin.
- Basin elongation ratio and deformed or uplifted river terraces, which can be dated to give uplift and incision rates.
Interpretation and output: the indices are combined into a relative index of active tectonics and mapped across the country; together with the seismic network, GPS, palaeoseismology and active fault maps, they identify the most active zones and feed into the seismic hazard zonation and building code revision."""),
])

PATTERN = STANDARD

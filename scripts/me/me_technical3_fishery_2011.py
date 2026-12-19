"""ME Technical Paper III (Subject Specialisation Paper), Fishery Science, BCSE 2011 - real paper (PDF sent by the founder).
Exam held 30 October 2011. ADDED to the 2023 pattern (ADDS_TO_PAPER = True).
Re-layout to the 2023 layout (30 MCQs x 1, 4 short answers x 5, two 50-mark cases, answer one):
- The 2011 MCQs printed FIVE options (a-e). The app uses four, so one wrong option was dropped from each kept MCQ (the
  correct option and the RCSC wording are unchanged): 1 Mayan, 2 Amphidromous, 3 Thermal Migrations, 4 Symbiotic Culture,
  5 Pollution of rivers, 7 Increase fertility, 8 Aphotic Zone, 9 Bathypelagic Zone, 10 Carbon dioxide, 11 Fin clipping,
  12 Metomidate, 13 Ichthyopthirius, 14 Coleps sp., 15 Lay fish during anesthesia, 16 Feeding ponds, 18 Salmo trutta,
  19 Cirrhinus mrigala, 21 Pollution from chemical fertilizers, 24 EU Norms, 25 Water Osmoregularity, 27 Increased carbon
  dioxide, 29 Mating behavior, 30 Shrimp farms. MCQ 8's depth-zone figure is cropped from the paper.
- Part II printed Q1 (define any three of four terms, 2 x 3 = 6), Q2 (short notes on any three of six, 3 x 3 = 9) and Q3 (5).
  Q2 b, c, e and Q3 are repeats (below), so the 4 x 5 layout is: S1 = Q1 with all four terms asked (1.25 marks each);
  S2 = Q2 a (fishing gears), S3 = Q2 d (liming of fish ponds), S4 = Q2 f (thermal stratification), each re-marked from 3
  to 5 marks as a full short answer.
- Case 1 (printed 5+5+5+15+5+15 = 50): part (vi) is a repeat (below), leaving 35 real marks, re-marked to 50 and grouped
  into 4 items: (i)+(ii) 14 (7 + 7), (iii) 8, (iv) 20, (v) 8. The formula and Poisson table were images in the PDF: the
  formula is typed into the case text and the table is the cropped figure; the feeding chart is kept as text.
  Case 1 (i)-(v) are the same kind of exercise as 2012 Case 1 but with different data (196/81/9 fish, cast nets,
  9.5 °C, 200 g, 400 g, Nu. 60) and different answers, so they are kept, like MCQs whose answer changes.
- Case II (printed (i) a 10, b 5, c 5; (ii) a 10, b 5, c 5; (iii) a 5, b 5 = 50): (ii)(b) is a repeat (below), leaving 45,
  re-marked to 50 and grouped into 5 items: (i)(a)+(b) 15, (i)(c) 5, (ii)(a) 10, (ii)(c) 8, (iii)(a)+(b) 12 (6 + 6).
  (i) and (ii)(a) are the same kind of calculation as 2012 Case 2 with different data and answers, so they are kept.
Text kept as printed: 'Harrapan', 'Ichthyopthirius', 'Ichtyobodo', 'wonded or sick ponds' (MCQ 16 option d), 'Water
Osmoregularity', 'Mirgal' (mrigal), 'Methanosulfonate'.
Replaced by new MCQs (marked new): 6 ('soft egg stage' and 'morula and blastula stage' are both defensible as the stage
when eggs must not be moved - two defensible answers), 20 (river length 'as per Petr (1999)' could not be confirmed and
options a and e are both '1500 KM'), 23 (number of exotic species legally introduced into Bhutan could not be confirmed and
has changed since 2011 - outdated), 28 (the 'Standard Environmental Temperature' definition and value could not be
confirmed from a reliable source).
Repeats left out (already in a newer Fishery paper): MCQ 17 (process of using hormones = hypophysation; 2023 MCQ 9, also
2019 MCQ 5); MCQ 22 (Tor putitora = Golden Mahseer; 2023 MCQ 16 asks the same fact the other way round; also 2012 MCQ 22);
MCQ 26 (allowable growth rate not determined by genetic makeup = 2012 MCQ 29); Part II Q2 b (importance of fish processing =
2020 Case I 4(b)); Q2 c (artificial breeding of common carp = 2012 short answer, propagation of common carp); Q2 e (weed
control in water bodies = 2019 short answer 4(a)); Q3 (as a fisheries officer, changes to improve domestic fish production =
2012 short answer on priorities and strategies to increase domestic fish production); Case 1 (vi) (feeding techniques in
carp, trout and multi-trophic systems = 2012 Case 1 (vi), word for word); Case II (ii)(b) (management for good growth of
trout = 2020 Case I 1(b), also 2012 Case 2 Question 2(b)). MCQ repeats are replaced by new MCQs. The 2020 repeat is matched on
a part of its text that avoids the printed typo 'atleast'.
Kept although close to another year: MCQ 11 (non-chemical anaesthesia, key hypothermia) - 2012 MCQ 12 keys
electro-anaesthesia; MCQ 27 (increased feed does not lead to decreased suspended solids) - 2012 MCQ 30 keys dissolved
oxygen; MCQ 15 (purpose of kakabans) - 2019 MCQ 13 asks which fish they are used for; MCQ 9 - 2012 MCQ 9 asks why (different
answers).
UNCERTAIN: M21 (the key follows the view, usually credited to Petr (1999), that hydropower is the biggest potential impact on
Bhutan's rivers; not confirmed from the original report).
Answer keys and model answers were written by Claude: a fisheries expert must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Fishery Science): BCSE 2011, batch 1"
GROUP_TAG = "fish2011"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "fishery"
ADDS_TO_PAPER = True  # 2023 is the latest Fishery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2011 Main Examination, Technical Paper III, Fishery Science", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Fishery Science"
PATTERN = STANDARD
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
UNCERTAIN = ["M21"]
REPEATS = [
    ("What is the process of initiating breeding in fish through the administration of pituitary extracts", "2023", "2011 MCQ 17"),
    ("What is the scientific name of Golden Mahseer?", "2023", "2011 MCQ 22"),
    ("Allowable growth rate in fish is not determined by:", "2012", "2011 MCQ 26"),
    ("Discuss the importance of fish processing technology", "2020", "2011 short answer Q2 b"),
    ("Propagation of Common Carp", "2012", "2011 short answer Q2 c"),
    ("Mention any method for controlling the aquatic weeds in fishpond", "2019", "2011 short answer Q2 e"),
    ("If you were a program manager of National Centre for Aquaculture", "2012", "2011 short answer Q3"),
    ("Discuss the types of feeding techniques in aquaculture systems", "2012", "2011 Case 1 (vi)"),
    ("five essential management considerations you would make to ensure successful", "2020", "2011 Case II (ii)(b)"),
]

MCQ = r"""[
{"n": 1, "stem": "Aquaculture is a three thousand year old practice started by the:", "opts": ["Mesopotamian", "Egyptian and the Chinese", "Harrapan", "Minoan"]},
{"n": 2, "stem": "Fish that migrate within freshwater system are called:", "opts": ["Anadromous", "Oceanodromous", "Catadromous", "Potamodromous"]},
{"n": 3, "stem": "Vertical migrations undertaken by organisms living in the pelagic zone in 24 hour cycle in response to ecological gradients are called:", "opts": ["Photic Migrations", "Pelagic Migrations", "Diel Migrations", "Daily Migrations"]},
{"n": 4, "stem": "Practice in which the by-products (wastes) from one species are recycled to become inputs (fertilizers, food) for another is called:", "opts": ["Carp Culture", "Integrated Multi Trophic Aquaculture", "Mariculture", "Polyculture"]},
{"n": 5, "stem": "Growth of shrimp farming most importantly has led to:", "opts": ["Destruction of farmlands", "Decrease in fin-fish farming", "Destruction of mangrove forest", "Decrease in available freshwater"]},
{"n": 6, "stem": "The stage at which fish cannot be transported or propagated is:", "opts": ["Soft egg stage", "Double shelled egg stage", "Eyed ova stage", "Morula and Blastula stage"]},
{"n": 7, "stem": "Brood fish must be tranquilized before transport to:", "opts": ["Reduce food consumption", "Keep them fresh", "Prevent water spillage", "Prevent injury"]},
{"n": 8, "stem": "A water body can be classified into different zones depending on the depth. In the figure below, Zone A represents:", "opts": ["Mesopelagic Zone", "Epipelagic Zone", "Abyssopelagic Zone", "Bathypelagic Zone"]},
{"n": 9, "stem": "Maximum fish species occur in the:", "opts": ["Mesopelagic Zone", "Aphotic Zone", "Abyssopelagic Zone", "Epipelagic Zone"]},
{"n": 10, "stem": "Which chemical is not used as anesthetics in fish?", "opts": ["MS-222 or Tricaine Methanosulfonate", "Benzocaine", "Formalin", "Clove Oil"]},
{"n": 11, "stem": "Which of the following is a non-chemical method to induce anesthesia in fish?", "opts": ["Reduced feeding", "Hypothermia", "Heating", "Bleeding"]},
{"n": 12, "stem": "Which is the only approved anesthetic with zero withdrawal time for transport of \"food fish\" by the United States Food and Drug Administration?", "opts": ["2-Phenoxyethanol", "Carbon dioxide", "MS-222", "Clove Oil"]},
{"n": 13, "stem": "Which of the following is the causative agent for Bacterial Gill Disease (BGD) in fish?", "opts": ["Aeromonas salmonicida", "Flavobacterium branchiophilum", "Gyrodactylus", "Trichodina"]},
{"n": 14, "stem": "Fin Rot and Furunculosis in fish is caused by:", "opts": ["Chilodonella", "Ichtyobodo", "Aeromonas salmonicida", "Saprolegnia"]},
{"n": 15, "stem": "The purpose of specially made grass mats or kakabans is to:", "opts": ["Provide resting spots for fish", "Dry fish during processing", "Lay fish food for drying", "Enable fish to deposit their eggs"]},
{"n": 16, "stem": "Dubisch ponds are special:", "opts": ["Rearing ponds for broodstock", "Rearing ponds for fingerlings", "Spawning ponds", "Nursing ponds for wonded or sick ponds"]},
{"n": 17, "stem": "The process of using hormones in the propagation of fish is called:", "opts": ["Dip treatment", "Stripping", "Hypophysation", "Natural spawning"]},
{"n": 18, "stem": "The scientific name for Grass Carp is:", "opts": ["Hypophthalmichthys molitrix", "Aristichthys nobilis", "Ctenopharyngodon idella", "Cyprinus carpio"]},
{"n": 19, "stem": "Which one of the following does not fall under Chinese Major Carps or Indian Major Carps ?", "opts": ["Catla catla", "Aristichthys nobilis", "Labeo rohita", "Cyprinus carpio"]},
{"n": 20, "stem": "As per Petr (1999) the total length of major rivers in Bhutan stands at:", "opts": ["1500 KM", "1020 KM", "7200 KM", "500 KM"]},
{"n": 21, "stem": "The biggest potential impact facing Bhutan's river are:", "opts": ["Industrial pollution", "Water extraction for irrigation", "Hydropower dams", "Sewage effluents"]},
{"n": 22, "stem": "Tor puititora is commonly known as:", "opts": ["Brown Trout", "Snow Trout", "Golden Mahseer", "Himalayan Trout"]},
{"n": 23, "stem": "Number of exotic fish species legally introduced into Bhutan for aquaculture and for river stocking stands at:", "opts": ["5", "6", "7", "9"]},
{"n": 24, "stem": "Which of the following is not a national or international quality standard for fishery products:", "opts": ["Codex Standards", "US FDA Standards", "Bureau of Indian Standards", "Hazard Analysis Critical Control Points (HACCP)"]},
{"n": 25, "stem": "Growth Rate Potential in fish is determined by:", "opts": ["Oxygen availability", "Feed quantity", "Feed Quality", "Genetic makeup"]},
{"n": 26, "stem": "Allowable Growth Rate in fish is not determined by:", "opts": ["Water temperature", "Subclinical Respiratory Disease", "Water Osmoregularity", "Genetic makeup"]},
{"n": 27, "stem": "Increased feed in an aquaculture system does not lead to:", "opts": ["Increased nitrate", "Decrease dissolved oxygen", "Increased ammonia", "Decreased suspended solids"]},
{"n": 28, "stem": "Standard Environmental Temperature (SET) is defined as the temperature below which every one degree drop in temperature will lead to 8.5% drop in metabolic rate of fish. The SET for cold water fish is:", "opts": ["6 ºC", "10 ºC", "15 ºC", "21 ºC"]},
{"n": 29, "stem": "\"Piping\" is the term used when fish is observed at the surface of the water, gulping freshwater and running it through the gills. This is an indication of:", "opts": ["Eutrophic water conditions", "Affinity of fish towards light", "Osmoregulation activity among fish", "Exploring the water for food"]},
{"n": 30, "stem": "Which of the following is not considered a part of aquaculture production system?", "opts": ["Capture fisheries", "Fish farms", "Aquatic plants like sea weed", "Ornamental fishes"]}
]"""
FIX = {8: {"image": "/papers/me/tech3-fish-2011-depth-zones.png"}}
KEY = {
    1: ("b", "Fish culture is recorded in ancient Egypt (tilapia in ponds) and China, where common carp culture dates back about 3,000 years (Fan Li's treatise)."),
    2: ("d", "Potamodromous fish migrate wholly within fresh water (e.g. mahseer, snow trout); anadromous and catadromous fish move between sea and fresh water."),
    3: ("c", "Diel vertical migration: plankton and fish move up at night and down by day over a 24-hour cycle, in response to light, food and predators."),
    4: ("b", "In integrated multi-trophic aquaculture the wastes of fed species become food or fertiliser for extractive species (filter feeders, detritivores, plants)."),
    5: ("c", "Clearing coastal mangroves for shrimp ponds has been the most serious environmental effect of shrimp farming in Asia and Latin America."),
    7: ("d", "Tranquilising (light sedation) calms brood fish so they do not struggle and injure themselves (and lowers oxygen use) during handling and transport."),
    8: ("b", "Zone A is the surface layer down to 200 m: the sunlit epipelagic zone; B (200-1000 m) is mesopelagic, C (1000-3000 m) bathypelagic, D abyssopelagic."),
    9: ("d", "The epipelagic (sunlit) zone has photosynthesis and the highest productivity, so most fish species live there."),
    10: ("c", "Formalin is a disinfectant and parasite treatment, not an anaesthetic; MS-222, benzocaine and clove oil are fish anaesthetics."),
    11: ("b", "Hypothermia (cooling the water) slows metabolism and sedates fish without chemicals; it is used in transport."),
    12: ("b", "Carbon dioxide is allowed by the US FDA as a low regulatory priority anaesthetic with no withdrawal time; MS-222 needs a 21-day withdrawal and clove oil/ 2-phenoxyethanol are not approved for food fish."),
    13: ("b", "Bacterial gill disease is caused mainly by Flavobacterium branchiophilum, usually in crowded hatchery fish with poor water quality."),
    14: ("c", "Aeromonas salmonicida causes furunculosis in salmonids and is a cause of fin rot/ erosion; the other options are parasites or a water mould."),
    15: ("d", "Kakabans (mats of grass, palm fibre or weed) give adhesive common carp eggs a surface to stick to during spawning."),
    16: ("c", "The Dubisch pond is a small, shallow, grass-bottomed pond in which common carp brood fish are allowed to spawn naturally."),
    18: ("c", "Grass carp is Ctenopharyngodon idella; H. molitrix is silver carp, A. nobilis bighead carp and C. carpio common carp."),
    19: ("d", "Catla and rohu are Indian major carps and bighead (A. nobilis) a Chinese major carp; common carp is neither (it is an exotic carp of European/ Asian origin, often grouped with the Chinese carps in composite culture)."),
    21: ("c", "Bhutan's rivers are steep and largely free of industry; dams for hydropower, which block migration and change flows, are seen as the greatest potential impact."),
    24: ("d", "HACCP is a food-safety management system (a preventive approach), not a product quality standard; Codex, US FDA and BIS set product standards."),
    25: ("d", "The growth rate potential (maximum possible growth) is set by the fish's genetic makeup; the environment and feed decide how much of it is reached."),
    27: ("d", "More feed adds uneaten feed and faeces, so suspended solids increase (not decrease), along with ammonia, nitrate and lower oxygen."),
    29: ("a", "Piping (gulping at the surface) shows oxygen shortage, typical of eutrophic ponds with heavy algae, especially at dawn or after an algal die-off."),
    30: ("a", "Capture fisheries harvest wild stocks; aquaculture is the farming of aquatic organisms (fish, shrimp, ornamental fish, seaweeds)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A Secchi disc is used in limnology to measure the:",
            ["Transparency of water", "Dissolved oxygen of water", "Hardness of water", "Speed of water current"], "a",
            "The Secchi disc (a black-and-white disc lowered on a rope) shows the depth to which it stays visible, an index of transparency and plankton density."),
    new_mcq(2, T, "The most suitable water pH range for carp culture ponds is about:",
            ["6.5-8.5", "4.0-5.0", "9.5-11.0", "2.0-4.0"], "a",
            "Fish grow best in slightly alkaline to neutral water (about pH 6.5-8.5); acidic ponds are limed to raise pH and improve productivity."),
    new_mcq(3, T, "For good growth of rainbow trout in raceways, the dissolved oxygen of the water should be kept:",
            ["Above about 6 mg/L", "Around 1-2 mg/L", "Around 2-3 mg/L", "Below 1 mg/L"], "a",
            "Trout need cold, well-oxygenated water; dissolved oxygen should stay above about 6-7 mg/L, and values below about 5 mg/L stress them.",
            issues=["Source: FAO Cultured Aquatic Species Information Programme, Oncorhynchus mykiss https://www.fao.org/fishery/en/culturedspecies/oncorhynchus_mykiss"]),
    new_mcq(4, T, "Which of the following is an essential amino acid that must be supplied in fish feed?",
            ["Lysine", "Glycine", "Alanine", "Serine"], "a",
            "Fish need ten essential amino acids from the diet (including lysine, methionine, arginine); glycine, alanine and serine can be made in the body."),
    new_mcq(5, T, "In a trout hatchery, fertilised eggs are safest to handle, pick and ship once they reach the:",
            ["Eyed stage", "Blastula stage", "Gastrula stage", "Early cleavage stage"], "a",
            "From soon after fertilisation until the eyes show, trout eggs are very sensitive to shock; eyed eggs can be handled and transported safely."),
    new_mcq(6, T, "The toxic un-ionised form of ammonia (NH3) in pond water increases when:",
            ["pH and temperature rise", "pH and temperature fall", "Dissolved oxygen rises", "Water hardness rises"], "a",
            "The NH3/ NH4+ balance shifts towards toxic NH3 at higher pH and temperature, so ammonia is most dangerous on warm afternoons with high pH."),
    new_mcq(7, T, "Brown trout (Salmo trutta), found in many rivers of Bhutan, is a/an:",
            ["Introduced (exotic) species", "Native species endemic to Bhutan", "Marine species that enters rivers to spawn", "Hybrid of snow trout and mahseer"], "a",
            "Brown trout is native to Europe and was introduced into Bhutan's rivers in the first half of the 20th century for sport fishing.",
            issues=["Source: Petr, T. (ed.) Fish and fisheries at higher altitudes: Asia, FAO Fisheries Technical Paper 385 (1999) https://www.fao.org/4/x2614e/x2614e00.htm"]),
    saq(1, T, "Define the following terms:\n(i) Aquaculture\n(ii) Limnology\n(iii) Capture Fisheries\n(iv) Recreational Fisheries",
        [("Aquaculture: farming of aquatic organisms (fish, molluscs, crustaceans, plants) with intervention in rearing (stocking, feeding, protection) and ownership of the stock", 1.25),
         ("Limnology: the study of inland waters (lakes, ponds, rivers, wetlands) - their physical, chemical and biological features", 1.25),
         ("Capture fisheries: harvesting of wild fish and other aquatic animals from natural waters (rivers, lakes, sea) that are not owned/ reared", 1.25),
         ("Recreational fisheries: fishing for sport or pleasure, not mainly for food or sale (angling, catch-and-release, permits)", 1.25)],
        "(i) Aquaculture is the farming of aquatic organisms such as fish, crustaceans, molluscs and aquatic plants, involving some human intervention in the rearing process to increase production (stocking, feeding, fertilising, protection from predators), together with individual or corporate ownership of the stock being cultivated (FAO). Example: carp culture in ponds, trout in raceways. "
        "(ii) Limnology is the scientific study of inland waters - lakes, ponds, reservoirs, rivers, streams and wetlands - covering their physical (light, temperature, currents), chemical (oxygen, nutrients, pH) and biological (plankton, plants, fish) features and how these interact. "
        "(iii) Capture fisheries are the harvesting of wild fish and other aquatic animals from natural waters such as seas, rivers, lakes and reservoirs, using gears such as nets, traps and hooks, where the stock is not owned or reared by the fisher. "
        "(iv) Recreational fisheries are fishing activities carried out mainly for sport, leisure or pleasure rather than for food or income, usually by angling with rod and line, often under a licence or permit and sometimes as catch-and-release; in Bhutan, angling is allowed only with a fishing permit in permitted waters."),
    saq(2, T, "Write a short note on fishing gears. (5 marks)",
        [("Definition: tools/ devices used to catch fish; choice depends on target species, habitat and season", 1),
         ("Classification: active (seines, trawls, cast nets, dredges) vs passive (gill nets, trammel nets, traps, hooks and lines)", 1.5),
         ("Main types with how they catch: entangling/ gilling nets, surrounding nets, dragged gear, falling gear, traps, hooks and lines, electrofishing", 1.5),
         ("Selectivity (mesh size), bycatch and responsible use; destructive methods (poison, explosives) banned", 1)],
        "Fishing gears are the tools and devices used to catch fish and other aquatic animals. The choice of gear depends on the target species, its size and behaviour, the water body (river, lake, sea), depth and current, and the season. Gears are grouped as active gears, which are moved to chase or enclose the fish - seine nets (beach and purse seines), trawls, dredges, cast nets (falling gear), scoop and lift nets, and electrofishing gear - and passive gears, which stay in place while the fish come to them - gill nets and trammel nets (fish are gilled or entangled), traps, pots and fyke nets, and hooks and lines (hand lines, long lines, rod and line). In Bhutan's rivers, cast nets, gill nets, traps and rod and line are the common gears, and angling is the main legal method under a permit. Good gear management uses suitable mesh and hook sizes so that young fish escape (selectivity), reduces bycatch and habitat damage, and bans destructive methods such as poisoning, explosives and electrocution by untrained people, in line with the FAO Code of Conduct for Responsible Fisheries."),
    saq(3, T, "Write a short note on liming of fish ponds. (5 marks)",
        [("Purpose: corrects soil and water acidity (raises pH to about 7-8), raises total alkalinity/ hardness above about 20 mg/L", 1.5),
         ("Benefits: better effect of fertilisers (releases phosphorus), more plankton/ productivity, buffers pH swings, disinfects pond bottom, speeds decomposition of organic matter", 1.5),
         ("Materials: agricultural limestone (CaCO3), dolomite, quicklime (CaO), slaked lime (Ca(OH)2); quicklime for disinfection", 1),
         ("Method and dose: spread on dry bottom before filling (about 200-1000 kg/ha depending on soil pH) or as slurry over water; apply before fertilisers, not together", 1)],
        "Liming is the application of calcium-containing compounds to pond soil and water. Many pond soils, especially in high-rainfall areas, are acidic, and acidic water with low alkalinity is unproductive. Purposes and benefits: lime neutralises acidity and raises pH to the desirable range of about 7-8; it raises total alkalinity and hardness (ideally above 20 mg/L as CaCO3), which buffers daily pH swings; it makes phosphorus from fertilisers available, so plankton production and fish yield increase; it speeds up decomposition of organic matter in the mud; and quicklime kills parasites, disease organisms and unwanted fish when applied to a dry or drained pond. Materials: agricultural limestone (calcium carbonate) or dolomite is safest for regular use; quicklime (calcium oxide) and slaked lime (calcium hydroxide) act quickly and disinfect but can raise pH sharply, so they are used carefully and not with fish present in large doses. Method: lime is spread evenly over the dry pond bottom before filling, or mixed into a slurry and spread over the water surface; the dose depends on soil pH, typically a few hundred to over a thousand kg per hectare for acidic soils, followed by smaller maintenance doses. Lime and fertilisers are applied about a week apart, because lime added together with ammonium fertilisers or manure causes nitrogen loss."),
    saq(4, T, "Write a short note on thermal stratification in a water body. (5 marks)",
        [("Definition: layering of a lake/ deep pond by temperature (density), as warm water is lighter", 1),
         ("Layers: epilimnion (warm, mixed, oxygen-rich), metalimnion/ thermocline (rapid fall in temperature, about 1 °C per metre or more), hypolimnion (cold, dark, often oxygen-poor)", 2),
         ("Seasonal cycle: summer stratification, autumn/ spring overturn (mixing), winter inverse stratification in cold lakes; monomictic/ dimictic lakes", 1),
         ("Importance: oxygen depletion and toxic gases (H2S, ammonia) in the hypolimnion, nutrient trapping, fish kills at overturn; aeration/ mixing in ponds", 1)],
        "Thermal stratification is the layering of a lake, reservoir or deep pond into zones of different temperature, caused by the fact that warm water is lighter (less dense) than cold water (water is densest at about 4 °C). In summer the sun heats the surface, forming three layers: the epilimnion, a warm upper layer mixed by wind, with light, photosynthesis and plenty of oxygen; the metalimnion with the thermocline, where temperature falls quickly with depth (about 1 °C or more per metre) and which acts as a barrier to mixing; and the hypolimnion, the cold, dark bottom layer where decomposition uses up oxygen and gases such as hydrogen sulphide, ammonia and methane can build up. In autumn the surface cools, the density difference disappears and wind mixes the whole lake (overturn); in cold-climate lakes ice cover in winter gives inverse stratification (colder water above), followed by a spring overturn. Lakes are thus monomictic, dimictic or polymictic depending on how often they mix. Importance for fisheries: fish are squeezed into the oxygenated upper layer in summer, nutrients are locked in the bottom water, and a sudden overturn can bring oxygen-poor, toxic water to the surface and cause fish kills. In fish ponds, aeration, mixing and avoiding excessive depth and organic load reduce these problems."),
]
C1 = """CASE 1:
You are conducting a sampling to estimate fish population in a farmers' pond to suggest management improvements to the farmer. The sampling time was set at 2 hours with 10 cast net throws per hour. During the first sampling, you caught, marked and released 196 fish. A second sampling using the same technique was conducted after a week and resulted in catching 81 fish among which 9 were observed with marks.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure."""
FEED = """Feeding chart (all values are in percent of body weight to be fed each day; temperature in degrees Celsius):
Nos. of Fish/KG | 3-5 ºC | 5-7 ºC | 7-9 ºC | 9-10 ºC | 11-12 ºC
88 | 2.5 | 2.7 | 3 | 3.5 | 3.6
66 | 1.8 | 2.4 | 2.7 | 3.1 | 3.3
44 | 1.6 | 2 | 2.4 | 2.7 | 3
33 | 1.4 | 1.7 | 2.1 | 2.4 | 2.7
26 | 1.3 | 1.6 | 1.9 | 2 | 2
20 | 1.2 | 1.4 | 1.7 | 1.8 | 2.1
15 | 1.1 | 1.2 | 1.5 | 1.6 | 2
13 | 1 | 1.1 | 1.3 | 1.5 | 1.8
11 | 0.9 | 1 | 1.2 | 1.3 | 1.6
7 | 0.7 | 0.8 | 1 | 1.2 | 1.4
2 | 0.5 | 0.7 | 0.8 | 1 | 1.1
<2 | 0.4 | 0.5 | 0.7 | 0.8 | 0.9"""
Q += case("fish2011", 1, T, C1, image="/papers/me/tech3-fish-2011-poisson-table.png", items=[
    ("(i) What is the catch per unit effort (CPUE) for first sampling and second sampling? (7 marks)\n(ii) Using the given formula calculate the population of fish in the pond. (7 marks)", 14,
     [("(i) Effort = 2 h × 10 throws/h = 20 cast net throws per sampling", 2),
      ("(i) First sampling CPUE = 196/20 = 9.8 fish per throw (98 fish per hour)", 2.5),
      ("(i) Second sampling CPUE = 81/20 = 4.05 fish per throw (40.5 fish per hour); lower CPUE shows fish became net-shy/ lower catchability", 2.5),
      ("(ii) M = 196, C = 81, R = 9 correctly identified", 2),
      ("(ii) N = (197 × 82)/(9 + 1) = 16,154/10 = 1,615 fish", 5)],
     "(i) Fishing effort in each sampling = 2 hours × 10 cast net throws per hour = 20 throws. CPUE = catch ÷ effort. First sampling: 196 fish ÷ 20 throws = 9.8 fish per throw (or 196 ÷ 2 = 98 fish per hour). Second sampling: 81 ÷ 20 = 4.05 fish per throw (40.5 fish per hour). CPUE is a relative index of abundance; the fall to less than half may reflect fish avoiding the net after the first capture, or changes in conditions, since 196 fish were returned to the pond.\n\n"
     "(ii) Chapman (modified Petersen) estimate: M = 196 marked and released, C = 81 caught in the second sample, R = 9 recaptured with marks. N = (M + 1)(C + 1)/(R + 1) = (197 × 82)/(10) = 16,154/10 = 1,615.4, so the pond holds about 1,615 fish (assuming a closed population, no mark loss, and marked and unmarked fish equally catchable and well mixed)."),
    ("(iii) Using the formula above and Poisson distribution tables below, find the upper and lower limit of estimated fish in the pond.", 8,
     [("For R = 9 the Poisson limits are lower 4.0 and upper 17.1", 3),
      ("Lower limit of N = 16,154/(17.1 + 1) = 16,154/18.1 ≈ 892 fish", 2.5),
      ("Upper limit of N = 16,154/(4.0 + 1) = 16,154/5.0 ≈ 3,231 fish; estimate 1,615 (892-3,231)", 2.5)],
     "With only 9 recaptures, 95% confidence limits are found from the Poisson table: for R = 9, lower = 4.0 and upper = 17.1. Substituting them for R in the formula: the larger value gives the lower population limit, N(lower) = (197 × 82)/(17.1 + 1) = 16,154/18.1 = 892 fish; the smaller value gives the upper population limit, N(upper) = 16,154/(4.0 + 1) = 16,154/5.0 = 3,231 fish. So the population is estimated at about 1,615 fish, with 95% limits of about 892 to 3,231 fish. The wide range shows that more recaptures (larger samples) would give a more precise estimate."),
    ("(iv) Calculate and suggest a daily feeding program to the farmer based on the following assumptions: (20 marks)\n(a) The pond water temperature is 9.5⁰C.\n(b) The average weight of each fish is 200 grams.\n(c) Use the answer in (ii) as the number of fishes.\n(d) Feeding Chart as below:\n" + FEED, 20,
     [("Total biomass = 1,615 × 200 g = 323,000 g = 323 kg", 4),
      ("Fish per kg = 1000/200 = 5; nearest chart row is 7 fish/kg (5 lies between 7 and 2, closer to 7)", 4),
      ("At 9.5 °C use the 9-10 °C column: 1.2% of body weight per day (1.0% for the 2 fish/kg row; interpolation about 1.1%)", 4),
      ("Daily feed = 323 kg × 1.2% ≈ 3.9 kg per day (about 3.6 kg if interpolated)", 4),
      ("Programme: split into 2-4 meals (e.g. 3 × 1.3 kg) at fixed times and places, right pellet size, observe and adjust, re-sample and recalculate every 2 weeks, reduce in cold/ low oxygen, keep records/ FCR", 4)],
     "Step 1 - biomass: number of fish from (ii) = 1,615; average weight 200 g; total biomass = 1,615 × 0.2 kg = 323 kg.\n"
     "Step 2 - size class: fish per kg = 1000 ÷ 200 = 5 fish/kg. This lies between the 7 and 2 fish/kg rows, nearer to 7, so the 7 fish/kg row is used.\n"
     "Step 3 - feeding rate: water temperature 9.5 °C falls in the 9-10 °C column; for 7 fish/kg the chart gives 1.2% of body weight per day (the 2 fish/kg row gives 1.0%; interpolating for 5 fish/kg gives about 1.1%).\n"
     "Step 4 - daily ration: 323 kg × 1.2/100 = 3.88 kg, about 3.9 kg of feed per day (about 3.6 kg if the interpolated 1.1% is used).\n"
     "Step 5 - feeding programme for the farmer: give about 3.9 kg of good-quality pellets of a size suited to 200 g fish each day, divided into 3 meals of about 1.3 kg (morning, midday, afternoon), at the same times and places, spread over the water so all fish can feed. Watch the fish while feeding: stop when they lose interest and reduce the next ration if feed is left. Do not feed when fish are stressed, oxygen is low or the water turns much colder. Weigh a sample of fish every 2 weeks and recalculate the ration from the new biomass and temperature; keep records of feed used and growth to work out the feed conversion ratio."),
    ("(v) What is the calculated earning if the farmer was to sell all the fish at 400 grams considering that the farm gate price of fish is Nu. 60 per KG:", 8,
     [("Harvest weight = 1,615 fish × 0.4 kg = 646 kg", 4),
      ("Earning = 646 kg × Nu. 60 = Nu. 38,760 (gross, assuming all fish survive and are sold)", 4)],
     "Number of fish = 1,615. If all are sold at 400 g each, the harvest = 1,615 × 0.4 kg = 646 kg. At a farm gate price of Nu. 60 per kg the earning = 646 × 60 = Nu. 38,760. This is a gross figure that assumes 100% survival; mortality and costs of feed, seed and labour would lower the net income."),
])
C2 = """CASE II
(i) You are a fisheries officer promoting polyculture system of carp culture with stocking density of 4 fish per meter sq. in a rural area. A farmer has a land with water supply that can accommodate 20 x 30 meter pond.
Species | Percentage composition for Grass Carp as lead species | Expected growth in 6 months (grams)
Grass Carp | 35 | 1000
Common Carp | 25 | 800
Rohu | 10 | 250
Mirgal | 5 | 250
Silver Carp | 20 | 1000
Catla | 5 | 1000
(ii) You are asked to design a trout rearing facility with a rearing capacity of 30,000 KG of rainbow trout per harvest.
(iii) Carp culture is referred to as warm water fish culture and trout culture as cold water fish culture in Bhutan."""
Q += case("fish2011", 2, T, C2, items=[
    ("(i)(a) Calculate the number of fish of each species that is recommended to be stocked in the pond if grass carp was the lead species based on the given table. (10 marks)\n(i)(b) If the input cost was negligible and carp fetches Nu. 150/KG in the market, what is the projected income of the farmer after six months? (5 marks)", 15,
     [("(a) Pond area = 20 × 30 = 600 m²; total fish = 600 × 4 = 2,400", 4),
      ("(a) Grass carp 35% = 840; common carp 25% = 600; rohu 10% = 240; mrigal 5% = 120; silver carp 20% = 480; catla 5% = 120 (total 2,400)", 6),
      ("(b) Production: grass carp 840 kg, common carp 480 kg, rohu 60 kg, mrigal 30 kg, silver carp 480 kg, catla 120 kg = 2,010 kg", 3),
      ("(b) Income = 2,010 × Nu. 150 = Nu. 301,500 (assuming full survival)", 2)],
     "(a) Pond area = 20 m × 30 m = 600 m². At 4 fish per m², total stocking = 600 × 4 = 2,400 fish. With grass carp as the lead species: grass carp 35% = 0.35 × 2,400 = 840; common carp 25% = 600; rohu 10% = 240; mrigal 5% = 120; silver carp 20% = 480; catla 5% = 120. Check: 840 + 600 + 240 + 120 + 480 + 120 = 2,400.\n\n"
     "(b) Expected harvest after 6 months (number × expected weight, assuming all fish survive): grass carp 840 × 1.0 kg = 840 kg; common carp 600 × 0.8 kg = 480 kg; rohu 240 × 0.25 kg = 60 kg; mrigal 120 × 0.25 kg = 30 kg; silver carp 480 × 1.0 kg = 480 kg; catla 120 × 1.0 kg = 120 kg. Total = 2,010 kg. With negligible input cost, projected income = 2,010 kg × Nu. 150 = Nu. 301,500. With realistic survival (for example 80%) it would be about 1,608 kg and Nu. 241,200."),
    ("(i)(c) What are the recommended management measures that you would instruct the farmer to perform for good growth of carp in his pond?", 5,
     [("Pond preparation: drying, removing predators/ weeds, liming, basal fertilisation before stocking", 1),
      ("Healthy, correctly sized fingerlings, stocked at the right density and acclimatised", 1),
      ("Regular fertilisation (manure/ inorganic) and supplementary feeding (rice bran + oil cake, grass for grass carp) at 2-3% body weight", 1),
      ("Water quality: depth 1-2 m, check colour/ transparency, oxygen, pH; water exchange; avoid overfeeding", 1),
      ("Health and protection: sample growth monthly, watch for disease, control predators/ weeds, partial harvesting, records", 1)],
     "I would advise the farmer to: (1) prepare the pond well - drain and dry it, remove weeds, predatory and unwanted fish, repair dykes, apply lime according to soil pH and a basal dose of manure before filling; (2) stock healthy fingerlings of good size (above about 5-10 cm) at the recommended density and species ratio, acclimatising them slowly to the pond water; (3) keep up natural food by regular manuring or inorganic fertiliser, and give supplementary feed (rice bran and oil cake mixture or pellets at about 2-3% of body weight daily, fresh grass and weeds for grass carp) at fixed times and places; (4) maintain water quality - depth of about 1-1.5 m, a green water colour with Secchi transparency around 30-40 cm, no foul smells, adequate oxygen (watch for fish gulping at dawn), pH 7-8.5, and add or exchange water when needed; (5) protect fish health - net a sample monthly to check growth and disease, remove dead fish, avoid overfeeding and overloading with manure, control predators (birds, otters, snakes) and weeds, and harvest the bigger fish partially to reduce crowding; and (6) keep simple records of stocking, feeding and growth."),
    ("(ii)(a) Calculate the minimum tank/raceway/pond size needed for the fish rearing facility. Assume that the standard depth of water for the facility is 1.5 meters deep and stocking density for trout is 20 KG/ cubic meter.", 10,
     [("Volume = 30,000 kg / 20 kg per m³ = 1,500 m³", 4),
      ("Area = 1,500 m³ / 1.5 m = 1,000 m²", 4),
      ("Practical arrangement: e.g. 10 raceways of 33.4 m × 3 m (or 8 of 42 m × 3 m), plus water supply/ flow requirement", 2)],
     "Water volume needed = harvest biomass ÷ stocking density = 30,000 kg ÷ 20 kg/m³ = 1,500 m³. With a water depth of 1.5 m, the minimum surface area = 1,500 ÷ 1.5 = 1,000 m². In practice this would be divided into several raceways for management and grading, for example 10 concrete raceways each about 33.4 m long × 3 m wide × 1.5 m deep (10 × 150.3 m³ ≈ 1,503 m³), or 8 raceways of about 42 m × 3 m, arranged in parallel and fed from a common header channel with screened inlets and outlets. A reliable flow of cold (10-18 °C), well-oxygenated water is essential, plus extra tanks for fry, grading and quarantine."),
    ("(ii)(c) Briefly state the potential dangers to the environment on rearing rainbow trout in Bhutan.", 8,
     [("Escapes: exotic predator competing with and preying on native fish (snow trout, mahseer fry), possible establishment", 2),
      ("Disease and parasite introduction to wild fish (e.g. whirling disease, IHN, imported eggs)", 2),
      ("Water pollution from farm effluent: uneaten feed and faeces - nutrients, solids, low oxygen downstream", 2),
      ("Water diversion from streams, chemicals/ drugs (antibiotics, formalin), genetic and ecological change; need for EIA, screens, effluent treatment", 2)],
     "Rainbow trout is an exotic species in Bhutan, so farming it carries environmental risks: (1) Escapes during floods, dyke failure or careless handling - trout are carnivorous and can prey on and compete with native fish such as snow trout and juvenile mahseer, and could establish wild populations that change river food webs. (2) Disease and parasites - imported eggs or fish may bring pathogens (for example whirling disease or viral diseases such as IHN) that spread to wild fish. (3) Pollution - effluent with uneaten feed and faeces adds nutrients, organic matter and suspended solids to small streams, lowering oxygen and causing algal growth downstream. (4) Chemicals and drugs - formalin, salt, disinfectants and antibiotics used in farms can harm aquatic life and promote resistance. (5) Water diversion - taking stream water for raceways reduces flow in the stream between intake and outlet. Mitigation includes environmental impact assessment and licensing, using certified disease-free (preferably sterile triploid) seed, screens and settling ponds, careful use of chemicals, and monitoring."),
    ("(iii)(a) List out some differences between the two systems. (6 marks)\n(iii)(b) List out some similarities between the two systems. (6 marks)", 12,
     [("(a) Temperature and location: carp 20-30 °C, warm southern foothills/ valleys; trout below about 20 °C (10-18 °C), cold high-altitude areas", 1.5),
      ("(a) Water and culture unit: carp in still-water earthen ponds; trout in raceways/ tanks with continuous flowing, highly oxygenated water", 1.5),
      ("(a) Feeding and intensity: carp semi-intensive polyculture using natural food + supplementary feed (herbivore/ omnivore); trout intensive monoculture, carnivore needing high-protein pellets", 1.5),
      ("(a) Breeding and cost: carp induced breeding (hypophysation), cheap; trout stripping of eggs in winter, higher capital and feed costs, higher price", 1.5),
      ("(b) Both are freshwater aquaculture for food and income, using hatchery-produced seed and similar steps (site selection, stocking, feeding, harvest)", 2),
      ("(b) Both need good water quality management, disease control and biosecurity, feed/ FCR management and records", 2),
      ("(b) Both use exotic species in Bhutan and are promoted by the government with farmer training; both face market, feed cost and escape risks", 2)],
     "(a) Differences: Carp culture (warm water) uses species such as common, grass and silver carp and the Indian major carps that grow best at about 20-30 °C, so it is done in the warmer southern foothills and low valleys; trout culture (cold water) uses rainbow trout, which needs water below about 20 °C (best 10-18 °C) and is done in the cold, higher areas. Carp are grown in still-water earthen ponds, while trout need raceways or tanks with a continuous flow of clean, cold, highly oxygenated water. Carp culture is usually semi-intensive polyculture that relies on pond fertilisation for natural food plus cheap supplementary feed, because carps are herbivores, plankton feeders or omnivores; trout culture is intensive monoculture of a carnivore that depends entirely on expensive high-protein pellets. Carp are bred by hypophysation (hormone injection) in summer and monsoon, whereas trout eggs are stripped and fertilised in winter and incubated in troughs. Trout farming needs more capital, technical skill and feed but gets a higher market price.\n\n"
     "(b) Similarities: both are forms of freshwater aquaculture aimed at producing fish for food, nutrition and income and reducing fish imports; both depend on hatchery-produced seed; both follow the same basic steps of site selection, construction, stocking, feeding, growth monitoring and harvesting; both need good water quality, health management and biosecurity, careful feeding and record-keeping; in Bhutan the main species in both are exotic, so both carry escape and disease risks to native fish; and both are supported by government centres through seed supply, training and extension."),
])

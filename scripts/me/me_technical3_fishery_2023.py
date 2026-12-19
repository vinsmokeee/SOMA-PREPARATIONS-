"""ME Technical Paper III (Subject Specialisation Paper), Fishery Science, BCSE 2023 - real paper (PDF sent by the founder).
Exam date 7 October 2023. 2023 is the LATEST Fishery paper, so it sets the layout (ADDS_TO_PAPER = False): 30 MCQs x 1,
4 short answers x 5, two 50-mark cases (answer one).
Re-layout: the Part II instruction line says "5 Short Answer Questions ... Each question carries 4 marks", but the paper
prints 4 questions of 5 marks each (= 20): the printed questions are followed. Short answer 4 (briefly explain five terms,
5 marks) is split into parts a)-e) of 1 mark each.
Case I (printed 5 + 10 + 15 + 10 + 10 = 50) is kept as 5 items with the printed marks; Case II (10 + 20 + 4 x 5 = 50) is
kept as 4 items: Q1 (10), Q2 (20), Q3 a+b (10), Q3 c+d (10). Printed marks unchanged. Each case question carries its own
context sentence (the cases have no common story).
Kept as printed: MCQ 12 'green mussel or Macrobrachium rosenbergii' (replaced, see below); Case II Q2 'what the most
pressing challenges'; 'your main responsibility are'.
Replaced by new MCQs (marked new): 12 (garbled - the green mussel is a mollusc but Macrobrachium rosenbergii is a
crustacean, so the stem names two animals of different groups), 24 (kidney and gills are both major osmoregulatory organs
in fish - two defensible answers).
Checked on the web: MCQ 6 (the 2nd International Mahseer Conference was held at Chiang Mai, Thailand, Feb 2020 - source:
IMC2020 Chiang Mai programme, https://www.fishconserve.org/wordpress/wp-content/uploads/2021/03/IMC2020-Chiang-Mai_-Full-Progam.pdf).
Case II Q3 (core functions of Bhutan's fisheries agencies) is answered in general terms from public descriptions of the
Department of Livestock's fisheries centres; the exact current mandates (after the 2022-23 restructuring) could not be
confirmed, so those items are flagged (UNCERTAIN).
No repeats: this is the newest Fishery year.
Answer keys and model answers were written by Claude: a fisheries expert must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Fishery Science): BCSE 2023, batch 1"
GROUP_TAG = "fish2023"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "fishery"
ADDS_TO_PAPER = False  # 2023 is the latest Fishery paper and sets the layout
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2023 Main Examination, Technical Paper III, Fishery Science", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Fishery Science"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
UNCERTAIN = ["C2Q3", "C2Q4"]
REPEATS = []

MCQ = r"""[
{"n": 1, "stem": "When more than single species of fish is cultured at a time, then the type of culture is called as:", "opts": ["Monoculture", "Sericulture", "Aquaculture", "Polyculture"]},
{"n": 2, "stem": "Which of the following is NOT an Exotic/Chinese Carp?", "opts": ["Crucian Carp", "Mrigal", "Silver Carp", "Common Carp"]},
{"n": 3, "stem": "Which fish species is known for its migratory behavior?", "opts": ["Tilapia", "Mrigal", "Mahseer", "Stone roller"]},
{"n": 4, "stem": "What is the common name of Schizothorax sps?", "opts": ["Himalayan Trout", "Trout Barb", "Snow Trout", "Brown Trout"]},
{"n": 5, "stem": "What is the term for the scientific study of fish?", "opts": ["Limnology", "Ichthyology", "Ornithology", "Herpetology"]},
{"n": 6, "stem": "In which country was the 2nd International Mahseer Conference held?", "opts": ["India", "Nepal", "Bhutan", "Thailand"]},
{"n": 7, "stem": "What is the term for the removal of excess fish from a fish population to improve growth and yield in aquaculture?", "opts": ["Thinning", "Stocking", "Grading", "Spawning"]},
{"n": 8, "stem": "Which agency in Bhutan is responsible for promoting and development of warm water aquaculture?", "opts": ["National Research and Development Centre for Riverine and Lake Fisheries", "National Development Centre for Aquaculture", "National Fish Conservation Centre", "Regional Fish Monitoring Centre"]},
{"n": 9, "stem": "What is the process of initiating breeding in fish through the administration of pituitary extracts commonly known as?", "opts": ["Induced spawning", "Hormonal synchronization", "Ovulation control", "Hypophysation"]},
{"n": 10, "stem": "What type of lake is characterized by low primary productivity and nutrient levels?", "opts": ["Oligotrophic lake", "Mesotrophic lake", "Eutrophic lake", "Hypertrophic lake"]},
{"n": 11, "stem": "Which of the following is typically NOT considered a food fish?", "opts": ["Sea Bass", "Guppy", "Common Carp", "Sardine"]},
{"n": 12, "stem": "What category does the green mussel or Macrobrachium rosenbergii belong to?", "opts": ["Crustacean", "Mollusca", "Amphibian", "Reptiles"]},
{"n": 13, "stem": "Fish that migrate from freshwater to saltwater are known as:", "opts": ["Catadromous", "Diadromous", "Anadromous", "Potamodromous"]},
{"n": 14, "stem": "What is the primary purpose of reducing water temperature during live fish transport?", "opts": ["To lower pH", "To decrease fish metabolism", "To increase fish metabolism", "To keep the fish cool and fresh"]},
{"n": 15, "stem": "What is the top aquaculture producer in the world?", "opts": ["The USA", "India", "China", "Russia"]},
{"n": 16, "stem": "What is the scientific name of Golden Mahseer?", "opts": ["Tor tor", "Tor khudree", "Tor mosal", "Tor putitora"]},
{"n": 17, "stem": "Which factor does NOT affect the degree of fish spoilage?", "opts": ["Temperature", "Size of the fish", "Physical damage", "None of the above"]},
{"n": 18, "stem": "What does MSY stand for in fisheries management?", "opts": ["Maximum Social Yield", "Minimum Social Yield", "Maximum Sustainable Yield", "Minimum Sustainable Yield"]},
{"n": 19, "stem": "Sharks belong to which class of fish?", "opts": ["Placoderms", "Acanthodians", "Chondrichthyes", "Osteichthyes"]},
{"n": 20, "stem": "What term is used for microscopic organisms that float near the surface of the water?", "opts": ["Plankton", "Benthic", "Littoral", "Jellyfish"]},
{"n": 21, "stem": "What does the catch per unit effort (CPUE) data provide a measure of?", "opts": ["Absolute stock abundance", "Relative stock abundance", "Fishing effort", "None of the above"]},
{"n": 22, "stem": "Among the listed fish species, which one primarily acts as a scavenger?", "opts": ["Magur", "Catla", "Rohu", "Silver Carp"]},
{"n": 23, "stem": "In the context of disease in fish, which of the following represents the three important factors involved in the disease interaction?", "opts": ["Oxygen, carbon-dioxide, and water", "Environment, fish pond, and water", "Environment, host, and pathogen", "Pathogen, host, and Benthos"]},
{"n": 24, "stem": "What is the major osmoregulatory organ in fishes?", "opts": ["Kidney", "Gills", "Liver", "Stomach"]},
{"n": 25, "stem": "What is the most modern method of fish preservation?", "opts": ["Freezing", "Drying", "Salting", "Chilling"]},
{"n": 26, "stem": "What fish species can be used for biological control of mosquitoes?", "opts": ["Carp", "Gambusia", "Eel", "Chocolate Mahseer"]},
{"n": 27, "stem": "What is the scientific name of the Siberian sturgeon?", "opts": ["Acipenser sturio", "Huso huso", "Acipenser baerii", "Oncorhynchus mykiss"]},
{"n": 28, "stem": "What are the objectives of fisheries management?", "opts": ["MSY (Maximum Sustainable Yield)", "MEY (Maximum Economic Yield)", "Maintenance of minimum spawning stock", "All of the above"]},
{"n": 29, "stem": "In fish reproduction, what does the term \u201cbroadcast spawning\u201d refer to?", "opts": ["The release of eggs and sperm into the water simultaneously", "Parental care of eggs and fry", "The development of embryos inside the female\u2019s body", "Sequential hermaphroditism"]},
{"n": 30, "stem": "What is the term for the specialized organ in some fish species that allows them to detect changes in water pressure and vibrations?", "opts": ["Weberian apparatus", "Lateral line", "Swim bladder", "Otolith"]}
]"""
FIX = {}
KEY = {
    1: ("d", "Polyculture: two or more compatible species stocked together in one pond (e.g. composite carp culture)."),
    2: ("b", "Mrigal (Cirrhinus mrigala) is an Indian major carp; crucian, silver and common carps are exotic/ Chinese carps."),
    3: ("c", "Mahseers make seasonal upstream-downstream migrations for spawning and feeding in Himalayan rivers."),
    4: ("c", "Schizothorax species are the snow trouts (asala) of Himalayan rivers."),
    5: ("b", "Ichthyology is the study of fishes; limnology is the study of inland waters."),
    6: ("d", "The 2nd International Mahseer Conference was held at Chiang Mai, Thailand, in February 2020 (the first was in Paro, Bhutan, December 2018)."),
    7: ("a", "Thinning (partial harvesting) removes surplus fish so that the remaining stock grows faster."),
    8: ("b", "The aquaculture centre at Gelephu (National (Research and) Development Centre for Aquaculture) leads warm-water (carp) aquaculture; the riverine and lake fisheries centre deals with cold-water and capture fisheries."),
    9: ("d", "Hypophysation: injection of pituitary gland extract to induce ovulation and spawning."),
    10: ("a", "Oligotrophic lakes are nutrient-poor, clear and of low productivity."),
    11: ("b", "The guppy is a small ornamental/ mosquito-control fish, not a food fish."),
    13: ("a", "Catadromous fish (e.g. freshwater eels) live in freshwater and migrate to the sea to spawn."),
    14: ("b", "Cooling lowers metabolism, so the fish use less oxygen and excrete less ammonia and CO2 during transport."),
    15: ("c", "China produces well over half of the world's aquaculture output (FAO)."),
    16: ("d", "Golden mahseer is Tor putitora."),
    17: ("d", "Temperature, fish size and physical damage all affect spoilage, so 'none of the above' is correct."),
    18: ("c", "MSY = Maximum Sustainable Yield: the largest catch that can be taken year after year without depleting the stock."),
    19: ("c", "Sharks are cartilaginous fishes (class Chondrichthyes)."),
    20: ("a", "Plankton are small drifting organisms (phytoplankton and zooplankton)."),
    21: ("b", "CPUE is an index of relative abundance: it rises and falls with stock size but does not give absolute numbers."),
    22: ("a", "Magur (Clarias batrachus) is a bottom-dwelling, omnivorous catfish that feeds on dead and decaying matter."),
    23: ("c", "Disease results from the interaction of host, pathogen and environment (Snieszko's three circles)."),
    25: ("a", "Freezing (quick freezing and frozen storage) is the most modern of the listed methods; drying and salting are traditional and chilling is short-term."),
    26: ("b", "Gambusia (mosquito fish) feeds on mosquito larvae."),
    27: ("c", "Siberian sturgeon is Acipenser baerii (the species farmed in Bhutan); Huso huso is beluga, O. mykiss is rainbow trout."),
    28: ("d", "Management aims at sustainable yield, economic yield and keeping enough spawning stock."),
    29: ("a", "Broadcast spawners release eggs and sperm into the water at the same time; fertilisation is external."),
    30: ("b", "The lateral line system detects water movements, vibrations and pressure changes."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The giant freshwater prawn, Macrobrachium rosenbergii, belongs to which group of animals?", ["Crustacea", "Mollusca", "Amphibia", "Pisces"], "a",
            "It is a decapod crustacean (jointed legs, chitinous exoskeleton); mussels and oysters are molluscs."),
    new_mcq(2, T, "A freshwater fish lives in water that is more dilute than its body fluids. It maintains its salt and water balance by", [
        "producing large volumes of dilute urine and taking up salts through the gills",
        "drinking sea water and excreting salts through the gills",
        "producing small volumes of concentrated urine and drinking a lot of water",
        "storing urea in the blood"], "a",
            "Water enters by osmosis, so the kidney passes copious dilute urine while chloride cells in the gills actively absorb ions."),
    saq(1, T, "Explain the principle of aquaculture (5 marks)",
        [("Definition: farming of aquatic organisms with human intervention (stocking, feeding, protection) and ownership of the stock", 1),
         ("Principle 1: control of the culture environment - suitable site, water quality, pond preparation", 1),
         ("Principle 2: choice of suitable species and quality seed; stocking density and species combination matched to the natural food/ carrying capacity", 1),
         ("Principle 3: enhancing food supply - fertilisation for natural food and supplementary/ formulated feed", 1),
         ("Principle 4: health management and harvesting; sustainability (efficient use of land, water, feed; minimal environmental impact)", 1)],
        "Aquaculture is the farming of aquatic organisms (fish, prawns, molluscs, plants) in which people intervene in the rearing process to increase production - by stocking, feeding and protecting the animals - and own the stock being farmed. Its basic principle is to raise more fish per unit area than nature would, by controlling the conditions of growth. (1) Control of the environment: select a suitable site (water supply, soil that holds water), prepare the pond (drying, liming, removing predators and weeds) and keep water quality (temperature, dissolved oxygen, pH, ammonia) within the range the species needs. (2) Right species and seed: culture fast-growing, hardy, marketable species that accept artificial feed and breed in captivity, stock healthy seed at a density matched to the pond's carrying capacity, and combine species that use different food niches (e.g. composite carp culture). (3) Increase the food supply: fertilise with manure and inorganic fertiliser to grow plankton, and give supplementary or complete feed. (4) Protect and harvest: prevent disease and predators, monitor growth and harvest at market size. Good aquaculture also uses land, water and feed efficiently and avoids harming the environment, so it is sustainable."),
    saq(2, T, "What is overfishing, and why is it a concern in fisheries management? (5 marks)",
        [("Definition: catching fish faster than the stock can replace itself by reproduction and growth (catch beyond MSY)", 1),
         ("Types: growth overfishing (fish caught too small), recruitment overfishing (spawning stock reduced so recruitment falls), ecosystem overfishing", 1),
         ("Concern - ecological: stock collapse, loss of biodiversity, changes in food webs, loss of large/ old spawners", 1.5),
         ("Concern - socio-economic: lower catches and incomes, food and nutrition insecurity, conflicts; harder and costlier recovery", 1.5)],
        "Overfishing is harvesting fish from a stock faster than the stock can replace itself through reproduction and growth, so that the stock shrinks below the level that gives the maximum sustainable yield. Growth overfishing happens when fish are caught before they have grown to a good size (often due to small mesh); recruitment overfishing happens when so many adults are removed that too few young enter the fishery; ecosystem overfishing changes the balance of species in the ecosystem. It is a concern because: stocks can collapse and take many years to recover (e.g. Atlantic cod); biodiversity and food webs are disturbed and endangered species (such as mahseer in Himalayan rivers) can be lost; average size and catch per unit effort fall, so fishers' incomes, jobs and the protein supply of poor communities fall; and fishing becomes more costly and conflicts rise. Managers therefore use catch and effort limits, size and mesh limits, closed seasons and areas, licensing (as in Bhutan's fishing rules) and community-based management to keep fishing sustainable."),
    saq(3, T, "Explain the concept of \u201cbycatch\u201d in commercial fishing. (5 marks)",
        [("Definition: the part of the catch that is not the target species/ size - unwanted fish, juveniles, and non-fish animals (turtles, dolphins, seabirds, sharks)", 1.5),
         ("Causes: non-selective gears such as trawls, gill nets, longlines; wrong mesh size, fishing in nursery areas", 1),
         ("Problems: discards (often dead), waste of resources, threat to endangered species, harm to juveniles and future stocks, ecosystem damage", 1.5),
         ("Reduction: selective gear (larger/ square mesh, bycatch reduction devices, turtle excluder devices), closed areas/ seasons, bycatch quotas, using rather than discarding (FAO Code of Conduct)", 1)],
        "Bycatch is the part of a catch that fishers did not intend to take: non-target fish species, undersized juveniles of the target species, and other animals such as turtles, dolphins, seabirds and sharks. Much of it is thrown back (discards), usually dead or dying. It happens mainly with non-selective gears - bottom trawls (especially shrimp trawls), gill nets, longlines and purse seines around floating objects - and with small meshes or fishing in nursery grounds. Bycatch wastes food, kills young fish that would have formed future catches, threatens protected and endangered species and changes ecosystems. It can be reduced by selective gear (larger or square meshes, bycatch reduction devices, turtle excluder devices, circle hooks), closed areas and seasons, bycatch limits and observers, and by using unavoidable bycatch rather than discarding it, as the FAO Code of Conduct for Responsible Fisheries recommends."),
    saq(4, T, """Briefly explain the following: (5 marks)
a) Sustainable fisheries (1 mark)
b) Selective breeding (1 mark)
c) Monoculture (1 mark)
d) Spawning (1 mark)
e) Sexual dimorphism (1 mark)""",
        [("a) Fishing that keeps catches within what the stock can replace, protecting the ecosystem and livelihoods for future generations", 1),
         ("b) Choosing parents with desirable traits (growth, disease resistance) to breed, improving the stock over generations", 1),
         ("c) Culture of a single species in a pond or farm (e.g. trout)", 1),
         ("d) Release (and fertilisation) of eggs and sperm by fish; the act of reproduction", 1),
         ("e) Visible differences between male and female of the same species (colour, shape, size, fins, tubercles)", 1)],
        """a) Sustainable fisheries: fishing at a level the stock can replace by growth and reproduction (at or below MSY), without damaging the ecosystem, so that fish, jobs and food remain available for future generations.
b) Selective breeding: choosing as parents only the fish with desired traits (fast growth, good body shape, disease resistance) and breeding them generation after generation, so the farmed strain improves (e.g. GIFT tilapia).
c) Monoculture: culture of only one species in a pond or farm, e.g. rainbow trout in raceways.
d) Spawning: the release of eggs by the female and milt (sperm) by the male, usually followed by external fertilisation; it may be natural or induced by hormones.
e) Sexual dimorphism: external differences between males and females of the same species, e.g. rough pectoral fins and oozing milt in male carps, bright colours and a hooked jaw (kype) in male trout."""),
]
C1 = "CASE I"
C2 = "CASE II"
c1 = case("fish2023", 1, T, C1, items=[
    ("1. You are employed in a fish hatchery (carp) and your main responsibility are fish breeding and seed production.\na) Describe your daily routine to ensure that your fish seeds/larvae are healthy.", 5,
     [("Water quality checks: temperature, DO, pH, ammonia; flow in incubators/ hatching jars", 1.5), ("Feeding schedule with right live/ starter feed and quantity; remove uneaten feed", 1),
      ("Observe behaviour and health; remove dead eggs/ larvae; record mortality", 1), ("Hygiene: clean tanks, screens and equipment, disinfect, prevent predators; keep records", 1.5)],
     "Each morning I check water quality in all tanks, jars and nursery ponds - temperature, dissolved oxygen, pH and ammonia - and make sure water flow in hatching jars and tanks is steady and the inlet screens are clear. I watch the larvae for normal swimming and feeding and look for signs of disease (abnormal swimming, colour change, fungus on eggs). Dead eggs and larvae are siphoned out and counted. Larvae are fed several times a day with the right food (egg yolk, plankton, fine powdered feed) in small amounts, and uneaten feed is removed. Tanks, nets and tools are cleaned and disinfected, foot dips kept, and predators (frogs, insects, birds) kept out. Everything - water readings, feeding, mortality, treatments - is written in the hatchery record."),
    ("1. You are employed in a fish hatchery (carp) and your main responsibility are fish breeding and seed production.\nb) As part of your answer, illustrate and discuss a typical carp breeding protocol.", 10,
     [("Broodstock selection and conditioning: healthy mature fish, signs of maturity (soft bulging belly, red vent in female; oozing milt in male), separate conditioning ponds, protein-rich feed", 2),
      ("Induced breeding: hormone (pituitary extract or synthetic GnRH analogue such as Ovaprim/ Ovatide) dose and timing; female two doses/ male one", 2),
      ("Spawning: in breeding hapa/ circular spawning pool (or stripping and dry fertilisation for common carp on kakabans)", 2),
      ("Incubation and hatching: hatching jars/ circular tank, water flow, hatching in 14-24 h depending on temperature", 2),
      ("Larval/ spawn rearing to fry and fingerlings in nursery ponds; flow diagram drawn", 2)],
     "A flow diagram is drawn: broodstock selection -> conditioning -> hormone injection -> spawning -> egg collection -> incubation -> hatching -> spawn (yolk-sac larvae) -> nursery (fry) -> rearing (fingerlings) -> stocking/ sale.\n1. Broodstock: healthy 2-3-year-old fish are kept in separate brood ponds at moderate density and fed a protein-rich diet (about 25-30% protein) for several months before the breeding season. Ripe females have a soft, swollen belly and reddish, swollen vent; males release milt when the belly is gently pressed. 2. Induced breeding: fish are weighed and injected intramuscularly near the dorsal fin with carp pituitary extract (females usually in two doses about 6 hours apart, males one dose) or a single dose of a synthetic GnRH analogue with a dopamine blocker (e.g. Ovaprim about 0.4-0.5 ml/kg female, half for males). 3. Spawning: injected fish are released in pairs or sets (1 female : 2 males) in breeding hapas or a circular (Chinese-type) spawning pool with gentle water flow; spawning happens in about 6-8 hours. Common carp, which lays sticky eggs, is bred on kakabans or by stripping. 4. Incubation: fertilised eggs are moved to hatching jars or a circular hatchery with a constant upwelling flow; hatching takes about 14-24 hours depending on temperature. 5. Larvae absorb the yolk in 2-3 days and are then moved to prepared nursery ponds (limed, manured, predators removed) where they grow to fry (about 15-20 days) and then fingerlings in rearing ponds. Records of doses, spawning, fertilisation and hatching rates are kept."),
    ("2. Discuss the ecological and economic impacts of invasive fish species on native aquatic ecosystem. Provide examples to support your discussion.", 15,
     [("Definition: non-native species introduced (aquaculture escape, stocking, aquarium release, ballast) that spread and harm native ecosystems", 2),
      ("Ecological: competition for food/ space, predation on native fish/ eggs, habitat alteration (turbidity, uprooting plants - common carp), hybridisation, spread of disease/ parasites, loss of biodiversity", 5),
      ("Economic: decline of valuable native fisheries, control/ eradication costs, damage to infrastructure/ irrigation, loss of tourism/ recreational fisheries; some benefits (food, income) where controlled", 4),
      ("Examples: Nile perch in Lake Victoria, common carp in Australia, tilapia in Asian lakes, brown trout effects on native fish, Asian carps in the USA, African catfish (Clarias gariepinus) in India; relevance to Bhutan (exotic trout and carps)", 2),
      ("Management: risk assessment before introduction, quarantine, prevent escapes, control/ removal, awareness, laws", 2)],
     "Invasive fish are non-native species that are introduced - through aquaculture escapes, deliberate stocking, aquarium releases or transport - and then establish, spread and harm the receiving ecosystem.\nEcological impacts: (1) competition with native fish for food and space; (2) predation on native fish, eggs and larvae - e.g. Nile perch introduced to Lake Victoria contributed to the loss of hundreds of endemic cichlid species; (3) habitat change - common carp uproot aquatic plants and stir up sediment, making water turbid and reducing habitat for other species (a serious problem in Australia's Murray-Darling basin); (4) hybridisation that dilutes native gene pools; (5) introduction of parasites and diseases (e.g. whirling disease and other pathogens spread with stocked salmonids); (6) overall loss of biodiversity and changes in food webs. Brown and rainbow trout stocked in many cold rivers have reduced native fish and amphibians.\nEconomic impacts: decline of valuable native fisheries and the people who depend on them; large costs for control and eradication (e.g. Asian carp barriers in the USA cost hundreds of millions of dollars); damage to irrigation canals and water quality; loss of tourism and recreational fishing for native species (e.g. mahseer angling). Some introduced species also give food and income (Nile perch exports, carps in Asian aquaculture), so the balance must be judged carefully.\nIn Bhutan, exotic carps and trout are farmed; escapes into rivers could compete with snow trout and mahseer, so introductions must be controlled.\nManagement: risk assessment before any introduction (FAO Code of Conduct, ICES code), quarantine and health certification, secure farms to prevent escapes, monitoring, removal programmes, public awareness and legal controls."),
    ("3. You are inspecting a fish pond that has experienced disease outbreak. Evaluate the situation and provide detailed responses to the following:\na) Initial assessment: Describe the steps you would take during the initial assessment of the fish pond. What specific indicators would you look for to determine the severity of the disease outbreak?", 10,
     [("History taking from farmer: when it started, number dead/ day, species and sizes affected, recent stocking, feeding, treatments, weather, water source changes", 2.5),
      ("Observe the pond and water: colour, smell, algal bloom, inflow/ outflow, stocking density, feeding; measure DO, temperature, pH, ammonia, nitrite", 2.5),
      ("Observe fish behaviour and external signs: gasping/ piping, flashing, lethargy, loss of appetite, lesions, ulcers, fin rot, fungus, gill colour, swollen abdomen", 2.5),
      ("Severity indicators: mortality rate and trend, proportion of fish sick, species/ ages affected, speed of spread, presence in neighbouring ponds; immediate actions (stop feeding, isolate, remove dead fish, biosecurity)", 2.5)],
     "1. Take a history from the farmer: when deaths began, how many fish die each day, which species and sizes are affected, recent stocking or movement of fish, feed type and amount, any treatments or chemicals used, changes in weather or water supply, and what happened in neighbouring farms. 2. Inspect the pond and water: water colour and smell, algal blooms or scum, water level and flow, stocking density, uneaten feed; measure dissolved oxygen, temperature, pH, ammonia and nitrite on the spot - many 'disease' deaths are really caused by poor water quality. 3. Observe the fish: abnormal behaviour (gasping at the surface, crowding at the inlet, flashing or rubbing, erratic swimming, lethargy, not feeding) and external signs (ulcers, red spots/ haemorrhage, fin and tail rot, cotton-wool fungus, white spots, pale or swollen gills, excess mucus, pop-eye, swollen abdomen). Collect some sick fish for closer examination. 4. Judge severity: daily and cumulative mortality and whether it is rising, the proportion of fish showing signs, whether all species/ sizes or only one are affected, how fast it is spreading and whether nearby ponds are affected. 5. Immediate actions: remove and safely dispose of dead fish, stop or reduce feeding, improve aeration/ water exchange, stop fish movement and disinfect equipment (biosecurity), and inform the dzongkhag livestock/ fisheries officials if a notifiable disease is suspected."),
    ("3. You are inspecting a fish pond that has experienced disease outbreak. Evaluate the situation and provide detailed responses to the following:\nb) Disease identification: Upon identifying potential disease symptoms, explain how you would go about identifying the specific disease affecting the fish. What diagnostic tools and methods would you use and what samples would you collect for laboratory analysis?", 10,
     [("Clinical examination: external (skin, fins, gills) and internal post-mortem (organs: liver, kidney, spleen, gut, swim bladder)", 2),
      ("Wet mounts/ microscopy of skin scrapings, gill and fin clips for parasites (Ich, Trichodina, Dactylogyrus, Argulus) and fungi", 2),
      ("Bacteriology: swabs from kidney/ lesions cultured, Gram stain, biochemical tests, antibiotic sensitivity; virology/ molecular: PCR, cell culture; histopathology", 3),
      ("Samples: live/ moribund fish (5-10), fresh tissue on ice, tissues in 10% formalin, swabs, water samples; labelled with history; sent quickly to the laboratory (NCAH/ fisheries centre)", 2),
      ("Interpret with water quality and history to confirm diagnosis and choose treatment", 1)],
     "Diagnosis combines clinical signs, laboratory tests and the pond history. 1. Clinical and post-mortem examination of freshly dead or moribund fish: external examination of skin, fins, eyes and gills; then open the body cavity and look at the liver, kidney, spleen, gut, gall bladder and swim bladder for haemorrhages, enlargement, nodules, fluid or parasites. 2. Microscopy: wet mounts of skin mucus scrapings, gill and fin clips examined under the microscope for protozoan parasites (Ichthyophthirius, Trichodina, Costia), monogenean flukes (Dactylogyrus, Gyrodactylus), crustacean parasites (Argulus, Lernaea) and fungal hyphae (Saprolegnia). 3. Bacteriology: sterile swabs from kidney, spleen or ulcer edges are cultured on general and selective media; colonies are identified by Gram stain, biochemical tests (or kits/ MALDI where available) and tested for antibiotic sensitivity (e.g. Aeromonas, Pseudomonas, Flavobacterium, Edwardsiella). 4. Virology and molecular tests: PCR/ RT-PCR and cell culture for viral diseases (e.g. KHV, SVC, IHN), and histopathology of tissues fixed in formalin. 5. Samples to send: 5-10 live or moribund fish showing typical signs (or freshly dead fish on ice, never frozen for bacteriology), tissues in 10% buffered formalin for histology, tissues in ethanol for PCR, swabs, and a water sample; all labelled with farm, date, species and a short history, and sent quickly to the veterinary/ fisheries laboratory (e.g. the National Centre for Animal Health). The results are interpreted together with water quality data to confirm the disease and choose treatment and prevention measures."),
])
c1[1]["issues"] = DRAW
Q += c1
Q += case("fish2023", 2, T, C2, items=[
    ("1. The government wants to set up a fish pond (carp). As a fishery expert, you are asked to do a feasibility study. Explain in details how feasibility study would be done?", 10,
     [("Technical feasibility: site selection - water source quantity/ quality and season, soil (clay-loam, water-retaining), topography, climate/ temperature suitable for carps, flood risk, access", 3),
      ("Seed, feed and inputs availability; technology/ design and skilled manpower", 2),
      ("Market and economic/ financial feasibility: demand, price, market access, costs (capital, operating), returns, BCR/ NPV/ payback", 3),
      ("Environmental and social feasibility: EIA/ clearances, land ownership, community acceptance, legal approvals; final report with recommendation", 2)],
     "A feasibility study decides whether the carp pond project is technically possible, economically worthwhile, and environmentally and socially acceptable. 1. Define the objectives and scale (area, target production, species - e.g. composite culture of rohu, catla, mrigal, common, grass and silver carp). 2. Technical feasibility: (a) site - a reliable year-round water supply of good quality (test temperature, pH, DO, turbidity, pollution), water-retaining clay or clay-loam soil (soil test), gentle slope for gravity filling and draining, no flood risk, warm climate (carps grow best at about 20-30 °C, so the southern foothills suit them), road and electricity access; (b) availability of quality seed (e.g. from the national aquaculture centre), feed and fertilisers; (c) pond design and construction requirements; (d) trained staff. 3. Market study: local demand for fish, prices, competition from imports, transport and cold chain. 4. Financial and economic analysis: capital costs (land, construction, equipment), operating costs (seed, feed, labour, energy), expected yield and revenue, profit, benefit-cost ratio, net present value and payback period; sensitivity to price and yield changes. 5. Environmental and social assessment: land ownership and water rights, environmental clearance/ EIA, effects on downstream users and wild fish, community and religious views on fish farming, employment benefits. 6. Prepare a report with findings, risks and a recommendation (go/ no-go, or changes) for the government."),
    ("2. In your opinion, what the most pressing challenges and opportunities facing the field of fishery science and aquaculture today?", 20,
     [("Challenges (global): overfishing and stock depletion; climate change (warming, floods, droughts); habitat loss, pollution, dams blocking migration; diseases and antimicrobial use", 5),
      ("Challenges (aquaculture/ feed/ Bhutan): dependence on fishmeal/ fish oil, feed cost; seed quality; invasive species/ escapes; limited markets, cold chain and skilled manpower; cultural attitudes to fishing in Bhutan", 5),
      ("Opportunities: growing demand for protein; aquaculture growth (FAO: farmed now exceeds capture for aquatic animals); new species (sturgeon, trout), integrated/ recirculating systems, IMTA, biofloc", 5),
      ("Opportunities: technology - genetics/ selective breeding, alternative feeds (insect, plant, algae), vaccines, data/ remote sensing; ecosystem-based and community management; import substitution, nutrition and rural livelihoods in Bhutan; balanced conclusion", 5)],
     "Challenges: (1) Overfishing - a large share of marine stocks is fished at unsustainable levels, and inland stocks are under pressure from illegal and destructive fishing. (2) Climate change - warmer water, changed river flows, floods and droughts change fish distribution and breeding, and hurt cold-water species such as trout and snow trout. (3) Habitat loss and pollution - hydropower dams fragment rivers and block migrations of mahseer and other species; mining, sand extraction, sewage and agricultural runoff degrade habitats. (4) Disease and antimicrobial resistance in aquaculture. (5) Feed - fishmeal and fish oil are limited and expensive; feed is the largest cost (often 50-70%). (6) Seed quality and inbreeding, escapes and invasive species. (7) In Bhutan: small markets and dependence on imported fish, high feed costs, lack of cold chain, few trained fisheries staff, and cultural/ religious reservations about killing fish.\nOpportunities: (1) Rising demand for healthy protein - fish is rich in protein, omega-3 fatty acids and micronutrients, and aquaculture now supplies more than half of the aquatic animals eaten worldwide. (2) Technology - selective breeding (e.g. GIFT tilapia), recirculating aquaculture systems, biofloc, IMTA and integrated fish-livestock-crop farming that save water and recycle nutrients. (3) Alternative feeds - insect meal, plant proteins, algae and by-products. (4) Better health management - vaccines, probiotics and rapid molecular diagnosis. (5) Better management - ecosystem-based fisheries management, community-based fisheries such as Harachu in Bhutan, data and remote sensing. (6) For Bhutan: import substitution and self-sufficiency in fish, rural jobs and incomes (especially for youth and women), high-value species such as trout and sturgeon (caviar), recreational fisheries and eco-tourism for golden mahseer, and better nutrition. In my opinion, the key is to grow aquaculture responsibly while protecting wild fish and rivers, guided by the FAO Code of Conduct for Responsible Fisheries."),
    ("3. List out the core functions of the following agencies in Bhutan:\na) National Development Centre for Aquaculture (5 marks)\nb) Bhutan Sturgeon Farm (5 marks)", 10,
     [("a) Warm-water aquaculture centre (Gelephu): research and development on carp and other warm-water species; production and supply of quality fish seed; broodstock maintenance", 3),
      ("a) Training and extension for farmers and staff, technology transfer, guidance to dzongkhags, feed/ health support", 2),
      ("b) Farming and breeding of Siberian sturgeon (Harachhu, Wangdue; earlier Haa); trials on growth and feeding at mid elevations", 3),
      ("b) Develop caviar and sturgeon meat production for import substitution/ export and income; demonstration and training", 2)],
     "a) National (Research and) Development Centre for Aquaculture, Gelephu - the national centre for warm-water aquaculture: carries out research and adaptive trials on carps and other warm-water species (breeding, feeding, culture systems); maintains broodstock and produces and supplies quality fish seed (fry and fingerlings) to farmers and dzongkhags; develops and transfers technologies (pond culture, integrated farming); trains farmers, extension staff and entrepreneurs; and gives technical advice on fish health, feed and farm management.\nb) Bhutan Sturgeon Farm (Department of Livestock, at Harachhu in Wangdue Phodrang; the fish were first kept at Haa) - rears and breeds Siberian sturgeon (Acipenser baerii); studies its growth and feed conversion in Bhutan's mid-elevation conditions; aims to produce caviar and sturgeon meat as a high-value product for import substitution and export; and serves as a demonstration and training site for cold-water aquaculture."),
    ("3. List out the core functions of the following agencies in Bhutan:\nc) Regional Centre for Aquaculture (5 marks)\nd) National Research and Development Centre for Riverine and Lake Fisheries (5 marks)", 10,
     [("c) Regional seed production and supply of fish seed to farmers in its region; maintaining broodstock", 2.5),
      ("c) Extension, training and demonstration for farmers in the region; monitoring farms, collecting data, linking with the national centre", 2.5),
      ("d) Research and conservation of riverine and lake (cold-water) fisheries: fish surveys, stock assessment, native species (mahseer, snow trout) conservation, hydropower impact studies", 3),
      ("d) Cold-water aquaculture (trout) seed production and development; management advice, fishing rules/ community fisheries, training", 2)],
     "c) Regional Centre for Aquaculture - a regional unit under the Department of Livestock that brings aquaculture services closer to farmers: maintains broodstock and produces and supplies fish seed for farmers of its region; runs demonstrations and trainings; gives on-farm technical advice on pond construction, feeding and health; monitors farms and collects production data; and links farmers with the national centre for new technologies.\nd) National Research and Development Centre for Riverine and Lake Fisheries (Haa) - the national centre for capture and cold-water fisheries: surveys and monitors fish diversity and stocks in rivers and lakes; researches and conserves native and threatened species such as golden mahseer and snow trout; studies the impact of hydropower and other developments on fish and advises on mitigation (fish passes, environmental flows); develops cold-water aquaculture, especially trout breeding and seed supply; and supports fisheries management - fishing rules and permits, community-based fisheries and training."),
])
PATTERN = STANDARD

"""ME Technical Paper III (Subject Specialisation Paper), Fishery Science, BCSE 2019 - real paper (PDF sent by the founder).
Exam date 13 October 2019. Added to the 2023 layout (ADDS_TO_PAPER = True): 30 MCQs x 1, short answers x 5, 50-mark case.
Repeats left out (same question in a newer paper):
- MCQs 1 (Schizothorax = snow trout; 2023 MCQ 4), 5 (hypophysation; 2023 MCQ 9), 9 (guppy not a food fish; 2023 MCQ 11),
  14 (spoilage factors; 2023 MCQ 17), 15 (cooling water in live transport; 2023 MCQ 14), 24 (top aquaculture producer;
  2023 MCQ 15). Each is replaced by a new MCQ.
- Short answer 1 (factors affecting live fish transport) = 2020 Case II Q3b; short answer 2 (principle of aquaculture) =
  2023 short answer 1. Both are left out, so this year adds only two short answers (S3, S4).
- Short answer 3 printed five terms (a aquaculture, b hypophysation, c integrated fish farming, d modified atmosphere
  packaging, e sexual dimorphism). c is a 2020 short note and e is a 2023 term, so they are left out; the three kept
  terms are relettered a), b), c) and re-marked 1.5 + 1.5 + 2 = 5.
- Case I Q1a (daily routine in a hatchery; 2023 Case I Q1a, carp instead of trout) and Case I Q3 (feasibility study for a
  carp facility; 2023 Case II Q1); Case II Q2 (hatchery culture of Indian major carps; 2020 Case II Q2) and Case II Q4a/
  Q4b (core functions of the riverine and lake fisheries centre and the aquaculture centre; 2023 Case II Q3d and Q3a).
Re-layout of the case: after the repeats, Case I had 25 marks left (Q1b 10, Q2a 10, Q2b 5) and Case II 20 marks (Q1a 5,
Q1b 5, Q3 10), so the two are MERGED into one 50-mark case of real questions and re-marked: Case I Q1b trout breeding
protocol 10 -> 12; Case I Q2 a+b (dams and hatchery restocking) 10 + 5 -> 12 + 6 = 18; Case II Q1 a+b (EBFM) 5 + 5 = 10;
Case II Q3 (fish culture and food security) 10. Total 50. Case I Q1b (trout breeding protocol) is kept: 2023 asks for a
carp protocol, which is a different answer.
Short answer 4 (a 2.5 + b 2.5) kept as printed.
Not counted as repeats (the answer differs): MCQ 2 (NOT an Indian major carp - 2023 asks NOT a Chinese carp), MCQ 4 (1st
International Mahseer Conference - 2023 asks the 2nd), MCQ 7 (eutrophic lake - 2023 asks oligotrophic), MCQ 10 (green
mussel Perna viridis - the 2023 version adds Macrobrachium, a crustacean, and was replaced), MCQ 12 (sea to freshwater =
anadromous - 2023 asks the reverse), MCQ 3 (fish where whirling disease is common - 2020 asks its cause). Case II Q1 (EBFM
components and how it differs) is a fuller question than the 2020 EBFM short note, so it is kept.
Kept as printed: 'Perna veridis' (Perna viridis), 'clarias garapinues', 'An Eutrophic lake', 'National Research Center'.
Replaced by new MCQs (marked new): 22 (Hilsa and Salmon are both long-distance migratory fish - two correct options),
27 (Schedule I of Bhutan's forest and nature conservation law has been revised (Rules 2006/2017, Act 2023) and older
versions list golden mahseer under 'Tor tor' - option a or b could be marked; outdated/ two defensible answers).
Checked on the web: MCQ 4 (the International Mahseer Conference, the first of the series, was held in Paro, Bhutan,
2-9 December 2018 - source: https://mahseerconference.org/imcproceedings/), MCQ 23 (Nye-Dotshem/ Nya Dosem is smoked
snow trout - source: Mongabay, https://news.mongabay.com/2024/11/in-bhutan-a-smoked-fish-tradition-helps-sustain-a-vanishing-ethnic-group/).
Answer keys and model answers were written by Claude: a fisheries expert must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1"
GROUP_TAG = "fish2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "fishery"
ADDS_TO_PAPER = True  # 2023 is the latest Fishery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Fishery Science"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
UNCERTAIN = []
REPEATS = [
    ("What is the common name of Schizothorax sps?", "2023", "2019 MCQ 1"),
    ("What is the process of initiating breeding in fish through the administration of pituitary extracts", "2023", "2019 MCQ 5"),
    ("Which of the following is typically NOT considered a food fish?", "2023", "2019 MCQ 9"),
    ("Which factor does NOT affect the degree of fish spoilage?", "2023", "2019 MCQ 14"),
    ("What is the primary purpose of reducing water temperature during live fish transport?", "2023", "2019 MCQ 15"),
    ("What is the top aquaculture producer in the world?", "2023", "2019 MCQ 24"),
    ("Explain the factors that affect live fish transport", "2020", "2019 short answer 1"),
    ("Explain the principle of aquaculture", "2023", "2019 short answer 2"),
    ("Integrated fish farming", "2020", "2019 short answer 3c"),
    ("Sexual dimorphism", "2023", "2019 short answer 3e"),
    ("Describe your daily routine to ensure that your fish seeds/larvae are healthy", "2023", "2019 Case I Q1a"),
    ("The government wants to set up a fish pond (carp). As a fishery expert", "2023", "2019 Case I Q3"),
    ("Describe hatchery culture of Indian Major Carps", "2020", "2019 Case II Q2"),
    ("National Research and Development Centre for Riverine and Lake Fisheries", "2023", "2019 Case II Q4a"),
    ("National Development Centre for Aquaculture", "2023", "2019 Case II Q4b"),
]

MCQ = r"""[
{"n": 2, "stem": "Which of the following is NOT an Indian Major Carp?", "opts": ["Catla", "Mrigal", "Common Carp", "Rohu"]},
{"n": 3, "stem": "Choose one of the following fish where whirling disease is common:", "opts": ["Carp", "Giant freshwater prawn", "Sea bass", "Trout"]},
{"n": 4, "stem": "Choose one of the following countries where the 1st International Mahseer Conference was held:", "opts": ["India", "Nepal", "Bhutan", "Thailand"]},
{"n": 6, "stem": "Scientific name of walking cat fish or Magur is", "opts": ["clarias batrachus.", "clarias garapinues.", "clarias macrocephalus.", "clarias dussumieri."]},
{"n": 7, "stem": "An Eutrophic lake is a lake with", "opts": ["low primary productivity.", "intermediate level of productivity.", "high biological productivity.", "None of the above."]},
{"n": 8, "stem": "Which of the following fish is a prolific breeder?", "opts": ["Rainbow trout", "Tilapia", "Golden Mahseer", "Rohu"]},
{"n": 10, "stem": "Green mussel or Perna veridis is", "opts": ["Crustacean", "Mollusca", "Amphibian", "Reptiles"]},
{"n": 11, "stem": "Cast net is an example of:", "opts": ["Falling gears", "Grappling gears", "Surrounding nets", "Entangling nets"]},
{"n": 12, "stem": "Fish that migrate from salt/sea water to fresh water is", "opts": ["Catadromous", "Diadromous", "Anadromous", "Potamodromous"]},
{"n": 13, "stem": "Choose one of the following fishes where Kakabans are used for breeding:", "opts": ["Indian Major Carps", "Common Carps", "Rainbow Trout", "Cat fish"]},
{"n": 16, "stem": "The following fish species can be used for composite fish farming EXCEPT", "opts": ["Rohu", "Salmon", "Mrigal", "Silver carp"]},
{"n": 17, "stem": "In aquaculture, liming is done to", "opts": ["correct the ph of water and soil.", "increase the dissolved oxygen content of a fish pond.", "eradicate aquatic weeds.", "enhance the water retention capacity of a fish pond."]},
{"n": 18, "stem": "\u201cInfectious abdominal dropsy of carp\u201d is a", "opts": ["viral disease.", "bacterial disease.", "fungal disease.", "parasitic disease."]},
{"n": 19, "stem": "In Parthenogenesis,", "opts": ["sexes of fish are separate.", "both male and female sex organ are present in the same individual fish.", "produce offspring of one sex only.", "None of the above."]},
{"n": 20, "stem": "The study of natural water body is", "opts": ["Oceanography", "Biotechnology", "Limnology", "Ichthyology"]},
{"n": 21, "stem": "Which of the following factors can be manipulated to enhance fishpond\u2019s primary productivity?", "opts": ["Carbon dioxide", "Light", "Temperature", "Nutrients"]},
{"n": 22, "stem": "Which of the following is a long distance migratory fish?", "opts": ["Snow Trout", "Hilsa", "Catla", "Salmon"]},
{"n": 23, "stem": "Nye Dotshem - in fish product development - is an example of", "opts": ["Fish smoking", "Salting", "Fermentation", "Curing"]},
{"n": 25, "stem": "An enclosure with bottom and sides of netting or bamboo etc. whether floating or totally submerged is", "opts": ["Pen culture", "Cage culture", "Integrated culture", "None of the above."]},
{"n": 26, "stem": "Which of the following is NOT the function of secondary sexual characters in fish?", "opts": ["Recognition of opposite sex.", "Helping in the act of copulation.", "Maintain its position in water.", "Facilitate parental care."]},
{"n": 27, "stem": "A totally protected fish species listed in Schedule - I of Forest and Nature Conservation Rules of Bhutan is", "opts": ["Tor putitora", "Tor tor", "Anguilla bengalensis", "Neolissochilus hexagonolepis"]},
{"n": 28, "stem": "Choose one of the following cultures where raceway is commonly used:", "opts": ["Prawn culture", "Carp culture", "Catfish culture", "Trout culture"]},
{"n": 29, "stem": "Inland fisheries are", "opts": ["capturing fishes from sea coast.", "deep sea fishing.", "raising and capturing fishes in fresh water.", "tuna cage culture."]},
{"n": 30, "stem": "Placoid scales are present in", "opts": ["Salmons.", "Hag fishes.", "Lamprey.", "Sharks."]}
]"""
FIX = {}
KEY = {
    2: ("c", "Common carp is an exotic (Chinese/ Eurasian) carp; catla, rohu and mrigal are the Indian major carps."),
    3: ("d", "Whirling disease (Myxobolus cerebralis) affects salmonids, especially young rainbow trout."),
    4: ("c", "The International Mahseer Conference (the first of the series) was held in Paro, Bhutan, in December 2018."),
    6: ("a", "Magur, the walking catfish, is Clarias batrachus; C. gariepinus is the African catfish."),
    7: ("c", "Eutrophic lakes are nutrient-rich with high biological productivity."),
    8: ("b", "Tilapia matures early and breeds repeatedly, leading to overpopulation in ponds."),
    10: ("b", "The green mussel Perna viridis is a bivalve mollusc."),
    11: ("a", "A cast net is thrown and falls over the fish - a falling gear."),
    12: ("c", "Anadromous fish (e.g. salmon, hilsa) live in the sea and migrate into fresh water to spawn."),
    13: ("b", "Kakabans (mats of fibre or grass) collect the sticky eggs of common carp."),
    16: ("b", "Salmon is a cold-water carnivore; rohu, mrigal and silver carp are used in composite carp culture."),
    17: ("a", "Lime mainly corrects acidity of soil and water (it also helps disinfect and release nutrients)."),
    18: ("b", "Infectious abdominal dropsy of carp is a bacterial disease caused by Aeromonas (A. hydrophila/ punctata)."),
    19: ("c", "In parthenogenesis eggs develop without fertilisation, so the offspring are of one sex (female)."),
    20: ("c", "Limnology is the study of inland waters such as lakes, ponds and rivers."),
    21: ("d", "Adding nutrients (fertilising) is the practical way to raise pond primary productivity."),
    23: ("a", "Nye-Dotshem (Nya Dosem) is a traditional smoked snow trout product of the Harachhu community."),
    25: ("b", "A cage is enclosed on all sides including the bottom; a pen uses the natural bottom."),
    26: ("c", "Secondary sexual characters help mating and parental care, not buoyancy/ position (the swim bladder does that)."),
    28: ("d", "Raceways with flowing cold water are typical of trout culture."),
    29: ("c", "Inland fisheries are fish capture and culture in fresh (inland) waters."),
    30: ("d", "Sharks have placoid scales (dermal denticles); salmon have cycloid scales, hagfish and lampreys none."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "A fish ladder (fish pass) is built at a dam or weir mainly to", ["allow migratory fish to move upstream past the barrier", "trap fish for harvesting", "increase oxygen in the reservoir", "generate electricity"], "a",
            "Fish passes restore river connectivity so species such as mahseer can reach spawning grounds."),
    new_mcq(2, T, "On the IUCN Red List, the golden mahseer (Tor putitora) is classified as", ["Endangered", "Least Concern", "Extinct in the Wild", "Not Evaluated"], "a",
            "Tor putitora is listed as Endangered by IUCN because of dams, overfishing and habitat loss.",
            issues=["Source: National Geographic, 'How this rare, good-luck fish is thriving in Bhutan' https://www.nationalgeographic.com/animals/article/golden-mahseer-conservation-bhutan"]),
    new_mcq(3, T, "Fishes whose swim bladder remains connected to the gut by a pneumatic duct (e.g. carps and trout) are called", ["physostomous", "physoclistous", "ovoviviparous", "stenohaline"], "a",
            "Physostomes can gulp or release air through the duct; physoclists (e.g. perch) have a closed bladder."),
    new_mcq(4, T, "The incubation period of trout eggs is commonly expressed in", ["degree-days", "hours of daylight", "parts per thousand", "kilograms per hectare"], "a",
            "Degree-days = water temperature (°C) x days; rainbow trout eggs hatch after roughly 300-350 degree-days."),
    new_mcq(5, T, "The sudden die-off (crash) of a dense algal bloom in a fish pond is most dangerous because it causes", ["severe oxygen depletion as the dead algae decompose", "a sharp rise in pH", "an increase in water transparency only", "a fall in water temperature"], "a",
            "Decomposing algae consume oxygen and photosynthesis stops, which can lead to fish kills."),
    new_mcq(6, T, "The correct order of the seed stages of carp from hatching is", ["spawn - fry - fingerling", "fry - spawn - fingerling", "fingerling - fry - spawn", "spawn - fingerling - fry"], "a",
            "Spawn (hatchlings, ~6-8 mm) grow to fry (~20-25 mm) and then fingerlings (~100 mm)."),
    new_mcq(7, T, "The age of a bony fish is most commonly estimated by counting annual growth rings (annuli) on its", ["scales and otoliths", "fins and gill rakers", "eyes and lens", "liver and kidney"], "a",
            "Slow winter growth leaves annual marks on scales, otoliths and some bones."),
    new_mcq(8, T, "Glazing of frozen fish (coating with a thin layer of ice) is done to", ["prevent dehydration (freezer burn) and oxidation of fat", "kill bacteria completely", "add flavour", "speed up thawing"], "a",
            "The ice glaze protects the surface from drying and rancidity during frozen storage."),
    saq(3, T, """Briefly explain the following: (5 marks)
a) Aquaculture (1.5 marks)
b) Hypophysation (1.5 marks)
c) Modified atmosphere packaging (2 marks)""",
        [("a) Farming of aquatic organisms (fish, crustaceans, molluscs, plants) with intervention in rearing (stocking, feeding, protection) and ownership of the stock", 1.5),
         ("b) Induced breeding by injecting pituitary gland extract (gonadotropins) from donor fish to bring about final maturation, ovulation and spawning", 1.5),
         ("c) Packing fish in a sealed pack in which air is replaced by a gas mixture (CO2, N2, O2) to slow bacteria and oxidation", 1), ("c) Used with chilling; extends shelf life; CO2 inhibits bacteria, N2 filler, O2 limits anaerobes/ keeps colour", 1)],
        """a) Aquaculture: the farming of aquatic organisms - fish, crustaceans, molluscs and aquatic plants - in which people intervene in the rearing process (stocking, feeding, protecting from predators and disease) to increase production, and own the stock.
b) Hypophysation: the technique of inducing fish to breed by injecting an extract of the pituitary gland (hypophysis) taken from a mature donor fish; the gonadotropins in it bring about final maturation, ovulation and spawning. It is widely used for carps that do not breed in ponds.
c) Modified atmosphere packaging (MAP): fish is packed in a gas-tight container in which the air is replaced by a chosen gas mixture, usually carbon dioxide (which slows bacterial growth), nitrogen (an inert filler that prevents pack collapse) and sometimes a little oxygen. Combined with chilling, it slows spoilage and fat oxidation and extends shelf life of fresh fish."""),
    saq(4, T, """a) Mention any method for controlling the aquatic weeds in fishpond. (2.5 marks)
b) List out some of the prophylaxis, hygiene and disinfection measures in fish culture? (2.5 marks)""",
        [("a) Methods: manual/ mechanical removal (hand, nets, cutters, dewatering), biological (grass carp), chemical (approved herbicides), preventive (deepen margins, shade, nutrient control); explanation of one", 2.5),
         ("b) Pond drying and liming/ disinfection before stocking; quarantine and disease-free seed; disinfect nets, tools, vehicles; footbaths", 1.5), ("b) Good water quality and feeding, remove dead fish, prophylactic salt/ potassium permanganate dips, control predators, avoid overcrowding", 1)],
        """a) Aquatic weeds can be controlled by: manual or mechanical removal (pulling by hand, dragging nets, cutters, or draining and drying the pond); biological control - stocking grass carp, which eats soft submerged weeds; chemical control with approved herbicides used carefully (e.g. 2,4-D for floating weeds) so as not to harm fish or cause oxygen depletion; and prevention - deepening shallow margins, keeping nutrient levels moderate and avoiding seed of weeds entering the pond. For example, grass carp stocked at a suitable rate keeps a pond free of submerged weeds while producing a marketable crop.
b) Prophylaxis, hygiene and disinfection measures: dry the pond bottom and apply lime (quick lime or bleaching powder) before stocking; buy healthy, certified seed and quarantine new fish; give a prophylactic dip (e.g. common salt or potassium permanganate) to fish before stocking; disinfect nets, buckets, tools and vehicles and use footbaths; keep good water quality, avoid overcrowding and overfeeding; remove and bury dead fish; control predators and wild fish; keep records and inspect fish regularly."""),
]
INTRO = "CASE (BCSE 2019: the Case I and Case II questions not asked again in later papers, combined into one case)"
c1 = case("fish2019", 1, T, INTRO, items=[
    ("Case I, 1. You are employed in a trout hatchery and your main responsibilities are fish breeding and seed production.\nb) As part of your answer, illustrate and discuss a typical trout breeding protocol.", 12,
     [("Broodstock: selection and maintenance of 2-4-year-old trout in cold, clean water; checking ripeness (soft belly/ eggs flowing in females, milt in males) in the autumn-winter season", 2.5),
      ("Anaesthesia and stripping: anaesthetise, strip eggs into a dry bowl, add milt (dry method), mix, add water to activate, water-harden", 3),
      ("Incubation: trays/ troughs or vertical incubators with flowing water 8-12 °C, darkness; remove dead eggs, fungus control; eyed stage, shocking", 2.5),
      ("Hatching and alevins: hatching after ~300-350 degree-days; yolk-sac absorption; swim-up and first feeding with starter feed", 2),
      ("Labelled flow diagram/ illustration of the protocol", 2)],
     "Illustration: a flow diagram - broodstock selection -> checking ripeness -> anaesthesia -> stripping of eggs and milt -> dry fertilisation -> water hardening -> incubation (trays/ troughs) -> eyed eggs (shocking and picking dead eggs) -> hatching -> alevins (yolk-sac) -> swim-up fry and first feeding -> fingerlings.\nProtocol: (1) Broodstock of rainbow (or brown) trout, 2-4 years old, are kept in cold, clean, well-oxygenated water and fed a good broodstock diet; trout spawn naturally in the cooler months (autumn to winter, depending on strain). (2) Ripeness is checked every week: ripe females have a soft belly and eggs flow freely on gentle pressure; males release milt. (3) Fish are anaesthetised (e.g. clove oil or MS-222) to reduce stress and injury. (4) Stripping and fertilisation (dry method): eggs are stripped by gentle pressure from head to vent into a dry bowl, milt from 1-2 males is added and mixed with a feather, then a little water is added to activate the sperm; after a few minutes the eggs are rinsed and left to water-harden (swell) for about an hour. (5) Incubation: eggs are placed in hatching trays or troughs, or vertical incubators, with a steady flow of clean water at about 8-12 °C in darkness; dead (white) eggs are removed daily and fungus is controlled (e.g. formalin baths). At the eyed stage the eggs are shocked to show up infertile eggs, which are removed. (6) Hatching takes roughly 300-350 degree-days for rainbow trout (about a month at 10 °C); the alevins live on the yolk sac for 2-3 weeks and are kept in low light. (7) At swim-up, fry are moved to nursery tanks and given fine starter feed several times a day, then graded and reared to fingerlings for stocking. Records of fecundity, fertilisation and hatching rates are kept."),
    ("Case I, 2. Construction of dams for hydropower project is affecting our fishery resources. One view is that hatchery restocking should be considered to rectify the situation.\na) Discuss the above statement and the proposed management response. (12 marks)\nb) In your opinion, what alternative management responses should be considered? (6 marks)", 18,
     [("a) Impacts of dams: river fragmentation and blocked migration (mahseer, snow trout), changed flow/ temperature/ sediment, loss of spawning habitat below dams, dewatered stretches, reservoir changes", 4),
      ("a) Hatchery restocking - merits: supplements depleted stocks, conserves threatened species, can maintain fisheries; requires native broodstock, genetics, health control", 4),
      ("a) Limitations: does not fix the cause (habitat/ connectivity), genetic dilution and domestication, disease transfer, competition with wild fish, high cost, poor survival; should be part of an integrated plan with monitoring", 4),
      ("b) Alternatives: fish passes/ ladders, environmental flows, protect/ restore spawning and nursery habitats and tributaries, sanctuaries/ no-fishing zones, EIA and mitigation by developers, monitoring and research, community fisheries and awareness, careful dam siting", 6)],
     "a) Hydropower dams harm fish by fragmenting rivers and blocking migrations of species such as golden and chocolate mahseer and snow trout, flooding upstream habitat into reservoirs, drying stretches below diversion points, changing flow, temperature and sediment patterns, and cutting off spawning and nursery grounds. The view that hatchery restocking can fix this has some merit: hatcheries can produce large numbers of juveniles of native species, help maintain or rebuild depleted stocks, support conservation of threatened species and keep fisheries going for communities. To work, it needs native broodstock from the same river, careful genetic management, disease-free seed, release of suitable sizes at the right sites, and monitoring of survival. However, restocking alone does not solve the cause: if fish cannot reach spawning grounds or the habitat is degraded, released fish will not form self-sustaining populations. Hatchery fish may be less fit (domestication), may reduce genetic diversity or bring disease, and may compete with remaining wild fish; it is costly and must continue indefinitely. So restocking should be only one part of an integrated management response based on the mitigation hierarchy (avoid, minimise, restore, offset), with monitoring.\nb) Alternative responses: careful siting of dams (avoid key mahseer rivers) and strong EIA; fish passes (ladders, lifts, nature-like bypass channels) and maintaining environmental flows below dams; protection and restoration of free-flowing tributaries, spawning and nursery habitats; fish sanctuaries and closed seasons; control of illegal fishing; developers funding conservation and research; long-term monitoring of fish populations; community-based fisheries and public awareness."),
    ("Case II, 1. Ecosystem Based Fisheries Management (EBFM) is now being implemented around the world.\na) What are the key components and elements of EBFM and what indicators are used to evaluate them? (5 marks)\nb) How does this approach differ from more traditional approaches? (5 marks)", 10,
     [("a) Components: whole ecosystem approach - target and non-target species, food web interactions, habitats, environmental/ climate factors, human dimensions (social, economic), precautionary and adaptive management, stakeholder participation", 3),
      ("a) Indicators: biomass/ abundance and size structure, catch and CPUE, bycatch levels, trophic level/ diversity indices, habitat condition, water quality, socio-economic indicators", 2),
      ("b) Traditional: single-species stock assessment, MSY/ quota for one target species, ignores ecosystem interactions, bycatch, habitat and people", 2.5),
      ("b) EBFM: multi-species, ecosystem goals, habitat protection, considers bycatch, climate and human well-being, precautionary, adaptive and participatory, integrates other sectors", 2.5)],
     "a) EBFM manages fisheries as part of the whole ecosystem. Key elements: (1) considering all species affected - targets, bycatch and protected species - and their food-web links (predators and prey); (2) protecting habitats essential for spawning and nursery; (3) accounting for environmental change, including climate; (4) including the human dimension - livelihoods, culture and economics - and involving stakeholders; (5) precautionary and adaptive management based on monitoring; (6) coordination with other sectors such as hydropower, agriculture and forestry. Indicators: stock biomass, abundance and size/ age structure of key species; catch and CPUE; bycatch and discard levels; species diversity and mean trophic level of catches; habitat extent and quality (e.g. spawning grounds, water quality, river connectivity); and socio-economic indicators such as income, employment and food security.\nb) Traditional management focuses on one target species at a time: it assesses that stock and sets catch or effort limits (e.g. at MSY), largely ignoring interactions with other species, bycatch, habitat damage, environmental change and social goals, and is usually top-down. EBFM is multi-species and ecosystem-wide, aims to keep the ecosystem healthy as well as obtain sustainable yields, explicitly manages bycatch and habitats, uses precaution under uncertainty, adapts as new information comes in, and involves fishers, communities and other sectors in decision-making."),
    ("Case II, 3. Explain the importance of fish culture as a means to ensure food security and to generate both household and commercial revenue.", 10,
     [("Food and nutrition security: high-quality protein, omega-3, vitamins and minerals; affordable animal protein; reduces pressure on wild stocks; steady supply", 3),
      ("Household revenue: income from sale of fish and seed, use of marginal land/ water, integration with crops/ livestock, employment for women and youth, diversification and resilience", 3),
      ("Commercial revenue: commercial farms, feed/ seed/ processing businesses, value chains, trade and import substitution (Bhutan imports much of its fish), tourism/ recreational fisheries", 3),
      ("Bhutan context/ conclusion: national self-sufficiency goals, rural development, need for support (seed, feed, markets)", 1)],
     "Food security: fish is a rich source of high-quality, easily digested protein, essential omega-3 fatty acids, vitamins (A, D, B12) and minerals (calcium, iron, zinc, iodine), which are important for child growth and preventing malnutrition. With wild catches stagnating, fish culture is the main way to meet rising demand, and it gives a steady, local supply of affordable animal protein; backyard ponds give households fish for their own table. Household revenue: farmers can sell table fish and seed, use land and water that is unsuitable for other crops, and integrate ponds with livestock and crops to recycle wastes, raising total farm income; fish farming provides jobs for women and youth and diversifies income, reducing risk. Commercial revenue: larger farms, hatcheries, feed mills, processing, transport and marketing create businesses and jobs along the value chain, earn foreign exchange through exports or save it by import substitution, and support recreational fisheries and tourism. In Bhutan, where much of the fish eaten is imported, expanding carp and trout culture supports the national goal of food self-sufficiency and rural livelihoods, if seed, feed, credit, cold chain and market support are provided."),
])
c1[0]["issues"] = DRAW
Q += c1
PATTERN = STANDARD

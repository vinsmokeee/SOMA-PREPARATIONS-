"""ME Technical Paper III (Subject Specialisation Paper), Fishery Science, BCSE 2020 - real paper (PDF sent by the founder).
The BCSE 2020 exam was held on 27 February 2021 (it is the 2020 paper, so year = 2020). Added to the 2023 layout
(ADDS_TO_PAPER = True): 30 MCQs x 1, 4 short answers x 5, two 50-mark cases (answer one).
Re-layout: Part II printed 3 short answers (Q1 short notes on 5 topics, 5 x 2 = 10 marks; Q2 5; Q3 5). Q1 is split into
two 5-mark questions and re-marked: S1 = a) oviparous and viviparous (2.5) + b) BOD and COD (2.5); S2 = the remaining
notes a) integrated fish farming (1.5), b) EIA for fisheries and aquaculture projects (2), c) EBFM (1.5) (printed as
Q1 c, d, e). Q2 -> S3, Q3 -> S4 unchanged.
Case I (printed 10 + 10 + 5 + 5 + 10 + 5 + 5 = 50) is grouped into 5 items: Q1a (10), Q1b (10), Q2 a+b (10), Q3 (10),
Q4 a+b (10). Case II (5 x 4 + 15 + 5 + 10 = 50) into 4 items: Q1 a+b (10), Q1 c+d (10), Q2 (15), Q3 a+b (15). Printed
marks unchanged.
Kept as printed: 'atleast', 'Oncorhyncus mykiss', 'Schizothroaxrichardsonii' (MCQ 22 options), 'Wova-FH' (MCQ 10).
Repeats left out (same question in the 2023 paper): MCQs 1 (objectives of fisheries management), 2 (polyculture),
3 (cartilaginous fishes/ sharks - Chondrichthyes), 4 (plankton), 5 (CPUE), 6 (scavenger - magur), 7 (host, pathogen,
environment), 8 (major osmoregulatory organ - the 2023 copy itself was replaced as it has two defensible answers),
13 (golden mahseer Tor putitora), 15 (MSY), 26 (most modern preservation method), 29 (Gambusia). Each is replaced by a
new MCQ.
Replaced by new MCQs (marked new): 11 (all-female production - the correct term, gynogenesis, is not among the options;
'hybridogenesis' is only partly right), 12 (sound is detected mainly by the inner ear, which is not an option; the lateral
line detects low-frequency vibrations), 24 (the von Bertalanffy equation is written for length and also for weight -
options a and c both defensible).
Checked on the web: MCQ 18 (the Harachhu community fishery in Wangdue Phodrang, mainly Olep people, is known for
Nya Dosem/ Nye-Dotshem, smoked snow trout - source: Mongabay, 'In Bhutan, a smoked fish tradition helps sustain a
vanishing ethnic group', https://news.mongabay.com/2024/11/in-bhutan-a-smoked-fish-tradition-helps-sustain-a-vanishing-ethnic-group/).
Not counted as a repeat: Case II Q2 (hatchery culture of Indian major carps incl. broodstock conditioning and fry
rearing, 15 marks) overlaps with 2023 Case I Q1b (a typical carp breeding protocol, 10 marks) but asks for the whole
hatchery culture, so it is kept. Case I Q3 (aquaculture systems in Bhutan) is answered generally and flagged (UNCERTAIN)
for the expert to check the Bhutan details.
Answer keys and model answers were written by Claude: a fisheries expert must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1"
GROUP_TAG = "fish2020"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "fishery"
ADDS_TO_PAPER = True  # 2023 is the latest Fishery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Fishery Science"
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
UNCERTAIN = ["C1Q4"]
REPEATS = [
    ("What are the objectives of fisheries management?", "2023", "2020 MCQ 1"),
    ("When more than single species of fish is cultured at a time", "2023", "2020 MCQ 2"),
    ("Sharks belong to which class of fish?", "2023", "2020 MCQ 3"),
    ("What term is used for microscopic organisms that float near", "2023", "2020 MCQ 4"),
    ("What does the catch per unit effort (CPUE) data provide a measure of?", "2023", "2020 MCQ 5"),
    ("Among the listed fish species, which one primarily acts as a scavenger?", "2023", "2020 MCQ 6"),
    ("In the context of disease in fish, which of the following represents", "2023", "2020 MCQ 7"),
    ("What is the major osmoregulatory organ in fishes?", "2023", "2020 MCQ 8"),
    ("What is the scientific name of Golden Mahseer?", "2023", "2020 MCQ 13"),
    ("What does MSY stand for in fisheries management?", "2023", "2020 MCQ 15"),
    ("What is the most modern method of fish preservation?", "2023", "2020 MCQ 26"),
    ("What fish species can be used for biological control of mosquitoes?", "2023", "2020 MCQ 29"),
]

MCQ = r"""[
{"n": 9, "stem": "Which organism produces most of the food in an aquatic ecosystem?", "opts": ["Fish", "Zooplankton", "Phytoplankton", "Moina"]},
{"n": 10, "stem": "For induced breeding in carps, which of the following is NOT used?", "opts": ["Ovaprim", "Ovatide", "Wova-FH", "Methyltestosterone"]},
{"n": 11, "stem": "________________ is a process of production of all female species.", "opts": ["Oogenesis", "Vitellogenesis", "Hybridogenesis", "Heterosis"]},
{"n": 12, "stem": "Which component detects sound in fishes?", "opts": ["Lateral line", "Brain", "Olfactory receptors", "Cranial nerves"]},
{"n": 14, "stem": "What distinguishes nekton from benthos?", "opts": ["One is a predator and the other is a primary producer.", "One lives only in rivers and the other lives only in lakes.", "One lives in freshwater and the other lives in salt water.", "One swims freely and the other is often attached to hard surfaces."]},
{"n": 16, "stem": "Whirling disease in trout is caused by", "opts": ["Parasites", "Virus", "Bacteria", "Fungi"]},
{"n": 17, "stem": "The introduction of new species and the escape of exotic species from aquaculture into indigenous water will be of concern because these species", "opts": ["have the potential to alter the new host environment.", "can disrupt the indigenous plant and animal communities.", "can introduce parasites and diseases.", "All of the above."]},
{"n": 18, "stem": "Harachu community fishery in Wangdiphodrang is known for", "opts": ["Trout production", "Nye-Dotshem production", "Carp production", "Fish fillet production"]},
{"n": 19, "stem": "Which fish is important for caviar?", "opts": ["Snow trout", "Mackerel", "Carps", "Sturgeon"]},
{"n": 20, "stem": "The omega 3 fatty acid is", "opts": ["Palmitic acid", "Linolenic acid", "Stearic acid", "Oleic acid"]},
{"n": 21, "stem": "A wetland that contains a mixture of fresh water and salt water is called", "opts": ["Estuary", "River", "Stream", "Pond"]},
{"n": 22, "stem": "What is the scientific name of rainbow trout?", "opts": ["Salvelinus fontinalis", "Salmo trutta", "Oncorhyncus mykiss", "Schizothroaxrichardsonii"]},
{"n": 23, "stem": "Which of the following is NOT the basic method used in taxonomic studies?", "opts": ["Colour patterns", "Karyotypes", "Electrophoresis", "Feeding behaviour"]},
{"n": 24, "stem": "Von Bertalanffy Growth Equation is used to determine growth in terms of _____________ as a function of time.", "opts": ["length and weight", "weight", "length", "none of the above"]},
{"n": 25, "stem": "The major cause of spoilage of fish is by the action of", "opts": ["Virus", "Protozoa", "Fungus", "Bacteria"]},
{"n": 27, "stem": "Which of the following fishes is viviparous?", "opts": ["Salmons", "Lamprey", "Sharks", "Chimeras"]},
{"n": 28, "stem": "The types of organisms found in a pond or lake depend on", "opts": ["the amount of sunlight available.", "the presence of nutrients.", "the temperature of the water.", "All of the above."]},
{"n": 30, "stem": "Trammel net is a", "opts": ["Drift gill net", "Bottom set gill net", "Multiple layer gill net", "Single layer gill net"]}
]"""
FIX = {}
KEY = {
    9: ("c", "Phytoplankton are the main primary producers of most aquatic ecosystems."),
    10: ("d", "Methyltestosterone is an androgen used for sex reversal (all-male tilapia), not for inducing spawning; Ovaprim, Ovatide and Wova-FH are GnRH-analogue spawning agents."),
    14: ("d", "Nekton swim actively in the water column; benthos live on or in the bottom, often attached or sedentary."),
    16: ("a", "Whirling disease is caused by the myxozoan parasite Myxobolus cerebralis."),
    17: ("d", "Exotic species can change habitats, disrupt native communities and bring in parasites and diseases."),
    18: ("b", "The Harachhu community fishery (Wangdue Phodrang) is known for Nye-Dotshem (Nya Dosem), a traditional smoked snow trout product."),
    19: ("d", "Caviar is the salted roe of sturgeon."),
    20: ("b", "Alpha-linolenic acid (18:3 n-3) is an omega-3 fatty acid; palmitic and stearic are saturated, oleic is omega-9."),
    21: ("a", "An estuary is where river water mixes with sea water (brackish water)."),
    22: ("c", "Rainbow trout is Oncorhynchus mykiss; Salmo trutta is brown trout, Salvelinus fontinalis brook trout."),
    23: ("d", "Colour patterns (morphology), karyotypes and electrophoresis are taxonomic methods; feeding behaviour is not a basic one."),
    25: ("d", "Bacterial action (with autolytic enzymes) is the main cause of fish spoilage."),
    27: ("c", "Many sharks give birth to live young (viviparous); salmon, lampreys and chimaeras lay eggs."),
    28: ("d", "Light, nutrients and temperature together decide which organisms live in a pond or lake."),
    30: ("c", "A trammel net has three walls of netting (a fine inner net between two large-mesh outer nets)."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Producing all-female progeny by activating eggs with genetically inactivated (UV-irradiated) sperm, followed by a shock to restore diploidy, is called", ["gynogenesis", "androgenesis", "triploidy induction", "hybridisation"], "a",
            "In gynogenesis all inheritance is maternal; in species where females are XX the offspring are all female."),
    new_mcq(2, T, "In carps and catfishes (Ostariophysi), the Weberian ossicles transmit sound vibrations from the swim bladder to the", ["inner ear", "lateral line", "gills", "olfactory organ"], "a",
            "The Weberian apparatus links the swim bladder to the inner ear, improving hearing."),
    new_mcq(3, T, "In the von Bertalanffy growth equation, the parameter L\u221e (L-infinity) stands for", ["the asymptotic length the fish would reach if it grew indefinitely", "the length at first maturity", "the length at hatching", "the growth rate constant"], "a",
            "L\u221e is the mean asymptotic length; K is the growth coefficient and t0 the theoretical age at zero length."),
    new_mcq(4, T, "In a well-fertilised fish pond, dissolved oxygen is usually lowest", ["just before dawn", "at midday", "in the early afternoon", "at sunset"], "a",
            "Respiration continues all night without photosynthesis, so oxygen falls to its lowest at dawn."),
    new_mcq(5, T, "A Secchi disc is used in fish ponds to measure", ["water transparency (plankton density)", "dissolved oxygen", "pH", "water hardness"], "a",
            "The depth at which the disc disappears shows transparency; about 30-40 cm suits a productive carp pond."),
    new_mcq(6, T, "The toxicity of total ammonia to fish increases when", ["pH and temperature rise", "pH falls", "temperature falls", "dissolved oxygen rises"], "a",
            "Higher pH and temperature shift ammonium (NH4+) to the toxic un-ionised form (NH3)."),
    new_mcq(7, T, "Argulus, an external parasite of carps, is commonly called the", ["fish louse", "anchor worm", "gill fluke", "white spot parasite"], "a",
            "Argulus is a branchiuran crustacean (fish louse); Lernaea is the anchor worm."),
    new_mcq(8, T, "Feed conversion ratio (FCR) in aquaculture is calculated as", ["weight of feed given divided by weight gained by the fish", "weight gained divided by feed given", "protein in feed divided by protein in fish", "number of fish harvested divided by number stocked"], "a",
            "FCR = feed given / weight gain; a lower FCR means more efficient feeding."),
    new_mcq(9, T, "Which of the following requires the highest percentage of protein in its diet?", ["Rainbow trout fry", "Adult grass carp", "Adult silver carp", "Adult common carp"], "a",
            "Carnivorous trout fry need about 45-50% protein; carps need roughly 25-35%."),
    new_mcq(10, T, "In composite fish culture, which species is stocked mainly to feed on aquatic weeds (macrophytes)?", ["Grass carp", "Silver carp", "Catla", "Mrigal"], "a",
            "Grass carp eats aquatic plants; silver carp feeds on phytoplankton, catla on zooplankton at the surface, mrigal at the bottom."),
    new_mcq(11, T, "Mrigal (Cirrhinus mrigala) in a composite carp pond is a", ["bottom feeder", "surface feeder", "column feeder on weeds", "predator"], "a",
            "Mrigal feeds on detritus and benthic organisms at the pond bottom."),
    new_mcq(12, T, "A purse seine catches fish by", ["encircling a school and closing the bottom of the net", "entangling fish by the gills", "towing a bag-shaped net along the bottom", "attracting fish to baited hooks"], "a",
            "Purse seines are surrounding nets: a purse line closes the bottom like a drawstring bag."),
    new_mcq(13, T, "Scombroid (histamine) poisoning from fish such as tuna and mackerel is caused by", ["bacterial breakdown of histidine in poorly chilled fish", "a toxin from dinoflagellates eaten by reef fish", "heavy metals in fish flesh", "parasitic worms in raw fish"], "a",
            "Bacteria convert free histidine to histamine when fish are kept warm; ciguatera is the dinoflagellate toxin."),
    new_mcq(14, T, "The FAO Code of Conduct for Responsible Fisheries was adopted in", ["1995", "1982", "2002", "2015"], "a",
            "Adopted by the FAO Conference on 31 October 1995; it is voluntary and covers fisheries and aquaculture.",
            issues=["Source: FAO, Code of Conduct for Responsible Fisheries https://www.fao.org/iuu-fishing/international-framework/code-of-conduct-for-responsible-fisheries/en/"]),
    new_mcq(15, T, "Gill nets catch fish mainly by", ["fish getting caught by the gill covers or entangled in the meshes", "scooping fish from below", "surrounding a school of fish", "trapping fish behind a non-return valve"], "a",
            "Gill nets are passive gears; mesh size decides the size of fish caught, making them size-selective."),
    saq(1, T, """Write short notes on the following:
a) Oviparous and viviparous. (2.5 marks)
b) Biological Oxygen Demand (BOD) and Chemical Oxygen Demand (COD). (2.5 marks)""",
        [("a) Oviparous: lay eggs, development outside the body (most bony fish, e.g. carps, trout)", 1.25), ("a) Viviparous: young develop inside the mother and are born alive, nourished by her (e.g. some sharks, guppy/ Gambusia - live bearers)", 1.25),
         ("b) BOD: oxygen used by microbes to break down organic matter in water, measured over 5 days at 20 °C (BOD5); index of organic pollution", 1.25), ("b) COD: oxygen needed to chemically oxidise organic (and inorganic) matter with a strong oxidant (dichromate); quick test, COD > BOD; high values harm fish", 1.25)],
        """a) Oviparous fish lay eggs that are fertilised and develop outside the mother's body; the embryo feeds on yolk. Most bony fishes, such as carps and trout, are oviparous. Viviparous fish retain the eggs inside the body, where the embryos develop and receive nourishment from the mother, and give birth to live young - e.g. many sharks; guppies and Gambusia are live-bearers (often called ovoviviparous because the yolk supplies most nourishment).
b) Biological Oxygen Demand (BOD) is the amount of dissolved oxygen used by micro-organisms to decompose the organic matter in a water sample, usually measured over 5 days at 20 °C (BOD5) and given in mg/L; it shows the level of organic pollution. Chemical Oxygen Demand (COD) is the oxygen needed to oxidise organic and some inorganic matter chemically with a strong oxidising agent (potassium dichromate); it is faster to measure and is always higher than BOD. High BOD or COD means the water will lose oxygen, which is harmful to fish."""),
    saq(2, T, """Write short notes on the following:
a) Integrated fish farming. (1.5 marks)
b) Environmental impact assessment (EIA) for fisheries and aquaculture projects. (2 marks)
c) Ecosystem Based Fisheries Management (EBFM). (1.5 marks)""",
        [("a) Fish culture combined with crops or livestock (fish-pig, fish-duck, fish-poultry, rice-fish) so wastes of one become inputs to the other; less cost, more income", 1.5),
         ("b) Systematic study before a project starts to predict its environmental (and social) effects - effluents, habitat loss, escapes, disease, water use", 1), ("b) Steps: screening, scoping, impact prediction, mitigation measures, public consultation, EIA report, approval and monitoring (environmental clearance)", 1),
         ("c) Management that considers the whole ecosystem - target species, predators/ prey, habitats, bycatch and human uses - instead of single species; aims at healthy ecosystems and sustainable yield", 1.5)],
        """a) Integrated fish farming combines fish culture with agriculture or livestock so that the waste of one system becomes the input of the other: pig or duck or poultry droppings fertilise the pond, pond silt is used as crop manure, and rice-fish culture uses the same field. It lowers feed and fertiliser costs, recycles nutrients and gives several products and higher income.
b) Environmental impact assessment for fisheries and aquaculture projects is a systematic study done before a project is approved to predict its effects on the environment and people - e.g. effluent and nutrient pollution, loss of wetlands or mangroves, water use, escape of exotic species, disease spread, effects on wild fish and local users. Steps: screening, scoping, baseline study, prediction of impacts, mitigation measures, public consultation, EIA report, decision (environmental clearance) and monitoring.
c) Ecosystem Based Fisheries Management (EBFM) manages fisheries by considering the whole ecosystem - the target stocks, their prey and predators, habitats, bycatch, climate and human uses - rather than one species at a time. Its aim is to keep ecosystems healthy and productive while giving sustainable catches."""),
    saq(3, T, "What is fish biodiversity? What are the threats to fish diversity? (5 marks)",
        [("Definition: variety of fish life - genetic, species and ecosystem/ habitat diversity", 1.5),
         ("Threats: habitat loss/ degradation (dams, sand and gravel mining, deforestation, siltation), river fragmentation blocking migration", 1.5),
         ("Threats: overfishing and destructive fishing (poisoning, dynamite, electro-fishing), pollution", 1),
         ("Threats: invasive/ exotic species, diseases, climate change", 1)],
        "Fish biodiversity is the variety of fish life in an area at all levels: genetic diversity within species (different stocks and strains), species diversity (the number and kinds of species) and ecosystem diversity (the variety of habitats such as rivers, lakes, wetlands and seas). Bhutan's rivers hold species such as golden mahseer, chocolate mahseer, snow trout and many small loaches and catfishes. Threats: (1) habitat loss and degradation - hydropower dams and diversions, sand and boulder mining, road building and deforestation causing siltation, draining of wetlands; (2) fragmentation of rivers by dams, which blocks migration to spawning grounds (e.g. mahseer); (3) overfishing and destructive methods - poisoning, dynamiting and electro-fishing; (4) pollution from sewage, industry, agrochemicals; (5) introduced and invasive species competing with or preying on natives and bringing diseases; (6) climate change altering temperature and flow, especially harmful to cold-water species."),
    saq(4, T, "Explain the difference between extensive, semi-intensive, and intensive aquaculture systems, and give examples of each. (5 marks)",
        [("Extensive: low stocking density, relies on natural food, little or no feed/ fertiliser, low input and low yield (e.g. traditional ponds, reservoir/ lake stocking, rice-fish)", 1.5),
         ("Semi-intensive: moderate density, natural food boosted by fertilisation plus supplementary feed, some water management, medium yield (e.g. composite carp culture)", 1.5),
         ("Intensive: high density, complete formulated feed, aeration/ water exchange, close control, high yield and cost/ risk (e.g. trout raceways, RAS, cage culture, shrimp farms)", 1.5),
         ("Comparison of inputs, yield per hectare and environmental risk", 0.5)],
        "Aquaculture systems differ in stocking density, inputs and yield. Extensive culture: fish are stocked at low density and depend almost entirely on natural food; little or no fertiliser or feed and little management; low cost and low yield (a few hundred kg per hectare per year). Examples: stocking of reservoirs and lakes, traditional village ponds, rice-fish culture. Semi-intensive culture: moderate stocking; natural food is increased by fertilising the pond with manure and inorganic fertilisers, and supplementary feed (e.g. rice bran and oil cake) is given; some water management; medium yields (about 2-5 t/ha/year). Example: composite culture of Indian and Chinese carps in Bhutan's southern ponds. Intensive culture: high stocking density; fish rely completely on formulated, nutritionally complete feed; continuous water exchange or aeration, close monitoring of water quality and health; high yields (tens of tonnes per hectare) but high cost, energy use, disease risk and effluent. Examples: rainbow trout in raceways, recirculating aquaculture systems, cage culture, intensive shrimp farming. Moving from extensive to intensive, inputs, yields and environmental risks all increase."),
]
C1 = "CASE I"
C2 = "CASE II"
c1 = case("fish2020", 1, T, C1, items=[
    ("1. You are planning to farm trout.\na) Draw and label a diagram of your trout farm and describe the main components of the farm.", 10,
     [("Labelled layout drawn: water source/ intake, settling tank, supply canal, hatchery, nursery tanks, raceways, outlet/ effluent pond", 3),
      ("Water intake and supply: gravity intake from a cold, clean stream/ spring, screens, settling tank, pipes/ channels", 2),
      ("Hatchery (incubation troughs/ trays) and nursery tanks for fry; grow-out raceways with flow-through water", 3),
      ("Support facilities: feed store, office/ lab, broodstock ponds, effluent settling pond, fencing/ bird nets, biosecurity", 2)],
     "Diagram: a stream or spring intake with a screen -> settling (sedimentation) tank -> main supply channel or pipe -> hatchery building with incubation troughs -> nursery tanks -> a series of rectangular concrete raceways (water flowing through, inlet at one end and outlet at the other) -> outlet channel -> effluent/ settling pond -> back to the stream. Broodstock ponds, a feed store, an office and laboratory, and fencing and bird netting are also labelled.\nComponents: (1) Water source and intake - trout need cold (about 10-18 °C), clean, oxygen-rich water in large volume, so a gravity intake from a snow-fed stream or spring is built with screens to keep out debris and wild fish. (2) Settling tank to remove silt. (3) Supply channel or pipes with valves to each unit. (4) Hatchery - incubation troughs or vertical incubators for eyed eggs and hatching, supplied with filtered water. (5) Nursery tanks for first-feeding fry and fingerlings. (6) Raceways - long, narrow concrete or earthen tanks with fast flow-through water for grow-out to table size. (7) Broodstock ponds. (8) Outlet and effluent treatment pond to settle wastes before water returns to the river. (9) Feed store, office/ lab, staff quarters, footbaths and disinfection points, and predator protection."),
    ("1. You are planning to farm trout.\nb) Discuss atleast five essential management considerations you would make to ensure successful and sustainable productivity in your trout farm.", 10,
     [("Water quality and quantity: temperature 10-18 °C, DO > 7 mg/L, adequate flow, monitoring", 2), ("Quality seed/ eyed eggs from certified sources; proper stocking density and grading", 2),
      ("Feeding management: high-protein formulated feed, feeding rate by size and temperature, avoid overfeeding, FCR records", 2), ("Health and biosecurity: disinfection, quarantine, regular checks, prompt diagnosis, treatment with approved drugs", 2),
      ("Environmental and business management: effluent treatment, prevent escapes, records, marketing/ harvest planning, trained staff", 2)],
     "1. Water management: keep a reliable flow of cold, clean water (best 10-18 °C, dissolved oxygen above about 7 mg/L), check temperature, oxygen, pH and ammonia daily, clean screens and settling tanks, and plan for low winter flows or floods. 2. Seed and stocking: buy disease-free eyed eggs or fingerlings from certified hatcheries (or keep good broodstock), stock at densities suited to water flow, and grade fish regularly so that sizes stay even and cannibalism and competition are reduced. 3. Feeding: use good-quality, high-protein (about 40-45%) extruded feed; feed by fish size and water temperature, several times a day for fry; avoid overfeeding which wastes money and pollutes water; record FCR and growth. 4. Health and biosecurity: footbaths and disinfection of equipment, quarantine of new fish, daily observation, removal of dead fish, prompt diagnosis with the help of veterinary/ fisheries staff, and only approved treatments; vaccination where available. 5. Environmental management: settle and treat effluent, prevent escapes of trout into rivers, follow environmental rules. 6. Business management: keep records, plan harvests to match market demand, maintain the cold chain, train staff and control costs."),
    ("2. Community Based Fisheries Management (CBFM) is a recent initiative in Bhutan. The Harachu Community Fisheries in Wangduephodrang is one such example of CBFM.\na) Explain the principle of CBFM? (5 marks)\nb) Discuss the benefits of CBFM. (5 marks)", 10,
     [("a) Principle: local community shares responsibility and rights with government (co-management) to manage a fishery - user rights over a defined area, community rules", 2.5),
      ("a) Participation in planning, decision-making, enforcement and monitoring; management plan; sustainable use and conservation; government gives legal backing and technical support", 2.5),
      ("b) Ecological benefits: sustainable harvest, conservation of fish and habitats, less illegal fishing", 2), ("b) Social and economic: secure livelihood and income, food, cultural traditions (e.g. smoked fish of Harachhu), ownership and lower enforcement cost, empowerment", 3)],
     "a) CBFM is based on the idea that the people who live near and depend on a fishery are best placed to look after it. The government gives a defined community the right to use and manage a fishing area, and the community shares responsibility for its management (co-management). The community forms a group with its own rules - who may fish, where, when, how much, with what gear, closed seasons and areas - set out in a management plan agreed with the government; members take part in planning, monitoring and enforcement, while the government gives legal recognition, technical help and oversight. The aim is sustainable use and conservation. In Bhutan, the Harachhu Captured Fisheries Management Group (formed in 2010, mainly Olep people of Rukha) is the first formal example.\nb) Benefits: sustainable harvest and conservation of fish stocks and habitats because the community has a stake in the future; less illegal and destructive fishing because members watch over the area; lower enforcement costs for government; secure food and income for poor rural households and preservation of cultural traditions such as Harachhu's smoked fish (Nye-Dotshem); fewer conflicts; better local knowledge in management; and empowerment and capacity building of the community."),
    ("3. Write a detailed account of freshwater aquaculture systems that prevail in Bhutan.", 10,
     [("Warm-water carp culture: composite/ polyculture of Indian and Chinese carps in earthen ponds in southern foothill dzongkhags; semi-intensive with manure and supplementary feed; seed from the national aquaculture centre", 4),
      ("Cold-water trout culture: rainbow and brown trout in raceways/ ponds in cold areas (e.g. Haa, Bumthang) using stream water; government and private farms", 3),
      ("Other systems: integrated fish farming (fish with livestock/ crops), rice-fish, backyard ponds; newer species - sturgeon; constraints (feed, seed, market, cold chain)", 3)],
     "Aquaculture in Bhutan is mainly small-scale freshwater pond culture, promoted by the Department of Livestock to raise domestic fish production and reduce imports. 1. Warm-water carp culture: the main system, in the southern foothills and lower valleys (e.g. Sarpang, Samtse, Chhukha, Samdrup Jongkhar, Dagana, Tsirang). Farmers practise composite (poly)culture of Indian major carps (rohu, catla, mrigal) and Chinese carps (silver, grass, common carp) in earthen ponds. It is mostly semi-intensive: ponds are limed and manured, and supplementary feed such as rice bran and mustard oil cake is given. Seed comes from the national warm-water aquaculture centre at Gelephu and regional centres. 2. Cold-water trout culture: rainbow and brown trout are reared in raceways and ponds fed by cold streams in higher areas (e.g. Haa and Bumthang), at government farms and an increasing number of private farms; it needs formulated high-protein feed. 3. Integrated and small-scale systems: fish ponds combined with poultry, pigs, ducks or vegetables, backyard ponds and some rice-fish culture. 4. New species: Siberian sturgeon at the Bhutan Sturgeon Farm (Harachhu) for caviar. Constraints include expensive (often imported) feed, limited seed, small markets and lack of cold chain and cultural reservations, while opportunities include import substitution and rural incomes."),
    ("4. Drying and smoking of fish are two common fish processing methods being practiced in Bhutan.\na) Explain in short, the principle of these two fish processing methods. (5 marks)\nb) Discuss the importance of fish processing technology. (5 marks)", 10,
     [("a) Drying: removing water (to below ~15-25%) by sun, air or mechanical driers lowers water activity so bacteria and enzymes cannot act", 2.5),
      ("a) Smoking: heat dries the fish and smoke deposits antimicrobial and antioxidant compounds (phenols, formaldehyde, acids); cold vs hot smoking; adds flavour/ colour", 2.5),
      ("b) Importance: prevents spoilage and post-harvest loss, extends shelf life, allows storage and transport to distant markets", 2),
      ("b) Adds value and income, food and nutrition security in lean seasons, new products, uses by-products, food safety/ quality standards and trade", 3)],
     "a) Drying: fish spoil because bacteria and the fish's own enzymes need water. Drying removes moisture - by sun and wind, or in solar or mechanical driers - until the water content is low (roughly 15-25%), lowering water activity so that microbes and enzymes cannot act; often combined with salting. Smoking: fish is exposed to smoke from burning wood. The heat partly dries (and in hot smoking cooks) the fish, while the smoke deposits phenols, aldehydes and acids that kill or slow bacteria and act as antioxidants, and gives colour and flavour. Cold smoking (below about 30 °C) mainly flavours and dries; hot smoking (about 70-80 °C) cooks the flesh. Harachhu's Nye-Dotshem is a traditional smoked snow trout.\nb) Importance of fish processing technology: fish is highly perishable, so processing prevents spoilage and reduces post-harvest losses; it extends shelf life and allows fish to be stored for lean seasons and transported to distant markets; it adds value and creates jobs and income; it supplies protein for food and nutrition security in remote areas; it diversifies products (fillets, dried, smoked, canned, frozen) to meet consumer demand; it makes use of by-products (fish meal, oil); and it ensures food safety and quality standards (hygiene, HACCP) needed for wider trade."),
])
c1[0]["issues"] = DRAW
Q += c1
Q += case("fish2020", 2, T, C2, items=[
    ("1. Environmental impacts in aquaculture may be a consequence of poor planning, inappropriate site selection and inappropriate management. Discuss all of the issues identified below in terms of the potential negative impacts they present to the environment and the management strategies that can be adopted to mitigate these issues.\na) Waste water effluent. (5 marks)\nb) Escapees. (5 marks)", 10,
     [("a) Impacts: nutrients (N, P), organic matter, solids, chemicals/ drugs -> eutrophication, oxygen depletion, algal blooms, harm to downstream users", 2.5),
      ("a) Mitigation: good feed management (low FCR, digestible feed), settling ponds, biofilters/ wetlands, IMTA, RAS, effluent standards and monitoring, site selection", 2.5),
      ("b) Impacts: competition, predation, interbreeding/ genetic dilution of wild stocks, disease transfer, establishment of invasive populations", 2.5),
      ("b) Mitigation: secure pond/ cage design and screens, maintenance, culture of native/ sterile (triploid, monosex) fish, contingency/ recapture plans, regulation", 2.5)],
     "a) Waste water effluent: farm effluent carries uneaten feed, faeces, dissolved nutrients (ammonia, nitrogen, phosphorus), suspended solids and residues of chemicals and drugs. Released untreated, it causes eutrophication and algal blooms, oxygen depletion, siltation of stream beds, toxicity to wild fish and invertebrates and conflicts with downstream water users. Mitigation: careful site selection and stocking within carrying capacity; good feed management (high-quality, digestible feed, no overfeeding, low FCR); settling ponds and filters to remove solids; constructed wetlands or plants to absorb nutrients; integrated multi-trophic aquaculture or recirculating systems; responsible chemical use; effluent standards and monitoring.\nb) Escapees: farmed fish escape through floods, broken nets or screens and careless handling. They can compete with wild fish for food and space, prey on them, interbreed and dilute the genetic fitness of wild stocks, spread diseases and parasites, and may establish invasive populations (e.g. exotic carps or trout in native rivers). Mitigation: secure pond and cage design (strong nets, screens on inlets and outlets, flood-proof embankments), regular inspection and maintenance, careful handling during transfers, farming native species or sterile (triploid) or monosex stock, escape reporting and recapture plans, and regulations on introductions."),
    ("1. Environmental impacts in aquaculture may be a consequence of poor planning, inappropriate site selection and inappropriate management. Discuss all of the issues identified below in terms of the potential negative impacts they present to the environment and the management strategies that can be adopted to mitigate these issues.\nc) Parasite transmission between wild and farmed organisms. (5 marks)\nd) Low-value wild fish as the protein source of manufactured diets. (5 marks)", 10,
     [("c) Impacts: high farm density amplifies parasites/ pathogens (e.g. sea lice, Gyrodactylus, whirling disease) which spill back to wild fish; introduction of exotic pathogens with stock movement", 2.5),
      ("c) Mitigation: health screening and quarantine, certified disease-free seed, lower densities, fallowing, treatment and monitoring, siting away from wild migration routes, biosecurity laws", 2.5),
      ("d) Impacts: fishmeal/ fish oil from wild 'trash' fish puts pressure on wild stocks, competes with human food for the poor, fish-in fish-out ratio, ecosystem effects", 2.5),
      ("d) Mitigation: alternative proteins (soybean, insect meal, algae, single-cell protein, by-products), better feed efficiency, farming low-trophic species (carps, tilapia), certified sustainable fishmeal", 2.5)],
     "c) Parasite transmission: farms hold many fish close together, so parasites and pathogens multiply and can spill over to wild fish living or migrating nearby (e.g. sea lice from salmon cages on wild salmon), while wild fish can also bring parasites into farms. Moving live fish between regions can introduce new pathogens (e.g. Gyrodactylus salaris, whirling disease). Mitigation: health certification and quarantine of stock, disease-free seed, moderate stocking density, good water quality, fallowing and single-year-class stocking, regular monitoring and prompt treatment with approved methods, locating farms away from wild fish spawning and migration routes, and national biosecurity rules.\nd) Low-value wild fish in feeds: many manufactured feeds use fishmeal and fish oil made from small pelagic or 'trash' fish. This puts pressure on wild stocks, removes food from the marine food web (seabirds, larger fish), may take cheap food fish away from poor people, and for carnivorous species more wild fish may go in than farmed fish comes out. Mitigation: replace fishmeal and fish oil with plant proteins (soybean, oil cakes), insect meal, algae, single-cell proteins and fish-processing by-products; improve feed efficiency; farm species low in the food chain such as carps and tilapia; and use fishmeal certified from sustainable fisheries."),
    ("2. Describe hatchery culture of Indian Major Carps, including the general protocols used for brood-stock conditioning, breeding and fish fry rearing.", 15,
     [("Broodstock conditioning: select healthy 2-3 year fish, separate brood ponds, moderate density, protein-rich feed (25-30%), good water quality, months before monsoon breeding", 4),
      ("Breeding: maturity signs, sex ratio, hormone (carp pituitary extract or Ovaprim/ Ovatide) doses and timing; spawning in hapas/ circular pools; ovulation in 6-8 h", 4),
      ("Incubation and hatching: hatching jars/ circular hatchery with water flow, hatching ~14-24 h at 26-30 °C; yolk absorption 2-3 days", 3),
      ("Fry rearing: nursery pond preparation (draining, liming, predator/ weed removal, manuring for plankton), stocking spawn, feeding (rice bran + oil cake), 15-20 days to fry; rearing to fingerlings", 4)],
     "Indian major carps (rohu, catla, mrigal) do not breed in still ponds, so seed is produced by induced breeding in hatcheries. 1. Broodstock conditioning: select healthy, well-shaped fish 2-3 years old (1-3 kg); keep species in separate brood ponds at moderate density (about 1,500-2,000 kg/ha); feed a protein-rich diet (rice bran and oil cake or pellets about 25-30% protein) at 1-2% body weight; keep good water quality, for several months before the monsoon breeding season. 2. Breeding: choose ripe females (soft, round belly, swollen reddish vent) and males (milt oozes on gentle pressure); usual ratio 1 female : 2 males by number. Inject carp pituitary extract (females two doses, e.g. 2-3 mg/kg then 5-8 mg/kg about 6 hours later; males one dose) or a single dose of a synthetic hormone such as Ovaprim/ Ovatide (about 0.3-0.5 ml/kg for females, less for males), intramuscularly near the dorsal fin. Release sets into breeding hapas or a circular spawning pool with a gentle water current; spawning occurs in about 6-8 hours, and eggs swell with water. 3. Incubation: collect fertilised eggs, estimate fertilisation rate, and incubate in hatching jars or circular hatchery tanks with steady upwelling water; at 26-30 °C hatching takes about 14-24 hours. The yolk-sac larvae ('spawn') absorb their yolk in about 2-3 days and then start feeding. 4. Fry rearing: prepare nursery ponds - drain or poison to remove predatory and weed fish, remove aquatic weeds and insects, lime, and fertilise with manure to raise plankton; stock spawn densely and feed finely powdered rice bran and oil cake; after about 15-20 days they become fry (about 20-25 mm). Fry are thinned and moved to rearing ponds at lower density to grow to fingerlings (about 100 mm) in 2-3 months for stocking grow-out ponds."),
    ("3. As a fishery officer, you are responsible for coordinating fish seed (fry/fingerling) distribution and transportation from fish seed center to fish farmers.\na) List two systems of live fish transport and explain their principle. (5 marks)\nb) Explain the factors that affect live fish transport. (10 marks)", 15,
     [("a) Open system: fish in open containers (handi, drums, tanks) with water exchange/ aeration, agitation for oxygen; short distances", 2.5),
      ("a) Closed system: sealed polythene bags filled 1/3 water and 2/3 pure oxygen, packed in cartons; long distances; fish rely on the oxygen inside", 2.5),
      ("b) Water quality: temperature (cool water lowers metabolism), dissolved oxygen, ammonia and CO2 build-up, pH", 3), ("b) Fish condition: species, size/ age, health; conditioning/ starving 24-48 h before transport", 3),
      ("b) Loading density and duration/ distance; handling stress and injury; use of anaesthetics, salt; acclimatisation on release", 4)],
     "a) (1) Open system: fish are carried in open containers - traditional earthen or aluminium pots (handis), drums, or tanks on trucks - and oxygen is supplied by splashing, changing the water, or aerators/ oxygen cylinders. Suitable for short trips and larger fish. (2) Closed system: fish are packed in sealed polythene bags filled about one-third with clean water and two-thirds with pure oxygen, tied tightly and placed in cartons or boxes (sometimes with ice). The oxygen above the water dissolves as needed; this is the common method for fry and fingerlings over long distances.\nb) Factors affecting live fish transport: (1) Temperature - higher temperature raises metabolism, oxygen demand and waste production; cool water (adding ice, travelling early morning or at night) reduces stress. (2) Dissolved oxygen - must stay high; depends on packing density and duration. (3) Accumulation of metabolic wastes - ammonia and carbon dioxide build up and lower pH; starving fish for 24-48 hours before packing reduces wastes, and buffers or zeolite may be used. (4) Packing density - too many fish per litre quickly uses up oxygen. (5) Duration and distance of the journey and the road conditions. (6) Species, size and condition - healthy, conditioned (hardened) fish survive better; some species are more sensitive. (7) Handling stress and injury during netting and packing; mild anaesthetics or salt (about 0.1-0.3%) can reduce stress. (8) Water quality at source and destination - fish must be acclimatised slowly (floating bags, mixing water) to avoid temperature or pH shock when released."),
])
PATTERN = STANDARD

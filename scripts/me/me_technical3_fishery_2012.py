"""ME Technical Paper III (Subject Specialisation Paper), Fishery Science, BCSE 2012 - real paper (scanned PDF sent by the
founder; read page by page, no text layer). Exam held 14 October 2012. ADDED to the 2023 pattern (ADDS_TO_PAPER = True).
Re-layout to the 2023 layout (30 MCQs x 1, 4 short answers x 5, two 50-mark cases, answer one):
- Part II printed 3 questions (Q1 define any three of four terms, 2 x 3 = 6; Q2 short notes on any THREE of six, 3 x 3 = 9;
  Q3, 5 marks). Made into 4 x 5: S1 = Q1 with all four terms asked (1.25 marks each, 5 marks); Q2's six notes are all kept
  and asked (no choice), split into S2 (propagation of common carp, Chinese major carps, Indian major carps: 2 + 1.5 + 1.5)
  and S3 (propagation of mahseer, transportation of fish, impacts of hydropower dams: 2 + 1.5 + 1.5); S4 = Q3 (5 marks).
- Case 1 (printed marks 5+5+5+15+5+15 = 50) kept as printed, grouped into 5 items: (i)+(ii) 10, (iii) 5, (iv) 15, (v) 5,
  (vi) 15. The Poisson table is the cropped figure; the feeding chart is kept as text. Case 1 (i) does not say how long the
  second visit lasted: the model answer assumes the same 5 hours ('a similar sampling').
- Case 2 printed Question 1 (a 10, b 5, c 5), Question 2 (a 10, b 5, c 5) and Question 3 (a 5, b 5). Question 2(b) and
  Question 3 are repeats (below) and are left out, leaving 35 real marks, re-marked to 50: 1(a) 14, 1(b) 7, 1(c) 7,
  2(a) 15, 2(c) 7. The species table is kept as text.
Text kept as printed: 'Myxosoma cerebralis' (now Myxobolus cerebralis), 'Ichthyoptherius', 'Glatial Acetic Acid',
'later side' (lateral side) in MCQ 23, 'Hydropower dams does not cause', 'carbon di oxide', 'Forest Conservation Rules'.
Replaced by new MCQs (marked new): 6 (Schedule I of the Forest and Nature Conservation Rules lists the golden mahseer
Tor putitora, which is not among the options; none of the printed options could be confirmed as Schedule I - no clearly
correct option), 7 (the number of fingerlings per litre depends on their size, temperature and transport time - no single
correct option), 13 ('finning' is not a standard term and could be read as a sign of illness (fins at the surface,
clamped fins) - unclear key), 20 (the minimum growth temperature depends on the species (trout vs carp) - no single answer).
Repeats left out (already in a newer Fishery paper): MCQ 22 (Tor putitora = Golden Mahseer; 2023 MCQ 16 asks the same fact
the other way round); Case 2 Question 2(b) (management techniques for a good yield of trout = 2020 Case I 1(b)); Case 2
Question 3 (core mandates and functions of the National Centre for Aquaculture and the National Centre for Lake and
Riverine Fisheries = 2023 Case II 3, also 2019 Case II 4). MCQ 22 is replaced by a new MCQ; the case parts are left out.
The 2020 repeat is matched on a part of its text that avoids the printed typo 'atleast'.
Kept although close to a newer question: MCQ 14 (agent of whirling disease, Myxosoma cerebralis) - 2020 MCQ 16 asks only
whether it is a parasite/virus/bacterium/fungus (different answer); MCQ 16 (hypophysation hormone comes from the
pituitary) - 2019/2023 ask the name of the technique (different answer); S3 b (short note on transportation of fish) -
2019 asks the factors affecting live transport in a full question (different scope).
Answer keys and model answers were written by Claude: a fisheries expert must check them before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1"
GROUP_TAG = "fish2012"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "fishery"
ADDS_TO_PAPER = True  # 2023 is the latest Fishery paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Fishery Science"
PATTERN = STANDARD
DRAW = ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."]
UNCERTAIN = []
REPEATS = [
    ("What is the scientific name of Golden Mahseer?", "2023", "2012 MCQ 22"),
    ("five essential management considerations you would make to ensure successful", "2020", "2012 Case 2 Question 2(b)"),
    ("List out the core functions of the following agencies in Bhutan", "2023", "2012 Case 2 Question 3"),
]

MCQ = r"""[
{"n": 1, "stem": "Carps fall under the family:", "opts": ["Clupeidae", "Cyprinidae", "Centrarchidae", "Cottidae"]},
{"n": 2, "stem": "Trouts fall under the family:", "opts": ["Esocidae", "Sciaenidae", "Anguillidae", "Salmonidae"]},
{"n": 3, "stem": "Schizothorax sp. commonly known as Snow Trout fall under the family:", "opts": ["Cichlidae", "Cyprinidae", "Odacidae", "Salmonidae"]},
{"n": 4, "stem": "Large amounts of mucus in a diseased fish is a sign of:", "opts": ["Bacterial infection", "Viral infection", "Parasitic infection", "Temperature stress"]},
{"n": 5, "stem": "Indian major carps usually spawn in:", "opts": ["Mid river where the water current is strongest", "Self-created nests", "Inundated areas adjoining river banks", "Winter when water level is lowest"]},
{"n": 6, "stem": "A totally protected fish species listed in Schedule - I of Forest Conservation Rules of Bhutan 2006 is:", "opts": ["Schizothorax progastus", "Anguilla bengalensis", "Tor tor", "Neolissochilus hexagonolepis"]},
{"n": 7, "stem": "During transport of fish, 10,000 fingerlings can be transported in:", "opts": ["20 Liters of water", "50 Liters of water", "60 Liters of water", "100 Liters of water"]},
{"n": 8, "stem": "Amongst different climatic regions the maximum number of fish species occur in:", "opts": ["Sub tropical regions", "Tropical regions", "Montane regions", "Temperate regions"]},
{"n": 9, "stem": "Based on water depth zonations, the maximum number of fish species occur in the Epipelagic zone due to:", "opts": ["High productivity", "Low water current", "High water current", "Low water temperature"]},
{"n": 10, "stem": "Which of the following does not comply with anesthetics requirement of fish?", "opts": ["Should induce anesthesia rapidly with minimum hyperactivity or stress", "Should be able to maintain the animal in the chosen state", "Should be able to maintain the body temperature at a constant state", "Should be effective at low doses; toxic dose should greatly exceed the effective dose"]},
{"n": 11, "stem": "Rate of effectiveness of anesthesia in fish is not related to:", "opts": ["Gill area to body weight ratio", "Metabolic rates", "Fat solubility", "Turbidity"]},
{"n": 12, "stem": "Which of the following is a non-chemical method of inducing anesthesia in fish?", "opts": ["Quinaldine", "Electro-anesthesia", "Clove Oil", "Carbon dioxide"]},
{"n": 13, "stem": "Which of the following is not a behavioral sign of illness in fish?", "opts": ["Flashing", "Whirling", "Finning", "Darting"]},
{"n": 14, "stem": "Which of the following is the causative agent of \"whirling disease\"?", "opts": ["Argulus sp.", "Ichthyoptherius multifilis", "Myxosoma cerebralis", "Vibrio anguillarum"]},
{"n": 15, "stem": "Which of the following is the causative agent of \"channel catfish virus\"?", "opts": ["Herpesvirus", "Rhabdovirus", "Ether stable virus", "Blood cell virus"]},
{"n": 16, "stem": "Hormone for hypophysation of fish for breeding is prepared from:", "opts": ["Thymus gland", "Ovaries", "Testes", "Pituitary gland"]},
{"n": 17, "stem": "Which of the following is an injection site for hormone during hypophysation?", "opts": ["In the muscle below dorsal fin", "Inside the gills", "In the dorsal fin", "In the pectoral fin"]},
{"n": 18, "stem": "The scientific name for Common Carp is:", "opts": ["Aristichthys nobilis", "Hypophthalmichthys molitrix", "Cyprinus carpio", "Ctenopharyngodon idella"]},
{"n": 19, "stem": "Which of the following is not a fish processing technology?", "opts": ["Drying", "Freezing", "Brining", "De-scaling"]},
{"n": 20, "stem": "Minimum temperature for fish growth below which growth is suppressed is:", "opts": ["8°C", "10°C", "15°C", "20°C"]},
{"n": 21, "stem": "Hydropower dams does not cause one of the following:", "opts": ["River fragmentation", "Block fish migration", "Increase pollution", "Affect fish growth"]},
{"n": 22, "stem": "Tor putitora is commonly known as:", "opts": ["Snow Trout", "Katle", "Golden Mahseer", "Himalayan Trout"]},
{"n": 23, "stem": "Which fish display prominent iridescent reflecting rose-colored band on the later side during breeding season?", "opts": ["Catla catla", "Labeo rohita", "Oncorhynchus mykiss", "Aristichthys nobilis"]},
{"n": 24, "stem": "Which reagent is administered to check for egg fertility in artificial fertilization of trout after 24 hours?", "opts": ["Sulfadimethoxine", "Benzalkonium", "Chloramine-T", "Glatial Acetic Acid"]},
{"n": 25, "stem": "Which of the following is not a symptom of Bacterial Gill Disease?", "opts": ["Fish swim near the surface", "Fish have distended opercles", "Gills appear inflamed", "Fish swims in circles"]},
{"n": 26, "stem": "Which of the following is not a passive capture gear for fishing?", "opts": ["Trap nets", "Gill nets", "Cast nets", "Trammel nets"]},
{"n": 27, "stem": "Which of the following is not an active fishing gear?", "opts": ["Seines", "Dredges", "Electrofishing gear", "Minnow trap"]},
{"n": 28, "stem": "Which of the following does not involve lethal sampling of fish to collect data for monitoring purposes?", "opts": ["Liver weight", "Gonad weight", "Scale samples", "Tissue samples"]},
{"n": 29, "stem": "Allowable growth rate in fish is not determined by:", "opts": ["Genetic makeup", "Water temperature", "Feed quality", "Feed quantity"]},
{"n": 30, "stem": "Which of the following is not an effect of increasing feed?", "opts": ["Increased ammonia", "Increased carbon di oxide", "Increased dissolved oxygen", "Increased nitrate"]}
]"""
FIX = {}
KEY = {
    1: ("b", "Carps (common carp, rohu, catla, silver and grass carp, mahseer) belong to the family Cyprinidae, the largest freshwater fish family."),
    2: ("d", "Trout, salmon and char belong to the family Salmonidae (adipose fin, cold, well-oxygenated water)."),
    3: ("b", "Snow trouts (Schizothorax) are cyprinids, not true trouts; the name comes from their trout-like shape and cold-water habitat."),
    4: ("c", "Excess mucus (a greyish-blue film) is the typical response of the skin and gills to external parasites such as Ichthyobodo, Trichodina, Chilodonella and gill flukes."),
    5: ("c", "Indian major carps spawn during the monsoon in shallow, newly flooded areas next to rivers (bundh-like conditions); they do not build nests."),
    8: ("b", "Fish species richness is highest in the tropics (e.g. the Amazon, Congo and Mekong basins), with warm temperatures and diverse habitats."),
    9: ("a", "The epipelagic (sunlit, 0-200 m) zone has photosynthesis and the highest primary productivity, so it supports the most species."),
    10: ("c", "Fish are poikilotherms: their body temperature follows the water, so maintaining body temperature is not a requirement of a fish anaesthetic."),
    11: ("d", "Uptake of an anaesthetic depends on the fish (gill area per body weight, metabolic rate, fat content) and the drug (fat solubility); turbidity has no direct effect."),
    12: ("b", "Electro-anaesthesia uses an electric current; quinaldine, clove oil (eugenol) and carbon dioxide are chemicals."),
    14: ("c", "Whirling disease of salmonids is caused by the myxozoan parasite Myxosoma (now Myxobolus) cerebralis, which damages cartilage and causes tail-chasing and black tail."),
    15: ("a", "Channel catfish virus disease is caused by Ictalurid herpesvirus 1, a herpesvirus that kills young channel catfish in warm water."),
    16: ("d", "Hypophysation uses pituitary gland extract (gonadotropins) from donor fish to induce ovulation and spawning."),
    17: ("a", "The usual site is intramuscular, in the dorsal muscle just below the dorsal fin (above the lateral line); intraperitoneal injection is given at the base of the pectoral fin."),
    18: ("c", "Common carp is Cyprinus carpio; Aristichthys nobilis is bighead, Hypophthalmichthys molitrix silver carp and Ctenopharyngodon idella grass carp."),
    19: ("d", "De-scaling is a cleaning/ dressing step before processing; drying, freezing and brining are processing (preservation) technologies."),
    21: ("c", "Dams fragment rivers, block migration and change flow and temperature, which affects growth; they do not by themselves add pollutants."),
    23: ("c", "Rainbow trout (Oncorhynchus mykiss) have a pink to red iridescent lateral band, brightest in spawning males."),
    24: ("d", "A dilute (about 10%) acetic acid clearing solution makes the egg shell and yolk clear so the developing blastodisc of fertile eggs can be seen."),
    25: ("d", "Bacterial gill disease causes fish to swim at the surface or in the water inlet, with flared (distended) opercula and swollen, inflamed gills; circling is not a sign."),
    26: ("c", "A cast net is actively thrown over the fish (an active, falling gear); trap, gill and trammel nets are set and fish swim into them (passive)."),
    27: ("d", "A minnow trap is a passive gear; seines, dredges and electrofishing gear are actively operated."),
    28: ("c", "Scales can be taken from a live fish (for age and growth) without killing it; liver, gonad and tissue weights need the fish to be killed."),
    29: ("a", "Genetic makeup sets the growth rate potential; the allowable (actual) growth rate is limited by temperature, oxygen, and feed quality and quantity."),
    30: ("c", "More feed means more waste and respiration, so ammonia, carbon dioxide and nitrate rise and dissolved oxygen falls."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The FAO Code of Conduct for Responsible Fisheries, a voluntary guide for sustainable fisheries and aquaculture, was adopted in:",
            ["1995", "1982", "2002", "2015"], "a",
            "The Code was adopted by the FAO Conference in October 1995; it covers fisheries management, fishing operations, aquaculture, post-harvest practice and trade.",
            issues=["Source: FAO, Code of Conduct for Responsible Fisheries (1995) https://www.fao.org/3/v9878e/v9878e00.htm"]),
    new_mcq(2, T, "In closed-system transport of fish seed in polythene bags, the bag is usually filled with:",
            ["About one-third water and two-thirds oxygen", "Water only, filled to the top", "About two-thirds water and one-third air", "Oxygen only, with the fish kept moist"], "a",
            "Bags are filled about one-third with water and the rest with pure oxygen, then sealed; the large oxygen volume keeps fish alive for many hours."),
    new_mcq(3, T, "White, cotton-wool like growth on the skin of injured fish and on dead eggs in a hatchery is typical of infection by:",
            ["Saprolegnia", "Argulus", "Aeromonas hydrophila", "Lernaea"], "a",
            "Saprolegnia is a water mould (oomycete) that grows as white or grey cottony tufts on wounds and on dead or unfertilised eggs."),
    new_mcq(4, T, "The most suitable water temperature range for good growth of rainbow trout is about:",
            ["10-18 °C", "20-28 °C", "28-34 °C", "0-4 °C"], "a",
            "Rainbow trout is a cold-water fish growing best at about 10-18 °C (optimum near 15 °C); above about 21 °C it is stressed.",
            issues=["Source: FAO Cultured Aquatic Species Information Programme, Oncorhynchus mykiss https://www.fao.org/fishery/en/culturedspecies/oncorhynchus_mykiss"]),
    new_mcq(5, T, "Which of the following carps is mainly a filter feeder on phytoplankton in a polyculture pond?",
            ["Silver carp", "Grass carp", "Common carp", "Mrigal"], "a",
            "Silver carp feeds on phytoplankton in the surface waters; grass carp eats aquatic plants, common carp and mrigal feed on the bottom."),
    saq(1, T, "Define the following terms:\n(i) Passive Fishing Gears\n(ii) Active Fishing Gears\n(iii) Anesthetics\n(iv) Hypophysation",
        [("Passive fishing gears: stationary gears that the fish move into themselves (gill nets, trammel nets, traps, fyke nets, hooks and lines set out); examples", 1.25),
         ("Active fishing gears: gears that are moved to chase or surround the fish (seines, trawls, cast nets, dredges, electrofishing); examples", 1.25),
         ("Anesthetics: chemical or physical agents that cause reversible loss of sensation/ mobility, used to handle, transport, mark or spawn fish with less stress (MS-222, clove oil, benzocaine, CO2)", 1.25),
         ("Hypophysation: induced breeding by injecting pituitary gland extract (or synthetic hormones) into mature brood fish to cause ovulation/ spermiation and spawning", 1.25)],
        "(i) Passive fishing gears are gears that stay in one place while the fish move to them and get caught by entangling, gilling or entering a trap; the fisher does not chase the fish. Examples are gill nets, trammel nets, fyke and trap nets, pots, and set long lines. They are cheap and selective by mesh size but depend on fish movement. "
        "(ii) Active fishing gears are gears that are moved by the fisher or a vessel to chase, surround or scoop up the fish. Examples are seine nets (drag and purse seines), trawls, dredges, cast nets and electrofishing gear. They catch fish whether or not the fish are moving. "
        "(iii) Anesthetics are chemical or physical agents that produce a reversible loss of sensation, reflexes and movement in fish. They are used to reduce stress and injury during handling, weighing, tagging, stripping in hatcheries, surgery and transport. Common examples are MS-222 (tricaine methanesulfonate), benzocaine, clove oil (eugenol), 2-phenoxyethanol, carbon dioxide, and physical methods such as cooling and electro-anaesthesia. "
        "(iv) Hypophysation is the technique of inducing fish to breed in captivity by injecting extract of the pituitary gland (hypophysis) from donor fish, or synthetic hormones such as Ovaprim, into ripe brood fish. The gonadotropins cause final maturation, ovulation and spermiation, so eggs and milt can be released naturally or stripped. It is widely used for Indian and Chinese carps, which do not spawn in ponds."),
    saq(2, T, "Write short notes on the following:\na) Propagation of Common Carp (2 marks)\nb) Propagation of Chinese Major Carps (1.5 marks)\nc) Propagation of Indian Major Carps (1.5 marks)",
        [("a) Breeds naturally in ponds; brood fish selected and sexes separated; spawning in small spawning (Dubisch/ Hofer) ponds or tanks with kakabans/ aquatic weeds as egg substrate, temperature above about 18 °C; adhesive eggs hatch in 2-3 days", 1),
         ("a) Ratio of about 1 female : 2 males; can also be induced with pituitary/ Ovaprim and stripped (eggs made non-sticky with clay/ milk/ tannin) and hatched in jars; spawn/ fry moved to nursery ponds", 1),
         ("b) Silver, bighead and grass carp do not spawn in ponds (need river current); induced breeding: conditioned brood fish injected with pituitary extract/ HCG/ Ovaprim in two doses", 0.75),
         ("b) Stripping and dry fertilisation, or spawning in circular tanks; semi-buoyant eggs hatched in flowing water (Chinese hatchery, jars) in about 24-36 h", 0.75),
         ("c) Catla, rohu and mrigal mature in ponds but do not spawn there; bred in monsoon (June-August) by hypophysation/ Ovaprim (female two doses, male one)", 0.75),
         ("c) Spawning in breeding hapa or circular tank; non-adhesive eggs hatched in hapa/ circular hatchery in 15-20 h; spawn reared in nursery ponds", 0.75)],
        "a) Common carp (Cyprinus carpio) is the easiest carp to breed because it spawns naturally in still water. Healthy brood fish (1-3 kg, 2+ years) are selected in spring, males and females kept apart, then released (about 1 female to 2 males) into a small, clean spawning pond (Dubisch or Hofer pond) or a cemented tank containing egg-laying substrates such as kakabans, aquatic weeds or nylon mats, when the water is above about 18-20 °C. The sticky eggs attach to the substrate and hatch in about 2-3 days; the substrate with eggs can be moved to hatching tanks to protect eggs from being eaten. In hatcheries, common carp can also be induced with pituitary extract or Ovaprim and stripped, the adhesiveness removed with clay suspension or tannin, and the eggs hatched in Zuger jars. The hatchlings start feeding after 3-4 days and are moved to nursery ponds.\n\n"
        "b) The Chinese major carps (silver carp, bighead carp and grass carp) mature in ponds but do not spawn there because they need flowing river water. They are propagated by induced breeding: well-conditioned brood fish are selected by the soft, swollen belly of females and oozing milt of males, then injected with carp pituitary extract, HCG or synthetic hormone (Ovaprim/ LHRH analogue), usually a small priming dose and a resolving dose 6 hours apart. They spawn in circular breeding tanks with water current or are stripped. The semi-buoyant eggs swell greatly and are hatched in flowing water (circular Chinese hatcheries or jars) in about 24-36 hours at 22-26 °C.\n\n"
        "c) The Indian major carps (catla, rohu and mrigal) also mature in ponds but do not spawn there; in nature they spawn in the monsoon in flooded river margins. In hatcheries they are bred during the monsoon (about June to August) by hypophysation or Ovaprim: females get two doses and males one. Injected fish are put in breeding hapas or circular cement tanks with a water shower, where they spawn within 6-8 hours. The non-adhesive eggs are collected and hatched in hatching hapas, jars or circular hatcheries in about 15-20 hours. After yolk absorption (about 3 days) the spawn are stocked in prepared nursery ponds."),
    saq(3, T, "Write short notes on the following:\na) Propagation of Mahseer (2 marks)\nb) Transportation of fish (1.5 marks)\nc) Impacts of hydropower dams (1.5 marks)",
        [("a) Mahseer (Tor putitora, Neolissochilus) breed naturally in clear, cool, gravel-bed streams in monsoon/ post-monsoon; low fecundity, large yellow eggs, slow growth - hence threatened", 1),
         ("a) Hatchery propagation: wild/ farm brood fish stripped (dry method), with or without hormone; eggs incubated in trays/ troughs in flowing, cool, clean water (hatch in about 3-4 days); fry reared and used for ranching/ restocking", 1),
         ("b) Open system (containers, tanks with aeration) and closed system (sealed polythene bags with water and oxygen); conditioning/ starving before transport", 0.75),
         ("b) Factors: low temperature, density, oxygen, transport time, anaesthetics/ salt, careful acclimatisation (temperature and water) at release", 0.75),
         ("c) Block migration and fragment habitat, change flow regime and sediment, flooding of spawning grounds, temperature and oxygen changes downstream", 0.75),
         ("c) Mitigation: fish passes/ ladders, environmental flows, hatchery restocking, impact assessment and monitoring", 0.75)],
        "a) Mahseers (golden mahseer Tor putitora, chocolate mahseer Neolissochilus hexagonolepis) are migratory game fish that spawn in clear, cool, fast streams with gravel and pebble beds, mainly in the monsoon and post-monsoon. They have low fecundity, large yolky eggs and slow growth, and their stocks have declined through overfishing, dams and habitat loss, so propagation is used for conservation. Ripe brood fish are caught from the wild or raised in ponds; eggs are stripped by gentle pressure on the belly (hormone may be used to synchronise ovulation) and fertilised by the dry method. The eggs are incubated in hatching trays or troughs with a steady flow of cool, well-oxygenated, silt-free water and hatch in about 3-4 days. The larvae live on the yolk for several days, then fry are fed and reared in nursery tanks before release for river ranching or stocking.\n\n"
        "b) Fish seed and brood fish are moved live either in open systems (cans, drums, tanks in trucks with aeration or oxygen) or in closed systems (sealed polythene bags filled with about one-third water and two-thirds oxygen, packed in boxes). Fish are starved for a day before, handled gently, and transported cool and at the right density; salt or a light anaesthetic reduces stress. On arrival they are acclimatised slowly to the new water temperature and quality before release.\n\n"
        "c) Hydropower dams block upstream and downstream migration (for example of mahseer and snow trout), fragment rivers into isolated stretches, flood spawning grounds, change the natural flow, sediment, temperature and oxygen downstream, and cause mortality in turbines and dewatered reaches. Mitigation includes fish ladders or passes, release of environmental flows, protecting tributaries, hatchery restocking, and environmental impact assessment and long-term monitoring."),
    saq(4, T, "If you were a program manager of National Centre for Aquaculture-Gelephu, Sarpang, what would be your priorities and strategies for development of aquaculture in Bhutan to increase domestic fish production? (5 marks)",
        [("Priority on quality seed: strengthen hatchery production and timely, adequate supply of fingerlings and quality brood stock", 1),
         ("Affordable feed: promote local feed production/ farm-made feeds and feed mills", 1),
         ("Farmer support: training, extension, demonstration farms, credit/ subsidy for pond construction, farmer groups/ cooperatives", 1),
         ("Research and technology: suitable species and polyculture/ integrated farming for warm and cold areas, disease management and biosecurity", 1),
         ("Market and policy: marketing chain, cold storage, fish product quality, reduce imports, monitoring and planning (data on ponds and production)", 1)],
        "Bhutan produces far less fish than it consumes and imports most of it, so the main aim would be to raise domestic production in a sustainable way. My priorities and strategies would be: (1) Seed: increase and improve hatchery production of carp fingerlings (common, grass, silver carp and Indian major carps), maintain good brood stock, and distribute healthy seed on time to farmers in all dzongkhags, with satellite nurseries closer to farmers. (2) Feed: since imported feed is costly, promote local feed production and farm-made feeds using local by-products, and support small feed mills. (3) Farmer support and extension: train farmers and extension staff, set up demonstration ponds, give technical help and credit or subsidies for pond construction, and form farmer groups and cooperatives for inputs and marketing. (4) Technology and research: promote polyculture and integrated fish farming (with poultry, pigs, rice), suitable species for each climatic zone, and fish health, biosecurity and water quality management. (5) Marketing and policy: link farmers to markets, improve post-harvest handling and cold chain, keep a database of ponds and production, and work with the Department of Livestock and other agencies so that aquaculture is in national food self-sufficiency plans while protecting native fish and the environment."),
]
C1 = """CASE 1
You are estimating population of fish in a farmers' pond to collect data for fish production. You spent approximately 5 hours angling in the pond. In the initial visit, marked and released 20 fish. After 10 days, you went back to conduct a similar sampling and caught 15 fish among which 8 had their fins clipped.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure."""
FEED = """Feeding chart (all values are in percent of body weight to be fed each day; temperature in degrees Celsius):
Nos. of Fish/KG | 3-5 °C | 5-7 °C | 7-9 °C | 9-10 °C | 11-12 °C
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
Q += case("fish2012", 1, T, C1, image="/papers/me/tech3-fish-2012-poisson-table.png", items=[
    ("(i) Calculate the catch per unit effort for first and second visits? (5 marks)\n(ii) Using the given formula calculate the population of fish in the pond. (5 marks)", 10,
     [("(i) CPUE = catch / effort; first visit 20 fish / 5 h = 4 fish per hour (angler-hour)", 2.5),
      ("(i) Second visit (same 5 h effort) 15 fish / 5 h = 3 fish per hour; fall in CPUE suggests a small population/ some depletion or learned avoidance", 2.5),
      ("(ii) M = 20, C = 15, R = 8 correctly identified", 2),
      ("(ii) N = (21 × 16)/(8 + 1) = 336/9 = 37.3, about 37 fish", 3)],
     "(i) Catch per unit effort (CPUE) is the catch divided by the fishing effort, here angling hours. First visit: 20 fish caught in about 5 hours, so CPUE = 20/5 = 4 fish per hour. Second visit: the sampling was 'similar', so the effort is taken as 5 hours again: CPUE = 15/5 = 3 fish per hour. CPUE is an index of relative abundance; the drop from 4 to 3 fish per hour suggests a small population, some removal, or fish that had become hook-shy after the first capture.\n\n"
     "(ii) Using the Chapman (modified Petersen) formula: M = 20 fish marked and released, C = 15 fish caught in the second sample, R = 8 recaptures (fins clipped). N = (M + 1)(C + 1)/(R + 1) = (20 + 1)(15 + 1)/(8 + 1) = 21 × 16/9 = 336/9 = 37.3. The pond holds about 37 fish (assuming no mortality, recruitment, migration or tag loss between visits, and equal catchability of marked and unmarked fish)."),
    ("(iii) Using the formula above and Poisson distribution tables below, find the upper and lower limit of estimated fish in the pond.", 5,
     [("For R = 8, read the Poisson 95% limits: lower 3.4, upper 15.8", 2),
      ("Lower limit of N uses the upper R value: 336/(15.8 + 1) = 336/16.8 = 20 fish", 1.5),
      ("Upper limit of N uses the lower R value: 336/(3.4 + 1) = 336/4.4 = 76 fish; so N is between about 20 and 76 (estimate 37)", 1.5)],
     "Because R is small, the confidence limits come from the Poisson table: for R = 8 the lower limit is 3.4 and the upper limit 15.8. These values replace R in the formula. The larger R gives the smaller population: lower limit of N = (21 × 16)/(15.8 + 1) = 336/16.8 = 20 fish. The smaller R gives the larger population: upper limit of N = 336/(3.4 + 1) = 336/4.4 = 76.4, about 76 fish. So the pond population is estimated at 37 fish, with 95% confidence limits of about 20 to 76 fish. (In practice at least 27 different fish were seen - 20 marked plus 7 unmarked in the second catch - so the true lower bound is 27.)"),
    ("(iv) Calculate and suggest a daily feeding program to the farmer based on the following assumptions: (15 marks)\n(a) The pond water temperature is 11°C.\n(b) The average weight of each fish is 150 grams.\n(c) Use the answer in (ii) as the number of fishes.\n(d) Feeding Chart as below:\n" + FEED, 15,
     [("Total biomass = 37 fish × 150 g = 5,550 g = 5.55 kg", 3),
      ("Fish per kg = 1000/150 ≈ 6.7, so use the row for 7 fish/kg", 3),
      ("At 11 °C use the 11-12 °C column: feeding rate 1.4% of body weight per day", 3),
      ("Daily feed = 5.55 kg × 1.4/100 = 0.078 kg ≈ 78 g per day", 3),
      ("Feeding programme: split into 2-3 meals (e.g. 3 × 26 g) at fixed times and places, suitable pellet size, watch feeding response, recalculate every 2 weeks as fish grow, reduce when temperature falls/ oxygen low", 3)],
     "Step 1 - biomass: number of fish from (ii) = 37; average weight = 150 g. Total biomass = 37 × 150 = 5,550 g = 5.55 kg.\n"
     "Step 2 - size class: fish per kg = 1000/150 = 6.7 fish/kg, so the nearest row in the chart is 7 fish/kg.\n"
     "Step 3 - feeding rate: the water is 11 °C, which falls in the 11-12 °C column. For 7 fish/kg at 11-12 °C the chart gives 1.4% of body weight per day.\n"
     "Step 4 - daily ration: 5.55 kg × 1.4/100 = 0.0777 kg, about 78 g of feed per day.\n"
     "Step 5 - programme for the farmer: give about 78 g of good-quality pelleted feed (pellet size suited to 150 g fish) every day, divided into 2-3 meals, for example 26 g in the morning, 26 g at midday and 26 g in the afternoon, always at the same place and time, spreading it so all fish can eat. Watch the fish while feeding and reduce the ration if feed is left uneaten; do not feed when the water is very cold, when fish are stressed or oxygen is low. Weigh a sample of fish every 2 weeks and recalculate the ration from the new average weight and temperature (as fish grow, the percentage falls but the total amount rises). Keep a feeding record to work out the feed conversion ratio."),
    ("(v) What is the calculated earning if the farmer was to sell all the fish at 800 grams considering that the farm gate price of fish is Nu. 100 per KG:", 5,
     [("Total harvest weight = 37 fish × 0.8 kg = 29.6 kg", 2.5),
      ("Earning = 29.6 kg × Nu. 100 = Nu. 2,960 (assuming all fish survive and are sold)", 2.5)],
     "Number of fish = 37 (from ii). If every fish reaches 800 g, total harvest = 37 × 0.8 kg = 29.6 kg. At a farm gate price of Nu. 100 per kg, the earning = 29.6 × 100 = Nu. 2,960. This is the gross earning, assuming 100% survival; any mortality, and the cost of feed and seed, would reduce the farmer's net income."),
    ("(vi) Discuss the types of feeding techniques in aquaculture systems; carp culture, trout culture and multi trophic aquaculture systems.", 15,
     [("General techniques: hand/ broadcast feeding, feeding trays/ baskets, bag feeding, demand feeders, automatic/ timer feeders; feeding rate, frequency and FCR", 3),
      ("Carp culture: semi-intensive - pond fertilisation for natural food (plankton) plus supplementary feed (rice bran + oil cake, 2-3% body weight) given as dough balls, in bags with holes or on trays; grass and vegetation for grass carp", 4),
      ("Trout culture: intensive - complete high-protein (40-50%) extruded pellets, by hand or demand/ automatic feeders several times a day, ration from temperature-size feeding charts", 4),
      ("Multi-trophic (IMTA/ integrated) systems: fed species given feed, while extractive species use wastes - filter feeders (silver carp, mussels), detritivores (mrigal, common carp), plants/ seaweeds; integration with livestock/ rice where manure feeds plankton", 4)],
     "Feeding techniques in aquaculture include hand feeding (broadcasting feed over the water, which lets the farmer watch the fish), feeding trays or baskets placed at fixed points (to check consumption), bag feeding (perforated bags of dough hung in the pond), demand feeders (pendulum feeders the fish trigger themselves) and automatic or timer feeders that deliver set amounts. Good feeding uses the right ration (percentage of body weight from temperature and size), frequency, pellet size and records of feed conversion ratio.\n\n"
     "Carp culture is mostly semi-intensive. The pond is limed and fertilised (cow dung, poultry manure, urea, single super phosphate) to produce plankton as natural food. Supplementary feed - traditionally rice bran and mustard or groundnut oil cake (1:1), now also pellets - is given at about 2-5% of body weight daily, as moist dough balls on trays, in perforated bags hung from poles, or broadcast. Grass carp are fed cut grass, aquatic weeds and vegetable leaves on a floating frame. In polyculture each species uses a different food niche: silver carp (phytoplankton), catla and bighead (zooplankton), rohu (column), mrigal and common carp (bottom detritus).\n\n"
     "Trout culture is intensive in raceways or tanks with flowing water, and there is almost no natural food, so fish need complete, nutritionally balanced, high-protein (about 40-50%), high-energy extruded pellets. The daily ration is taken from feeding charts based on water temperature and fish size; fry are fed many times a day and larger fish 2-4 times, by hand or with demand or automatic feeders. Overfeeding is avoided because uneaten feed pollutes the water and lowers oxygen.\n\n"
     "Integrated multi-trophic aquaculture (IMTA) combines fed species (fish given feed) with extractive species that use their wastes: filter feeders such as silver carp or mussels take up particles and plankton, detritus feeders such as mrigal, common carp or sea cucumbers use settled waste, and plants or seaweeds take up dissolved nutrients. In freshwater integrated farming, livestock (pigs, ducks, poultry) or rice fields provide manure that fertilises the pond and food for fish. Feeding therefore targets only the fed species, while the other species recycle the nutrients, reducing feed cost and pollution."),
])
C2 = """CASE 2
Question 1
You are a Geog extension officer promoting a commercial farm with polyculture system of carp culture. Assume that the stocking density is 5 fish per meter sq. in a subtropical climate. The commercial farmer has a land with adequate water supply that can accommodate 50 x 20 meter pond.
Species composition (percentage) with the lead species, and expected growth in 6 months:
Species | Grass Carp as lead | Common Carp as lead | Silver Carp as lead | Expected growth in 6 months (grams)
Grass Carp | 35% | 25% | 20% | 1000
Common Carp | 25% | 35% | 25% | 1000
Rohu | 10% | 10% | 10% | 250
Mirgal | 5% | 5% | 5% | 250
Silver Carp | 20% | 20% | 35% | 600
Catla | 5% | 5% | 5% | 600
Question 2
A fisheries entrepreneur requests you to design a trout rearing facility with capacity of 3,000 KG of rainbow trout per harvest."""
Q += case("fish2012", 2, T, C2, items=[
    ("Question 1 (a) Calculate the number of fish of each species that is recommended to be stocked in the pond if common carp was the lead species based on the given table.", 14,
     [("Pond area = 50 × 20 = 1,000 m²; total fish = 1,000 × 5 = 5,000", 4),
      ("Common carp column used: grass carp 25% = 1,250; common carp 35% = 1,750; rohu 10% = 500", 5),
      ("Mrigal 5% = 250; silver carp 20% = 1,000; catla 5% = 250; total checks to 5,000 (100%)", 5)],
     "Pond area = 50 m × 20 m = 1,000 m². At 5 fish per m², total stocking = 1,000 × 5 = 5,000 fish. With common carp as the lead species, the composition from the table is: grass carp 25% = 0.25 × 5,000 = 1,250; common carp 35% = 1,750; rohu 10% = 500; mrigal 5% = 250; silver carp 20% = 1,000; catla 5% = 250. Check: 1,250 + 1,750 + 500 + 250 + 1,000 + 250 = 5,000 fish (100%)."),
    ("Question 1 (b) If the input cost was calculated at Nu. 24000, and carp fetches Nu. 60/KG in the market, what is the projected net income of the farmer after six months?", 7,
     [("Production by species: grass carp 1,250 kg; common carp 1,750 kg; rohu 125 kg; mrigal 62.5 kg; silver carp 600 kg; catla 150 kg", 3),
      ("Total = 3,937.5 kg; gross income = 3,937.5 × 60 = Nu. 236,250", 2),
      ("Net income = 236,250 - 24,000 = Nu. 212,250 (assuming 100% survival; lower with mortality)", 2)],
     "Expected production in 6 months (number × expected weight, assuming all fish survive): grass carp 1,250 × 1.0 kg = 1,250 kg; common carp 1,750 × 1.0 kg = 1,750 kg; rohu 500 × 0.25 kg = 125 kg; mrigal 250 × 0.25 kg = 62.5 kg; silver carp 1,000 × 0.6 kg = 600 kg; catla 250 × 0.6 kg = 150 kg. Total = 3,937.5 kg. Gross income = 3,937.5 kg × Nu. 60 = Nu. 236,250. Net income = gross income - input cost = 236,250 - 24,000 = Nu. 212,250. In practice survival is less than 100% (for example at 80% survival the harvest is 3,150 kg, gross Nu. 189,000 and net Nu. 165,000), so the farmer should plan for some losses."),
    ("Question 1 (c) It was found after the pond excavation that there was leaking of water at various points. What are the recommendations that you would suggest to rectify the condition, and justify the proposed recommendations?", 7,
     [("Find the cause: sandy/ porous soil, poorly compacted dykes, crab/ rat holes, roots, faulty inlet/ outlet pipes", 1.5),
      ("Compact the bottom and dykes in thin moist layers; build a clay core in the dyke and add a clay blanket (about 15-30 cm) to the bottom", 2),
      ("Use bentonite or a polythene/ HDPE liner for very porous soil; gleying (layer of manure/ organic matter under plastic) to seal pores", 2),
      ("Repair pipes and holes, plant grass on dykes, fill the pond slowly and monitor; justify each (reduces seepage, saves water, keeps level)", 1.5)],
     "First find why the pond leaks: porous sandy or gravelly soil, dykes built of loose, uncompacted earth, holes made by crabs, rats or tree roots, or leaks around the inlet and outlet pipes. Recommendations: (1) Compact the pond bottom and dykes with a roller or rammer in thin, moist layers, because compaction closes soil pores and reduces seepage. (2) If the soil is sandy, put a clay core inside the dyke and spread a 15-30 cm layer of good clay over the bottom and inner slopes, then compact it; clay has very low permeability. (3) For very porous sites, use bentonite mixed into the top soil, or line the pond with polythene/ HDPE sheet covered with soil; gleying (a layer of animal manure and green matter covered with plastic or soil for a few weeks) also seals pores by microbial slime. (4) Repair or replace leaking pipes, fit anti-seep collars, fill animal burrows and remove roots. (5) Plant grass on dykes to stop erosion, then fill the pond slowly, keep it full (pore sealing improves with time and organic matter) and monitor the water level. These steps conserve water, keep the right depth for fish, prevent dyke collapse and reduce the cost of pumping."),
    ("Question 2 (a) Calculate the raceway size needed for the rearing facility, and provide the design layout with a labeled diagram. Assume that the standard depth of water for the facility is 1.2 meters deep and stocking density is 20 KG/ cubic meter.", 15,
     [("Volume needed = 3,000 kg / 20 kg per m³ = 150 m³", 3),
      ("Area = 150 m³ / 1.2 m = 125 m²", 3),
      ("Practical layout: e.g. 4 raceways of 16 m × 2 m × 1.2 m (or length:width about 10:1), with spare/ fry tanks", 3),
      ("Labelled diagram: water source/ intake, settling tank, header channel, raceways in series/ parallel with screens and inlet/ outlet, drain, effluent settling pond, hatchery/ nursery, feed store", 6)],
     "Calculation: water volume needed = biomass/ stocking density = 3,000 kg ÷ 20 kg/m³ = 150 m³. With a water depth of 1.2 m, the raceway surface area = 150 ÷ 1.2 = 125 m². A practical design is 4 parallel concrete raceways, each 16 m long × 2 m wide × 1.2 m water depth (4 × 38.4 = 153.6 m³, a little above the need, leaving a margin); raceways are usually long and narrow (length about 8-10 times the width) for good flow. One or two extra smaller tanks are useful for fry, grading and quarantine.\n"
     "Design layout (labelled diagram): from the stream intake with a screen, water goes through a pipe to a settling/ sedimentation tank to remove silt, then to a header channel with valves feeding each raceway. Each raceway has an inlet with a screen at the upper end, a gentle slope, and an outlet with a dam board and screen at the lower end leading to a drain channel. The drain goes to an effluent settling pond before returning to the river. Around the raceways: a hatchery and nursery building, feed store, office and working platform, and fencing/ bird nets. The drawing should show water flow arrows from intake to outlet and the dimensions.",
     ),
    ("Question 2 (c) List out some of the management techniques that can be used to prevent escape of farm fish into native river systems and their establishment from hatchery perspective as well as from farmers' perspective.", 7,
     [("Hatchery: screens/ meshes on inlets, outlets and overflows, effluent settling ponds, secure fences and bird nets, regular inspection", 2),
      ("Hatchery: supply sterile/ all-female triploid seed, keep records of stocks, biosecurity, no release of surplus fish", 2),
      ("Farmers: farms sited away from flood zones with high dykes, screened outlets, careful harvesting/ transport, no dumping of fish", 2),
      ("Regulation and awareness: licensing, inspection, training, emergency plan and reporting of escapes", 1)],
     "From the hatchery side: fit fine screens on all inlets, outlets and overflows and check them daily; pass waste water through settling ponds with screens before it reaches the river; build secure walls, fences and bird nets; supply farmers with sterile (triploid, all-female) trout seed so that escapees cannot breed and establish; keep stock records, practise biosecurity and never release surplus or diseased fish into streams. From the farmers' side: site ponds and raceways away from flood-prone river banks and build dykes higher than flood level; keep outlet screens in place and clean; handle, grade, harvest and transport fish carefully so none fall into channels; do not dump unwanted fish into rivers; and report any escape at once. Supporting measures are licensing and inspection by fisheries officials, training and awareness, and an emergency plan for floods and dyke failure, which together protect native species such as snow trout and mahseer from competition, predation and disease."),
])
for _x in Q:  # only the raceway design part needs a drawing
    if _x["key"] == "C2Q4":
        _x["issues"] = list(DRAW)

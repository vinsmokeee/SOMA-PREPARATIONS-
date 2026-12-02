"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science ("Environment Science"), BCSE 2015 - real
paper (PDF sent by the founder; exam held 11 October 2015).
Standard pattern, same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern. Marks already match
the latest layout (30 MCQs, 4 short answers x 5, Case 1 or 2 x 50; Case 1 5 + 10 + 5 + 25 + 5, Case 2 10 + 30 + 10, as
printed). No re-layout needed. Short answers 1 and 2 printed part marks (3 + 2 and 2.5 + 2.5); they are shown as parts a) and
b) with those marks. Case 1 parts printed a.-e. are numbered 1.-5.
Repeats (same question already live for Environmental Science, recorded as 2015 appearances, NOT loaded and not padded):
MCQ 1 (levels of organisation from most to least inclusive - live 2022 MCQ 1), MCQ 10 (Red Data Book lists - live 2020
'Red data book contains data of'), MCQ 19 (O2 released in photosynthesis comes from - live 2019), MCQ 29 (environmental
mitigation hierarchy - live 2022), MCQ 30 (Strategic Environmental Assessment can be understood as - live 2022). So Part I has
25 MCQs here.
Similar but kept: MCQ 2 (biotic factors - live 2018 'Biotic Environment includes' asks producers/consumers/decomposers, a
different question), MCQ 5 (which gas of the stratosphere protects life - live 2016 asks which layer holds the ozone layer),
Case 2 (threats to biodiversity - the live 2022 Case I asks direct and indirect threats among other questions under a different
case text; the 2015 case asks a list (10), explanation (30) and remedies (10), so it is kept as the real 2015 case).
Replaced by new MCQs (marked new): 15 (nitrates absorbed by plants are converted into 'ammonia' or 'proteins' - nitrate is
reduced to ammonia and then built into amino acids and proteins, so two options can be argued), 16 (the vast woodlands of
Europe, Asia, North America and the Himalaya 'wooded with only conifers' - temperate broadleaf (angiosperm) forests are also
vast there; the key is flawed).
Typing fixes to printed stems: MCQ 4 'shape' -> 'shaped'; MCQ 12 'Movement of cell' -> 'Movement of substances across a cell
membrane'; MCQ 14 'Plants synthesis protein' -> 'Plants synthesise protein from'; MCQ 28 'CITIES' -> 'CITES'. MCQ 24 printed
'acceded on 22nd September 2002'; Bhutan's instrument of accession to the Cartagena Protocol is dated 26 August 2002 (WIPO Lex
treaty parties list, https://www.wipo.int/wipolex/en/treaties/parties/256 ; the Bhutan Biosafety Clearing-House gives 11
September 2003, the date the Protocol entered into force, https://bt.chm-cbd.net/dz/node/7), so the stem now says 'in 2002'
without the day. The key (Cartagena - the only protocol listed that is under the CBD) does not depend on the date.
MCQ 13 key (a: swim bladder = air bladder) follows the standard textbook answer; FLAGGED for an expert to confirm.
No figures in this paper.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2015, batch 1"
GROUP_TAG = "envsci2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Environmental Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays

MCQ = r"""[
{"n": 2, "stem": "Which of the following are important biotic factors that can affect the structure and organization of biological communities?", "opts": ["Precipitation, wind, temperature.", "Predation, competition, disease.", "A and B only.", "A, B, and C."]},
{"n": 3, "stem": "Introduced species", "opts": ["often fail to colonize the new area.", "may become common enough to become pests.", "both A and B are correct", "A, B, and C are correct."]},
{"n": 4, "stem": "The proximate causes of behavior are interactions with the environment, but behavior is ultimately shaped by", "opts": ["evolution.", "the nervous system.", "sexuality.", "pheromones."]},
{"n": 5, "stem": "________ of stratosphere provides protection to our life.", "opts": ["Nitrogen", "Hydrogen", "Ozone", "Argon"]},
{"n": 6, "stem": "The life supporting gases such as O2, CO2 and N2 are chiefly concentrated in the _______.", "opts": ["troposphere", "exosphere", "mesosphere", "stratosphere"]},
{"n": 7, "stem": "A biosphere reserve conserves and preserves _____________.", "opts": ["wild animals", "wild land", "natural vegetation", "all of the above"]},
{"n": 8, "stem": "Atomic energy is obtained by using ores of ________________.", "opts": ["copper", "uranium", "neither (a) nor (b)", "both (a) and (b)"]},
{"n": 9, "stem": "Sanctuaries are established to _______________.", "opts": ["rear animals for milk", "entrap animals", "protect animals", "none of the above"]},
{"n": 11, "stem": "Ordinary table salt is sodium chloride. What is baking soda?", "opts": ["Potassium chloride.", "Potassium carbonate.", "Potassium hydroxide.", "Sodium bicarbonate."]},
{"n": 12, "stem": "Movement of substances across a cell membrane against the concentration gradient is called", "opts": ["osmosis.", "active transport.", "diffusion.", "passive transport."]},
{"n": 13, "stem": "Most fish do not sink in water because of the presence of\nI. swim bladder\nII. air bladder\nIII. air sacs\nIV. air in spongy bones", "opts": ["I and II are correct.", "II and III are correct.", "III and IV are correct.", "I, II, III and IV are correct."]},
{"n": 14, "stem": "Plants synthesise protein from", "opts": ["starch.", "sugar.", "amino acids.", "fatty acids."]},
{"n": 17, "stem": "Nucleus, the genetic material containing rounded body in each cell, was first discovered in 1831 by", "opts": ["Robert Hooke.", "Robert Brown.", "Rudolf Virchow.", "Theodore Schwann."]},
{"n": 18, "stem": "Plants that grow in saline water are called", "opts": ["halophytes.", "hydrophytes.", "mesophytes.", "thallophytes."]},
{"n": 20, "stem": "Of the following taxonomic categories which is the most inclusive (i.e. is the highest in hierarchy)?", "opts": ["Order.", "Subspecies.", "Class.", "Genus."]},
{"n": 21, "stem": "Our major food, fibers, spices, fruits and beverage crops are", "opts": ["flowering plants", "gymnosperms plants", "pteridophytes", "bryophytes"]},
{"n": 22, "stem": "Pulses are a good source of", "opts": ["carbohydrates.", "fats.", "proteins.", "vitamins."]},
{"n": 23, "stem": "One day you wake with a sore throat and a runny nose. Your doctor takes a swab from your throat, sends it to a lab, and telephones you the next day to say that antibiotic will not help you get better. Which of the following is the most likely reason for the doctor's statement?", "opts": ["Having waited a day, it is too late to take an antibiotic.", "You need an antiseptic, not an antibiotic.", "You need to be vaccinated instead of taking an antibiotic.", "You are infected by a virus."]},
{"n": 24, "stem": "Which is the Protocol that Bhutan acceded to in 2002 under the Convention on Biological Diversity?", "opts": ["Montreal Protocol.", "Kyoto Protocol.", "Cartagena Protocol.", "None of the above."]},
{"n": 25, "stem": "While sampling in a stream, lots of stone fly species were discovered. Is the water", "opts": ["Highly polluted", "Moderately polluted", "Pristine", "All of the above"]},
{"n": 26, "stem": "Reasons that the population size of an exotic species often grows rapidly when the species is introduced in a new environment include which of the following?\nI. The exotic species is resistant to pesticides.\nII. There is a large, underutilized food source in the new environment.\nIII. The exotic species has few natural predators in the new environment.", "opts": ["I only", "II only", "I and III only", "II and III only"]},
{"n": 27, "stem": "Which of the following is the best example of environmental remediation?", "opts": ["A species of trout becomes extinct in a eutrophic lake.", "The annual volume of sewage flowing into a stream is decreased by one half.", "The height of a factory smokestack is increased.", "PCB-consuming bacteria are sprayed on an area that has soil contaminated with PCBs."]},
{"n": 28, "stem": "The CITES treaty has been helpful in protecting endangered animals and plants by", "opts": ["listing all species that can be hunted, traded and used commercially.", "listing those species and products whose international trade is controlled.", "funding projects for breeding endangered plants and animals.", "specifying prices for certain plants and animal products."]}
]"""

KEY = {
    2: ("b", "Predation, competition and disease are interactions among living things (biotic); precipitation, wind and temperature are abiotic."),
    3: ("c", "Many introduced species fail to establish, but some spread and become pests (invasive species)."),
    4: ("a", "Proximate causes are immediate triggers; the ultimate cause of behaviour is evolution by natural selection."),
    5: ("c", "The stratospheric ozone layer absorbs most harmful ultraviolet (UV-B and UV-C) radiation."),
    6: ("a", "About three-quarters of the atmosphere's mass, including the life-supporting gases, is in the troposphere."),
    7: ("d", "Biosphere reserves protect whole landscapes - wild animals, wild land and natural vegetation together."),
    8: ("b", "Nuclear (atomic) power uses uranium ore as fuel."),
    9: ("c", "Wildlife sanctuaries are protected areas set up to protect animals and their habitats."),
    11: ("d", "Baking soda is sodium bicarbonate (sodium hydrogen carbonate, NaHCO3)."),
    12: ("b", "Moving substances against a concentration gradient needs energy (ATP): active transport."),
    13: ("a", "The swim bladder (also called air bladder) gives most bony fish buoyancy; air sacs are found in birds."),
    14: ("c", "Proteins are chains of amino acids joined by peptide bonds."),
    17: ("b", "Robert Brown described the cell nucleus in 1831 (in orchid cells)."),
    18: ("a", "Halophytes are plants adapted to saline soil or water (e.g. mangroves)."),
    20: ("c", "The hierarchy runs kingdom > phylum > class > order > family > genus > species; class is the highest listed."),
    21: ("a", "Almost all food, fibre, spice, fruit and beverage crops are flowering plants (angiosperms)."),
    22: ("c", "Pulses (beans, lentils, peas) are a major plant source of protein."),
    23: ("d", "A sore throat and runny nose are usually viral (common cold); antibiotics act on bacteria, not viruses."),
    24: ("c", "The Cartagena Protocol on Biosafety is the protocol under the CBD that Bhutan acceded to in 2002; Montreal and Kyoto are not CBD protocols."),
    25: ("c", "Stonefly nymphs are very pollution-sensitive; many of them indicate clean, well-oxygenated (pristine) water."),
    26: ("d", "Abundant unused food and few natural predators let exotic species multiply; pesticide resistance is not a general reason."),
    27: ("d", "Remediation cleans up existing contamination; using PCB-degrading bacteria is bioremediation."),
    28: ("b", "CITES lists species in Appendices I-III whose international trade is banned or controlled by permits."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "The process in which soil bacteria convert nitrates back into nitrogen gas, returning it to the atmosphere, is called",
            ["nitrogen fixation", "nitrification", "denitrification", "ammonification"], "c",
            "Denitrifying bacteria (e.g. Pseudomonas) reduce nitrate to N2 gas, mostly in waterlogged, low-oxygen soils."),
    new_mcq(2, T, "Pines, firs, spruces and hemlocks belong to which group of plants?",
            ["Angiosperms", "Gymnosperms", "Pteridophytes", "Bryophytes"], "b",
            "They are conifers, the largest group of gymnosperms: their seeds are borne naked on cones, not inside fruits."),
    saq(1, T, """Answer both parts.
a) What is an ecosystem? (3 marks)
b) What are the functions of an ecosystem? (2 marks)""",
        [("a) A community of living organisms interacting with each other and with their non-living (physical) environment as one functional unit; biotic + abiotic components, linked by energy flow and nutrient cycling; example", 3),
         ("b) Functions: energy flow (food chains/webs), nutrient (biogeochemical) cycling, decomposition, regulation/ecological succession; ecosystem services such as food, water, climate regulation", 2)],
        "a) An ecosystem is a natural unit made up of all the living organisms (plants, animals, microbes) in an area interacting with one another and with their non-living environment - air, water, soil, sunlight, temperature. The biotic and abiotic parts are linked by the flow of energy and the cycling of matter. Ecosystems can be large or small, natural or man-made: a forest, a wetland such as Phobjikha, a pond or a crop field.\n"
        "b) Functions: (1) energy flow - producers capture solar energy by photosynthesis and pass it through food chains and webs to consumers; (2) nutrient cycling - carbon, nitrogen, phosphorus and water are cycled between organisms and the environment, with decomposers returning nutrients to the soil; (3) regulation and stability - population control, succession and self-maintenance; (4) ecosystem services to people, such as food, clean water, timber, climate and flood regulation, pollination and recreation."),
    saq(2, T, """Answer both parts.
a) What are biotic factors? (2.5 marks)
b) What are abiotic factors? (2.5 marks)""",
        [("a) Biotic factors: the living components and their interactions - producers, consumers, decomposers; predation, competition, parasitism, disease, mutualism; examples", 2.5),
         ("b) Abiotic factors: the non-living physical and chemical components - sunlight, temperature, water/precipitation, air, soil, minerals, pH, wind, altitude; examples", 2.5)],
        "a) Biotic factors are the living parts of an ecosystem and the effects organisms have on each other. They include producers (green plants, algae), consumers (herbivores, carnivores, omnivores) and decomposers (bacteria, fungi), and interactions such as predation, competition, parasitism, disease, mutualism and grazing. Example: tigers preying on deer control the deer population in a forest.\n"
        "b) Abiotic factors are the non-living physical and chemical conditions that affect organisms: sunlight, temperature, rainfall and humidity, water, wind, soil type and nutrients, pH, salinity, oxygen and altitude. Example: temperature and altitude decide which forest types grow at different elevations in Bhutan, from subtropical forests in the south to alpine meadows in the north."),
    saq(3, T, "What will happen if all bacteria and fungi are eliminated from the earth? (5 marks)",
        [("Decomposition stops: dead plants, animals and wastes pile up", 1.5),
         ("Nutrient cycles break down (carbon, nitrogen - fixation, nitrification; phosphorus): soil loses fertility, plant growth and food chains collapse", 2),
         ("Other losses: gut bacteria for digestion in animals/ruminants, mycorrhizae, food and medicine production (fermentation, antibiotics), sewage treatment; life eventually cannot continue", 1.5)],
        "Bacteria and fungi are the main decomposers. Without them, dead plants, animals, leaf litter and wastes would not rot and would pile up over the land and in water. Nutrients locked in dead matter would not be released, so the carbon, nitrogen and phosphorus cycles would stop: no nitrogen fixation (e.g. Rhizobium), nitrification or ammonification. Soils would lose fertility, plants could not grow, and every food chain that depends on plants would collapse. Many other processes would also fail: ruminants such as cattle and yaks cannot digest cellulose without gut microbes, most plants depend on mycorrhizal fungi, and humans would lose fermented foods (curd, cheese, bread, alcohol), antibiotics such as penicillin and biological sewage treatment. Over time, life on earth as we know it could not continue."),
    saq(4, T, "What are the harmful effects of ultraviolet radiations? (5 marks)",
        [("Human skin: sunburn, premature ageing, skin cancers (melanoma and non-melanoma)", 1.5),
         ("Eyes: cataract, snow blindness (photokeratitis); weakened immune system", 1.5),
         ("Other: damage to DNA; reduced plant growth and crop yield; harm to phytoplankton and aquatic food chains; degradation of plastics, paints and materials", 2)],
        "Ultraviolet (UV) radiation, especially UV-B and UV-C, damages DNA and living tissue. Harmful effects: (1) skin - sunburn, premature ageing and wrinkling, and skin cancers including melanoma; (2) eyes - cataracts, snow blindness (photokeratitis) and other eye damage, a risk at high altitude in Bhutan where UV is stronger; (3) the immune system is suppressed, lowering resistance to infections; (4) plants - reduced photosynthesis, growth and crop yields; (5) aquatic life - damage to phytoplankton, fish eggs and larvae, which disturbs aquatic food chains; (6) materials - plastics, rubber, paints and fabrics fade and break down faster. These effects increase when the stratospheric ozone layer is depleted by ozone-depleting substances such as CFCs."),
]

C1 = """Case 1
Currently, few hydropower projects are under construction in Bhutan. The construction and operation of hydropower projects in Bhutan has impacts on the receiving environment. In connection to the construction and operation of a hydropower plant, answer the following:"""
C2 = """Case 2
Bhutan's current status of conservation and biodiversity is a result of the far-sighted vision and leadership of our Kings and our rich tradition of living in harmony with nature throughout the centuries. However, the socio-economic development in the country has exerted pressures on natural environment. Socio-economic development is known to threaten biodiversity. With this background, answer the following:"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. List potential positive impacts.", 5,
     [("Clean renewable electricity, low greenhouse gas emissions (carbon neutrality)", 1), ("Revenue from export of power, GDP growth, self-reliance", 1), ("Employment, skills, business for local contractors", 1), ("Infrastructure: roads, bridges, schools, health facilities, electricity for villages", 1), ("Other: reduced fuelwood use, flood/water regulation, watershed protection incentive, tourism", 1)],
     "Positive impacts: (1) clean, renewable electricity with very low greenhouse gas emissions, helping Bhutan stay carbon negative; (2) export earnings from power sales to India - the largest source of government revenue - and economic self-reliance; (3) jobs during construction and operation, skills training and business for local suppliers and contractors; (4) new access roads, bridges, schools, health centres and rural electrification in project areas; (5) reduced use of fuelwood and imported fossil fuels, and a strong economic reason to protect forests and watersheds that feed the rivers."),
    ("2. Identify potential negative impacts.", 10,
     [("Physical: land clearing, deforestation, slope instability and landslides, muck/spoil disposal, soil erosion and sedimentation", 3), ("Water: altered river flow, dry stretch below the dam, water quality, reservoir sedimentation, blocking fish migration, loss of aquatic habitat", 3), ("Biological: habitat loss/fragmentation, disturbance to wildlife, invasive species", 2), ("Social: land acquisition and resettlement, loss of farmland, influx of workers and social problems, dust, noise, traffic, cultural sites, GLOF/flood risk", 2)],
     "Physical environment: clearing of forest and land for the dam, powerhouse, roads, colonies and quarries; blasting and tunnelling that can destabilise slopes and trigger landslides or geological surprises; large volumes of muck (spoil) that, if badly dumped, wash into the river; soil erosion, dust and noise.\n"
     "Water and aquatic life: diversion of water leaves a dry or low-flow stretch downstream of the dam; changes in flow, temperature and sediment load; reservoirs trap sediment; dams block fish migration (e.g. mahseer, snow trout) and destroy spawning grounds; spills of oil, cement and sewage from camps pollute the river.\n"
     "Terrestrial ecology: loss and fragmentation of habitat, disturbance to wildlife and birds (e.g. the white-bellied heron along Punatsangchhu), more hunting and fuelwood collection, spread of invasive weeds along new roads.\n"
     "Social: acquisition of private and community land, loss of farmland and resettlement; influx of thousands of workers putting pressure on water, sanitation, health services and causing social problems; traffic accidents; damage to cultural and religious sites; and downstream risks from dam failure, floods or GLOFs."),
    ("3. What are some of the associated impacts of hydropower construction?", 5,
     [("Impacts of associated (ancillary) works: access roads, transmission lines, quarries and borrow areas, muck dumping yards, labour camps and colonies, construction power", 3), ("Induced impacts: unplanned settlements/towns, increased demand for timber/sand/stone, pressure on local services, changes in local economy and culture", 2)],
     "Associated impacts come from the works and activities that a hydropower project brings with it, not only the dam and powerhouse. Access roads and bridges cut slopes and cause landslides; transmission lines clear forest corridors and affect birds; quarries and borrow areas for sand and stone scar the landscape and silt rivers; muck dumping yards occupy land; labour camps and colonies produce sewage and solid waste and need fuel and water; batching plants and crushers create dust and noise. Induced impacts include unplanned settlements and shops near the project, higher demand for timber, sand and stone, pressure on schools, hospitals and water supply, rising prices, and social and cultural change in nearby villages."),
    ("4. Prepare an Environmental Management Plan.", 25,
     [("EMP purpose and structure: impact - mitigation measure - responsibility - timing - cost - monitoring indicator, in table form", 4), ("Mitigation for land, slopes, muck disposal, quarries, erosion, sedimentation (designated dumping sites, retaining walls, bio-engineering, rehabilitation)", 5), ("Water and aquatic ecology: minimum environmental flow, fish ladders/hatcheries, sediment management, wastewater treatment, spill control", 5), ("Biodiversity and forests: minimise clearing, compensatory afforestation, wildlife protection, ban on hunting, fuel supply to workers", 4), ("Social: compensation and resettlement, local employment, camp sanitation and health, safety, cultural sites, grievance mechanism", 4), ("Monitoring, reporting, institutional arrangement (environment cell, NEC/DECC clearance conditions), budget and audit", 3)],
     "An Environmental Management Plan (EMP) sets out, for each significant impact, the mitigation measure, who is responsible, when it is done, its cost and how it will be monitored. It is part of the EIA and its measures become conditions of the environmental clearance.\n"
     "1. Land, slopes and muck: keep the project footprint small; plan cut-and-fill to reduce spoil; dump muck only at approved, engineered sites away from the river, with retaining walls, drainage and terracing, then cover with topsoil and plant them; stabilise cut slopes with bio-engineering (grass, shrubs, check dams); rehabilitate quarries and borrow areas when work ends; control blasting.\n"
     "2. Water and aquatic life: release a minimum environmental flow below the dam at all times; provide fish passes or a hatchery and stocking programme; manage reservoir sediment by flushing in the monsoon; treat sewage and wastewater from camps and workshops; store fuel and chemicals in bunded areas with spill kits; use sediment traps at construction sites.\n"
     "3. Air and noise: water sprinkling on roads, covering trucks, dust control at crushers and batching plants; limit noisy work to daytime; maintain vehicles.\n"
     "4. Forests and biodiversity: clear only the marked area; compensatory afforestation (at least the area lost) and catchment area treatment; protect wildlife habitats and nesting sites (e.g. of the white-bellied heron); ban hunting, fishing and illegal timber or fuelwood collection by workers; supply LPG or electricity for cooking; control invasive weeds.\n"
     "5. Social: fair compensation and resettlement or land substitution for affected households; priority to local people for jobs and contracts; skills training; safe drinking water, sanitation, solid waste management and health services in labour camps; HIV/STI awareness; road safety; protection or relocation of cultural and religious sites with community consent; a grievance redress mechanism.\n"
     "6. Waste: segregate and manage solid waste from colonies (reduce, reuse, recycle, composting, approved landfill); hazardous waste (oils, batteries) to approved handlers.\n"
     "7. Disaster risk: geological investigation, GLOF and flood early warning, emergency preparedness plans, dam safety.\n"
     "8. Monitoring and institutions: an environment and social cell in the project with trained staff; baseline and regular monitoring of water quality, flow, sediment, air, noise, slope stability, afforestation survival and social indicators; reports to the competent authority (National Environment Commission, now the Department of Environment and Climate Change); independent audits; a dedicated budget for every measure; post-construction monitoring during operation."),
    ("5. What is your view on development of hydropower in Bhutan?", 5,
     [("Clear opinion with reasons: hydropower is Bhutan's main renewable resource and revenue source, supports carbon negativity and self-reliance", 2), ("Concerns: debt and cost overruns, geological risks, environmental and social impacts, dependence on one sector and one buyer, climate change on river flows", 2), ("Way forward: sustainable, well-planned, run-of-river, EIA/EMP compliance, diversification (solar, wind), benefit sharing", 1)],
     "Hydropower is Bhutan's most important natural resource: it provides clean energy, the largest share of government revenue and export earnings, and supports Bhutan's carbon-negative status, so its development should continue. However, it should be developed carefully. Large projects have faced cost and time overruns, geological problems and high debt (e.g. Punatsangchhu-I), and have real environmental and social impacts. Climate change may alter river flows and increase GLOF risks, and dependence on one sector and one main buyer is risky. Bhutan should choose well-studied, mostly run-of-river projects of suitable size, enforce EIA and EMP conditions strictly, keep environmental flows and protect watersheds, share benefits with local communities, and diversify into solar, wind and other clean energy."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. List threats to biodiversity.", 10,
     [("Habitat loss, degradation and fragmentation (development, roads, hydropower, urbanisation, agriculture)", 2), ("Overexploitation: poaching, illegal wildlife trade, overharvesting of timber, NWFPs (e.g. cordyceps), overgrazing", 2), ("Invasive alien species; pollution", 2), ("Climate change; forest fires", 2), ("Human-wildlife conflict and retaliatory killing; others such as disease, unsustainable tourism", 2)],
     "Threats to biodiversity: (1) habitat loss, degradation and fragmentation from infrastructure (roads, hydropower, transmission lines, mining), urbanisation and agricultural expansion; (2) overexploitation - poaching, illegal wildlife trade, unsustainable harvesting of timber, fuelwood and non-wood forest products such as cordyceps, overfishing and overgrazing; (3) invasive alien species (e.g. Eupatorium, Lantana, Mikania); (4) pollution of air, water and soil, including solid waste and agrochemicals; (5) climate change; (6) forest fires; (7) human-wildlife conflict leading to retaliatory killing; (8) diseases spreading from livestock to wildlife and unsustainable tourism."),
    ("2. Briefly explain each threat.", 30,
     [("Habitat loss/fragmentation explained with Bhutanese examples", 5), ("Overexploitation (poaching, trade, NWFP, grazing) explained", 5), ("Invasive alien species explained", 4), ("Pollution explained", 4), ("Climate change explained", 5), ("Forest fires explained", 3), ("Human-wildlife conflict and others explained", 4)],
     "Habitat loss, degradation and fragmentation: the leading cause of biodiversity loss. Roads, farm roads, hydropower dams, transmission lines, mines, towns and farmland replace or break up natural forests, wetlands and grasslands. Small, isolated patches cannot support large-ranging species such as tigers and elephants, and wildlife movement between protected areas is blocked unless biological corridors are kept.\n"
     "Overexploitation: taking species faster than they can recover. Poaching for skins and body parts (tiger, musk deer, pangolin) supplies illegal international trade; overharvesting of timber, fuelwood, bamboo, medicinal plants and cordyceps, and overgrazing by livestock and yaks in alpine pastures degrade habitats.\n"
     "Invasive alien species: introduced plants and animals spread without natural enemies and out-compete native species, change habitats and spread disease; weeds such as Eupatorium (crofton weed), Lantana and Parthenium spread along roads and degrade forests and pastures.\n"
     "Pollution: solid waste, sewage, agrochemicals (pesticides and fertilisers), industrial effluents, dust and smoke contaminate air, water and soil; nutrients cause eutrophication, chemicals poison aquatic life and birds, plastic harms animals.\n"
     "Climate change: rising temperatures and changing rainfall shift species ranges upward, shrink alpine habitats, change flowering and breeding times, dry up springs and wetlands, melt glaciers and increase GLOFs, floods, landslides, pests and diseases. Species confined to narrow altitude bands are most at risk.\n"
     "Forest fires: mostly human-caused in the dry winter and spring, especially in blue pine and chir pine forests; they destroy vegetation and wildlife, cause soil erosion and help invasive species spread.\n"
     "Human-wildlife conflict and others: crop raiding by wild pigs, elephants and monkeys and livestock killing by tigers, leopards and wild dogs lead to retaliatory killing and loss of support for conservation; diseases can pass from domestic animals to wildlife; unplanned tourism disturbs sensitive areas. Underlying all of these are population growth, rising consumption, poverty and the pressure of socio-economic development."),
    ("3. What do you think should be done to ensure that the threats are minimized.", 10,
     [("Strengthen protected areas and biological corridors; maintain at least 60% forest cover; land-use planning", 2), ("Enforce laws and EIA; anti-poaching, control of illegal trade", 2), ("Sustainable use: community forests, NWFP management plans, grazing management", 2), ("Control invasive species, pollution and fires; climate adaptation", 2), ("Awareness, research and monitoring, human-wildlife conflict management (fencing, insurance), funding and community participation", 2)],
     "To minimise threats: (1) keep and manage the protected-area network and biological corridors well and maintain at least 60% forest cover as the Constitution requires, with proper land-use planning; (2) enforce environmental laws strictly - EIA and environmental clearance for all projects, anti-poaching patrols, control of illegal wildlife trade at borders; (3) promote sustainable use - community forestry, management plans for NWFPs and cordyceps, rotational grazing and pasture improvement; (4) control invasive species, reduce pollution through proper waste and chemical management, and prevent and fight forest fires with community fire crews; (5) adapt to climate change - monitoring of glaciers and species, restoring wetlands and springs; (6) reduce human-wildlife conflict with electric fencing, crop and livestock insurance and compensation; (7) build awareness, research, biodiversity inventories and monitoring, secure long-term funding (e.g. Bhutan for Life, Bhutan Trust Fund for Environmental Conservation), and involve local communities so they benefit from conservation."),
])
PATTERN = STANDARD

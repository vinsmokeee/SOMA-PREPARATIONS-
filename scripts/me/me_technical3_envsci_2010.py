"""ME Technical Paper III (Subject Specialisation Paper), Environmental Science, BCSE 2010 - real paper (RCSC PDF sent by
the founder; exam held 24 November 2010). The PDF is a SCAN (no text layer): all 6 pages are present and every question
and option was typed from the page images - compare with the RCSC PDF. MCQs 1-30, Part II short answers 1-4, Section B
questions 1-2. No figures in this paper.
Standard pattern, the same as the 2025 Environmental Science paper (the latest), so it is ADDED to the pattern: 30 MCQs x 1,
four short answers x 5, Case I or II x 50.
Re-layout: the paper printed no marks for the short answers' content or the Section B parts. Each short answer is one
5-mark question (key points add to 5). Section B question 1 (protected areas and 60% forest cover) becomes Case I with
parts 1.-3. marked 20 + 15 + 15 = 50; question 2 (composting, landfill, incineration) becomes Case II with parts 1.-4.
marked 12 + 12 + 12 + 14 = 50. Parts printed a.-d. are numbered 1.-4.
Small fixes to the printed wording: MCQ 19 'a prime health risks' -> 'a prime health risk', option 'increased live cancer' -> 'increased
liver cancer' (a misprint; the key is skin cancer either way); MCQ 22 'Which of the following are the example of Municipal and industrial discharge
pipes' -> 'Municipal and industrial discharge pipes are examples of'; MCQ 27 'was enacted in Bhutan in the year' -> 'of Bhutan
was enacted on' (the options are dates); MCQ 23
'indicate' -> 'indicates'; MCQ 24 'How the biological oxygen demand gets affected' -> 'How is the biological oxygen demand
affected'; MCQ 25 'processes is used' -> 'processes are used', 'plants' -> 'plant'; short answer 4 'Bhutan generate' ->
'Bhutan generates'; 'sulpher' -> 'sulphur'.
Repeats (already live for Environmental Science; recorded as 2010 appearances, NOT loaded and NOT padded), so Part I
has 23 real + 4 new = 27 MCQs here:
- MCQ 1 ('Biotic environment includes' producers/ consumers/ decomposers/ all) = live 2018 'Biotic Environment includes';
- MCQ 12 ('Sanctuaries are established to' rear/ entrap/ protect animals) = live 2015 'Sanctuaries are established to ___';
- MCQ 15 ('Red Data Book provides a list of' ... rare, endangered or endemic species) = live 2020 'Red data book contains
  data of' (threatened species).
Similar topics kept (different questions): MCQ 4 (which is NOT biodegradable; live 2016/2022 ask which IS biodegradable,
with no biodegradable option), MCQ 21 (carbon monoxide not a primary greenhouse contributor; live 2024 'NOT a greenhouse
gas' keys nitrogen), MCQ 10 (coal and minerals are non-renewable resources; live 2016 asks which ENERGY source is not renewable - natural gas), MCQ 22 (pipes = point sources; live asks for a non-point source), MCQ 24 (BOD rises with organic
matter; live asks what a high BOD indicates), Case I (PAs and 60% forest cover: advantages/ disadvantages, development
inside PAs, keeping 60%) beside the live Case 1 on PA types, benefits and 'would you support PAs', Case II (composting,
landfill, incineration) beside the live waste case (what is waste, categories, impacts, how to reduce).
Replaced by new MCQs (marked new):
- 16 (floods can be prevented by: afforestation and sustainable forest management are both right - two right options) -> N1;
- 18 (acid rain 'pair of gases': no option gives the right pair, sulphur dioxide and nitrogen oxides; 'carbon dioxide and
  sulphur dioxide' is only half right) -> N2;
- 28 (Occupational Health and Safety enforced by the Ministry of Labour and Human Resources - out of date: that ministry
  was dissolved in the 2022 restructuring and labour matters moved to the Ministry of Industry, Commerce and Employment;
  the 2010 key no longer holds) -> N3;
- 29 ('Strategic Environmental Assessment is not a separate thing, it is ...' - options c 'always embedded in the planning'
  and d 'embedded in the planning or integrated in planning' cannot be told apart with confidence) -> N4.
Web checks (founder rule, 1 Dec 2026): MCQ 27 - the Environmental Assessment Act 2000 states that it comes into force on
the 13th day of the 5th month of the Iron Dragon year, corresponding to 14 July 2000 (Ecolex, 'Environmental Assessment Act,
2000', https://www.ecolex.org/details/legislation/environmental-assessment-act-2000-lex-faoc061169/; ADB/ events.development.asia
'BHU: Environmental Assessment Act, 2000', https://events.development.asia/node/62981); 4 April 2002 is the date of its
regulations. Keyed c and flagged: the date the National Assembly passed it was not found. MCQ 30 - Bhutan ratified the
UNFCCC in 1995 (NEC 'Multilateral Environmental Agreements', https://nec.gov.bt/multilateral-environment-agreements).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Environmental Science): BCSE 2010, batch 1"
GROUP_TAG = "envsci2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "environmental-science"
ADDS_TO_PAPER = True  # 2025 is the latest Environmental Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Environmental Science", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Environmental Science"

MCQ = r"""[
{"n": 2, "stem": "Decomposers include", "opts": ["Bacteria", "Fungi", "Both bacteria and fungi", "Animals"]},
{"n": 3, "stem": "Abiotic environment does not include", "opts": ["Air", "Water", "Soil", "Plants"]},
{"n": 4, "stem": "Which of the following is not biodegradable?", "opts": ["Vegetables", "Fruits", "Earthworms", "Aluminium foil"]},
{"n": 5, "stem": "Air pollution is caused by", "opts": ["Insecticides", "Animals", "Smoke", "Loudspeakers"]},
{"n": 6, "stem": "If waste materials contaminate the source of drinking water, which of the following diseases will spread?", "opts": ["Scurvy", "Typhoid", "Malaria", "Anaemia"]},
{"n": 7, "stem": "Which of the following wastes cannot be decomposed by bacteria to form compost?", "opts": ["Kitchen wastes", "Plastic and polythene bags", "Dead plants", "Bodies of insects living in the soil"]},
{"n": 8, "stem": "Which of the following problems is not created by noise pollution?", "opts": ["Diarrhoea", "Hypertension", "Deafness", "Irritation"]},
{"n": 9, "stem": "When trees are cut, the amount of oxygen", "opts": ["Decreases", "Increases", "Remains the same", "None of the above"]},
{"n": 10, "stem": "Which of the following is an example of non-renewable resources?", "opts": ["Wind", "Water", "Vegetation", "Coal and minerals"]},
{"n": 11, "stem": "Which of the following soils is the best for plant growth?", "opts": ["Sandy soil", "Clay", "Gravel", "Loamy soil"]},
{"n": 13, "stem": "The death of the last individual of a species is called", "opts": ["Extinction", "Natural process", "Natural disaster", "Loss of species diversity"]},
{"n": 14, "stem": "Which one of the following is not a fossil fuel?", "opts": ["Natural gas", "Petrol", "Coal", "Uranium"]},
{"n": 17, "stem": "What is the harm from the depletion of the Earth's ozone layer?", "opts": ["The average temperature of the earth's surface will increase gradually", "The oxygen content of the atmosphere will decrease", "An increased amount of ultraviolet radiation will reach the earth's surface", "Sea levels will rise as the polar ice caps gradually melt"]},
{"n": 19, "stem": "Which of the following is a prime health risk associated with greater UV radiation through the atmosphere due to depletion of stratospheric ozone?", "opts": ["Damage to the digestive system", "Increased liver cancer", "Neurological disorder", "Increased skin cancer"]},
{"n": 20, "stem": "The most serious environmental effect posed by hazardous wastes is", "opts": ["Air pollution", "Contamination of groundwater", "Increased use of land for landfills", "Destruction of habitat"]},
{"n": 21, "stem": "Which of the following is not a primary contributor to the greenhouse effect?", "opts": ["Carbon dioxide", "Carbon monoxide", "Chlorofluorocarbons", "Methane gas"]},
{"n": 22, "stem": "Municipal and industrial discharge pipes are examples of", "opts": ["Non-point sources of pollution", "Point sources of pollution", "Storm water drainage system", "None of the above"]},
{"n": 23, "stem": "The presence of high coliform counts in water indicates", "opts": ["Contamination by human wastes", "Phosphorus contamination", "Decreased biological oxygen demand", "Hydrocarbon contamination"]},
{"n": 24, "stem": "How is the biological oxygen demand affected by an increased presence of organic matter in water?", "opts": ["The oxygen demand increases", "The oxygen demand decreases", "The oxygen demand remains unchanged", "None of the above"]},
{"n": 25, "stem": "The stage in which biological processes are used to purify water in a wastewater treatment plant is called", "opts": ["Secondary sewage treatment", "Primary sewage treatment", "Wastewater reduction", "Biochemical reduction"]},
{"n": 26, "stem": "Which of the following biomes exhibits the greatest diversity in plant species?", "opts": ["Alpine", "Grassland", "Deciduous forest", "Tropical rain forest"]},
{"n": 27, "stem": "The Environmental Assessment Act of Bhutan was enacted on", "opts": ["20 February 1999", "14 August 2000", "14 July 2000", "4 April 2002"]},
{"n": 30, "stem": "Bhutan ratified the United Nations Framework Convention on Climate Change in", "opts": ["1992", "1993", "1994", "1995"]}
]"""

KEY = {
    2: ("c", "Bacteria and fungi break down dead organic matter and return nutrients to the soil."),
    3: ("d", "Plants are living (biotic); air, water and soil are abiotic (non-living) components."),
    4: ("d", "Aluminium foil is a metal and is not broken down by micro-organisms; vegetables, fruits and earthworms are organic."),
    5: ("c", "Smoke (particles and gases from burning) pollutes the air; loudspeakers cause noise pollution and insecticides mainly pollute soil and water."),
    6: ("b", "Typhoid is a water- and food-borne disease spread when faecal waste contaminates drinking water; malaria is spread by mosquitoes, scurvy and anaemia are deficiency conditions."),
    7: ("b", "Plastics and polythene are not biodegradable; kitchen waste, dead plants and insect bodies are decomposed by micro-organisms."),
    8: ("a", "Noise causes hearing loss, stress, irritation and raised blood pressure; diarrhoea is caused by infection or contaminated food and water."),
    9: ("a", "Trees release oxygen by photosynthesis; cutting them reduces oxygen production (and carbon dioxide uptake)."),
    10: ("d", "Coal and minerals form over millions of years and are used up; wind, water and vegetation are renewable."),
    11: ("d", "Loam, a balanced mix of sand, silt and clay with humus, holds water and nutrients yet drains and aerates well."),
    13: ("a", "A species is extinct when its last individual dies."),
    14: ("d", "Uranium is a nuclear fuel (a mineral), not a fossil fuel; natural gas, petrol (from oil) and coal come from ancient organisms."),
    17: ("c", "Stratospheric ozone absorbs ultraviolet radiation; when it thins, more UV-B reaches the earth's surface."),
    19: ("d", "More UV-B raises the risk of skin cancer (and cataracts and weakened immunity)."),
    20: ("b", "Hazardous chemicals leaching from dumps and landfills into groundwater are hard to detect and clean up and threaten drinking water over long periods."),
    21: ("b", "Carbon monoxide is a toxic air pollutant but not a significant direct greenhouse gas; CO2, CFCs and methane absorb infrared radiation."),
    22: ("b", "A point source discharges pollution from a single, identifiable place such as a pipe or outfall; runoff from farms and streets is non-point."),
    23: ("a", "Coliform bacteria, especially faecal (E. coli) coliforms, indicate contamination by human or animal faeces and the possible presence of pathogens."),
    24: ("a", "Micro-organisms use oxygen to break down organic matter, so more organic matter means a higher BOD."),
    25: ("a", "Secondary treatment uses micro-organisms (activated sludge, trickling filters, ponds) to remove dissolved and suspended organic matter; primary treatment is physical settling."),
    26: ("d", "Tropical rain forests have the greatest plant species diversity of all biomes."),
    27: ("c", "The Environmental Assessment Act 2000 states that it comes into force on 14 July 2000 (13th day of the 5th month of the Iron Dragon year); its regulations date from April 2002."),
    30: ("d", "Bhutan ratified the UNFCCC in 1995."),
}
FLAG = {27: "Answer key: the Act's own text gives 14 July 2000 as the date it comes into force (Ecolex, https://www.ecolex.org/details/legislation/environmental-assessment-act-2000-lex-faoc061169/); the date the National Assembly passed it was not found - an expert should confirm option c. Typed from a scan - compare with the RCSC PDF."}
T = TOPIC
SCAN = "Typed from a scan - compare with the RCSC PDF."
Q = mcqs(MCQ, KEY, T)
for q in Q:
    n = int(q["key"][1:])
    q["issues"] = [FLAG.get(n, SCAN)]
Q += [
    new_mcq(1, T, "Which practice in a river catchment most reduces the risk of floods downstream?",
            ["Keeping forest cover on the upper slopes so that rain soaks into the soil", "Clearing forests for grazing on steep slopes", "Ploughing straight up and down the slope", "Removing riverside vegetation"], "a",
            "Forests and their litter intercept rain and let it infiltrate, slowing runoff; clearing, ploughing down-slope and removing riverside vegetation speed runoff and erosion."),
    new_mcq(2, T, "Acid rain is formed mainly from which pair of gases?",
            ["Sulphur dioxide and nitrogen oxides", "Methane and ozone", "Carbon monoxide and methane", "Oxygen and nitrogen"], "a",
            "Sulphur dioxide and nitrogen oxides from burning fuels are oxidised in the air to sulphuric and nitric acids, which fall as acid rain."),
    new_mcq(3, T, "In the hierarchy of hazard controls used in occupational health and safety, which control is the MOST effective?",
            ["Elimination of the hazard", "Personal protective equipment", "Administrative controls such as rotating workers", "Warning signs"], "a",
            "The hierarchy runs elimination, substitution, engineering controls, administrative controls and finally PPE; removing the hazard is most effective."),
    new_mcq(4, T, "Strategic Environmental Assessment (SEA) is applied mainly to",
            ["Policies, plans and programmes", "Individual construction projects only", "Daily operation of a factory", "Monitoring air quality at a site"], "a",
            "SEA assesses the environmental effects of policies, plans and programmes early in decision-making; EIA is applied to individual projects."),
]
for q in Q[-4:]:
    q["issues"] = ["New question written by Claude to replace a 2010 MCQ (see module notes); please check."]

Q += [
    saq(1, T, "What is a sanitary landfill? Explain.",
        [("Definition: an engineered site where solid waste is disposed of on land in a way that protects health and the environment - waste isolated from surroundings", 1),
         ("Siting and liner: away from water sources, settlements and flood/ unstable land; impermeable base liner (compacted clay/ geomembrane) to stop leachate reaching groundwater", 1),
         ("Operation: waste spread in thin layers, compacted and covered with soil daily (cells) - controls odour, flies, rodents, litter and fire", 1),
         ("Leachate collection and treatment; landfill gas (methane) vented, flared or used for energy; surface drainage", 1),
         ("Final cover, closure and monitoring of groundwater and gas; contrast with open dumping; e.g. Memelakha landfill, Thimphu", 1)],
        """A sanitary landfill is an engineered facility for the final disposal of solid waste on land, designed and operated so that the waste is isolated from the surrounding environment and causes no harm to public health or the environment. It differs from an open dump, where waste is simply thrown and left uncovered.
Main features:
1. Site selection: away from rivers, springs, drinking water sources and settlements, on stable land not prone to flooding or landslides, with suitable soil and access.
2. Liner: the base and sides are sealed with compacted clay and/or a synthetic membrane so that leachate (polluted liquid from the waste) cannot seep into the soil and groundwater.
3. Daily operation: waste is spread in thin layers, compacted by machines to save space, and covered with a layer of soil at the end of each day (forming cells). This controls odour, flies, rodents, stray animals, scattering by wind and fire.
4. Leachate and gas control: pipes collect leachate for treatment; landfill gas (mainly methane and carbon dioxide from anaerobic decomposition) is vented, flared or used for energy.
5. Closure and after-care: a final impermeable cover with topsoil and vegetation; groundwater, leachate and gas are monitored for many years.
In Bhutan the Memelakha landfill serves Thimphu; the aim is that only waste that cannot be reduced, reused, recycled or composted goes to landfill."""),
    saq(2, T, "Is public consultation important in Environmental Impact Assessment (EIA)? Explain.",
        [("Yes: affected people have a right to know and to be heard; required by EIA procedures (transparency, democratic decision-making)", 1),
         ("Brings local and traditional knowledge (water sources, sacred sites, grazing land, wildlife) and identifies concerns and alternatives at scoping", 1),
         ("Improves the quality of the EIA and the design: better mitigation, fair compensation, benefit sharing", 1),
         ("Reduces conflict, delays and later opposition; builds trust, ownership and acceptance of the project", 1),
         ("Accountability and monitoring: communities help check that the EMP is followed; example given (e.g. hydropower or road project in a Dzongkhag)", 1)],
        """Yes. Public consultation is an essential part of EIA.
1. Right to participate: development projects affect the land, water, health and livelihoods of local people, so they have a right to be informed and to have their views considered. Consultation makes the process transparent and democratic, and EIA procedures require it.
2. Better information: local people know the area - springs and irrigation channels, grazing land, community forests, sacred sites, landslide-prone slopes, wildlife movements - which consultants may miss. Their concerns help define the scope of the study and suggest alternatives.
3. Better decisions and design: issues raised (for example loss of farmland, dust, traffic, access to water) lead to better mitigation measures, fair compensation and sharing of benefits such as jobs.
4. Fewer conflicts: people who are consulted early are more likely to accept the project; this avoids protests, court cases and costly delays.
5. Accountability: informed communities can monitor whether the developer follows the environmental management plan and report problems.
Example: before a hydropower project or a farm road is approved, public meetings with the affected Gewog and village communities record their concerns, which are reflected in the EIA report and the clearance conditions."""),
    saq(3, T, "Discuss some of the potential threats of climate change to Bhutan.",
        [("Glacier retreat and glacial lake outburst floods (GLOFs), e.g. 1994 Lugge Tsho flood in Punakha; threat to settlements and hydropower downstream", 1),
         ("Water and hydropower: changes in river flows and seasonal water availability affect hydropower (main source of revenue), drinking water and irrigation; drying springs", 1),
         ("Extreme events: heavier monsoon rain, flash floods, landslides, windstorms damaging roads, farms and infrastructure; forest fires in dry winters", 1),
         ("Agriculture and food security: erratic rainfall, drought, new pests and diseases, crop losses for subsistence farmers", 1),
         ("Biodiversity, forests and health: upward shift of species, loss of alpine habitats; spread of vector-borne diseases (malaria, dengue) to higher altitudes; impacts on tourism and livelihoods", 1)],
        """Bhutan contributes very little to greenhouse gas emissions but is highly vulnerable to climate change because of its fragile mountain environment and its dependence on climate-sensitive sectors.
1. Glacier melt and GLOFs: Himalayan glaciers in the north are retreating and glacial lakes are growing. A glacial lake outburst flood can destroy settlements, farms, roads and hydropower plants downstream - the 1994 Lugge Tsho outburst caused deaths and damage in Punakha.
2. Water resources and hydropower: hydropower is Bhutan's main source of revenue. Changes in glacier melt and rainfall patterns change river flows (more in the short term, less in the long term, and more variable), affecting power generation, drinking water and irrigation; many springs are drying up.
3. Extreme weather and disasters: heavier and more intense monsoon rains bring flash floods, landslides and road blocks; windstorms damage houses; drier winters increase forest fires.
4. Agriculture and food security: most Bhutanese depend on farming; erratic rain, drought, hail, new pests and diseases reduce yields and threaten food security and rural incomes.
5. Biodiversity and forests: species shift to higher altitudes, alpine meadows and habitats shrink and invasive species spread; this affects ecosystem services and livelihoods such as cordyceps collection.
6. Health: warmer temperatures can spread vector-borne diseases such as malaria and dengue to higher altitudes; water-borne diseases rise after floods; heat stress.
These threats also hit tourism, infrastructure and the economy, so adaptation (early warning systems, climate-resilient infrastructure and farming, watershed protection) is a priority."""),
    saq(4, T, "Mention some of the hazardous wastes that Bhutan generates and suggest their management.",
        [("Examples: medical/ health-care waste (sharps, infectious waste, expired drugs) from hospitals and BHUs", 1),
         ("Examples: industrial wastes from ferro-alloy, cement, chemical and other industries (dust, slag, chemicals, used oil); e-waste (computers, phones, batteries, fluorescent lamps); used lead-acid batteries; pesticide containers and obsolete pesticides; laboratory chemicals", 1),
         ("Management at source: reduce, segregate at source by colour-coded containers, label, store safely; separate from municipal waste", 1),
         ("Treatment/ disposal: autoclaving/ incineration of infectious medical waste, sharps pits, encapsulation; secure (hazardous) landfill; recycling/ take-back of e-waste and batteries by authorised recyclers or export under the Basel Convention", 1),
         ("Legal and institutional: Waste Prevention and Management Act 2009 and its regulations, licensing and monitoring of handlers, polluter pays/ extended producer responsibility, awareness and training, inventory", 1)],
        """Hazardous wastes generated in Bhutan include:
1. Medical (health-care) waste - used needles and other sharps, infectious waste (blood-stained dressings, cultures), body parts, expired and unused medicines and laboratory chemicals from hospitals, Basic Health Units and clinics.
2. Industrial hazardous waste - dust, slag and sludge from ferro-alloy, cement, calcium carbide and chemical industries; used oil and grease from workshops and vehicles.
3. Electronic waste - old computers, phones, televisions and fluorescent lamps containing lead, mercury and cadmium; used batteries, especially lead-acid vehicle batteries.
4. Agricultural chemicals - obsolete pesticides and empty pesticide containers.
Management:
1. Reduce and segregate at source: hazardous waste is kept separate from ordinary waste in labelled, colour-coded containers (e.g. for health-care waste) and stored safely.
2. Safe collection and transport by trained and licensed handlers.
3. Treatment and disposal: infectious health-care waste disinfected by autoclaving or burnt in a proper incinerator; sharps in sharps pits or encapsulated; chemicals neutralised; residues disposed of in a secure, lined landfill cell.
4. Recycling and take-back: used oil re-refined; lead-acid batteries and e-waste sent to authorised recyclers, or exported for recycling following the Basel Convention rules; take-back schemes by sellers (extended producer responsibility).
5. Laws and institutions: the Waste Prevention and Management Act 2009 and its regulations set duties for generators and handlers; agencies license, inspect and monitor; the polluter-pays principle applies; an inventory of hazardous waste and awareness and training for health workers, industries and the public."""),
]

C1 = """Case I
Bhutan has set aside a huge chunk of land under Protected Areas (PAs) and these areas are under tremendous pressure from socio-economic development. Further, Bhutan has pledged to maintain 60 percent of its land under forest cover for all time to come. Given this scenario, answer the following:"""
C2 = """Case II
One of the emerging environmental problems in Bhutan is waste, due to the increase in population and socio-economic development. Currently, Bhutan is managing its solid waste by composting, landfill and incineration. Describe some advantages and disadvantages of the following methods:"""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Discuss the advantages and disadvantages of maintaining such PAs from the environmental point of view.", 20,
     [("Advantages: conserve biodiversity - habitats, endangered and endemic species (tiger, snow leopard, takin, red panda, black-necked crane), genetic resources; biological corridors link PAs", 5),
      ("Advantages: ecosystem services - watershed protection, clean and regular water for drinking, irrigation and hydropower; soil and slope protection against landslides and floods; carbon storage/ climate regulation (carbon-negative Bhutan)", 5),
      ("Advantages: ecotourism and recreation, research and education, cultural/ spiritual sites, non-timber forest products used sustainably, international reputation", 3),
      ("Disadvantages: human-wildlife conflict (crop raiding, livestock predation), restrictions on resource use (timber, grazing, land), limits on roads, power lines, mining and farm expansion", 4),
      ("Disadvantages: management costs, enforcement difficulties (poaching), possible conflicts with residents, unequal sharing of costs and benefits, opportunity cost of development forgone", 3)],
     """Advantages (environmental view):
1. Biodiversity conservation: PAs protect large, intact habitats and the species in them - Bengal tiger, snow leopard, takin, red panda, golden langur, black-necked crane, rare plants and medicinal herbs - and their genetic diversity. Biological corridors connect the PAs so animals can move and populations stay healthy.
2. Watershed and water: forests in PAs regulate the flow of rivers, recharge springs and keep water clean, supporting drinking water, irrigation and hydropower, which is the backbone of the economy.
3. Soil and disaster protection: vegetation on steep slopes reduces erosion, landslides, sedimentation of reservoirs and flash floods.
4. Climate: forests store and absorb carbon, keeping Bhutan carbon negative and helping it adapt to climate change.
5. Other benefits: ecotourism and recreation, scientific research and education, protection of sacred mountains, lakes and cultural landscapes, sustainable use of non-timber forest products, and international recognition.
Disadvantages:
1. Human-wildlife conflict: protected wildlife (wild pigs, deer, bears, tigers, leopards) raids crops and kills livestock, causing losses and anger among farmers living in or near PAs.
2. Restrictions on residents: limits on timber, firewood, grazing, land conversion and hunting reduce livelihood options.
3. Development limits: roads, power lines, mining and industries are restricted or cost more because of the extra environmental requirements, slowing development of remote communities.
4. Costs and enforcement: managing large PAs needs staff, money and equipment; poaching and illegal logging are hard to control in rugged terrain.
5. Unequal costs and benefits: local communities bear most costs while benefits (water, carbon, tourism revenue) go mainly to others, unless benefit sharing is arranged."""),
    ("2. If you were the decision maker, would you allow or prohibit socio-economic development within the protected areas? Justify your answer.", 15,
     [("Clear position taken (e.g. allow limited, sustainable development under conditions) with justification", 3),
      ("Zoning: core zones strictly protected; buffer/ multiple-use zones allow community development (farm roads, schools, BHUs, electricity, water supply) for people living inside PAs", 4),
      ("Conditions: EIA and environmental clearance, conservation management plans, minimal footprint, mitigation, monitoring; no large mining/ industry in core areas", 4),
      ("Justification: people live inside PAs and have a right to development (GNH, equity); integrated conservation and development - ecotourism, community forests, NWFP, payment for ecosystem services, compensation for wildlife damage give people a stake in conservation", 4)],
     """Position: I would allow carefully controlled, sustainable socio-economic development within protected areas, but not development that destroys their core values.
Justification and conditions:
1. People live inside many PAs and depend on them. Under GNH, they have the same right to schools, health services, electricity, safe water, farm roads and income as other citizens. Prohibiting all development would be unfair and would turn people against conservation.
2. Zoning: each PA should have a management plan with zones - core zones strictly protected (no roads, settlements or extraction), and buffer and multiple-use zones where communities can farm, graze and build basic infrastructure.
3. Environmental safeguards: every project needs an EIA and environmental clearance, the least damaging route or site, small footprints, mitigation (e.g. wildlife crossings, slope stabilisation) and monitoring. Large mining, heavy industry and large dams should not be allowed in core areas.
4. Development that supports conservation: ecotourism and homestays, community forests and sustainable harvesting of non-wood forest products, cordyceps rules, payment for ecosystem services, and compensation or insurance for crop and livestock losses give people income and a reason to protect the PA.
5. Participation: communities should take part in planning and benefit from PA revenue.
Thus integrated conservation and development balances the GNH pillars of environmental conservation and socio-economic development; an outright ban or open development would both fail."""),
    ("3. Given the pressure from the increase in population and development, will Bhutan be able to live up to its commitment of maintaining 60 percent of its land under forest cover for all time to come? Discuss.", 15,
     [("Constitutional basis: Article 5 of the Constitution (2008) requires a minimum of 60% of land under forest cover for all time; present cover well above (about 70%) gives a buffer", 3),
      ("Pressures: population growth and urbanisation, hydropower, roads and transmission lines, mining, farm expansion, timber and firewood demand, forest fires, climate change", 4),
      ("Reasons it can be met: strong political and cultural commitment, Forest and Nature Conservation Act, PAs and corridors (over half the country), EIA/ clearance, compensatory afforestation, community forestry, alternative energy (electricity replacing firewood), low population density, rural-urban migration reducing pressure", 5),
      ("Balanced conclusion with conditions: possible if land-use planning, sustainable forest management, control of fires, monitoring of forest cover and enforcement continue", 3)],
     """The 60% minimum forest cover is a constitutional duty (Article 5 of the Constitution of the Kingdom of Bhutan, 2008: a minimum of 60 percent of the country's total land shall be maintained under forest for all time). Today forest cover is about 70%, so there is a buffer.
Pressures that threaten it:
1. Population growth and urbanisation - land for housing, towns and industrial estates.
2. Infrastructure - hydropower projects, reservoirs, roads, farm roads and transmission lines clear forest.
3. Mining and quarrying, especially in the south.
4. Agriculture - expansion of farmland and commercial crops; grazing.
5. Demand for timber and firewood, forest fires, and climate change (pests, drought).
Why Bhutan can meet the commitment:
1. Strong commitment of the Kings, the Government and the people; conservation is a GNH pillar and part of Buddhist values.
2. Laws and institutions: the Forest and Nature Conservation Act, environmental assessment and clearance, compensatory afforestation, and penalties for illegal felling.
3. More than half the country is in protected areas and biological corridors.
4. Community forestry and sustainable forest management give people a stake in forests; plantations on degraded land.
5. Electricity and LPG replace firewood; rural-urban migration and fewer farming households reduce pressure in many areas; population density is low.
Conclusion: Bhutan can maintain at least 60% forest cover if it continues careful land-use planning, avoids unnecessary forest clearing, enforces laws, restores degraded land, controls forest fires and regularly monitors forest cover (e.g. national forest inventory). Without such efforts, the pressures could gradually erode the buffer, so vigilance is needed."""),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Composting.", 12,
     [("Definition: aerobic biological decomposition of organic (biodegradable) waste into humus-like compost", 2),
      ("Advantages: reduces volume of waste going to landfill (organic share of Bhutan's waste is high), produces manure that improves soil and replaces chemical fertiliser, low cost and simple technology, can be done at home/ community, reduces methane from landfills, creates jobs", 5),
      ("Disadvantages: needs segregation at source; only biodegradable waste; slow (weeks to months); odour, flies, leachate if badly managed; needs space and labour; contaminated (plastic, glass, heavy metals) compost has low value; market for compost needed; cold climate slows it", 5)],
     """Composting is the controlled aerobic decomposition of organic waste (kitchen and food waste, vegetable waste from markets, garden waste) by micro-organisms into a stable, humus-like product called compost.
Advantages:
1. A large share of Bhutan's municipal waste is organic, so composting greatly reduces the amount of waste sent to landfill and extends landfill life.
2. Compost is a valuable organic manure that improves soil structure and fertility and can replace chemical fertilisers - in line with organic farming goals.
3. Simple, low-cost technology that can be done at household, school, community or municipal level; creates some jobs.
4. Reduces methane that organic waste would produce in landfills, and reduces leachate.
Disadvantages:
1. Works only for biodegradable waste and needs good segregation at source; mixed waste gives poor compost contaminated with plastics, glass and heavy metals.
2. It is slow (weeks to months) and needs space, labour, turning and moisture control; cold winters slow it down.
3. If badly managed it produces odour, flies, rodents and leachate, causing complaints from neighbours.
4. Needs a market or users for the compost; quality and demand may be low."""),
    ("2. Landfill.", 12,
     [("Definition: disposal of waste on land; sanitary landfill engineered with liner, daily cover, leachate and gas control vs open dumping", 2),
      ("Advantages: can take most kinds of mixed waste, relatively simple and cheaper than incineration, landfill gas can be used for energy, closed site can be reused (park), needed for residues from other methods", 5),
      ("Disadvantages: needs large land - scarce in mountainous Bhutan, siting conflicts; leachate pollutes groundwater/ rivers; methane emissions (greenhouse gas) and fire; odour, flies, stray dogs, birds; slope instability; long after-care; valuable materials lost", 5)],
     """A landfill is a site where waste is disposed of on land. A sanitary landfill is engineered: a lined base, waste compacted in layers and covered daily with soil, leachate and gas collection, and monitoring (e.g. Memelakha landfill for Thimphu). Open dumping is uncontrolled and should be avoided.
Advantages:
1. Can receive almost all types of mixed solid waste, and the residues of other methods (ash, rejects).
2. Simpler and usually cheaper to build and operate than incineration.
3. Landfill gas (methane) can be collected and used for energy.
4. A closed and restored landfill can be used as a park or green space.
Disadvantages:
1. Needs large areas of flat, stable land, which is scarce and costly in mountainous Bhutan; people oppose landfills near them.
2. Leachate can pollute groundwater, springs and rivers if the liner fails or the site is badly run.
3. Decomposing organic waste produces methane (a strong greenhouse gas), which can also cause fires and explosions.
4. Odour, flies, rodents, stray dogs and birds, and windblown litter; slope failures on steep sites.
5. Needs long after-care and monitoring after closure; resources in the waste are lost instead of being recycled."""),
    ("3. Incineration.", 12,
     [("Definition: controlled burning of waste at high temperature, reducing it to ash, flue gas and heat", 2),
      ("Advantages: reduces waste volume by about 90% (mass about 70-80%), saves landfill space, destroys pathogens - suited to infectious medical waste, energy recovery possible, quick, small land area", 5),
      ("Disadvantages: high capital and operating cost and skilled staff; air pollution - dioxins, furans, heavy metals, particulates, acid gases - needs costly pollution control; toxic ash needs safe disposal; Bhutan's waste is wet/ organic with low calorific value; discourages recycling; CO2 emissions", 5)],
     """Incineration is the controlled burning of waste at high temperature (usually above 850 degrees C) in a furnace, which converts it into ash, flue gases and heat.
Advantages:
1. Reduces the volume of waste by about 90% and its mass by about 70-80%, saving scarce landfill space.
2. Destroys pathogens and hazardous organic substances - the preferred method for infectious health-care waste (as used for hospital waste).
3. Heat can be recovered to produce steam or electricity (waste-to-energy).
4. Needs little land and treats waste quickly; reduces odour and pests compared with dumping.
Disadvantages:
1. High capital, operating and maintenance costs and need for skilled operators.
2. Air pollution: burning plastics and mixed waste releases dioxins, furans, heavy metals (mercury, lead), acid gases and particles unless costly pollution control equipment is used and monitored.
3. The ash (especially fly ash) is toxic and must be disposed of in a secure landfill.
4. Bhutan's municipal waste is largely wet organic waste with low calorific value, so it burns poorly and may need extra fuel; small-scale or open burning is very polluting.
5. Discourages waste reduction and recycling, emits carbon dioxide, and the public often opposes incinerators."""),
    ("4. Which method would you recommend for Bhutan, and why?", 14,
     [("Recommendation: an integrated approach following the waste hierarchy (reduce, reuse, recycle first) rather than one method", 3),
      ("Composting for the large organic fraction (at home, community and municipal level) with segregation at source - suits Bhutan's waste composition and organic farming", 4),
      ("Sanitary landfill only for residual, non-recyclable waste (upgrade open dumps); incineration limited to medical/ hazardous waste in proper incinerators or autoclaves, not for mixed municipal waste", 4),
      ("Reasons and support: land scarcity, cost, pollution, small volumes and dispersed settlements; needs Waste Prevention and Management Act 2009 enforcement, awareness, recycling enterprises, fees, polluter pays", 3)],
     """Recommendation: no single method is enough. Bhutan should use an integrated solid waste management system based on the waste hierarchy - reduce, reuse and recycle first, then composting, and landfill only for what is left - with incineration limited to special wastes.
1. Waste reduction and recycling: reduce plastics and packaging, reuse, and collect paper, cardboard, PET bottles, metals and glass for recycling through private and community enterprises.
2. Composting as the main treatment method for the organic fraction, which is the largest share of municipal waste: home composting in rural areas, community and school composting, and municipal composting plants in towns. It is cheap, simple, reduces the load on landfills and produces manure for farming, supporting Bhutan's organic farming goals.
3. Sanitary landfill for residual waste only: open dumps should be upgraded to properly sited and engineered landfills (lined, covered daily, leachate and gas control), shared regionally where possible, because land is scarce.
4. Incineration only for infectious health-care waste and some hazardous waste, in proper incinerators or with autoclaving; it is not recommended for mixed municipal waste because of high cost, air pollution and the wet, low-calorific waste.
Why: this combination suits Bhutan's small, dispersed settlements and waste composition, saves scarce land and money, protects air, water and health, and fits GNH values. It needs segregation at source, collection services, fees (polluter pays), awareness campaigns and enforcement of the Waste Prevention and Management Act 2009 and its regulations."""),
])
PATTERN = STANDARD

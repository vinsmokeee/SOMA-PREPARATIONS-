"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2018 - real paper (PDF sent by the founder; exam date 7 October 2018).
Standard pattern, same as the latest Forestry paper, so it is ADDED to the pattern: 30 MCQs, four short answers x 5,
two case options x 50 (Case I 25/20/5, Case II 20/20/10, as printed). No re-layout needed.
Replaced by new MCQs (marked new): 1 (restoration / rehabilitation / replacement: the terms overlap and "all of the
above" is offered), 13 (cause of water shortage: several options are true), 20 (first community forest at Dozam: web sources
give 1997 for Dozam, the printed options do not match them with certainty), 24 (physiological study of organisms: weak
wording), 26 (immediate human-wildlife conflict measures: options overlap), 28 (role of GBCL: cannot be confirmed),
29 (timber felling permit near water sources: the 1995 Act has been replaced by the 2023 Act, so the clause is out of
date) and 30 (Schedule I of the 1995 Act: current list could not be confirmed).
Keys flagged for a forester to check: 19 (protected area share 51.44%, a Bhutan figure) and 18 (Westoby coined "social
forestry"). Repeats: none found against the live bank (see report).
Web checks: Dozam community forest year - UBC wiki "Community Forest Management in Dozam, Bhutan"
(https://wiki.ubc.ca/Course:FRST270/Wiki_Projects/Community_Forest_Management_in_Dozam_Bhutan) and The Bhutanese
(https://thebhutanese.bt/?p=9414); Forest and Nature Conservation Act 1995 replaced by the 2023 Act (FAOLEX / UNEP LEAP).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2018, batch 1"
GROUP_TAG = "forest2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
 {
  "n": 1,
  "stem": "Where it is impossible to restore a site to its original condition, the establishment on it of a community which is similar to the original is",
  "opts": [
   "Replacement ecology",
   "Restoration ecology",
   "Rehabilitation ecology",
   "All of the above"
  ]
 },
 {
  "n": 2,
  "stem": "Which two plant species of Thymelaeaceae family are used as raw materials for paper making?",
  "opts": [
   "Daphne bholua and Lyonia ovalifolia",
   "Edgeworthia gardneri and Symplocos paniculata",
   "Daphne bholua and Edgeworthia gardneri",
   "All of the above"
  ]
 },
 {
  "n": 3,
  "stem": "Flowers having stamens, pistils, petals and sepals are",
  "opts": [
   "Complete flower",
   "Incomplete flower",
   "Perfect flower",
   "Imperfect flower"
  ]
 },
 {
  "n": 4,
  "stem": "Bhutan is located along the humid East Himalayan Range covering sub-tropical forest type in the Southern Foothills to Alpine type in the Northern High Himalayas. Which one of the following tree species belongs to the Dipterocarpaceae family of a tropical origin found in the Southern Foothills?",
  "opts": [
   "Tectona grandis",
   "Shorea robusta",
   "Alstonia",
   "None of the above"
  ]
 },
 {
  "n": 5,
  "stem": "The geographic source or origin of the seed or any reproductive material is termed as",
  "opts": [
   "Seed origin",
   "Clone seed",
   "Seed orchard",
   "Provenance"
  ]
 },
 {
  "n": 6,
  "stem": "Which one of the following is NOT the beneficial effect of mulching in the forest nursery?",
  "opts": [
   "Lessens both the frequency of watering and amount of water required.",
   "Prevents sown seeds from being exposed.",
   "Suppresses the development of desired tree seeds.",
   "Prevents cracking or hardening of the soil surface."
  ]
 },
 {
  "n": 7,
  "stem": "Which of the following pine species is exotic to Bhutan?",
  "opts": [
   "Pinus excelsa",
   "Pinus roxurghii",
   "Pinus bhutanica",
   "None of the above"
  ]
 },
 {
  "n": 8,
  "stem": "Among the following different pines found in Bhutan, which pine is mainly used for the extraction of resin?",
  "opts": [
   "Pinus wallichiana",
   "Pinus bhutanica",
   "Pinus roxburghii",
   "Pinus patula"
  ]
 },
 {
  "n": 9,
  "stem": "Royal Society for Protection of Nature (RSPN) is a Non-Governmental Organization established in the year 1987 with the objective to conserve Bhutan’s unique environment. Critically endangered White-bellied Heron (Ardea insignis Hume) is one of the priority bird species that the RSPN is protecting. What is the main reason for protecting White-bellied Heron?",
  "opts": [
   "Socially and culturally important.",
   "Population is significantly decreasing.",
   "Rampant poaching by the locals.",
   "Declining of habitats due to developmental activities."
  ]
 },
 {
  "n": 10,
  "stem": "The International Day of Forest 2018 was celebrated around the world with the theme...",
  "opts": [
   "Forests and Clean Environment",
   "Forests and Water",
   "Forests and Energy",
   "Forests and Sustainable Cities"
  ]
 },
 {
  "n": 11,
  "stem": "World Rangers Day is celebrated worldwide to commemorate Rangers killed or injured in the line of duty and to celebrate the work Rangers do to protect the planet’s natural treasures and cultural heritage. When is World Ranger Day celebrated?",
  "opts": [
   "March 22",
   "March 21",
   "June 5",
   "July 31"
  ]
 },
 {
  "n": 12,
  "stem": "The Ramsar Convention on Wetlands of International Importance was signed in 1971 in the city of Ramsar in",
  "opts": [
   "Iran",
   "Kuwait",
   "Iraq",
   "Turkey"
  ]
 },
 {
  "n": 13,
  "stem": "Bhutan is endowed with rich water sources in the form of glaciers, lakes, rivers, streams, springs and wetlands. Ironically, many places within Bhutan faces water shortage both for drinking and irrigation. The reason could be due to",
  "opts": [
   "indiscriminate logging all over the country.",
   "lack of proper planning and infrastructure development.",
   "Global Lake Outburst Flood (GLOF)",
   "rural-urban migration."
  ]
 },
 {
  "n": 14,
  "stem": "Environmental Impact Assessment is one of the fundamental process of any mega-project like hydropower, mining, roads etc. It is being carried out primarily to",
  "opts": [
   "improve the environmental design of the project.",
   "ensures that resources are efficiently and appropriately used.",
   "identify appropriate measures for mitigating the potential impacts of the project.",
   "All of the above"
  ]
 },
 {
  "n": 15,
  "stem": "Three pilot schemes of payment for environmental services (PES) are established in the country with the objective to",
  "opts": [
   "enhance the forest productivity.",
   "meet the demand of forest fuelwood.",
   "benefit both the service providers and users.",
   "reduce forest fire."
  ]
 },
 {
  "n": 16,
  "stem": "Which type of relationship where one of the organisms benefits greatly from the symbiosis, which in other words is one-sided symbiotic relationship, is called",
  "opts": [
   "Symbiosis",
   "Commensalism",
   "Parasitism",
   "Mutualism"
  ]
 },
 {
  "n": 17,
  "stem": "Bhutan is considered as one of the watershed located along the Himalayan Range and comprises of numerous watersheds within it. It is an area of",
  "opts": [
   "Topo-graphically delineated land drained by a river or river systems.",
   "Landform with many water bodies.",
   "Composed of wetland, rivers, springs and lakes.",
   "Forest, land and water bodies."
  ]
 },
 {
  "n": 18,
  "stem": "Social forestry is the practice of forestry on an area outside the forest area for the benefit of the rural and urban communities. The term is coined by",
  "opts": [
   "Ernst Haeckel",
   "Roy Calpham",
   "Tansley",
   "J. C. Westoby"
  ]
 },
 {
  "n": 19,
  "stem": "The total land area under protected area system (National Parks, Wildlife Sanctuaries, Strict Nature Reserve, Royal Botanical Park & Biological Corridor) constitute",
  "opts": [
   "42.71 %",
   "52.40%",
   "51.44 %",
   "51.52%"
  ]
 },
 {
  "n": 20,
  "stem": "Community forest in Bhutan is introduced to encourage people’s participation in promoting sustainable forest management. The first community forest was established at Dozom, Mongar in the year",
  "opts": [
   "1990",
   "1998",
   "1982",
   "1997"
  ]
 },
 {
  "n": 21,
  "stem": "As the country develops, several developmental activities are implemented without much mitigation measures. However, it is necessary to assess those developmental plans before implementation. One of issue is related to drying up of water sources. What is necessary to reduce such happenings in future for similar developments?",
  "opts": [
   "Map hydrogeological (aquifer zone) zone.",
   "Carry out detail environmental impact assessment.",
   "Stakeholder consultation.",
   "All of the above"
  ]
 },
 {
  "n": 22,
  "stem": "The basic instrument used in measuring tree height during the forest inventory is",
  "opts": [
   "Diameter tape",
   "Hypsometer",
   "Digital caliper",
   "Baltimore stick"
  ]
 },
 {
  "n": 23,
  "stem": "The scientific method for measuring the amount of water entering, stored within, and leaving a watershed is",
  "opts": [
   "Hydrologic budget",
   "Water flow",
   "Stored water",
   "All of the above"
  ]
 },
 {
  "n": 24,
  "stem": "The understanding of the physiological functioning of an organisms in relation to their environments is also called",
  "opts": [
   "Behavioral study",
   "Ecological study",
   "Basic natural study",
   "None of the above"
  ]
 },
 {
  "n": 25,
  "stem": "Which one of the following timber species is exotic to Bhutan but widely preferred for its quality?",
  "opts": [
   "Tsuga dumosa,",
   "Larix griffithii",
   "Tectona grandis",
   "Shorea robusta"
  ]
 },
 {
  "n": 26,
  "stem": "Human wildlife conflict is a serious issue in Bhutan. Some of the immediate measures are",
  "opts": [
   "Electric fencing and habitat management.",
   "Habitat enrichment and water management.",
   "Culling and cash incentives.",
   "None of the above"
  ]
 },
 {
  "n": 27,
  "stem": "Bhutan falls within the countries having high forest cover, low deforestation (HFLD). Currently, Bhutan is implementing REDD+ readiness to prepare for the REDD+ Strategy. What is REDD?",
  "opts": [
   "Reducing emission from deforestation and destruction.",
   "Reducing environmental impact from deforestation and degradation.",
   "Reduction of emission from forest degradation and deforestation.",
   "None of the above"
  ]
 },
 {
  "n": 28,
  "stem": "Green Bhutan Corporation Limited (GBCL) is a state-owned enterprise in the agriculture sector. What is the primary role of GBCL?",
  "opts": [
   "Raising of forest nursery.",
   "Plantation in the open areas.",
   "Greening of the urban areas.",
   "All of the above"
  ]
 },
 {
  "n": 29,
  "stem": "In which circumstance does the Forest and Nature Conservation Act clearly states that the permit for timber felling shall not be issued?",
  "opts": [
   "On a steep slope and road sides.",
   "Within 100 feet of the bank or edge of any river, stream, water course or water source.",
   "From the state forest.",
   "Within 100 meter from the settlements."
  ]
 },
 {
  "n": 30,
  "stem": "Which one of the following wild animals is NOT included in Schedule I of Forest and Nature Conservation Act of Bhutan?",
  "opts": [
   "Pigmy Hog",
   "Takin",
   "Golden Langur",
   "Common leopard"
  ]
 }
]"""

CHECK = "Answer key not verified: Bhutan-specific figure or attribution - a forester must confirm it before publishing."
KEY = {
    2: ("c", "Daphne bholua and Edgeworthia gardneri (Thymelaeaceae) provide the bark fibre for traditional Bhutanese paper (dey-sho)."),
    3: ("a", "A complete flower has all four whorls: sepals, petals, stamens and pistil."),
    4: ("b", "Shorea robusta (sal) belongs to Dipterocarpaceae and grows in the southern foothills; teak is Lamiaceae."),
    5: ("d", "Provenance is the geographic origin of seed or other reproductive material."),
    6: ("c", "Mulch helps seedlings; suppressing seed development is not a benefit."),
    7: ("d", "Pinus wallichiana (excelsa), P. roxburghii and P. bhutanica are all native to Bhutan, so none of the listed pines is exotic."),
    8: ("c", "Chir pine (Pinus roxburghii) is the pine tapped for resin in Bhutan."),
    9: ("b", "The white-bellied heron is critically endangered because its population is very small and still declining."),
    10: ("d", "The theme of the International Day of Forests 2018 was Forests and Sustainable Cities."),
    11: ("d", "World Ranger Day is celebrated on 31 July."),
    12: ("a", "The Ramsar Convention was signed in 1971 in Ramsar, Iran."),
    14: ("d", "EIA improves project design, ensures efficient use of resources and identifies mitigation measures - all of the above."),
    15: ("c", "Payment for environmental services is meant to benefit both the service providers (upstream) and the users (downstream)."),
    16: ("b", "Commensalism: one partner benefits and the other is neither helped nor harmed - a one-sided relationship."),
    17: ("a", "A watershed is a topographically delineated area drained by a river or river system."),
    18: ("d", "The term social forestry is credited to J. C. Westoby."),
    19: ("c", "The protected area system covers about 51.44% of Bhutan's land area (NFI 2016 figure)."),
    21: ("d", "Mapping aquifers, detailed EIA and stakeholder consultation all help prevent water sources from drying up."),
    22: ("b", "A hypsometer (e.g. Suunto clinometer, Vertex) is the basic instrument for measuring tree height."),
    23: ("a", "A hydrologic (water) budget accounts for inflow, storage and outflow of water in a watershed."),
    25: ("c", "Teak (Tectona grandis) is not native to Bhutan; hemlock, larch and sal are native."),
    27: ("c", "REDD is Reducing Emissions from Deforestation and forest Degradation; option c is the one worded that way."),
}
FLAG = {18, 19}
T = TOPIC
Q = mcqs(MCQ, KEY, T)
for q in Q:
    if int(q["key"][1:]) in FLAG: q["issues"] = [CHECK]
Q += [
    new_mcq(1, T, "Growing trees together with agricultural crops or livestock on the same piece of land is called:", ["Afforestation", "Agroforestry", "Clear felling", "Coppicing"], "b",
            "Agroforestry combines trees with crops and/or livestock on the same land."),
    new_mcq(2, T, "Which of the following measures most directly helps to recharge springs in a catchment?", ["Building contour trenches and recharge ponds", "Paving the catchment with concrete", "Cutting all trees near the source", "Draining nearby wetlands"], "a",
            "Contour trenches and ponds slow runoff and let water soak into the ground, recharging springs."),
    new_mcq(3, T, "In Bhutan, a Community Forest is managed by:", ["A group of villagers under an approved management plan", "A private timber company", "The army", "A monastery only"], "a",
            "A Community Forest is a state forest area handed to a local community group, which manages it under a management plan approved by the forest department."),
    new_mcq(4, T, "Autecology is the study of:", ["A whole ecosystem", "The relationship of a single species with its environment", "The structure of a community", "Energy flow in a food chain"], "b",
            "Autecology deals with one species and its relation to its environment; synecology deals with communities."),
    new_mcq(5, T, "Which of the following is a non-lethal measure used to reduce crop damage by wild animals such as wild pig?", ["Poisoning", "Electric fencing", "Clearing nearby forest completely", "Hunting all animals"], "b",
            "Electric fencing deters animals without killing them; poisoning and hunting are lethal and illegal for protected species."),
    new_mcq(6, T, "Which gas is mainly taken up by growing forests and stored as carbon in wood?", ["Oxygen", "Nitrogen", "Carbon dioxide", "Methane"], "c",
            "Trees take in carbon dioxide in photosynthesis and store the carbon in their biomass."),
    new_mcq(7, T, "Strips of vegetation left along a stream during logging mainly help to:", ["Protect water quality and stabilise the stream bank", "Increase soil erosion", "Dry out the stream", "Attract pests"], "a",
            "Streamside buffers filter sediment and keep banks stable."),
    new_mcq(8, T, "Which of the following trees fixes nitrogen with the help of Frankia bacteria and is common in agroforestry in Bhutan?", ["Alnus nepalensis", "Pinus roxburghii", "Quercus griffithii", "Picea spinulosa"], "a",
            "Alder (Alnus nepalensis) has root nodules with Frankia that fix atmospheric nitrogen and is widely used in farmland and fallow."),
    saq(1, T, "Bhutan's total land area under forest cover stands at 71% (NFI 2016), one of the highest forest covers in the world. On the other hand, some people argue that \"more trees mean less water\". Should we cut down trees to conserve water? Discuss briefly.",
        [("Trees use water (interception, transpiration), especially fast-growing exotic plantations - partly true", 1.5),
         ("But forests improve infiltration (litter, roots), recharge groundwater, sustain dry-season spring flow, reduce runoff, floods, erosion and sediment; cloud/ fog interception", 2.5),
         ("Conclusion: do not cut; protect and manage forests for water, avoid water-demanding species near sources, restore degraded watersheds", 1)],
        """No, cutting down trees is not the way to conserve water in Bhutan.
It is true that trees use water: leaves intercept rain and roots transpire it back to the air, and fast-growing exotic plantations (such as eucalyptus or dense pine) can reduce stream flow in some studies.
However, natural forests do much more good than harm for water. The litter layer and root channels make the soil porous, so rain soaks in instead of running off; this recharges groundwater and releases it slowly as spring and stream flow in the dry winter. Forests reduce surface runoff, flash floods, soil erosion and landslides, keep water clean and, in montane areas, capture fog and cloud water. When forests are cleared on steep slopes, rain runs off quickly, springs dry up and rivers carry heavy sediment.
So the right approach is to protect and sustainably manage forests in watersheds and spring sheds, avoid planting water-demanding species near water sources, and restore degraded land - not to cut trees."""),
    saq(2, T, "Environmental Impact Assessment (EIA) is one of the fundamental processes of any development activity. What do you understand by EIA? What are the benefits of EIA? Discuss briefly.",
        [("EIA: a systematic process of identifying, predicting and evaluating the likely environmental (and social) impacts of a proposed project before decisions are made, and proposing mitigation and monitoring", 2.5),
         ("Benefits: better project design, avoids/ reduces damage, saves cost, efficient resource use, informed decisions, public participation, legal compliance, sustainable development", 2.5)],
        """EIA is a systematic process of identifying, predicting and evaluating the likely effects of a proposed project (such as a road, hydropower plant or mine) on the environment and on people, before approval is given. It also proposes measures to avoid, reduce or compensate for the harm and a plan to monitor it. In Bhutan it is required by law for projects above set thresholds, and an environmental clearance is needed before work starts.
Benefits: (i) it improves project design and site choice by finding problems early; (ii) it reduces or prevents environmental damage such as loss of forest, landslides, drying of springs and pollution; (iii) it saves money by avoiding costly repairs and delays later; (iv) it ensures that land, water and other resources are used efficiently; (v) it gives decision makers reliable information and involves local people through consultation; (vi) it helps meet national laws and international commitments; and (vii) it supports sustainable development."""),
    saq(3, T, "Bhutan has declared three wetlands of international importance. Name all three sites and say why these sites were declared wetlands of international importance.",
        [("Three sites: Gangtey-Phobji (Phobjikha), Khotokha and Bumdeling", 2), ("Reasons: they meet Ramsar criteria - winter habitat of the vulnerable black-necked crane and other threatened birds, rich biodiversity and unique wetland types, water regulation, culture and livelihoods", 3)],
        """The three Ramsar sites of Bhutan (Wetlands of International Importance) are Gangtey-Phobji (Phobjikha) in Wangdue Phodrang, Khotokha in Wangdue Phodrang, and Bumdeling in Trashiyangtse (Bumdeling Wetland Reserve in the Bumdeling Wildlife Sanctuary).
They were declared because they meet Ramsar criteria: they are important wintering or staging habitat of the vulnerable black-necked crane and other threatened or migratory birds; they hold distinctive wetland types (high-altitude marshes, bogs, streams and meadows) with rich plant and animal diversity; they regulate water and feed rivers; and they are tied to the culture and livelihoods of local communities (for example the annual crane festival at Gangtey). Declaration gives them international recognition and a duty to use them wisely.
(Note for editors: sources differ on which site was designated in which year, so the year is not asked.)""",
        issues=["Ramsar designation details (which sites carry which criterion) written from general knowledge: a forester should confirm."]),
    saq(4, T, "Electric fencing is said to be a proven successful technology in addressing human-wildlife conflict in Bhutan. Is it sustainable and advisable to adopt this technology widely in Bhutan? Discuss briefly.",
        [("Advantages: effective against wild pig, deer, monkeys, elephants if maintained; reduces crop loss, guarding labour; cheap per unit", 1.5),
         ("Limits: cost and maintenance (batteries, solar, vegetation touching wire), community management needed, fragments habitat/ blocks wildlife movement, shock risk, fails in steep or dispersed fields, only protects crops", 2),
         ("Conclusion: advisable where fields are in clusters and a group will maintain it, as part of a package (habitat management, crop choice, guarding, insurance)", 1.5)],
        """Electric fencing has reduced crop damage by wild pig, deer and elephants in many villages, cutting crop loss and the time farmers spend guarding fields at night, and at a modest cost per hectare. But it is not a perfect, stand-alone solution.
Limits: the fence needs regular maintenance (clearing vegetation, repairing wires, batteries or solar panels, earthing), and many fences fail within a few years when nobody is responsible; steep, scattered terraces are hard to fence; long fences can block wildlife movement and fragment habitat; animals such as macaques and monkeys learn to climb or jump it; there is a risk to people and livestock if poorly designed; and it protects crops but not livestock. The cost of fencing a whole country is also high.
Conclusion: it is advisable but not for wide, blanket use. Use it for clustered fields and with an organised user group that owns and maintains it, with training and spare parts; combine it with habitat management, crop choices unattractive to wildlife, guarding, early warning, compensation or insurance and land-use planning."""),
]
C1 = """Case Study I: Pine die-back along the mid-altitudes of the Bhutan Himalayas
Periodic pine die-backs were observed several times in the last few decades, from 1994 to 2018, along the mid-altitudes of the dry river valleys of the Bhutan Himalaya, mainly affecting Pinus wallichiana (blue pine). Initial investigations focused on the biotic factors of the die-back and ruled out any entomological or pathological association. Later research focused on the abiotic factors, mainly rainfall, temperature and soil moisture.
The adverse environmental conditions found to be the possible factors causing pine die-back in the plantation forest are a low soil moisture content (6%), a high evapotranspiration ratio (1.4) and a low aridity index (24.7).
Plantations were carried out several times by both the Field Divisions and the Research Centre along the same site to revegetate the open areas."""
C2 = """Case Study II: Human-wildlife conflict in Bhutan
Human-wildlife conflict remains one of the major issues in Bhutan, leading to abandonment of agricultural fields in rural areas. Despite various strategies, the conflict continues to be a major problem for farmers. Farmers experience crop damage and animal depredation by different wildlife species. Wild pig appeared as a major crop raider compared to Assamese macaque, grey langur and barking deer. Predators (cat family) and others are considered a major cause of livestock depredation. According to the State of the Nation report, 70 percent of farmers reported crop damage by wildlife and about 12 percent reported loss of livestock to wildlife. Rural-urban migration is also partly attributed to human-wildlife conflict.
On the other hand, the National Forest Inventory (Vol. 1, 2016) revealed 71% forest cover of the total area of the country, making a suitable habitat for all types of wildlife. Bhutan falls within the High Forest cover, Low Deforestation (HFLD) countries of the world and is eligible for payments for conservation. Bhutan is currently implementing about USD 9 million of REDD+ Readiness grant."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case("forest2018", 1, T, C1, items=[
    it("As a trained technical expert in forest management, how will you manage the affected forest (pine die-back) to prevent it from further dying?", 25,
       [("Diagnose and map: survey extent, severity, age, aspect, soil depth and moisture; permanent monitoring plots; weather and soil moisture records; confirm abiotic cause", 4),
        ("Sanitation and fire protection: remove dead and dying trees (fuel, wood use), firebreaks, fire watch; no grazing/ lopping", 4),
        ("Reduce water stress: thin overcrowded stands, remove competing weeds, mulch, soil and water conservation (contour trenches, half-moons, small ponds), protect soil cover", 6),
        ("Regenerate: natural regeneration from healthy seed trees; enrichment/ underplanting with drought-tolerant native species, mixed species; seed from suitable provenances", 5),
        ("Management plan and institutions: restrict further blue pine planting on dry sites, involve communities, research-field division cooperation, adaptive management, report and review", 4),
        ("Short-term emergency salvage use of timber where legal", 2)],
       """As a forest manager I would take these steps.
1. Diagnose and monitor: map the die-back area and its severity (age, slope, aspect, soil depth) and set up permanent monitoring plots with rain gauges and soil-moisture and temperature records. Since insects and diseases were ruled out, I would confirm that drought stress (low soil moisture 6%, evapotranspiration ratio 1.4, low aridity index 24.7) is the cause.
2. Sanitation and protection: remove dead and dying trees for local use where permitted, because dead pine is a fire hazard; make fire lines and keep watch in the dry season; stop grazing, lopping and fuelwood cutting in the stand so soil cover and seedlings survive.
3. Reduce water stress on the surviving trees: thin over-dense stands so fewer trees share the limited water, weed around trees, mulch with litter or grass, and build soil and water conservation works such as contour trenches, half-moon pits and small ponds to hold monsoon water.
4. Regenerate: encourage natural regeneration under healthy seed trees; underplant or enrich with drought-tolerant native species, in mixtures rather than pure blue pine stands; use seed from suitable (drier-site) provenances.
5. Adapt the plan: stop repeating blue pine plantations on the same dry sites; work with the Research Centre and local communities; and review results each year (adaptive management).
Salvage of useful timber should be allowed under permit so that value is not wasted."""),
    it("If the problem is related to the adverse site conditions stated above, is it still beneficial and advisable to carry out extensive plantation in these areas? What alternative measures will you carry out to address the issue of pine dying?", 20,
       [("Not advisable: repeated plantations of the same species on a dry, water-limited site fail; waste money and seedlings; may deplete soil moisture further", 5),
        ("Site-species matching: choose species adapted to dry valleys (drought-tolerant native pines/ shrubs/ broadleaves), small trials first", 4),
        ("Alternatives: assisted natural regeneration, protection/ closure, soil and water conservation, agroforestry or silvopasture, shrubs and grass cover", 6),
        ("Research and monitoring; climate-smart plans; involve communities; limit planting to sheltered sites with better soil moisture", 5)],
       """No, extensive planting of the same species is not advisable. If the die-back is caused by an unsuitable climate and soil (very low soil moisture, high evaporative demand, low aridity index), more blue pine seedlings will die again, wasting money, labour and seedlings and possibly drying the soil further.
Alternative measures:
(i) Match species to site: choose species that tolerate dry conditions (for example local drought-tolerant pines and broadleaves, shrubs and nitrogen-fixing species), starting with small trials at different aspects and altitudes before scaling up.
(ii) Assisted natural regeneration: protect the site from fire and grazing and help seedlings of species already growing there; natural seedlings are better adapted.
(iii) Improve the site: contour trenches, half-moons, mulch and ground cover to catch rain and cut evaporation; plant on moister, sheltered pockets and north-facing slopes.
(iv) Land-use alternatives: agroforestry, fodder and shrub cover where forest is not suitable.
(v) Research and monitoring with the Research Centre on species, seed sources and climate trends, and involve local communities so plantations are protected."""),
    it("Will you advise planting deciduous broad-leaved species in the affected sites? Please justify your viewpoint.", 5,
       [("Yes, conditionally: deciduous broadleaves drop leaves in the dry season and so lose less water; native species adapted to dry valleys; litter improves soil moisture and fertility", 3),
        ("Caveats: choose only species proven on such sites, test first, mixed planting, protect from browsing; not a guaranteed fix, depends on soil depth", 2)],
       """Yes, but only in a careful, tested way. Deciduous broadleaved species shed their leaves in the dry winter and spring, so they lose much less water than evergreen conifers in the driest season; their leaf litter adds organic matter that holds moisture and improves soil. Native species adapted to dry valleys would also add diversity and reduce the risk that one pest or drought kills the whole plantation. I would first test a few native deciduous species in small plots, plant them in mixtures, and protect them from grazing and fire. They are not a guaranteed solution on very thin, dry soils, so site conditions and survival data must guide further planting."""),
])
Q += case("forest2018", 2, T, C2, items=[
    it("Habitat enrichment is one strategy for conflict control. However, despite the huge forest cover, the conflict still exists in Bhutan. Discuss long-term measures to reduce human-wildlife conflict.", 20,
       [("Habitat: improve quality, not just area - enrich with food plants and water, restore degraded forest, biological corridors, control invasive weeds", 4),
        ("Land-use and farming: crop choice (less palatable crops, spices), buffer crops, fenced clusters, land consolidation, livestock management (night corrals, herders), improved husbandry", 5),
        ("Technology and prevention: electric fencing groups, early warning, guarding, solar lights, predator-proof sheds", 4),
        ("Social and economic: compensation/ insurance schemes, community-based management, awareness, benefit-sharing from conservation/ ecotourism, REDD+/ conservation payments", 4),
        ("Policy and research: land-use planning, monitoring of conflict data, research on wildlife populations, adaptive management", 3)],
       """Forest cover alone does not stop conflict, because animals still enter fields when forest quality is poor or crops are more attractive than natural food. Long-term measures:
1. Habitat management: improve habitat quality, not just area - enrich forests and meadows with wild food plants and water sources, restore degraded forest, keep biological corridors connected, and control invasive weeds that reduce wild food.
2. Farming and land use: grow crops that animals dislike (for example spices, cardamom, ginger, mustard) in vulnerable fields, keep buffer crops, consolidate and fence compact fields, avoid cultivating right beside forest edges, and improve livestock husbandry with night corrals and herding.
3. Prevention technology: community-managed electric fences, early warning and guarding groups, solar lights and predator-proof sheds.
4. Social and economic measures: compensation or insurance schemes for crop and livestock loss, awareness and training, community participation, and sharing benefits from conservation (ecotourism, payments for ecosystem services, REDD+ conservation finance) so that people tolerate wildlife.
5. Policy and research: land-use planning that avoids new conflict hot spots, keeping a database of conflict cases, monitoring wildlife populations, and reviewing the strategy regularly."""),
    it("What could be the continuing reasons of human-wildlife conflict besides the several measures in place such as electric fencing, guarding, etc.?", 20,
       [("Wildlife population increase and range expansion due to strong conservation, wildlife protected by law; animals lose fear of humans", 4),
        ("Habitat degradation, fragmentation, shortage of natural food/ water, invasive plants; forest regrowth next to fields", 4),
        ("Land-use change: farmland left fallow near forest, new roads, settlements and development pushing wildlife into fields; crops attractive and easy food", 4),
        ("Weak maintenance/ implementation of measures: electric fences not maintained, guarding reduces as labour is short (rural-urban migration), poor livestock management", 4),
        ("Climate change, limited compensation/ incentives, limited awareness, lack of data and coordination", 4)],
       """Even with fences and guarding, conflict continues for several reasons.
(i) Wildlife is increasing and spreading because of Bhutan's strong protection laws and large forest cover; animals such as wild pig, macaques and tigers/ leopards move into villages and lose their fear of people.
(ii) Habitat quality: degraded, fragmented or invaded forests offer less natural food and water, and crops and livestock are easier and richer food.
(iii) Land-use change: fields abandoned next to forest turn into scrub that hides animals, and new roads, settlements and development push wildlife closer to farms.
(iv) Weak maintenance and labour shortage: electric fences are often left unmaintained and guarding drops because young people migrate to towns, so fields and livestock are left unprotected - and abandonment of fields increases the problem further.
(v) Poor livestock management (free grazing in forest) raises predation.
(vi) Climate change alters food supply and animal movement, and there is limited compensation, awareness, data and coordination among agencies and communities."""),
    it("What are your strategies in addressing the issues of increasing human-wildlife conflict in Bhutan?", 10,
       [("Integrated national strategy: planning, zoning, corridors, using conflict data; clear responsibility of agencies and communities", 3),
        ("Local measures: community-managed fencing/ guarding, crop choice, livestock husbandry, compensation or insurance", 4),
        ("Use of conservation finance (REDD+, HFLD payments) to support farmers; awareness; monitoring and review", 3)],
       """My strategy would be integrated and community-based.
1. Plan: set up a national and local human-wildlife conflict plan using data on conflict hot spots, wildlife numbers and crop and livestock loss; use land-use zoning and keep biological corridors connected.
2. Act locally: organise farmers into groups that own and maintain electric fences and guarding, promote crops unattractive to wildlife and better livestock management (night corrals, herders), and enrich habitat so animals find food in the forest.
3. Reduce the economic burden: provide crop and livestock insurance or compensation and income from conservation, ecotourism and non-wood forest products, funded partly by REDD+ and other payments Bhutan is eligible for as a HFLD country.
4. Build capacity and awareness: train communities and forest staff, share good practices and strengthen cooperation between forestry, agriculture, livestock, local government and communities.
5. Monitor and adapt: record incidents, evaluate which measures work and update the plan regularly."""),
])
PATTERN = STANDARD

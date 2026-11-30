"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Standard pattern, same as the 2024 Forestry paper (the latest), so it is ADDED to the pattern. Marks already match the
latest layout (30 MCQ, 4 short answers x 5, Case I or II x 50; case questions 15 + 15 + 10 + 10 as printed).
Short answer 1 ("2 reasons") shown as 2.5 + 2.5; short answer 4 printed no part marks: shown as 2.5 + 2.5.
Repeats of questions already live for Forestry (not loaded again; 2022 recorded as an appearance): MCQ 8 (most drought-
resistant conifer = 2023 MCQ 6), 9 (why DBH is measured = 2023 MCQ 15), 12 (natural polymer in paper = 2023 MCQ 12),
13 (primary succession = 2023 MCQ 14), 14 (ecological footprint = 2023 MCQ 13), 17 (intra-specific competition =
2023 MCQ 18), 19 (retrogressive succession), 27 (clear-cut experimental watershed = 2023 MCQ 28), short answer 3
(innovative waste management ideas = 2023 short answer 3). Not padded with invented questions.
Replaced by new MCQs (marked new): 11 (upper tree limit in Bhutan - figure not confirmable), 18 (both Cryptomeria and
weeping willow are introduced), 20 (bamboo flowering interval differs by species), 21 (number of PAs: 10 or 18 with the
corridors), 22 (timber price - opinion, no single answer), 24 (tiger - c and d both defensible), 28 (FNCA 1995
Schedule I list not confirmable), 29 (reasons for phasing out tseri - no defensible option).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2022, batch 1"
GROUP_TAG = "forestry2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
{
"n": 1,
"stem": "The cultivation of forest trees, or woodland management for timber and other wood products is:",
"opts": [
"Aviculture",
"Agro-forestry",
"Silviculture",
"Forest ecology"
]
},
{
"n": 2,
"stem": "A branch of science which deals with the trees and its association with the non-woody perennial:",
"opts": [
"Agro-forestry",
"Forest management",
"Plantation forestry",
"Forestry"
]
},
{
"n": 3,
"stem": "A process used to predict the environmental consequences or effects of a proposed major developmental project and to plan appropriate measures to reduce the effects:",
"opts": [
"Environment and social safeguard systems (ESS)",
"Environmental impact assessment (EIA)",
"Forest clearance approval",
"None of the above"
]
},
{
"n": 4,
"stem": "The onset of Monsoon South Asia starts from West to East along the Himalayan Range and Bhutan is located in the midst of eastern Himalayas. The monsoon reaches Bhutan annually in the month of:",
"opts": [
"May",
"July",
"August",
"June"
]
},
{
"n": 5,
"stem": "Bhutan has four major river systems and several smaller tributary rivers and streams. The sources of water feeding into the river system comes from:",
"opts": [
"Glaciers",
"wetlands",
"Forest watersheds",
"All of the above"
]
},
{
"n": 6,
"stem": "The evergreen board-leaved forest constitutes major forest types of Bhutan. Among many species of Oak (Quercus), one of the following oak is a deciduous and serves as useful resource for the people:",
"opts": [
"Quercus lanata",
"Quercus semecarpifolia",
"Quercus lamelosa",
"Quercus griffithii"
]
},
{
"n": 7,
"stem": "The International Day of Forests is observed on March 21 every year. The Theme for International Day of Forests of this year (2022) is:",
"opts": [
"Forest restoration: a path to recovery and well-being",
"Forest and Education",
"Forest & Biodiversity",
"Forests and sustainable production and consumption"
]
},
{
"n": 8,
"stem": "Owing to the geographical setting of the country, Bhutan has different forest types from sub- tropical along the southern foothills to dry-pine dominated along the valley bottom slopes of the inner river valleys to alpine types in the northern high mountains. Among the following conifer species, which conifer is relatively drought resistant?",
"opts": [
"Tsuga dumosa",
"Pinus excelsa,",
"Abies densa",
"Pinus roxburghii"
]
},
{
"n": 9,
"stem": "The Department of Forest and Park Services has recently completed the second National Forest Inventory. During the inventory one of the parameters measured was diameter at breast height (DBH) of a tree. What is the importance of measuring DBH (diameter) of a tree?",
"opts": [
"Understand the population dynamics of a forest",
"Estimate the biomass",
"Calculate the forest diversity",
"All of the above"
]
},
{
"n": 10,
"stem": "Bark beetle is one of the most destructive forest pests in Bhutan. The outbreak of bark beetle in the mixed conifer forests of Bhutan was reported as early as 1975 from the western part of Bhutan (Schmutzenhofer 1988, Chhetri 1990). The spread of bark beetle infection can be controlled through",
"opts": [
"keeping the infected trees in the forest ecosystem.",
"selectively felling the infected trees.",
"buried the infected logs under the soil.",
"felling and extracting the infected trees from the site."
]
},
{
"n": 11,
"stem": "Altitudinally, Bhutan extends from about 100 m a.s.l. along the southern foothills to more than 7000 m a.s.l. in the northern high Himalayas. The growth of trees is limited by climatic conditions and hence the upper limit of the tree growth is accepted above:",
"opts": [
"4000 m a.s.l",
"3500 m a.s.l",
"4800 m a.s.l",
"5000 m a.s.l"
]
},
{
"n": 12,
"stem": "Trees are felled for various purposes besides as timber. Natural raw materials extracted from plants are widely used in manufacturing paper. Which of the following natural polymer is used in paper making?",
"opts": [
"Chitin",
"Keratin",
"Cellulose",
"Elastin"
]
},
{
"n": 13,
"stem": "The establishment of vegetation in an open barren area through natural process is termed as:",
"opts": [
"Reforestation",
"Natural regeneration",
"Secondary succession",
"Primary succession"
]
},
{
"n": 14,
"stem": "The impact of a person or community on the environment, expressed as the amount of land required to sustain their use of natural resources:",
"opts": [
"Ecological footprint",
"Carbon footprint",
"Foot print",
"None of the above"
]
},
{
"n": 15,
"stem": "Blue pine and Chir pine are the dominant conifers in the mid dry valleys of Bhutan Himalayas. These two pines are known to have colonized the disturbed, abandoned and fallow land after the inaction of Forest Act of 1969. The colonization pattern is called:",
"opts": [
"Primary succession",
"Regeneration succession",
"Secondary succession",
"Inhibition"
]
},
{
"n": 16,
"stem": "A total of 8.61 % of the total land area of Bhutan falls under the biological corridors (BCs) which provides linkages and connectivity between the various protected areas. The 8 BCs were declared as gift to the earth and people of Bhutan in:",
"opts": [
"1998",
"1997",
"2001",
"1999"
]
},
{
"n": 17,
"stem": "An interaction in population ecology, whereby members of the same species compete for limited resources are called:",
"opts": [
"Extra specific competition",
"Competition",
"Intra specific competition",
"None of the above"
]
},
{
"n": 18,
"stem": "Introducing of alien (exotic) plants/trees are not encouraged by the law and may lead to environmental challenges in the ecosystems if introduced. One of the following plant species is introduced species and is of ecological concern in Bhutan:",
"opts": [
"Populus ciliata",
"Salix babylonica",
"Cryptomeria japonica",
"Pinus roxburghii"
]
},
{
"n": 19,
"stem": "A successional change, usually from an existing climax community, leading to a less diverse and less structurally complex community is called:",
"opts": [
"Retrogressive succession",
"Allogenic succession",
"Progressive succession",
"All of the above"
]
},
{
"n": 20,
"stem": "Mass bamboo flowering was observed since 2008 in Bhutan. The three gregarious flowering of bamboos in Bhutan were observed viz.; Borinda grossa, Thamnocalamus spathiflorus and Yushania microphylla, a temperate bamboo species along Dochula, Pelela and Yotongla respectively. The drying of bamboo is a natural phenomenon and it occurs once in every:",
"opts": [
"Life time",
"Decade",
"50 years",
"Every alternate year"
]
},
{
"n": 21,
"stem": "The protected area (PA) network of Bhutan constitutes 51.44 % of the total land area; The PA network consists of National Parks, Wild life Sanctuaries, Strict Nature Reserve and Biological corridors. The total number of PAs in the country is:",
"opts": [
"10",
"20",
"17",
"18"
]
},
{
"n": 22,
"stem": "Bhutan has total forest coverage of 71 % of the country’s total geographical area. Yet the timber prices in the market are still high. This is because of",
"opts": [
"limited saw mills.",
"limited logging area.",
"high cost of logging.",
"All of the above"
]
},
{
"n": 23,
"stem": "Dwarf mistletoe (Arceuthobium minutissimum) is a leafless parasitic plant considered as the the smallest known dicotyledonous plant. It is very common to occur on the following tree species:",
"opts": [
"Pinus roxburghii",
"Picea spinulosa",
"Tsuga dumosa",
"Pinus wallichiana"
]
},
{
"n": 24,
"stem": "Habitat improvement and waterhole managements are considered as an important activity for Tiger conservation in Bhutan. Why tiger is important in the ecosystem when this very particular animal preys on the domestic livestock?",
"opts": [
"Represents power and strength",
"Revered creature",
"Represents health of ecosystem",
"All of the above"
]
},
{
"n": 25,
"stem": "What distinguishes a keystone predator?",
"opts": [
"It is extremely abundant.",
"It regulates its prey below the carrying capacity of the habitat.",
"It is a specialist, meaning that it preys on only one species.",
"It has a large impact on the community, even though it is not particularly abundant."
]
},
{
"n": 26,
"stem": "Which of the following ecosystems would you expect to have the highest productivity?",
"opts": [
"Tropical wet forest",
"Boreal forest",
"Sub-tropical desert",
"Temperate grassland"
]
},
{
"n": 27,
"stem": "In an experimental watershed under clear-cutting of vegetation, what effect do you expect on the ecosystem dynamics?",
"opts": [
"It increased aboveground biomass.",
"It increased secondary production.",
"It increased nutrient export.",
"It increased the pool of soil organic matter."
]
},
{
"n": 28,
"stem": "Which one of the following tree species falls under Schedule-1 of the Forest and Nature Conservation Act of Bhutan, 1995?",
"opts": [
"Cupresus coryneyana",
"Tectona grandis",
"Aquilaria malaccensis",
"Shorea robusta"
]
},
{
"n": 29,
"stem": "Tseri (Shifting cultivation) is one of the agricultural systems practiced widely in the sub-tropical and the broad-leaved forests of Bhutan in the past. Why tseri practice is phased out in Bhutan?",
"opts": [
"Lower crop yield",
"Labor intensive",
"Poor soil",
"None of the above"
]
},
{
"n": 30,
"stem": "When forested habitats are fragmented, why does their quality decline?",
"opts": [
"Trees on the edge of the fragments are frequently blown down",
"The edges of the forests are exposed to more sunlight, which increases temperatures and decreases humidity",
"Weedy species from the deforested areas invade the edge.",
"All of the above"
]
}
]"""
FIX = {2: {"stem": "A branch of science which deals with trees and their association with crops, livestock and other non-woody perennials:"},
       6: {"stem": "The evergreen broad-leaved forest constitutes a major forest type of Bhutan. Among the many species of oak (Quercus), one of the following oaks is deciduous and serves as a useful resource for the people:",
           "opts": ["Quercus lanata", "Quercus semecarpifolia", "Quercus lamellosa", "Quercus griffithii"]},
       10: {"opts": ["keeping the infected trees in the forest ecosystem.", "selectively felling the infected trees.", "burying the infected logs under the soil.", "felling and extracting the infected trees from the site."]},
       15: {"stem": "Blue pine and Chir pine are the dominant conifers in the mid dry valleys of the Bhutan Himalayas. These two pines are known to have colonized the disturbed, abandoned and fallow land after the enactment of the Forest Act of 1969. The colonization pattern is called:"},
       23: {"stem": "Dwarf mistletoe (Arceuthobium minutissimum) is a leafless parasitic plant considered to be the smallest known dicotyledonous plant. It very commonly occurs on the following tree species:"}}
KEY = {
    1: ("c", "Silviculture is the growing and tending of forest trees for timber and other products."),
    2: ("a", "Agroforestry combines trees with crops, livestock and other non-woody perennials on the same land."),
    3: ("b", "Environmental impact assessment (EIA) predicts the effects of a project and plans mitigation."),
    4: ("d", "The south-west monsoon usually reaches Bhutan in June."),
    5: ("d", "Bhutan's rivers are fed by glaciers, wetlands and forested watersheds."),
    6: ("d", "Quercus griffithii is a deciduous oak; its leaves are collected as litter and fodder. The other three are evergreen."),
    7: ("d", "The 2022 theme was 'Forests and sustainable production and consumption'."),
    10: ("d", "Infested trees must be felled and removed (or debarked) from the site so the beetle broods cannot spread."),
    15: ("c", "Colonisation of disturbed, abandoned or fallow land (soil already present) is secondary succession."),
    16: ("d", "The biological corridors were declared in 1999 as a 'Gift to the Earth'."),
    23: ("d", "Arceuthobium minutissimum parasitises blue pine (Pinus wallichiana), as the case study also states."),
    25: ("d", "A keystone predator has a large effect on the community relative to its abundance."),
    26: ("a", "Tropical wet forests have the highest net primary productivity of land ecosystems."),
    30: ("d", "Edge effects - windthrow, more light and heat, less humidity and invasion by weeds - all lower habitat quality."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "The altitude above which trees cannot grow because the growing season is too cold and short is called the", ["treeline", "snowline", "permafrost line", "cloud line"], "a",
            "The treeline is the upper limit of tree growth, set mainly by low temperature."),
    new_mcq(2, T, "Which of the following is a well-known invasive alien plant in the forests and grasslands of the Eastern Himalayas?", ["Lantana camara", "Rhododendron arboreum", "Quercus griffithii", "Abies densa"], "a",
            "Lantana camara, native to tropical America, has invaded forests across South Asia; the other three are native species."),
    new_mcq(3, T, "Bamboo species that flower only once in their life and then die are described as", ["monocarpic", "polycarpic", "evergreen", "apomictic"], "a",
            "Monocarpic plants flower and seed once, then die - typical of gregarious bamboo flowering."),
    new_mcq(4, T, "Which category of protected area gives the strictest protection, with no human use except scientific research and monitoring?", ["Strict nature reserve", "National park", "Wildlife sanctuary", "Biological corridor"], "a",
            "A strict nature reserve (IUCN category Ia) is set aside for science and protection only."),
    new_mcq(5, T, "The value of standing trees before felling - the market price of the timber minus the costs of harvesting and transport - is called the", ["stumpage value", "salvage value", "royalty", "sawn timber price"], "a",
            "Stumpage value is what the standing tree is worth after logging and transport costs are taken off."),
    new_mcq(6, T, "Tiger is an apex predator. Removing apex predators from a forest ecosystem usually leads to", ["more herbivores and overbrowsing of vegetation", "fewer herbivores", "more plant regeneration", "no change in the food web"], "a",
            "Without top predators, deer and other herbivores increase and overbrowse regeneration - a trophic cascade."),
    new_mcq(7, T, "Under CITES, species threatened with extinction, in which commercial international trade is generally prohibited, are listed in", ["Appendix I", "Appendix II", "Appendix III", "Appendix IV"], "a",
            "CITES Appendix I lists species threatened with extinction; commercial trade is banned."),
    new_mcq(8, T, "Shifting cultivation becomes unsustainable mainly when", ["the fallow period becomes too short for soil fertility and forest to recover", "the fallow period is longer than 15 years", "farmers grow mixed crops", "the plots are small"], "a",
            "With growing population pressure, short fallows do not let soil and vegetation recover, causing erosion and degradation."),
    saq(1, T, "Biological corridors (BCs) constitute 8.61% of the total land area and connect the protected areas. State 2 reasons why BCs are important.",
        [("Reason 1 explained, e.g. allow wildlife (tiger, elephant, takin) to move between protected areas for food, mates and seasonal migration", 2.5),
         ("Reason 2 explained, e.g. gene flow - avoid inbreeding/ isolation of small populations; or resilience to climate change (species shift range); or protect watersheds and ecosystem services", 2.5)],
        "1. Movement and dispersal: corridors link the national parks and wildlife sanctuaries so wide-ranging animals such as tigers, elephants, takins and leopards can move between them for food, mates, territory and seasonal migration; without them each protected area becomes an isolated 'island'.\n"
        "2. Genetic exchange and long-term survival: by allowing gene flow between populations, corridors prevent inbreeding and local extinction of small, isolated populations, and they let species shift their range up or down slopes as the climate changes. (Other valid reasons: they protect forests and watersheds between protected areas and the ecosystem services these provide.)"),
    saq(2, T, "Payment for environmental services (PES) is adopted as a means to reward upland land managers/ communities for ecosystem services provided. Is this mechanism sustainable?",
        [("PES explained: voluntary transaction - downstream users (buyers) pay upstream managers (sellers) for a well-defined service, e.g. clean water, conditional on agreed land use", 1.5),
         ("Sustainable when: clear service and users willing to pay, secure long-term funding, conditionality and monitoring, fair benefit sharing, legal/ institutional backing, community ownership", 2),
         ("Limits/ risks: dependence on donor or project funding, low payments, hard to measure service, elite capture, high transaction costs; reasoned stand", 1.5)],
        "PES is a voluntary arrangement in which the users of an ecosystem service (for example a town's water users or a hydropower plant downstream) pay the upland communities who manage the land that provides it, on condition that they keep the agreed practices - protecting forests around water sources, controlling grazing, fire and erosion. In Bhutan it has been piloted for drinking-water sources (for example Yakpugang in Mongar).\n"
        "It can be sustainable if the service is clearly defined and valued, the buyers are willing and able to keep paying (built into water tariffs or hydropower revenue rather than one-off project money), payments are conditional and monitored, benefits are shared fairly within the community, and there is legal and institutional support.\n"
        "It is not sustainable when it depends on donor funds that end, payments are too small to change behaviour, the link between land use and the service cannot be shown, or transaction costs are high. Stand: PES is sustainable only when designed with a secure, user-based funding source and good governance."),
    saq(4, T, """Define the following terms:
a) Nurse log (2.5 marks)
b) Primary succession (2.5 marks)""",
        [("a) Fallen, decaying tree trunk that provides a moist, nutrient-rich, raised seedbed for seedlings (e.g. hemlock, spruce, fir regeneration); free of competition and pathogens on the forest floor", 2.5),
         ("b) Establishment of vegetation on bare, newly exposed ground with no soil or previous life (rock, lava, glacial moraine, landslide scar); pioneers (lichens, mosses) build soil; slow progression to climax", 2.5)],
        """a) A nurse log is a fallen tree trunk that, as it decays, provides a raised, moist and nutrient-rich seedbed on which seedlings (for example hemlock, spruce and fir in moist conifer forests) germinate and grow, away from the competition, thick litter and fungal pathogens of the forest floor. Later the trees may stand in a row on 'stilt' roots where the log has rotted away.
b) Primary succession is the development of vegetation on bare ground where no soil or previous community existed - for example bare rock, a fresh glacial moraine, a lava flow or a deep landslide scar. Pioneer species such as lichens and mosses colonise first and slowly build soil; they are followed by herbs, shrubs and finally trees until a stable climax community develops. It is much slower than secondary succession."""),
]
C1 = """CASE I: Blue pine forests and its resources.
Blue pine forests are distributed along the mid-altitude temperate forests of Bhutan such as Bumthang, Phobjikha & Khotokha in Wangduephodrang, Thimphu, Paro, Haa and a part of Trongsa & Chukha Dzongkhag covering an area of 800.24 km² (LCMP, 2010). Blue pine forests appear as transitional forest between human use landscape and natural mixed conifer forest, and are monospecific (single species dominant) and occasionally mixed with oak, hemlock, spruce with understory of Lyonia, Rosa, Pieris, Berberis spp etc. Blue pine timbers are one of the most widely used timbers in the construction sector. Ecologically, blue pine regenerates profusely on newly disturbed landscapes and clear-felled sites within its ecological range.
Blue pine is prone to attack by mistletoes such as Arceuthobium minutissimum and Taxillus kaempferi. The mistletoe-infested trees are weakened and are prone to secondary attacks by insects, including bark beetle."""
C2 = """CASE II: Forests and climate
Bhutan is located in the midst of the eastern Himalayas and is a mountainous country with limited arable land along the river valleys. Bhutan is the only country with its constitution mandated to keep 60 % forest cover for all time to come and currently Bhutan has 71 % forest cover. Bhutan emits 3.8 Mt CO₂e per year (GHG) and sequesters 9.4 Mt CO₂e per year and is currently carbon negative.
However, mountainous terrain coupled with climate change, and considering the sensitivity of the fragile mountainous ecosystem, Bhutan is likely to be impacted severely if our developmental activities are not carefully planned with effective mitigation plans in place."""
Q += case("forestry2022", 1, T, C1, items=[
    ("1. What are the silvicultural practices recommended for the improvement of blue pine timber quality?", 15,
     [("Regeneration: natural regeneration on cleared/ disturbed sites (small clear-fell or seed-tree/ shelterwood coupes), dense initial stocking for straight stems and natural pruning; enrichment planting with good seed sources", 4),
      ("Tending: weeding/ cleaning, pre-commercial and commercial thinning to favour best-formed trees, pruning of lower branches for knot-free timber", 5),
      ("Health: sanitation felling and removal of mistletoe-infested, diseased and bark beetle-attacked trees; fire and grazing control", 4), ("Rotation/ harvest planning and protection of residual trees during logging", 2)],
     "1. Regeneration: blue pine is light-demanding and regenerates well on exposed mineral soil, so use small clear-fell, seed-tree or shelterwood coupes and allow dense natural regeneration (or plant seedlings from selected good-quality seed stands). Dense early stocking produces straight stems and natural pruning of lower branches.\n"
     "2. Tending: weeding and cleaning of shrubs (Lyonia, Pieris, Berberis) in young stands; pre-commercial thinning to remove forked, crooked and suppressed stems; later commercial thinnings to give the best-formed trees space to grow in diameter; artificial pruning of lower branches to produce knot-free timber.\n"
     "3. Forest health: sanitation and salvage fellings to remove trees infested with dwarf mistletoe (Arceuthobium, Taxillus) and bark beetle-attacked or diseased trees, removing the material from the site; protect stands from fire and heavy grazing, which damage regeneration and cause fire scars and rot.\n"
     "4. Management: an appropriate rotation age, harvest in planned coupes under a management plan, and careful felling and extraction so remaining trees are not damaged."),
    ("2. What is the scientific name of blue pine and why is blue pine timber widely used in the construction sector? Name any three Pinus species found in Bhutan.", 15,
     [("Pinus wallichiana (syn. P. excelsa, P. griffithii)", 3), ("Reasons: easily available near settlements and roads, fast growth, straight tall bole, light, easy to saw and work, good strength-to-weight, takes nails/ paint, cheaper than other timbers, resinous - fairly durable when seasoned", 6),
      ("Three species: Pinus wallichiana (blue pine), P. roxburghii (chir pine), P. bhutanica (Bhutan pine); also others reported (e.g. P. kesiya)", 6)],
     "The scientific name of blue pine is Pinus wallichiana (also known as P. excelsa or P. griffithii).\n"
     "It is widely used in construction because: it grows near settlements and roads in the dry valleys, so it is easy to extract and abundant; it grows fast and regenerates profusely; it has a tall, straight, cylindrical stem giving long, clear timber; the wood is light, soft and easy to saw, plane and nail, yet strong enough for frames, beams, floors, doors and windows; it seasons well and its resin gives it fair durability; and it is cheaper than broadleaved hardwoods and higher conifers.\n"
     "Three pine species found in Bhutan: Pinus wallichiana (blue pine), Pinus roxburghii (chir pine) and Pinus bhutanica (Bhutan white pine)."),
    ("3. As a trained forester, do you recommend creating blue pine plantations on a large scale to meet the timber demand?", 10,
     [("Clear stand with reasons", 2), ("For: fast growth, regenerates easily, high demand, reduces pressure on natural forests, uses degraded land in its range", 3),
      ("Against/ cautions: monoculture - low biodiversity, pests (mistletoe, bark beetle), fire risk, soil acidification/ water, should not replace natural forest; recommend mixed species, within ecological range, on degraded land with management plans", 5)],
     "Stand (one reasonable view): blue pine plantations are useful, but should be created at a moderate scale on degraded and suitable land, not as large single-species plantations replacing natural forest.\n"
     "For: blue pine grows fast, regenerates and establishes easily, and its timber is in high demand, so plantations can meet construction needs and reduce pressure on natural mixed conifer and broadleaved forests; it can restore degraded land within its natural range.\n"
     "Against large monocultures: they support little biodiversity; they are highly susceptible to mistletoe, bark beetle outbreaks and fire (pine needles and resin are very flammable); they may increase soil acidity and reduce water yield; and they can replace natural habitats.\n"
     "Recommendation: plant within its ecological range on degraded or abandoned land, mix with broadleaved species, use good seed sources, keep firebreaks and buffer zones along streams, and manage with thinning, sanitation and fire protection under an approved plan."),
    ("4. Blue pine forests are prone to forest fire and most of the fire cases are reported from the pine zones. What management options do you recommend to mitigate such incidences?", 10,
     [("Prevention: awareness, control of burning (pasture, tseri, debris, cigarettes), enforcement of fire rules/ permits, community forest fire groups", 3),
      ("Fuel management: firebreaks/ fire lines, removal of pine litter and slash, controlled/ prescribed burning, thinning and pruning, mixed broadleaved buffers", 4),
      ("Preparedness and response: fire season watch towers/ patrols, early warning/ satellite alerts, trained volunteer teams, tools, quick suppression, restoration after fire", 3)],
     "Prevention: public awareness in schools and villages before the dry winter-spring fire season; controlling the main human causes (burning of pasture, field debris and waste, careless cigarettes and campfires, short-circuits from power lines) with burning permits and enforcement of fire rules; involving communities and community forest groups.\n"
     "Fuel management: create and maintain fire lines and firebreaks along ridges, roads and settlements; collect pine needle litter for farmyard manure and remove logging slash; controlled (prescribed) burning in the cool season where appropriate; thinning and pruning to reduce ladder fuels; plant fire-resistant broadleaved buffers.\n"
     "Preparedness and response: fire watchers, patrols and lookout points during the fire season, early-warning using satellite fire alerts, trained and equipped volunteer fire-fighting groups with hand tools and water, rapid reporting and suppression, and restoration of burnt areas afterwards."),
])
Q += case("forestry2022", 2, T, C2, items=[
    ("1. What are the recommended strategies to balance Bhutan's economic development and its conservation measures?", 15,
     [("Policy: GNH screening, 'middle path', integrated land-use planning and zoning, environmental impact assessment and clearances, strategic environmental assessment", 4),
      ("Green economy: run-of-river hydropower, sustainable forest management and community forestry, high-value low-volume tourism, organic/ climate-smart agriculture, NWFP enterprises, eco-friendly industry", 5),
      ("Finance and mechanisms: PES, carbon markets, Bhutan for Life/ conservation trust funds, green taxes; offsets and compensatory plantation", 3), ("Mitigation and monitoring: climate-proof infrastructure, disaster risk reduction, research and monitoring, public participation", 3)],
     "1. Planning and safeguards: apply GNH policy screening and the 'middle path' of development; integrated land-use planning that zones areas for conservation, production and settlement; environmental impact assessment and environmental clearances for every major project (roads, hydropower, mines), with strategic environmental assessment for sector plans and strict monitoring of mitigation measures.\n"
     "2. Green growth: develop clean run-of-river hydropower; sustainable forest management with community forests and NWFP enterprises; high-value, low-volume ecotourism; organic and climate-smart agriculture; and low-impact industries.\n"
     "3. Finance: payment for ecosystem services, carbon markets, conservation trust funds (Bhutan Trust Fund, Bhutan for Life), green taxes, and compensatory afforestation for forest land used by development.\n"
     "4. Resilience: climate-proof infrastructure, slope stabilisation and disaster risk reduction, research and monitoring of forests and biodiversity, and participation of communities so they benefit from conservation."),
    ("2. Human-wildlife conflict is a serious challenge to address and is always blamed on the strong conservation policies. How can you justify this statement?", 15,
     [("Why policies are blamed: protection increased wildlife numbers (wild pigs, deer, monkeys, elephants, tigers, leopards), restrictions on killing problem animals, crop and livestock losses, fallow land/ rural-urban migration", 5),
      ("Other causes: habitat loss and fragmentation, land-use change, abandoned fields and forest regrowth near farms, fewer guarding labour, poor crop guarding, climate change shifting ranges, free-ranging livestock", 5),
      ("Balanced view and solutions: electric fencing, crop and livestock insurance/ compensation, community guarding, problem-animal management, land-use planning; conservation and livelihoods together", 5)],
     "Partly true: strong conservation laws and a high forest cover have allowed populations of wild pigs, deer, monkeys, porcupines, elephants, bears, leopards and tigers to recover; killing problem animals is restricted; and farmers lose crops and livestock, sometimes their lives, which is a reason given for fallow land and rural-urban migration. So farmers often link conflict to conservation policies.\n"
     "But conflict has other causes: forest regrowth on abandoned and fallow fields brings wildlife closer to farms; fewer people in villages to guard crops; habitat loss and fragmentation from roads and development; free-ranging livestock in forests; changes in cropping; and climate change shifting animal ranges.\n"
     "Justified view: conservation policies are one factor but not the whole cause. The answer is to manage conflict while keeping conservation - solar/ electric fencing, crop and livestock insurance and compensation schemes, community guarding, better livestock management (corrals), problem-animal management, land-use planning, and sharing benefits from conservation (ecotourism, PES) with affected communities."),
    ("3. Bhutan is a carbon negative country. How can Bhutan benefit from being carbon negative?", 10,
     [("Carbon markets/ credits (Paris Agreement Article 6), climate finance and results-based payments (REDD+, Green Climate Fund)", 4),
      ("Brand/ reputation: high-value tourism, green products, diplomacy and leadership in climate negotiations", 3), ("Co-benefits: water for hydropower, ecosystem services, biodiversity, clean energy exports offset emissions in the region", 3)],
     "Because Bhutan absorbs more carbon than it emits, it can: (1) earn from carbon markets and results-based climate finance - selling verified credits under Article 6 of the Paris Agreement and receiving payments for reduced deforestation and forest conservation (REDD+), and accessing funds such as the Green Climate Fund; (2) strengthen its international image and leadership in climate negotiations, which attracts donors, partners and high-value tourists and supports a green brand for its products; (3) keep the co-benefits of its forests - water for hydropower and agriculture, biodiversity, soil protection - and export clean hydroelectricity that reduces emissions in the region."),
    ("4. Bhutan committed to remain carbon neutral during COP 21 in 2015. What do you understand by carbon neutral and what is the international treaty on climate change?", 10,
     [("Carbon neutral: net zero - greenhouse gas emissions do not exceed removals by sinks (forests), i.e. emissions balanced by sequestration/ offsets", 4),
      ("Treaty: UNFCCC (1992, Rio Earth Summit) - framework to stabilise GHG concentrations; Kyoto Protocol (1997); Paris Agreement (2015, COP 21) - keep warming well below 2 °C, pursue 1.5 °C, NDCs", 6)],
     "Carbon neutral means that a country's net greenhouse gas emissions are zero: the amount of greenhouse gases it emits is no more than the amount removed by its sinks (mainly forests) or offset. Bhutan pledged to remain carbon neutral and reaffirmed this in its Nationally Determined Contribution under the Paris Agreement.\n"
     "The international treaty on climate change is the United Nations Framework Convention on Climate Change (UNFCCC), adopted in 1992 at the Rio Earth Summit, whose aim is to stabilise greenhouse gas concentrations at a level that prevents dangerous interference with the climate. Its parties meet every year at the Conference of the Parties (COP). Under it, the Kyoto Protocol (1997) set binding targets for developed countries, and the Paris Agreement (COP 21, 2015) commits all countries to keep warming well below 2 °C, pursuing 1.5 °C, through nationally determined contributions."),
])
PATTERN = STANDARD

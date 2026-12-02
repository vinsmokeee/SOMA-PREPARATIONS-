"""ME Technical Paper III (Subject Specialisation Paper), Forestry, BCSE 2019 - real paper (examination held 13 October
2019; PDF sent by the founder).
Standard pattern, same as the 2024 Forestry paper (the latest), so it is ADDED to the pattern. Marks already match the
latest layout (30 MCQ, 4 short answers x 5, Case I or II x 50; Case I 15 + 15 + 10 + 10, Case II 15 + 15 + 10 + 5 + 5 as
printed). Short answers printed no part marks (single 5-mark questions; marks split in the key points).
Figures: Case I uses Table 1 (floristic composition of forest types A and B, RBA and H') and Figure 1 (diameter-class
population structure of stands A and B), cropped together from pages 8-9 into
public/papers/me/tech3-forestry-2019-table-fig.png. The table prints Shannon H' values with a minus sign (the sum of
p ln p before the sign change); the model answers read them as H' = 2.2 and 0.8.
Repeats of questions already live for Forestry (not loaded again; 2019 to be recorded as an appearance; not padded):
MCQ 1 (competition - 2024 MCQ 1), 5 (why DBH is measured in the inventory - 2023), 17 (what forest fragmentation leads to),
19 (only evolutionary mechanism leading to adaptation - 2024 MCQ 9), 20 (what seeds contain - 2024 MCQ 11), 23 (month the
monsoon reaches Bhutan), 25 (year of the first Forest Act), 28 (what REDD+ means), 29 (GBCL mandate). So this paper loads
21 MCQs. Short answer 2 (thinning): its first question ('why thinning is important') repeats the live question 'What is
forest thinning and why is it important in forest management?' - recorded as an appearance; the new question (which
forests need thinning and why) is kept as short answer 2 for the full 5 marks, so Part II stays 4 x 5.
Replaced by new MCQs (marked new): 4 (forest type 'not found in Bhutan' - subtropical forests of the foothills include
deciduous trees, so no option is clearly absent), 6 (who carries out logging in FMUs - the state-owned NRDCL, which is
neither 'private companies' nor DoFPS officials, so no option is right), 8 (silvicultural systems 'currently applied' -
Bhutan practice not confirmable; options overlap), 12 (fourth PES pilot scheme - Dzongkhag not confirmable; a Tsirang
scheme started in 2019 but its order is not confirmed), 14 (measures against climate-related fire, drought and floods -
all four options are measures Bhutan takes, no 'all of the above'), 15 (temperate forest climate - 'mid-altitude' printed
for 'mid-latitude'; no clean right option).
Checked on the web: MCQ 11 - Bhutan first observed World Ranger Day on 31 July 2017 (DoFPS, 'World Ranger Day: Honoring
those fallen and serving rangers', https://www.dofps.gov.bt/?p=2752).
Fixes: MCQ 2 'in respond to' -> 'in response to'; MCQ 13 stray '[[' removed; MCQ 26 'Lagerstromeia' -> 'Lagerstroemia';
Case II 'Daubanga' -> 'Duabanga', 'Dalbergia sisoo' -> 'Dalbergia sissoo'.
Similar but kept (different question): MCQ 3 (which regimes make up the protected area system; live items ask the share
of land or number of sanctuaries), 10 (date of the International Day of Forests; live items give the date and ask the
theme), 30 (name of the PA permanence project; live 2020 item asks which donor funds only PAs), short answer 1 (protect
water resources; live items ask causes of water shortage/ irrigation), short answer 4 (high timber prices; live 2021 item
asks causes of unsold logs and shortages), Case II Q5 (human-wildlife conflict solutions; live item asks whether
conservation policy is to blame).
Flagged for an expert: Case I species reading and forest-type identification (Type A read as cool broadleaved/ evergreen
oak forest, Type B as subalpine juniper-fir); short answer 3 (causes of the 2019 pine die-back); MCQ 7 key (FMUs and
commercial logging are not applied inside protected areas).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Forestry): BCSE 2019, batch 1"
GROUP_TAG = "forestry2019"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
ADDS_TO_PAPER = True  # 2024 is the latest Forestry paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2019 Main Examination, Technical Paper III, Forestry", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Forestry"

MCQ = r"""[
{
"n": 1,
"stem": "The interaction between individuals of the same species or different species at the same trophic level, in which the growth and survival of one or all species or individuals is adversely affected:",
"opts": [
"Compensation point",
"Competitive exclusion principle",
"Competitive release",
"None of the above"
]
},
{
"n": 2,
"stem": "A directional movement of a plant in respond to the stimulus of gravity is",
"opts": [
"Phototropism",
"Diageotropism",
"Hydrotropism",
"Geotropism"
]
},
{
"n": 3,
"stem": "The protected area constituted of 51.44% of the total land area of Bhutan. The protected area includes which forest management regimes:",
"opts": [
"National Parks, wildlife Sanctuaries, Botanical Parks, Community forests, Strict Nature Reserves.",
"National Parks, Biological Corridors, Strict Nature Reserves, Heritage Forests, Wildlife Sanctuaries.",
"National Parks, Wildlife Sanctuaries, Strict Nature Reserves, Biological Corridors.",
"National Parks, Ramsar Sites, Biological Corridors, Wildlife Sanctuaries, Strict Nature Reserves."
]
},
{
"n": 4,
"stem": "Owing to Bhutan’s wide altitudinal range from about 100 m a.s.l. in the South to over 7000 m a.s.l. in the North, Bhutan has various forest types. However, which one of the following forest types is not found in the Bhutan Himalaya?",
"opts": [
"Sub-tropical deciduous forest",
"Evergreen broad-leaved forest",
"Conifer forest",
"Mixed conifer forest"
]
},
{
"n": 5,
"stem": "Why do we measure the diameter of a tree (DBH at 1.3 m) while carrying out forest inventory in the field?",
"opts": [
"Understand forest dominance",
"Calculate total basal area",
"Understand forest diversity",
"All of the above."
]
},
{
"n": 6,
"stem": "Forest Management Units (FMUs) are identified and established with the written management plans. All the plans are prepared in line with the provisions under the “Forest Management Code of Bhutan”. Who is responsible for logging operations in the FMUs?",
"opts": [
"Logging operations are carried out by private companies in the FMUs.",
"Logging operations are carried out by the Forestry Officials of the Department of Forest and Park Services.",
"Logging operations are carried out by the local communities.",
"None of the above."
]
},
{
"n": 7,
"stem": "Once the forest areas have been designated as protected areas, which management regimes are not applicable?",
"opts": [
"Community Forests, Private Forest, Heritage Forest.",
"Private Forests, Heritage Forest, Wetland.",
"Heritage Forest, Community Forest, Ramsar site.",
"Forest Management Units, Sustainable Commercial logging."
]
},
{
"n": 8,
"stem": "Which silviculture system is currently applied in the field of logging in Bhutan?",
"opts": [
"Single tree selection, group selection, clear fell.",
"Strip logging, single tree selection, group selection.",
"Clear fell, single tree selection, coop system.",
"None of the above."
]
},
{
"n": 9,
"stem": "Royal Society for Protection of Nature (RSPN) is working closely with the Department of Forest and Park Services in the field of nature conservation. The two iconic species that the RSPN focuses are",
"opts": [
"Rufous Hornbill and Black Necked Crane",
"Black Necked Crane and White Bellied Heron",
"White Bellied Heron and Himalayan Monal",
"Raven and White Bellied Heron"
]
},
{
"n": 10,
"stem": "The theme of the International day of forest in 2019 is “Forest and Education”. The International Day of Forest is celebrated around the world every year on",
"opts": [
"September 21",
"February 21",
"April 21",
"March 21"
]
},
{
"n": 11,
"stem": "Bhutan celebrated the World Ranger Day for the first time on ____________ as a tribute to recognize the role that the rangers play in the conservation of Bhutan’s natural heritage and public service delivery.",
"opts": [
"July 31, 2018",
"July 31, 2017",
"August 1, 2017",
"July 31, 2019"
]
},
{
"n": 12,
"stem": "The fourth pilot scheme of payment for environmental services (PES) was established recently in the country in which Dzongkhag?",
"opts": [
"Tsirang Dzongkhag",
"Paro Dzongkhag",
"Mongar Dzongkhag",
"Chukha Dzongkhag"
]
},
{
"n": 13,
"stem": "Community forest is gaining popularity in sustainable management of the forest resources at the community level. There are over 800 Community Forests established in the country. The Community Forests are established with the objective of",
"opts": [
"meeting the timber and NWFP demand of the local communities.",
"transferring the ownership of managing the resources to the communities.",
"sustainably manage and utilize the limited resources.",
"All of the above. [["
]
},
{
"n": 14,
"stem": "The unpredictable local climatic fluctuations lead to series of issues such as forest fire, drought, floods etc. What are some of the measures Bhutan has taken to mitigate these issues?",
"opts": [
"Mobilize resources to fight forest fire.",
"Protection of river embankment to reduce flood.",
"Plantation of tree seedlings in the barren areas.",
"Protect and manage the forest ecosystems."
]
},
{
"n": 15,
"stem": "Temperate forests are found in which of the following climate types?",
"opts": [
"Mid-altitude of cold and humid",
"Subtropical dry",
"Mid-latitude steppe",
"Wet tropical"
]
},
{
"n": 16,
"stem": "Which of the following is not correlated with species diversity?",
"opts": [
"Resilience",
"Latitude",
"Productivity",
"Longitude"
]
},
{
"n": 17,
"stem": "Forest fragmentation is one of the major issues in the forest ecosystem management. What happens when the forested area are fragmented?",
"opts": [
"Diversity of the forest ecosystem increase.",
"Forest productivity increased.",
"Invasive species will be controlled.",
"None of the above."
]
},
{
"n": 18,
"stem": "An evolutionary relationship within and between taxonomic levels refers to",
"opts": [
"Genetic study",
"Phylogeny",
"Paleontology",
"All of the above."
]
},
{
"n": 19,
"stem": "Which is the only evolutionary mechanism that leads to adaptation?",
"opts": [
"Migration",
"Genetic change",
"Immigration",
"Selection"
]
},
{
"n": 20,
"stem": "Flowering plants produce seeds. What do seeds contain?",
"opts": [
"Pollen grains and stigma.",
"Male gametophyte and nutritive tissues.",
"Mature sporophyte and nutritive tissues.",
"Embryo and nutritive tissues."
]
},
{
"n": 21,
"stem": "The total forest coverage of Bhutan is 72% and committed to remain Carbon Neutral. What do you understand by Carbon Neutral?",
"opts": [
"Ban on vehicle import.",
"Use electric vehicle.",
"To achieve zero carbon foot print.",
"All of the above."
]
},
{
"n": 22,
"stem": "Bhutan is a mountainous country with barely 2% flat land. Different forest types and life forms exist due to huge difference in altitudinal range. The instruments that measures exact elevation of an area is",
"opts": [
"Barometer",
"Hypsometer",
"Digital compass",
"Altimeter"
]
},
{
"n": 23,
"stem": "Bhutan being located in the Himalayas receives monsoon. The onset of monsoon coincides with the transplantation of paddy in the agricultural fields. The arrival of monsoon indicates the end of forest fire. When does monsoon begin?",
"opts": [
"End of May",
"End of June",
"Start of July",
"Mid June"
]
},
{
"n": 24,
"stem": "The rainfall in monsoon Asia that follows the withdrawal of monsoon is called",
"opts": [
"Pre-monsoon",
"Post-monsoon",
"Peak monsoon",
"All of the above."
]
},
{
"n": 25,
"stem": "The Department of Forest was the first Department established in Bhutan in the year 1952. The Department was again the first to enact the Forest Act to legitimatize the use and control of forest resources in the year __________.",
"opts": [
"1957",
"1963",
"1966",
"None of the above."
]
},
{
"n": 26,
"stem": "Southern foothills of the Bhutan Himalaya is warm and dry in winter and hot and wet in summer. Thus, deciduous trees are also known as rain green deciduous trees. One example of such tree is",
"opts": [
"Acer",
"Alnus",
"Populus",
"Lagerstromeia"
]
},
{
"n": 27,
"stem": "The network of protected areas constituted 51.44 % of the total land area of Bhutan. How many Strict Nature Reserves are there included in the Protected Area System of Bhutan?",
"opts": [
"1 strict nature reserve",
"3 strict nature reserves",
"5 strict nature reserves",
"None of the above."
]
},
{
"n": 28,
"stem": "Bhutan is implementing REDD+ readiness and in the final stage of completing the REDD+ Strategy document. What do you understand by REDD +?",
"opts": [
"Countries' efforts to reduce emissions from deforestation and forest degradation, and foster conservation, sustainable management of forests, and enhancement of forest carbon stocks.",
"Reducing environmental impact from deforestation and forest degradation.",
"Reduction of emission from forest degradation and deforestation for clean air.",
"All of the above."
]
},
{
"n": 29,
"stem": "Green Bhutan Corporation Limited (GBCL) is the first state-owned enterprise (SoE) established with the vision in developing clean and green landscape with climate smart interventions contributing to healthier environment and socio-economic development. One of the mandate of GBCL is",
"opts": [
"undertake afforestation program.",
"logging and plantation.",
"carry out road side plantation.",
"None of the above."
]
},
{
"n": 30,
"stem": "Bhutan’s network of protected areas are implementing a unique project to build the capacity of the park officials, develop infrastructures and conduct researches to make our protected areas self-sustaining in the long run. This unique project is called",
"opts": [
"Project Finance for Permanence.",
"Bhutan Trust Fund for Environmental Conservation Project.",
"WWF Conservation Project.",
"UNDP Biodiversity Conservation Project."
]
}
]
"""

FIX = {
    2: {"stem": "A directional movement of a plant in response to the stimulus of gravity is"},
    13: {"opts": ["meeting the timber and NWFP demand of the local communities.", "transferring the ownership of managing the resources to the communities.", "sustainably manage and utilize the limited resources.", "All of the above."]},
    26: {"opts": ["Acer", "Alnus", "Populus", "Lagerstroemia"]},
}
KEY = {
    2: ("d", "Geotropism (gravitropism) is growth movement in response to gravity; diageotropism is only the horizontal response."),
    3: ("c", "The protected area system is made up of national parks, wildlife sanctuaries, a strict nature reserve and biological corridors; community forests, heritage forests and Ramsar sites are not PA categories."),
    7: ("d", "Commercial harvesting through Forest Management Units is not carried out inside protected areas; community and private forests and wetlands can exist within them."),
    9: ("b", "RSPN's flagship programmes are for the black-necked crane and the white-bellied heron."),
    10: ("d", "The UN International Day of Forests is observed on 21 March every year."),
    11: ("b", "Bhutan first observed World Ranger Day on 31 July 2017 (DoFPS)."),
    13: ("d", "Community forests aim to meet local timber and NWFP needs, hand management to communities and use resources sustainably."),
    16: ("d", "Species diversity varies with latitude, productivity and is linked to resilience; longitude by itself shows no such relationship."),
    18: ("b", "Phylogeny is the evolutionary history and relationships of organisms within and between taxonomic groups."),
    21: ("c", "Carbon neutral means net zero emissions: greenhouse gases emitted are no more than those absorbed, i.e. a zero net carbon footprint."),
    22: ("d", "An altimeter is the instrument designed to read elevation above sea level."),
    24: ("b", "Rain that follows the withdrawal of the south-west monsoon (October-November) is post-monsoon rainfall."),
    26: ("d", "Lagerstroemia is a rain-green (dry-season deciduous) tree of the subtropical foothills; Acer, Alnus and Populus are temperate."),
    27: ("a", "Bhutan has one strict nature reserve - Jigme Khesar Strict Nature Reserve."),
    30: ("a", "Bhutan for Life is a Project Finance for Permanence (PFP) initiative to make the protected area network self-sustaining."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "In Bhutan, the forest type dominated by fir (Abies densa) and found in the cold, wet zone just below the tree line (about 3,300-4,000 m) is the",
            ["Chir pine forest", "Fir forest", "Subtropical forest", "Warm broadleaved forest"], "b",
            "Fir forest of Abies densa forms the upper conifer belt below the tree line; chir pine and subtropical forests are at low altitudes."),
    new_mcq(2, T, "In Bhutan, timber from Forest Management Units is mainly harvested and supplied to the public by",
            ["Green Bhutan Corporation Limited (GBCL)", "Royal Society for Protection of Nature (RSPN)", "Natural Resources Development Corporation Limited (NRDCL)", "Bhutan Trust Fund for Environmental Conservation (BTFEC)"], "c",
            "NRDCL, a state-owned enterprise, carries out harvesting in FMUs and supplies timber (and sand and stone) to the public."),
    new_mcq(3, T, "A silvicultural system in which the whole mature stand is removed in one operation and a new even-aged crop is raised is the",
            ["Selection system", "Shelterwood system", "Coppice with standards", "Clear-felling system"], "d",
            "Clear-felling removes the entire crop at once and regenerates an even-aged stand, naturally or by planting."),
    new_mcq(4, T, "In a payment for environmental services (PES) scheme for drinking water, the 'buyers' of the service are usually",
            ["the downstream users who benefit from the water, such as a town or water users' association",
             "the upstream households who protect the forest around the source",
             "the timber traders who buy logs from the catchment",
             "the protected area staff who patrol the park"], "a",
            "Downstream beneficiaries pay upstream land managers (the sellers) to keep the catchment in a condition that supplies clean water."),
    new_mcq(5, T, "A strip of land cleared of all burnable vegetation to stop the spread of a forest fire is called a",
            ["Shelterbelt", "Fire line (firebreak)", "Contour bund", "Check dam"], "b",
            "A fire line or firebreak removes fuel so that a ground fire cannot cross it."),
    new_mcq(6, T, "Temperate deciduous forests of the world mainly occur in",
            ["equatorial lowlands with heavy rain throughout the year",
             "hot deserts with very little rain",
             "mid-latitude regions with warm summers, cold winters and rain spread over the year",
             "polar regions with permanently frozen ground"], "c",
            "Temperate forests grow in the humid mid-latitudes, where the seasons are distinct and trees shed leaves in the cold season."),
    saq(1, T, "Bhutan is blessed with abundant water resources in the form of rivers, streams, lakes and glaciers. Give one important intervention to protect and keep these resources for present and future. (5 marks)",
        [("Names one clear intervention, e.g. integrated watershed/ spring-shed (source) management - protecting forests in catchments and around sources", 1),
         ("How it works: forest cover and vegetation increase infiltration and groundwater recharge, regulate flow, reduce erosion and siltation; keeps springs flowing in the dry season", 2),
         ("How it is done: identify and map critical watersheds and sources, declare protection zones, plant and restore degraded areas, recharge ponds/ pits, control grazing, fire and pollution, involve communities (PES, water user groups), monitor", 2)],
        "One important intervention is integrated watershed management, protecting the forests and vegetation of the catchments and especially the areas around springs and water sources. Forests intercept rain, let it soak into the soil and recharge groundwater, and release it slowly through springs and streams, so rivers keep flowing in the dry season while floods, erosion and siltation are reduced. In practice the critical watersheds and drinking-water sources are identified and mapped, declared as protected watersheds or source protection zones, degraded areas are restored by planting and soil and water conservation works (recharge pits, ponds, check dams), grazing, fire, quarrying and pollution are controlled, and local communities are involved through water user groups and payment for environmental services, with regular monitoring of water flow and quality. Other acceptable interventions (one is enough if well explained) are protecting wetlands and high-altitude lakes, glacier and climate monitoring with GLOF early warning, and efficient water use and storage."),
    saq(2, T, "Thinning is an important tending operation in forest management. Which types of forest are important for thinning and why? (5 marks)",
        [("Even-aged stands: plantations and dense young natural regeneration (e.g. blue pine, chir pine, Cryptomeria, teak plantations, dense pole-stage stands after fire or clear-felling)", 2),
         ("Why: high stocking means competition for light, water and nutrients; thinning gives the best stems space, improves diameter growth, form and timber quality", 2),
         ("Also: reduces fire and pest/ disease risk (bark beetle, overcrowded stressed trees), gives intermediate yield (poles, fuelwood), keeps stands healthy", 1)],
        "Thinning is most important in even-aged forests: plantations (for example blue pine, chir pine, Cryptomeria and teak plantations) and dense young natural stands that regenerate after clear-felling, fire or landslides, such as pole-stage blue pine and chir pine. In these stands many trees of the same age grow close together and compete for light, water and nutrients, so growth slows, stems become thin and weak and many trees become suppressed. Removing the poor, diseased and suppressed trees gives the best trees space so they grow faster in diameter and produce straight, high-quality timber in a shorter rotation. Thinning also reduces fuel and the risk of fire, lowers stress and so reduces attack by pests such as bark beetles and diseases, and gives intermediate yields of poles and fuelwood for local use. Uneven-aged natural broadleaved and mixed forests managed under the selection system need thinning less, because removal of single trees and groups already regulates spacing."),
    saq(3, T, "This year we observed pine die-back in many places of western Bhutan. Is it a threat to the forest ecosystem and what could be the reason of pine die-back? (5 marks)",
        [("Yes, a threat: death of pines over large areas - loss of timber and forest cover, more fuel and fire risk, spread of bark beetles to healthy trees, soil erosion on dry slopes, loss of habitat and watershed functions", 2),
         ("Reasons: climatic stress - prolonged winter drought, low rainfall and higher temperatures weaken trees", 1.5),
         ("Reasons (contd.): secondary attack by bark beetles and other insects, fungal pathogens (needle blight, root rot), dwarf mistletoe, poor sites/ shallow soils, overcrowding, fire damage; expert diagnosis and monitoring needed", 1.5)],
        "Yes. Pine die-back is a threat to the forest ecosystem. When pines die over large areas in the dry valleys of western Bhutan, forest cover and timber are lost, dead trees add fuel and increase the risk of forest fire, weakened and dead trees become breeding sites for bark beetles that then attack healthy trees, and the loss of cover on dry, steep slopes increases soil erosion and harms wildlife habitat and watershed functions. Likely reasons: (1) climatic stress - a long dry winter and spring with low rainfall and higher temperatures, which causes drought stress in pines on shallow, dry soils; (2) insect pests - bark beetles and other borers that attack trees weakened by drought; (3) diseases - fungal needle blights, root rots and cankers; (4) dwarf mistletoe infestation, common on blue pine; and (5) site and stand factors such as overcrowded stands, poor soils and earlier fire damage. Usually several of these act together, so samples should be examined by forest health experts and the affected areas monitored, with salvage of dead trees and sanitation felling to stop the spread."),
    saq(4, T, "Timber resources are abundant in Bhutan with over 70% forest cover. Yet timber prices are quite high and not readily available in the urban areas leading to illegal loggings in rural areas. Why is this happening in the resource abundant country? (5 marks)",
        [("Most forest is not available for harvest: protected areas and corridors (about half the country), steep slopes, inaccessible areas, watershed and conservation restrictions; only a small part is in FMUs", 2),
         ("High cost of extraction: rugged terrain, few forest roads, cable cranes and long transport distances; small, slow production by the supplying agency; seasonal (monsoon) limits", 1.5),
         ("Demand and supply chain: fast urban construction raises demand; long procedures for permits, limited depots and sawmills, middlemen; subsidised rural timber is resold - so illegal logging fills the gap", 1.5)],
        "Although forest cover is high, only a small part of it can actually be harvested. About half the country is under protected areas and biological corridors, many forests are on very steep slopes or are protection forests for watersheds, and commercial harvesting is allowed only in Forest Management Units under strict sustainable-yield limits. Extraction is also costly: the terrain is rugged, forest roads are few, logs must be hauled by cable cranes and trucks over long distances, and monsoon rain stops work for months, so the amount produced by the supplying agency is small and expensive. At the same time demand in towns has risen quickly because of construction, so supply cannot keep up; timber depots and sawmills are limited and permit procedures are slow, which adds to prices. Rural people receive subsidised timber for their own houses, and some of this is sold illegally, while others cut trees without permits to meet urban demand at high prices. Better FMU planning, more forest roads and modern harvesting, efficient sawmilling, private and community forest supply, and wood substitutes would reduce the gap."),
]
C1 = """CASE STUDY I: Floristic composition of two forest types (Type A & Type B)
Bhutan is located in the midst of the humid east Himalaya and exhibits different forest types from the southern foothills of sub-tropical broad-leaved forest types to alpine vegetation types in the northern higher altitudes. The floristic compositions of two forest types were shown below in Table 1.
The population structures of two forest stands were also illustrated in Figure 1. Diameter class distribution helps to understand the regeneration dynamics of the forest and clarify on the type of regeneration the particular plant species exhibits. Study Table 1 and Figure 1 carefully and answer the following questions.
Table 1 (top of the figure): Floristic composition of two different forest types (A & B). RBA refers to Relative Basal Area and H' refers to Shannon Diversity.
Figure 1 (bottom of the figure): Population structure of two different forest stands as demonstrated by diameter class distribution."""
C2 = """CASE STUDY II: Management of sub-tropical broad-leaved forest
The subtropical forest extends from the plains of the foothills up to 1000 m a.s.l. (100-1000 m a.s.l.). The dominant tree species of the subtropical forest are Acrocarpus fraxinifolius, Bombax ceiba, Duabanga grandiflora, Pterospermum acerifolium, Shorea robusta, Tetrameles nudiflora and Dalbergia sissoo. On most of the foothills, teak plantation was established as commercial tree species. This forest is also important habitat for mega fauna such as tiger, elephant and other wildlife species.
However, this forest type is under constant threats from poachers, encroachment and fragmentation, developmental activities and to mining/quarrying activities."""
Q += case(GROUP_TAG, 1, T, C1, image="/papers/me/tech3-forestry-2019-table-fig.png", items=[
    ("1. What type of forest Table 1 A illustrates? In such forest types, what is the recommended silvicultural management? Similarly, which type of population structure this forest type can exhibit?", 15,
     [("Type A: cool (evergreen) broadleaved forest - oak-laurel/ evergreen oak forest of the mid altitudes (about 2,000-2,900 m), dominated by Quercus lamellosa and Exbucklandia populnea with Cinnamomum, Castanopsis, Magnolia (Alcimandra), Symplocos; species-rich (16 species, H' 2.2)", 5),
      ("Silviculture: uneven-aged, mixed forest - selection system (single-tree and group selection), retaining mother trees, light canopy openings for regeneration, enrichment planting where regeneration is poor, protection of steep slopes and watersheds; avoid large clear-fells", 5),
      ("Population structure: uneven-aged with a reverse-J (inverse J) diameter distribution - many small stems, fewer large trees, showing continuous regeneration", 5)],
     "Forest Type A is a cool broadleaved forest of the mid altitudes, the evergreen oak-laurel type (roughly 2,000-2,900 m in Bhutan). It is dominated by Quercus lamellosa (RBA 40.6%) and Exbucklandia populnea (33.3%), with Cinnamomum, Castanopsis tribuloides, Alcimandra (Magnolia) cathcartii, several Symplocos species, Eurya, Myrsine, Persea, Ficus, Eriobotrya and Lindera - a species-rich, multi-layered evergreen forest (16 species, Shannon H' about 2.2). Recommended silviculture: because the forest is mixed, uneven-aged and grows on steep, high-rainfall slopes that protect watersheds, it is managed under the selection system - single-tree and group selection - removing mature, defective and over-mature trees while keeping seed (mother) trees, creating small gaps so that light-demanding species such as oak and Exbucklandia can regenerate, with enrichment planting and tending where regeneration is poor and strict protection of steep and stream-side areas. Large clear-fells are avoided because of erosion and the loss of diversity. Population structure: such a forest normally shows an uneven-aged, reverse-J (inverse J) shaped diameter distribution - many stems in the small diameter classes and steadily fewer in the larger classes - which indicates continuous regeneration and a self-maintaining stand."),
    ("2. Describe briefly Forest Type B (Table 1). What type of regeneration does this forest type exhibit? What type of climatic conditions does this type of forest require?", 15,
     [("Type B: subalpine/ high-altitude conifer forest - juniper (Juniperus recurva, RBA 87.1) with fir (Abies densa), rhododendrons, Prunus rufa, Betula, Viburnum, Rosa, Daphne; near the tree line (about 3,500-4,200 m); few species (9), low diversity (H' 0.8)", 6),
      ("Regeneration: slow, sporadic/ episodic - mainly in gaps after disturbance; juniper and fir seedlings establish poorly in harsh conditions; shrubs (rhododendron) regenerate also by sprouting/ layering", 4),
      ("Climate: cold, high altitude - long snowy winters, short cool growing season, frost, strong winds, high UV; moderate moisture (snow and monsoon rain/ mist)", 5)],
     "Forest Type B is a high-altitude subalpine conifer forest close to the tree line (about 3,500-4,200 m). It is overwhelmingly dominated by drooping juniper, Juniperus recurva (RBA 87.1%), with some east Himalayan fir, Abies densa (6.4%), and an understorey of Rhododendron arboreum and R. barbatum, Prunus rufa, Betula alnoides, Viburnum erubescens, Rosa sericea and Daphne bholua. It has only 9 species and a low Shannon diversity (H' about 0.8), typical of harsh environments where few species can survive. Regeneration: slow and sporadic (episodic); seedlings of juniper and fir establish only in favourable years and in small gaps created by wind-throw, snow break or fire, so the stand has an uneven, discontinuous structure; the shrubs also regenerate vegetatively by sprouts and layering. Climate: it requires a cold climate - long winters with snow cover and frost, a short and cool growing season, strong winds and high radiation, with moisture from snow, monsoon rain and mist."),
    ("3. What are the dominant tree species in Forest Type A & B? Can you find the two forest types in Bhutan? Which forest type showed higher species richness?", 10,
     [("Dominant species: A - Quercus lamellosa and Exbucklandia populnea (then Cinnamomum, Castanopsis tribuloides); B - Juniperus recurva (then Abies densa, Rhododendron arboreum)", 4),
      ("Yes, both occur in Bhutan: A - cool broadleaved/ evergreen oak forests of the mid altitudes (central and western valleys' moist slopes, e.g. Dochula, Pele la side slopes); B - subalpine juniper and fir forests near the tree line in the north (e.g. Jigme Dorji, Wangchuck Centennial park areas)", 3),
      ("Forest Type A has higher species richness (16 vs 9 species) and higher diversity (H' 2.2 vs 0.8)", 3)],
     "Dominant species: in Forest Type A, Quercus lamellosa (RBA 40.6%) and Exbucklandia populnea (33.3%), followed by Cinnamomum sp. and Castanopsis tribuloides; in Forest Type B, Juniperus recurva (87.1%), followed by Abies densa and Rhododendron arboreum. Yes, both forest types are found in Bhutan: Type A is the cool, evergreen oak-laurel broadleaved forest of the moist mid-altitude slopes (about 2,000-2,900 m) found across the country, and Type B is the subalpine juniper-fir forest of the high mountains near the tree line in the north, for example in Jigme Dorji National Park and Wangchuck Centennial National Park. Forest Type A has the higher species richness - 16 species against 9 - and also the higher Shannon diversity (2.2 against 0.8), because the milder, moist mid-altitude climate supports many more tree species, while in Type B one species takes most of the basal area."),
    ("4. Based on the population structure given in Figure 1, describe briefly the regeneration types in Figure 1 (A and B) exhibit.", 10,
     [("Stand A: steep reverse-J truncated at about 30 cm - many small stems (about 90 per plot in 0-5 cm) and no large trees: young stand with abundant, continuous regeneration (e.g. regrowth after logging/ disturbance); good recruitment", 5),
      ("Stand B: reverse-J in small classes with scattered large trees (50-70 cm and above 90 cm) and empty classes (about 40-50 and 75-90 cm): old, uneven-aged stand with sporadic/ discontinuous (episodic) regeneration - recruitment in some periods only", 5)],
     "Stand A shows a steep reverse-J (inverse J) distribution: about 90 stems per plot in the smallest class, then about 80, 57 and 40 stems, falling to almost none by 30 cm, with no trees larger than about 30 cm. This means abundant and continuous regeneration of a young stand - many seedlings and saplings are recruited and move into the next classes - but large, old trees are missing, as in a secondary forest regrowing after logging or another disturbance. Stand B also has many stems in the small classes (about 80, 54, 30, 24 and 15 up to 25 cm), so recruitment is good, but it also has scattered large trees between 50 and 70 cm and above 90 cm, with empty classes in between (around 40-50 cm and 75-90 cm). This is an old, uneven-aged stand with sporadic (discontinuous, episodic) regeneration: trees were recruited in some periods and not in others, for example after gaps were created, so some size classes are missing."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Why subtropical forest is important to protect and conserve besides the reason cited above? Discuss long-term measures to manage this forest.", 15,
     [("Importance: richest biodiversity of the country (many species found nowhere else in Bhutan, e.g. hornbills, golden langur, rare plants); valuable timber (sal, teak, sissoo) and NWFPs (cane, bamboo, medicinal plants); protection of the foothills from erosion and floods and of downstream rivers; carbon storage; livelihoods and culture of southern communities; transboundary corridors with India", 7),
      ("Long-term measures: protected areas and biological corridors with zoning, transboundary cooperation; sustainable management plans (FMUs, community forests) with selection felling and natural regeneration; anti-poaching patrols and SMART; control of encroachment, land-use planning, EIA for development and mining; restoration and planting of native species; fire and invasive species control; community participation and alternative livelihoods; research and monitoring", 8)],
     "Besides being habitat for tigers, elephants and other mega fauna, the subtropical forest is important because: it is the richest forest of Bhutan in biodiversity and holds many species found nowhere else in the country, such as hornbills, golden langur and many tropical plants; it provides valuable timber such as sal, sissoo and teak and non-wood products like cane, bamboo, broom grass and medicinal plants for southern communities; it protects the young, fragile foothill slopes from erosion and landslides and reduces flash floods and sedimentation in rivers flowing to the plains; it stores large amounts of carbon; and it is part of transboundary landscapes and corridors connecting Bhutan's parks with protected areas in India (e.g. Manas). Long-term measures: keep a strong network of protected areas and biological corridors with zoning and transboundary cooperation; manage production forests and community forests under approved plans with selection felling and natural regeneration and sustainable harvest of NWFPs; strengthen anti-poaching patrols, intelligence and cross-border enforcement; control encroachment through land-use planning and boundary demarcation; require EIA, mitigation and restoration for roads, industries, mining and quarries; restore degraded areas with native species and remove invasive weeds such as Mikania and Lantana; control fire; involve local communities with alternative livelihoods, eco-tourism and payments for ecosystem services; and carry out research, inventory and long-term monitoring."),
    ("2. Since this forest type is located along the southern foothills, it has significant importance with respect to the Monsoon Asia. What is the relationship of subtropical forest and Monsoon Asia?", 15,
     [("Location: southern foothills face the Bay of Bengal monsoon first - the barrier where moist south-west monsoon air rises (orographic lifting), giving the highest rainfall (often 4,000-5,000 mm or more) in Bhutan", 4),
      ("Monsoon shapes the forest: hot wet summers and dry winters - semi-evergreen and rain-green deciduous trees (shed leaves in the dry season), fast growth, high diversity", 4),
      ("Forest influences monsoon effects: evapotranspiration returns moisture and supports rainfall; canopy and soils absorb heavy monsoon rain, reduce runoff, floods, landslides and siltation; regulate river flow to the plains; carbon sink", 5),
      ("Loss of this forest increases floods, erosion and drought impacts downstream; climate change shifts monsoon timing", 2)],
     "The southern foothills are the first barrier met by the moist south-west monsoon winds from the Bay of Bengal. The air is forced to rise over the steep foothills, cools and releases very heavy rain, so the foothills receive the highest rainfall in Bhutan, often 4,000-5,000 mm a year or more, mostly between June and September, followed by a dry winter. This monsoon climate shapes the subtropical forest: the hot, wet summers allow fast growth and very high diversity, while the dry season produces semi-evergreen forests and rain-green deciduous trees that shed their leaves in the dry months. In turn the forest is important for the monsoon system and its effects: evapotranspiration from the dense forest returns moisture to the air and helps sustain rainfall; the canopy, litter and deep soils intercept and absorb the intense monsoon downpours, reduce surface runoff, flash floods, landslides and siltation, and release water slowly so that rivers flowing to the plains of India and Bangladesh keep their dry-season flow; and the forest stores carbon, helping to moderate climate change that is making the monsoon more erratic. Loss of the foothill forest would increase floods, erosion and droughts for people both in Bhutan and downstream in Monsoon Asia."),
    ("3. How are subtropical forest being utilized by the local communities?", 10,
     [("Timber for houses and poles (sal, sissoo, Bombax, teak from plantations), fuelwood and charcoal; rural timber allotments and community forests", 3),
      ("NWFPs: cane, bamboo, broom grass, leaves for plates, fodder and grazing, wild vegetables, fruits, mushrooms, medicinal plants, resin; income from sale (e.g. broom grass, cane products)", 4),
      ("Other: leaf litter for farms, water sources, agroforestry and cardamom under shade, eco-tourism, cultural and religious uses", 3)],
     "Local communities in the south use the subtropical forest in many ways: (1) timber and poles for houses, cattle sheds and fences, from rural timber allotments, community forests and teak or other plantations; (2) fuelwood for cooking and heating, the main energy source in many villages; (3) non-wood forest products such as cane and bamboo for building, baskets and handicrafts, broom grass and leaves sold for cash, leaves for plates, wild vegetables (fern shoots, mushrooms, yams), fruits, honey, resin and medicinal plants; (4) fodder and grazing for cattle and goats; (5) leaf litter for compost and mulch in farms; (6) shade for cardamom and other agroforestry crops; (7) water from forest springs and streams for drinking and irrigation; and (8) cultural, religious and recreational uses, including sacred groves and eco-tourism. Community forest management groups now manage many of these uses under approved plans."),
    ("4. The Southern foothills are also found rich in mineral deposits (gypsum, dolomite, white lime stone etc) and economically attractive for exploitation. How can we make best use of those mineral deposits?", 5,
     [("Plan and regulate: mineral mapping and land-use zoning; avoid protected areas, corridors, watersheds; EIA, mining plan and environmental clearance with conditions", 2),
      ("Responsible mining: scientific methods, safety, progressive reclamation and restoration bonds, dust/ waste and runoff control, monitoring", 1.5),
      ("Benefits: value addition at home (cement, gypsum board, ferro-silicon industries) instead of raw export, revenue and royalties to the state, local jobs and community benefit sharing", 1.5)],
     "Mineral deposits should be used through planned and responsible mining. First, map the deposits and include them in land-use zoning so that mining avoids protected areas, biological corridors, critical watersheds and settlements; every mine needs an EIA, an approved mining plan and environmental clearance with conditions. Mines should use scientific methods with benches and safety measures, control dust, waste and runoff, and carry out progressive reclamation and replanting backed by restoration bonds, with regular monitoring. To get the best value, the minerals should be processed within the country - for example in cement plants, gypsum board and ferro-alloy industries - rather than exported raw, with revenue and royalties going to the state and benefits such as jobs and community development shared with local people."),
    ("5. Human-wildlife conflict is a serious issue in Bhutan including southern parts of Bhutan (elephant, wild pig, barking deer). Give some possible solutions to mitigate human-wildlife conflict besides electric fencing.", 5,
     [("Preventive measures: crop guarding (machans), bio-fencing and stone/ trench barriers, early warning and alarm systems, solar lights, chilli/ bee-hive fences for elephants, change crops (unpalatable cash crops such as cardamom, citrus, lemongrass), land-use planning", 3),
      ("Habitat and compensation: maintain corridors and habitat with water and fodder in the forest; crop and livestock insurance/ compensation (endowment fund); community-based HWC committees, awareness, research", 2)],
     "Besides electric fencing, human-wildlife conflict can be reduced by: guarding crops from raised platforms (machans) with lights, sirens and community rotation; physical barriers such as stone walls, trenches, bio-fences of thorny plants, and for elephants chilli or bee-hive fences; early warning systems that alert villagers when elephants approach; growing crops that wild animals do not eat (such as cardamom, citrus, lemongrass or tea) near forest edges, and consolidating fields away from the forest; improving the habitat inside the forest with water holes, salt licks and fodder and keeping the elephant corridors open so animals stay in the forest; crop and livestock insurance schemes and community endowment funds for compensation; community-based conflict management committees, awareness, and research and monitoring of animal movements."),
])
for x in Q:
    if x.get("key") == "M11":
        x["issues"] = ["Source checked: DoFPS, 'World Ranger Day: Honoring those fallen and serving rangers' (https://www.dofps.gov.bt/?p=2752) - Bhutan first observed World Ranger Day on 31 July 2017."]
    if x.get("key") == "M7":
        x["issues"] = ["Expert check: key assumes FMUs/ commercial logging are not applied inside protected areas while community and private forests can exist there."]
    if x.get("key") in ("C1Q1", "C1Q2", "C1Q3", "C1Q4"):
        x["issues"] = ["Expert check: forest types read from the table (A = cool broadleaved/ evergreen oak forest, B = subalpine juniper-fir); H' printed with a minus sign, read as 2.2 and 0.8; diameter-class counts read from the figure."]
    if x.get("key") == "S3":
        x["issues"] = ["Expert check: likely causes of the 2019 pine die-back in western Bhutan (drought stress, bark beetles, pathogens) - confirm with forest health records."]
PATTERN = STANDARD

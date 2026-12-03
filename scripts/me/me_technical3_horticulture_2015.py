"""ME Technical Paper III (Subject Specialisation Paper), Horticulture, BCSE 2015 - real paper (PDF sent by the founder; exam date 11 October 2015).
Layout as printed: 30 MCQs x 1, four short answers x 5, two case options x 50 (answer one) - the same as the 2025
Horticulture paper (the latest), so it is ADDED to the pattern. Both cases are 10 + 10 + 10 + 20 = 50 as printed (parts
a-d written as questions 1-4). Short answer 3 printed no part marks: split into a) difference (2), b) reasons and tree
types (2), c) which is more important (1), wording kept.
Repeats: none. Checked against all live Horticulture stems (2016-2025). Kept although similar: MCQ 8 (bitter pit of apple
= low calcium) - the only similar live item is the Claude-written 2020 new MCQ N4, so the real RCSC item is kept; MCQ 12
(multiple fruit - the live item asks an example of an aggregate fruit); MCQ 22's topic (rootstocks - live items ask about
the M series and M9; MCQ 22 itself is replaced, see below); MCQ 25 (long-day plants - live items cover photoperiod with
other questions); Case 1 (Tsirang citrus orchard rehabilitation - the live 2019 Case II is a Tsirang citrus farmer
moving to organic kiwi, a different task).
Replaced by new MCQs (marked new):
- 18 (factors in plant hardiness 'except one': photoperiod, genetics, plant size and rapid temperature changes are all
  named as hardiness factors in extension texts (size/ age of the plant affects winter injury) - no single defensible key)
  -> N1 (cold acclimation).
- 21 (allelopathy 'except this': options b, c and d can all be read as true or false depending on the plant - ambiguous)
  -> N2 (definition of allelopathy).
- 22 (the choice of rootstock helps to ...: rootstocks also affect yield, fruit size and fruit quality, so options a-c
  are partly true as well as d - more than one defensible answer) -> N3 (part of the tree formed by the rootstock).
- 26 (green manure 'growing a crop till maturity and ploughing it in': green manure crops are ploughed in at about
  flowering, before maturity, and option a is also wrong - no correct option) -> N4 (stage for ploughing in green manure).
Small fixes: MCQ 2 spacing; MCQ 8 'bitter pits' -> 'bitter pit'; MCQ 12 'born' -> 'borne'; MCQ 13 stem was a broken
sentence - rewritten as one question (same meaning); MCQ 16 option c completed ('...with reduced scaly leaves'); MCQ 19
'free from' -> 'free form'; MCQ 20 reworded as a NOT question; MCQ 24 stem made clear (growth towards light seen in
partial darkness with light from one side = phototropism) and option spellings fixed ('Geotropism', 'Phytotropism');
Case 2 'and as five cows' -> 'and has five cows'.
Checked on the web (my own words): MCQ 15 - a strain is a known cultivar that differs from the original in one trait such
as fruit colour, maturity or growth habit (Penn State Extension, 'What is a Strain of Apple?', https://apples.extension.org/?p=850);
MCQ 30 - burning crop residues is prohibited as a disposal method under the US National Organic Program (except to control
disease or stimulate germination) and restricted under India's NPOP; the other three options are plainly allowed, so 'c'
stays (ECOCERT NOP guideline, https://usa.ecocert.com/Content/Files/NOP/Resources/TS02%20(NOP)V08en%20-%20Guideline%20No2%20-%20Plant%20Production.pdf).
Case 2 question 4 named 'BOIC' (Business Opportunity and Information Centre, set up 19 December 2013): BOiC was closed
and its rural fund taken over by the Rural Enterprise Development Corporation Ltd (REDCL) in May 2016, and REDCL is now
being turned into a cottage and small industry bank (The Bhutanese, https://thebhutanese.bt/?p=13956; MoF REDCL ToR,
https://www.mof.gov.bt/wp-content/uploads/2016/05/TOR-CEO-REDCL23052016.pdf; Business Bhutan,
https://businessbhutan.bt/govt-to-upgrade-redcl-to-csi-bank). The question now asks for a proposal to a business-financing
institution and explains in brackets that the paper named BOIC; the model answer names no current scheme.
No figures. Model answers state no Bhutan production figures.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1"
GROUP_TAG = "horti2015"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
ADDS_TO_PAPER = True  # 2025 is the latest Horticulture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Horticulture"

MCQ = r"""[
{
"n": 1,
"stem": "Domestication in horticulture is the process of selecting specific kinds of",
"opts": [
"Unwanted traits from the desired crop and breeding it",
"Wild plants and adapting them for human use",
"Techniques useful for changing the form of the plant",
"Crops and apples that are grown in the garden"
]
},
{
"n": 2,
"stem": "The overall appearance , performance and adaptation of a particular plant is called",
"opts": [
"DNA based genetics",
"Genotype",
"Phenotype",
"Phenology"
]
},
{
"n": 3,
"stem": "Callus tissue composed of parenchyma cell is a response to",
"opts": [
"Pruning and tree recovery",
"Trenching of the roots for grafting",
"Wounding of tissues",
"Abiotic stress in plants"
]
},
{
"n": 4,
"stem": "Harvest maturity is the time during which the",
"opts": [
"Fruit is ready for harvest for storage",
"The ideal time for eating is reached",
"The highest level of pigmentation is achieved",
"Seed development is ideal for harvest for reproduction"
]
},
{
"n": 5,
"stem": "One reason why the scion and root stock are incompatible may be because they are",
"opts": [
"Genetically unrelated",
"Closely related and with similar characteristics",
"Bench grafted",
"Irradiation of the scion"
]
},
{
"n": 6,
"stem": "Planting one or more crops in a given area by utilizing the space between the main crops is also called",
"opts": [
"Crop rotation",
"Catch cropping",
"Fallow cropping",
"Sequential cropping of the same crop in different years"
]
},
{
"n": 7,
"stem": "Damage to rind tissue by oil released from damaged oil glands in fruit is",
"opts": [
"Regreening of skin",
"Rind staining oil",
"Oleocellosis",
"Senescent breakdown"
]
},
{
"n": 8,
"stem": "In apples bitter pits is a disorder caused by",
"opts": [
"Low levels of calcium in fruit",
"High level of calcium in fruit",
"Lack of Potassium in the soil",
"High level of potassium in soil"
]
},
{
"n": 9,
"stem": "Soil texture refers to the",
"opts": [
"Organization of the soil particles into clumps or aggregates",
"Composition and size of the individual particles of soil",
"Capacity to hold the good amount of nutrients among the particles",
"The character that enables the percolation of water through the roots"
]
},
{
"n": 10,
"stem": "Spring ephemerals",
"opts": [
"Develop over-wintering tissue along woody stems and in buds",
"Have a relatively short growing season but return next season from underground",
"Live through several growing seasons, and can survive a period of dormancy",
"Germinate from seed in the fall, with flowering and seed development the following spring, followed by plant death."
]
},
{
"n": 11,
"stem": "A structurally complex tissue that conducts water and nutrients from the roots to all parts of the plant is",
"opts": [
"Xylem tissue",
"Phloem tissue",
"Meristematic tissue",
"Sclerenchyma tissue"
]
},
{
"n": 12,
"stem": "Fruit developed from a fusion of separate, independent flowers born on a single structure is a",
"opts": [
"Simple",
"Aggregate",
"Multiple",
"Hesperidium"
]
},
{
"n": 13,
"stem": "Due to physiological conditions or germination blocks in the embryo itself. It requires a specific period of cold (or heat) with available moisture and oxygen. This is called",
"opts": [
"Seed coat dormancy",
"Double dormancy",
"Rudimentary embryo dormancy",
"Embryo dormancy"
]
},
{
"n": 14,
"stem": "Rhizobium is a beneficial soil organism that forms a symbiotic relationship with plants, primarily those in the bean/pea family. These make atmospheric nitrogen available to plants. What are they?",
"opts": [
"Fungi",
"Virus",
"Bacterium",
"Bryophytes"
]
},
{
"n": 15,
"stem": "The term “strain” in taxonomic classification is",
"opts": [
"A sub-group of cultivar with specific characteristics like resistance to a disease or better colour.",
"A sub-group of cultivar derived by asexual propagation. The offspring have one parent and therefore are identical to the parent because no exchange of genetic materials has occurred.",
"A sub-group of cultivar propagated by seed",
"Is based on selection by growth habit, not reproducible by seed. For example, Columnar Norway Maple."
]
},
{
"n": 16,
"stem": "A Crown is a plant part that can be used for propagation. It is a",
"opts": [
"Horizontal, above-ground stems often forming roots and/or plantlets at their tips or nodes.",
"Compressed stem having leaves and flowers growing above and roots beneath",
"Short, thickened, underground stem with reduced scaly",
"Enlarged rhizome containing stored food."
]
},
{
"n": 17,
"stem": "An indeterminate flower with repeated branching which can be made up of racemes, spikes, corymbs, or umbels is a",
"opts": [
"Panicle",
"Catkin",
"Composite",
"Cyme"
]
},
{
"n": 18,
"stem": "Plant hardiness refers to a plant’s tolerance to certain factors, some of which are given below except for one which is not true",
"opts": [
"Photoperiod",
"Genetics",
"Plant size",
"Rapid temperature changes"
]
},
{
"n": 19,
"stem": "The form of tree training that shows a strong tree trunk and pyramidal tree shape is called",
"opts": [
"the espaliered system",
"the cordon system",
"the free from system",
"the central leader system"
]
},
{
"n": 20,
"stem": "This is not a useful maturity indicators used in assessment for harvesting a fruit",
"opts": [
"Sugar content",
"Salt content",
"Starch content",
"Flesh firmness"
]
},
{
"n": 21,
"stem": "Allelopathy in plants in your garden shows these influences on the other plants except this",
"opts": [
"Helping to produce hormones to protect them from diseases",
"Can have beneficial or detrimental effect on crops",
"Helps to increase the yield of the neighbouring crop plants",
"Helps to repel harmful pests and insects"
]
},
{
"n": 22,
"stem": "The choice of rootstock used in fruit trees help to",
"opts": [
"Give higher yields in cropping load",
"Make it easier to manage the fruit size",
"Determine the keeping and eating quality of fruit",
"Control the tree size and disease tolerance"
]
},
{
"n": 23,
"stem": "The most economically damaging disease in potato is",
"opts": [
"Spongospora subterranea",
"Erwinia carotovora",
"Streptomyces scabies",
"Phytophthora infestans"
]
},
{
"n": 24,
"stem": "The effect on plant growth when grown in partial darkness is called",
"opts": [
"Geotropisim",
"Phtytotropism",
"Phototropism",
"Aquatropism"
]
},
{
"n": 25,
"stem": "Plants that flower in response to short periods of night darkness are called",
"opts": [
"Day neutral plants",
"Short day plants",
"Long day plants",
"None of the above"
]
},
{
"n": 26,
"stem": "Green manures are one of the methods to improve soil fertility, this is mainly done by",
"opts": [
"Adding as much green biomass as possible after harvest of the main crop",
"Using green revolution technology to improve nitrogen content in the soil",
"Utilizing the farm yard manure that has been well rotted to the field",
"Growing a crop till maturity and ploughing it in before the main crop"
]
},
{
"n": 27,
"stem": "Application of lime to soil helps to",
"opts": [
"Bind NPK to the plant roots for better utilisation",
"Enable better water transfer in the cells of the plant",
"Increase the pH of the soil",
"Make the soil lighter in colour"
]
},
{
"n": 28,
"stem": "Biological pest control is the use of living organism to control a problem caused by another organism. In this method the key material used is",
"opts": [
"Biological extracts from green plants",
"Botanical concoctions from organic plants",
"Beneficial parasites, predators, pathogens",
"Other botanical plants that have repulsive odour"
]
},
{
"n": 29,
"stem": "Aeroponic is a technology of growing plants without soil but with the use of",
"opts": [
"Nutrients through mist",
"Nutrients in water",
"Nutrients in artificial media",
"None of the above answers"
]
},
{
"n": 30,
"stem": "One of the technologies that is not allowed in organic farming is",
"opts": [
"Saving your own seeds from your crops",
"Use of sprayers to spray your crops",
"Burning crop debris in the field",
"Use of modern technology to improve efficiency"
]
}
]"""
FIX = {
    2: {"stem": "The overall appearance, performance and adaptation of a particular plant is called"},
    8: {"stem": "In apples, bitter pit is a disorder caused by"},
    12: {"stem": "Fruit developed from the fusion of separate, independent flowers borne on a single structure is a"},
    13: {"stem": "Seed dormancy that is due to physiological conditions or germination blocks in the embryo itself, and that needs a specific period of cold (or heat) with available moisture and oxygen to be overcome, is called"},
    16: {"opts": ["Horizontal, above-ground stems often forming roots and/or plantlets at their tips or nodes.",
                  "Compressed stem having leaves and flowers growing above and roots beneath",
                  "Short, thickened, underground stem with reduced scaly leaves",
                  "Enlarged rhizome containing stored food."]},
    19: {"opts": ["the espaliered system", "the cordon system", "the free form system", "the central leader system"]},
    20: {"stem": "Which of the following is NOT a useful maturity indicator for deciding when to harvest a fruit?"},
    24: {"stem": "When a plant is grown in partial darkness with light coming from one side, its shoots bend and grow towards the light. This growth response is called",
         "opts": ["Geotropism", "Phytotropism", "Phototropism", "Aquatropism"]},
}
KEY = {
    1: ("b", "Domestication is the process of selecting wild plants and adapting them, over generations, to cultivation and human use."),
    2: ("c", "The phenotype is the observable appearance and performance of a plant, the result of its genotype interacting with the environment."),
    3: ("c", "Callus, a mass of undifferentiated parenchyma cells, forms in response to wounding - e.g. at the cut surfaces of a graft union or a cutting."),
    4: ("a", "Harvest (horticultural/ commercial) maturity is the stage at which the produce can be harvested to meet its purpose, e.g. storage and later ripening; eating ripeness comes later."),
    5: ("a", "Graft incompatibility is most likely when stock and scion are genetically (taxonomically) distant; closely related plants usually unite well."),
    6: ("b", "A catch crop is a quick-growing crop raised in the space (or the interval) between main crops; crop rotation, fallow and sequential cropping are different practices."),
    7: ("c", "Oleocellosis (oil spotting) is rind damage of citrus caused by oil released from ruptured oil glands, e.g. when turgid fruit is handled roughly."),
    8: ("a", "Bitter pit of apple is a physiological disorder linked to low calcium in the fruit (often with high N or K and uneven water supply); calcium sprays reduce it."),
    9: ("b", "Soil texture is the relative proportion of sand, silt and clay particles; grouping of particles into aggregates is soil structure."),
    10: ("b", "Spring ephemerals are perennial woodland plants that grow, flower and die back in a short spring season and survive underground (bulbs, rhizomes, tubers) until next year."),
    11: ("a", "Xylem is a complex tissue (vessels, tracheids, fibres, parenchyma) that conducts water and dissolved minerals from the roots upward."),
    12: ("c", "A multiple fruit (e.g. pineapple, mulberry, jackfruit) develops from many separate flowers of one inflorescence; an aggregate fruit comes from many pistils of one flower."),
    13: ("d", "Embryo (internal/ physiological) dormancy lies in the embryo and is broken by moist chilling or warm stratification; double dormancy combines it with seed-coat dormancy."),
    14: ("c", "Rhizobium is a bacterium that forms root nodules on legumes and fixes atmospheric nitrogen."),
    15: ("a", "A strain is a sub-group of a cultivar differing in a particular trait such as better colour, earlier maturity or disease resistance (e.g. coloured strains of Delicious apple); b describes a clone, c a line."),
    16: ("b", "A crown is a compressed stem with leaves and flowers on very short internodes above and roots below (e.g. strawberry, asparagus); a is a runner/ stolon, c a corm or bulb."),
    17: ("a", "A panicle is an indeterminate, repeatedly branched inflorescence whose branches may be racemes, spikes, corymbs or umbels."),
    19: ("d", "Central leader training keeps one dominant upright trunk with tiers of scaffold branches, giving a strong trunk and a pyramidal (Christmas-tree) shape."),
    20: ("b", "Sugar content (TSS), starch content (iodine test) and flesh firmness (penetrometer) are standard maturity indices; salt content is not."),
    23: ("d", "Late blight (Phytophthora infestans) is the most destructive and costly disease of potato worldwide; the others cause powdery scab, soft rot and common scab."),
    24: ("c", "Phototropism is growth towards (or away from) light; geotropism responds to gravity."),
    25: ("c", "Long-day plants flower when nights are shorter than a critical length (i.e. in long days); short-day plants need long nights."),
    27: ("c", "Lime (calcium carbonate or calcium hydroxide) neutralises soil acidity and raises the soil pH."),
    28: ("c", "Biological control uses living natural enemies - parasitoids, predators and pathogens - to suppress pests."),
    29: ("a", "In aeroponics the roots hang in the air and are sprayed with a fine mist of nutrient solution; roots in nutrient water is hydroponics."),
    30: ("c", "Organic standards forbid or restrict open burning of crop residues (they must be recycled as organic matter); saving seed, sprayers and modern equipment are allowed."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Temperate fruit trees gradually gain tolerance to freezing in autumn as days shorten and temperatures fall. This process is called",
            ["Cold acclimation (hardening)", "Vernalisation", "Stratification", "Etiolation"], "a",
            "Cold acclimation is the gradual build-up of freezing tolerance triggered by short days and low temperatures; vernalisation is cold-induced flowering and stratification breaks seed dormancy."),
    new_mcq(2, T, "Allelopathy is best defined as",
            ["The effect of one plant on the growth of another through chemicals it releases into the environment",
             "Competition between plants for light, water and nutrients",
             "A symbiosis in which bacteria fix nitrogen in plant roots",
             "The attack of one plant on another as a parasite"], "a",
            "Allelopathy is a chemical interaction: e.g. juglone from black walnut roots and leaves inhibits tomatoes and apples nearby; the effect may be harmful or beneficial."),
    new_mcq(3, T, "In a budded or grafted fruit tree, the part that forms the root system and the lower part of the trunk is called the",
            ["Rootstock", "Scion", "Budwood", "Interstock"], "a",
            "The rootstock provides the roots and lower trunk; the scion (or bud) of the desired variety forms the fruiting top, and an interstock is a piece grafted between them."),
    new_mcq(4, T, "A green manure crop such as sunn hemp or dhaincha gives the most benefit to the soil when it is ploughed in",
            ["At or just before flowering, while it is still succulent", "After the seeds are fully mature", "As dry stubble after harvesting the grain", "Only after it has been composted for a year"], "a",
            "At about flowering the crop has its maximum green biomass and nitrogen and a narrow C:N ratio, so it decomposes quickly; mature, woody material breaks down slowly."),
    saq(1, T, "Name five reasons or benefits for which cover crops would be encouraged on fields.",
        [("Protect soil from erosion by rain and wind (ground cover, roots bind soil)", 1),
         ("Add organic matter and improve soil structure, infiltration and water-holding capacity", 1),
         ("Add nitrogen (legume cover crops fix N) and catch/ recycle nutrients that would leach", 1),
         ("Suppress weeds (shading, competition, some allelopathy)", 1),
         ("Any one more: conserve soil moisture and moderate soil temperature, increase soil life/ beneficial insects and pollinators, break pest and disease cycles, fodder/ extra income", 1)],
        "Cover crops are grown mainly to cover and protect the soil rather than for harvest. Benefits:\n"
        "1. Erosion control - the canopy breaks the force of rain and wind and the roots bind the soil, which is important on Bhutan's sloping fields and orchard floors.\n"
        "2. Organic matter and soil structure - their biomass adds organic matter, improving aggregation, infiltration, aeration and water-holding capacity.\n"
        "3. Soil fertility - legume cover crops (clovers, vetch, cowpea, beans) fix atmospheric nitrogen, and other cover crops take up left-over nutrients (catch crops) that would otherwise leach, returning them when they decompose.\n"
        "4. Weed suppression - a dense cover shades out and competes with weeds, and some (e.g. rye, buckwheat) release chemicals that check weed growth.\n"
        "5. Other benefits - they conserve soil moisture and moderate soil temperature, increase soil organisms and habitat for beneficial insects and pollinators, help break pest and disease cycles, and can give fodder for livestock."),
    saq(2, T, "What are the functions of crop rotation? Give at least five functions.",
        [("Maintains soil fertility and balances nutrient use (deep- and shallow-rooted crops, legumes add nitrogen)", 1),
         ("Breaks the life cycle of pests and diseases (especially soil-borne ones and nematodes)", 1),
         ("Controls weeds (different crops, timing and cultivation break weed cycles)", 1),
         ("Improves soil structure and organic matter, reduces erosion", 1),
         ("Any one more: higher and more stable yields, spreads risk and labour/ income through the year, less use of fertilisers and pesticides, avoids toxic build-up from one crop", 1)],
        "Crop rotation is growing different crops in a planned sequence on the same land. Its functions are:\n"
        "1. Maintaining soil fertility - crops with different nutrient needs and rooting depths use the soil evenly, and legumes in the rotation add nitrogen for the next crop.\n"
        "2. Controlling pests and diseases - growing a crop of another family breaks the life cycles of host-specific soil-borne pathogens, nematodes and insects (e.g. not following potato with tomato or chilli).\n"
        "3. Controlling weeds - crops with different growth habits, sowing times and cultivation prevent any one weed from building up.\n"
        "4. Improving soil structure and organic matter - alternating deep- and shallow-rooted crops and including grasses, legumes or green manures improves structure and reduces erosion.\n"
        "5. Better and more stable yields and income - the rotation effect raises yields, spreads labour and income over the year, lowers the risk of total crop failure and reduces the need for fertilisers and pesticides; it also avoids the build-up of toxic root exudates from one crop."),
    saq(3, T, "Answer the following on pruning of fruit trees.\na) Explain the difference between summer pruning and winter pruning. (2 marks)\nb) Give three possible reasons for summer pruning and for winter pruning, and the tree types for which each is recommended. (2 marks)\nc) Which is more important or useful? (1 mark)",
        [("a) Winter (dormant) pruning: done when the tree is leafless and dormant, invigorates - stimulates strong new growth; summer pruning: done on actively growing trees, removes leaf area, so it checks/ dwarfs growth", 2),
         ("b) Summer: control vigour/ tree size, remove water sprouts and suckers, improve light and air for fruit colour and less disease, train young shoots/ form fruit buds; winter: build the framework/ shape, remove dead, diseased, crossing branches, renew fruiting wood and thin fruiting spurs; summer for vigorous trees, trained trees (espalier, high density apple), stone fruits (less silver leaf/ canker); winter for deciduous pome fruits (apple, pear), grapes, young trees being trained", 2),
         ("c) Winter (dormant) pruning is the main, more important pruning for shaping and fruiting of deciduous fruit trees; summer pruning is a useful supplement (or a reasoned case for summer pruning on vigorous/ high-density trees)", 1)],
        "a) Winter (dormant) pruning is done in late winter when deciduous trees are leafless and dormant. Because the root system and stored food stay the same while the number of buds is reduced, it invigorates the tree and stimulates strong shoot growth near the cuts. Summer pruning is done while the tree is in active growth; it removes leaves that would make food, so it checks or slows growth and has a dwarfing effect.\n"
        "b) Reasons for summer pruning: to control vigour and tree size; to remove water sprouts, suckers and crowding shoots; to open the canopy to light and air for better fruit colour, quality and less disease; to train young shoots and encourage fruit-bud formation. It is recommended for vigorous trees, trained and high-density trees (espalier, cordon, high-density apple) and for stone fruits such as cherry, plum and apricot, where wounds heal quickly and silver leaf and canker infection is lower. "
        "Reasons for winter pruning: to form the framework and shape of young trees; to remove dead, diseased, broken and crossing branches; to renew fruiting wood and thin fruiting spurs so that fruit is of good size; and to balance growth and cropping. It is recommended for deciduous fruits such as apple, pear, peach, plum, kiwi and grape, especially young trees being trained.\n"
        "c) For deciduous fruit trees, winter pruning is the main and more important pruning, because it shapes the tree and regulates fruiting with the least stress; summer pruning is a useful supplement to control vigour and improve fruit quality, especially in vigorous and high-density orchards."),
    saq(4, T, "Pick a vegetable you would like to grow as a crop and describe some important preparations and plans you will make before actually growing the crop, keeping in mind the needs of production and marketing.",
        [("Choice of crop and variety justified by market demand, season (off-season advantage), climate/ altitude of the site", 1),
         ("Site and soil: soil test, land preparation, manure/ fertiliser plan, irrigation source, protected structures if needed", 1),
         ("Inputs and calendar: quality seed/ seedlings, nursery, planting date, spacing, labour, IPM/ disease plan, harvest schedule", 1),
         ("Market plan: buyers identified (local market, schools, hotels, FCB/ traders), price and timing, grading, packing, transport, storage", 1),
         ("Budget: cost of production, expected yield and income, credit, records and risk (weather, wildlife, prices)", 1)],
        "Example: chilli grown for the early-season market.\n"
        "1. Choice of crop and variety - chilli is in high demand in Bhutan all year; I would choose a high-yielding variety suited to my altitude and plan an early (off-season) crop, when prices are highest, after checking market demand and prices.\n"
        "2. Site and soil - a sunny, well-drained field with irrigation; soil test for pH and nutrients, lime if acidic, ploughing and bed making, and a manure and fertiliser plan (well-rotted FYM or compost plus balanced NPK); fencing against wild animals; a polyhouse or low tunnels for raising early seedlings.\n"
        "3. Inputs and crop calendar - source certified seed, raise seedlings in a nursery (protected and disease-free), fix transplanting dates, spacing and plant population, plan irrigation, weeding and mulching, and an integrated pest and disease management plan (e.g. for damping-off, blight, wilt, thrips and mites); plan labour for planting and picking.\n"
        "4. Marketing plan - identify buyers before planting (local vegetable market, schools and institutions, hotels, traders or the Food Corporation of Bhutan), agree prices or quantities where possible, plan harvest times and picking frequency, grading, packing and transport, and drying part of the crop if fresh prices fall.\n"
        "5. Budget and risk - estimate costs (seed, manure, fertiliser, labour, irrigation, packaging, transport), expected yield and income, arrange credit if needed, keep records, and plan for risks such as bad weather, pests, wildlife damage and price falls (staggered planting, crop insurance where available)."),
]
C1 = """Case 1
A farmer in Tsirang wants to rehabilitate her old citrus orchard and establish a crop that is suitable in her location and make it into a profitable farm with good returns on investment. She has asked for guidance and is willing to do as you instruct."""
C2 = """Case 2
Aap Penjor is a prosperous mixed farmer in Semtokha who grows apples and vegetables and some herbs and has five cows on 10 acres of land facing north-west. He wants to make his farm a profitable integrated organic farm and maximise the returns by diversifying his activities and what he can offer to customers. Your guidance and advice is sought."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Describe the type of assistance you will provide her as in different methods of extension.", 10,
     [("Individual methods: farm and home visits, on-farm diagnosis of the orchard (HLB, decline, soil), office calls/ phone advice, result demonstration on her own farm", 3),
      ("Group methods: method demonstrations (pruning, budding, manuring, IPM), farmer field school, group meetings and trainings, study tours/ exposure visits to model orchards and research centres", 3),
      ("Mass methods: radio/ TV programmes, leaflets and booklets, social media and mobile apps, exhibitions, agriculture fairs", 2),
      ("Linking support: quality planting material from certified nurseries, inputs/ subsidies, credit, cooperative/ group formation, follow-up and monitoring", 2)],
     "I would combine individual, group and mass extension methods:\n"
     "Individual methods: farm visits to diagnose the old orchard (tree age, citrus decline/ HLB symptoms, psyllids, soil fertility, drainage, irrigation) and to agree a plan with her; result demonstrations on her own farm (e.g. a block managed with recommended practices beside her usual practice); regular follow-up visits and advice by phone or office calls.\n"
     "Group methods: method demonstrations of practical skills - planting, training and pruning, manuring, budding, psyllid and disease control, harvest and post-harvest handling; farmer field school or group trainings with neighbouring citrus growers; group meetings; study tours to well-managed orchards, research centres and nurseries.\n"
     "Mass methods: radio and TV farm programmes, leaflets, booklets and posters in local language, social media groups and mobile messages for timely alerts (e.g. psyllid sprays), agriculture fairs and exhibitions.\n"
     "Linking her to services: certified disease-free planting material, inputs and any government support schemes, credit from financial institutions, and to a farmers' group or cooperative for buying inputs and marketing together. Regular monitoring and record keeping close the extension cycle."),
    ("2. List some crops you would recommend, write the reasons for the choices and their advantages for the farmer.", 10,
     [("Mandarin replanted with certified disease-free (HLB-free) seedlings - traditional, well-adapted crop with known market and export demand", 2),
      ("Other subtropical fruits suited to warm midhills, e.g. avocado, passion fruit, dragon fruit, guava, banana, litchi, with reasons (diversification, local and urban demand, shorter gestation for some)", 3),
      ("Cash/ spice crops: large cardamom, ginger, turmeric, arecanut (lower slopes) - high value, easy to store/ transport", 2),
      ("Intercrops for early income while trees are young: vegetables, legumes, pineapple; advantages - cash flow, soil cover, spread risk, better land use", 3)],
     "Tsirang has a warm subtropical to midhill climate, so I would recommend:\n"
     "1. Mandarin, replanted properly - the traditional crop of the area, well adapted, with an established domestic and export market. Replanting must use certified disease-free (HLB- and CTV-free) seedlings from approved nurseries, with psyllid control, so the new orchard does not decline like the old one.\n"
     "2. Diversification with other subtropical fruits - e.g. avocado, passion fruit, dragon fruit, guava, banana or litchi, depending on the exact altitude, slope and water. They spread market and disease risk, some bear within 1-3 years, and there is growing demand in towns and hotels.\n"
     "3. High-value cash crops - large cardamom in moist shaded gullies, ginger and turmeric, and arecanut on the lower warmer slopes: they have good prices, are light to transport and store well.\n"
     "4. Intercrops while the fruit trees are young - vegetables (chilli, beans, cabbage, off-season vegetables), legumes and pineapple between rows give early income and cash flow, cover and enrich the soil and make full use of the land.\n"
     "Advantages for the farmer: regular income throughout the year rather than once, lower risk from a single crop's pests or price falls, better use of labour and land, and a quicker return on investment."),
    ("3. How and where would you recommend her to market the produce to capitalise on her production?", 10,
     [("Domestic markets: local and weekend markets, Thimphu/ town wholesalers, hotels, schools and institutions, roadside stalls", 3),
      ("Export: through exporters/ auction yards in border towns (e.g. Gelephu, Phuentsholing) and the Food Corporation of Bhutan to Bangladesh and India", 3),
      ("Value addition: grading, sorting, good packing, brand/ label, processing (juice, squash, marmalade, dried products) to sell surplus or lower grades", 2),
      ("Collective marketing and timing: farmers' group/ cooperative, contract or buy-back arrangements, market information, storage to sell when prices are better, online/ social media sales", 2)],
     "To get the best return I would advise her to use several marketing channels:\n"
     "1. Domestic markets - sell fresh fruit and vegetables in local markets and weekend markets, to wholesalers and retailers in Thimphu and other towns, and directly to hotels, schools and institutions; a roadside stall on a busy road can also earn good prices.\n"
     "2. Export - mandarin has long been exported to Bangladesh and India through exporters and the auction yards in border towns (Gelephu, Phuentsholing) and through the Food Corporation of Bhutan; she can sell her best grades for export when prices are good.\n"
     "3. Quality and value addition - harvest at the right maturity, grade, sort and pack carefully in clean crates or cartons, and label or brand the produce (e.g. as Tsirang mandarins); process lower grades and surplus into juice, squash, marmalade or dried products, alone or through a local processing unit.\n"
     "4. Collective marketing and timing - join or form a farmers' group or cooperative to pool produce, bargain for better prices, share transport and reach bigger buyers; seek contract or buy-back arrangements; follow market price information; use cool storage to spread sales; and use social media and online orders for direct sales to consumers."),
    ("4. Develop a farm rehabilitation plan for citrus, and a management plan to achieve her project target.", 20,
     [("Assessment: survey of the old orchard - tree age, health, HLB/ tristeza/ decline testing, soil test, water, slope; decide which trees to keep or remove; set a target (area, yield, income, time)", 4),
      ("Rehabilitation: remove and destroy diseased/ unproductive trees, control psyllids before replanting, prepare pits and terraces, drainage, replant with certified disease-free seedlings at proper spacing, windbreaks/ intercrops", 5),
      ("Orchard management: manuring and fertiliser schedule (FYM plus NPK and zinc/ micronutrients), irrigation/ mulching, basin weeding, training and pruning, IPM for psyllid, fruit fly, trunk borer, Phytophthora/ foot rot", 6),
      ("Harvest and post-harvest, labour and cost plan, timeline (year-by-year activities), records, monitoring with extension staff, markets and finance", 5)],
     "Step 1 - Assessment and target. Survey the old orchard with the extension officer: age and number of trees, yield, signs of citrus decline and HLB (yellow shoots, blotchy mottle, lopsided fruit), tristeza, gummosis and trunk borer; test suspect trees; soil test (pH, organic matter, nutrients); water source, slope and drainage. Set a clear target - e.g. how many trees to replant, the year of first harvest, expected yield and income - and a budget.\n"
     "Step 2 - Rehabilitation. Uproot and destroy trees with HLB or severe decline and those too old to recover; prune and rejuvenate healthy trees (remove dead wood, water sprouts and crowded branches, paint cuts). Control citrus psyllids before replanting. Prepare contour terraces or bunds, drains and large pits filled with topsoil and well-rotted FYM; correct acidity with lime if needed. Plant certified disease-free seedlings from an approved nursery at recommended spacing, preferably in the monsoon, with staking, basins and windbreaks; plant short-term intercrops (vegetables, legumes, pineapple) for early income.\n"
     "Step 3 - Management plan. Nutrition: FYM/ compost every year plus split doses of NPK according to tree age, and micronutrient sprays (especially zinc) when deficiency appears. Water: irrigation in the dry winter-spring season, mulching and basin weeding. Training and pruning to a strong framework, then light annual pruning. Integrated pest and disease management: regular monitoring; psyllid control and removing infected trees; fruit fly control (field sanitation, collecting fallen fruit, traps and bait sprays); trunk borer control; Bordeaux paste and good drainage against Phytophthora foot rot and gummosis; encourage natural enemies.\n"
     "Step 4 - Harvest and post-harvest. Harvest at correct maturity with clippers, avoid injury (oleocellosis), grade, pack in crates and arrange transport and buyers in advance.\n"
     "Step 5 - Implementation and monitoring. A year-by-year work plan (year 1 assessment, removal and replanting; years 2-3 intercrops, training and care; years 3-5 first crops; then full bearing), labour and cost plan, finance (own savings, credit, any support schemes), farm records of inputs, yields and income, and regular follow-up with the extension officer to adjust the plan and keep to the target."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. What are your broad strategies and plans for his farm to make it successful?", 10,
     [("Integrated organic farm plan: apples, vegetables, herbs and dairy linked - manure/ compost from cows to crops, crop residues and fodder to cows; zoning of 10 acres", 3),
      ("Organic conversion and certification under the national organic standard/ guarantee system; soil fertility and organic pest management", 2),
      ("Diversification: high-value organic vegetables, off-season production in polyhouses, herbs, dairy products, processing, agro-tourism/ farm stay", 3),
      ("Markets, branding and business management: direct sales, hotels, organic outlets, records, finance, labour and skills", 2)],
     "Broad strategy: turn the farm into an integrated, certified organic enterprise in which each part supports the others, and earn more by adding value and services.\n"
     "1. Integration and zoning - plan the 10 acres into zones: apple orchard (improved varieties and density, with legumes or cover crops under the trees), vegetable and herb plots in rotation, a fodder area and the cattle shed, a compost and vermicompost unit and a biogas plant. Cow dung and urine become compost, liquid manure and biogas; crop residues and fodder feed the cows. On a north-west-facing slope at Semtokha, choose crops and varieties that suit the cooler aspect and use polyhouses for warmth.\n"
     "2. Organic conversion - follow the national organic standard, keep records for the conversion period and seek certification or a participatory guarantee system; build soil fertility with compost, green manure and rotation; manage pests with resistant varieties, traps, biocontrol and permitted botanicals.\n"
     "3. Diversification - high-value organic vegetables and off-season production in polyhouses, culinary and medicinal herbs, organic dairy products (milk, butter, cheese/ datshi, yoghurt), processed products (apple juice, cider vinegar, jam, dried apple, herbal teas), and services such as farm visits, farm-stay and a farm shop, as Semtokha is close to Thimphu.\n"
     "4. Markets and management - a farm brand, direct sales to Thimphu households, hotels, restaurants and organic outlets, a business plan with costs and returns, skilled labour, finance and good records."),
    ("2. Where do you see risks and challenges and skill gaps that need to be addressed? Identify the problem areas along the value chain.", 10,
     [("Production risks: lower yields during organic conversion, pests and diseases without synthetic chemicals (apple scab, woolly aphid, codling moth/ fruit borers, vegetable pests), soil fertility, cold/ frost and hail on a north-west slope, wildlife damage, water", 3),
      ("Skill gaps: organic production and certification rules, composting, organic pest control, dairy hygiene and processing, food safety, marketing/ business and tourism skills", 3),
      ("Value chain problems: inputs (organic seeds, biocontrol agents), post-harvest losses and storage, processing and packaging, certification cost, small/ irregular volumes, price premium not assured, competition from imports, transport", 3),
      ("Labour shortage, finance/ investment, regulations (food and dairy licences)", 1)],
     "Production: yields usually fall during the organic conversion period; pests and diseases (apple scab, woolly aphid, fruit borers, aphids and caterpillars in vegetables) are harder to control without synthetic chemicals; keeping soil fertility with only organic sources needs a lot of manure; a north-west-facing slope gets less winter sun, so frost, cold and hail can damage crops; wildlife, water shortage in the dry season and climate variability add risk.\n"
     "Skills: organic farming methods, standards and record keeping for certification; quality composting and vermicomposting; organic pest and disease management; dairy herd management, clean milk production and dairy processing; food processing, hygiene and food safety; packaging and labelling; marketing, pricing, customer service and running agro-tourism; business planning and accounts.\n"
     "Value chain: inputs - limited supply of organic seed, biofertilisers and biocontrol agents; production - labour shortage; post-harvest - losses from poor handling and lack of cold storage; processing - small volumes, equipment, licences and food-safety approval; marketing - certification cost, irregular supply, uncertain price premium, competition from cheaper imported produce, transport and consumer trust in the organic claim.\n"
     "Finance: investment in polyhouses, processing equipment, cattle shed, biogas and tourism facilities, and cash flow during conversion."),
    ("3. Suggest interventions or actions required to be taken by the farmer.", 10,
     [("Soil and nutrient actions: compost/ vermicompost, biogas slurry, green manure, legumes, rotation, mulching", 2),
      ("Organic pest management: resistant varieties, orchard sanitation, pruning, pheromone/ sticky traps, biocontrol, permitted botanicals, crop diversity", 2),
      ("Infrastructure: polyhouses, irrigation (drip), improved cattle shed and fodder, cool store, small processing unit, fencing", 2),
      ("Skills and certification: trainings, exposure visits, follow national organic standard, records, get certified", 2),
      ("Market and finance: brand, direct sales/ farm shop/ online, contracts with hotels, agro-tourism, credit/ support schemes, farmers' group", 2)],
     "1. Soil fertility: set up compost and vermicompost units using cow dung, urine and crop residues; install a biogas plant and use the slurry; grow green manures and legumes; follow crop rotation; mulch the orchard and beds.\n"
     "2. Organic plant protection: plant resistant varieties; keep orchard sanitation (remove fallen leaves and fruit, prune out cankers and infested shoots); use pheromone, light and sticky traps, biocontrol agents and permitted botanical sprays; grow flowering plants and herbs to attract natural enemies.\n"
     "3. Infrastructure: polyhouses for off-season vegetables and seedlings, drip irrigation and water storage, an improved cattle shed with a fodder plan, fencing against wildlife, a small cool store and a hygienic processing room.\n"
     "4. Skills and certification: attend trainings and exposure visits on organic farming, dairy and processing, and hospitality; follow the national organic standard, keep records and apply for organic certification; get the required food and dairy licences.\n"
     "5. Marketing and finance: create a farm brand and labels, sell directly through a farm shop, weekend market, social media and home delivery in Thimphu, make supply agreements with hotels and restaurants, develop farm visits and a farm-stay, prepare a business plan and seek credit or any available support schemes; work with other organic farmers to supply steady volumes."),
    ("4. Describe a brief redevelopment plan into an organic farm with a list of products or services you could offer to customers, including some key issues that need to be included in the proposal. Make an outline of the project proposal for a business-financing institution (the paper named BOIC, the Business Opportunity and Information Centre of that time) with what information would be included under the main topics.", 20,
     [("Redevelopment plan: conversion timeline, land-use zones, organic practices, integration of livestock, infrastructure to be built", 5),
      ("Products and services: organic apples and apple products, organic vegetables and herbs (fresh, dried, herbal tea), dairy products, compost/ vermicompost, seedlings, farm visits, farm-stay, training/ demonstration farm", 4),
      ("Key issues: certification, market demand and price, food safety and licences, labour, water, climate risks, waste management, sustainability", 3),
      ("Proposal outline: title and applicant details; background/ problem; objectives; project description (activities, technology, location); market analysis and marketing plan", 4),
      ("Proposal outline (cont.): implementation plan and timeline; costs, financing, loan amount and collateral; financial analysis (income, cash flow, break-even, repayment); risks and mitigation; social/ environmental benefits (jobs, organic policy); annexes", 4)],
     "Redevelopment plan. Year 1: assess soils and land, zone the farm (orchard, vegetables and herbs, fodder, livestock, compost and biogas, buildings), stop synthetic inputs and start the conversion records; set up compost, vermicompost and biogas; plant green manures and legumes. Years 1-2: build polyhouses, drip irrigation, an improved cattle shed and a small processing and storage room; improve the orchard (pruning, gap filling with suitable varieties, cover crops). Years 2-3: complete conversion and obtain organic certification; launch processed products and farm visits/ farm-stay.\n"
     "Products and services: certified organic apples and apple products (juice, cider vinegar, jam, dried apple chips); organic seasonal and off-season vegetables; fresh and dried herbs and herbal teas; organic milk, butter, cheese (datshi) and yoghurt; compost, vermicompost and organic seedlings for sale; farm tours, pick-your-own apples, farm-stay and farm meals; training and demonstration on organic farming for schools and farmers.\n"
     "Key issues: certification costs and the conversion period, real market demand and price premium, food safety and licences for dairy and processed products, labour, water, frost and hail on the north-west slope, wildlife, waste management and the sustainability of the whole system.\n"
     "Outline of the project proposal:\n"
     "1. Title and applicant details - name, location, land ownership (thram), experience.\n"
     "2. Background and justification - present farm, the problem or opportunity, link to national organic and food self-sufficiency goals.\n"
     "3. Objectives - specific, measurable targets (area converted, products, income, jobs).\n"
     "4. Project description - activities, technology and practices, products and services, location map and layout.\n"
     "5. Market analysis and marketing plan - customers, demand, competition, prices, channels, branding.\n"
     "6. Implementation plan - work plan and timeline, labour and management, training needs.\n"
     "7. Cost and financing - investment and operating costs, own contribution, loan amount, collateral and repayment period.\n"
     "8. Financial analysis - projected income and expenditure, cash flow, profit, break-even and repayment capacity.\n"
     "9. Risks and mitigation - production, market, climate and financial risks and how they will be handled.\n"
     "10. Social and environmental benefits - employment, organic production, soil and water conservation.\n"
     "11. Monitoring and records; annexes - quotations, land documents, licences, CV, letters of support."),
])
PATTERN = STANDARD

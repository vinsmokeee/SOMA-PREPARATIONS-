"""ME Technical Paper III (Subject Specialisation Paper), Agriculture, BCSE 2013 - real paper (RCSC PDF; exam held 14 Oct 2013).
Standard pattern, same as the 2024 Agriculture paper (the latest): 30 MCQs, 4 short answers x 5, two 50-mark cases (answer one).
Re-layout: Part I and Part II marks already match. Each case was printed as one 50-mark essay question without marks per part:
Case 1 (WTO) is split into its two printed asks - 1. recommendation (20), 2. justifications (30); Case 2 (human-wildlife
conflict) into its three printed questions - 1. reasons (15), 2. observations on the ministry's response (15), 3. own
suggestions (20). Wording kept.
Repeats (same question already live for Agriculture, recorded as 2013 appearances, NOT loaded and not padded):
MCQ 21 (chilli is native to South America; live 2015 'Chilli peppers are native to which continent:'). So Part I has 29 MCQs here.
Kept although similar to a live item: short answer 4 a) (soil texture, a True/False statement; the live MCQ 'Soil texture relates to
its:' asks for the definition); Case 2 (human-wildlife conflict: the live 2024 case is about chain-link fencing and the Nu. 5.1
billion 13th FYP allocation, different questions).
Replaced by new MCQs of the same kind (marked new): 2 (blue sheep hunted out: more grass, loss of butterflies and shrub invasion are
all arguable, no single key) -> N1; 7 (crop rotation: 'increase yield' and 'lessen parasites with selective hosts' both right) -> N2;
9 (wording reversed - sodium is essential only for some plants, it is not an 'essential nutrient not essential for some') -> N3;
11 (nickel IS an essential plant nutrient (since 1987), so 'All of above' is wrong while iodine and fluorine are both right) -> N4;
17 (coppicing: willow and poplar both coppice well) -> N5; 25 (soil salinity: none of the options is the standard cause -
poorly drained irrigation; deep irrigation actually leaches salts) -> N6; 28 (complete ban on GM food: no listed country has a
current complete ban; Sri Lanka's 2001 ban was suspended) -> N7.
MCQ 26 kept: Mawsynram holds the official record (WMO/ Guinness, about 11 870 mm a year); Colombian sites such as Lloro and Tutunendo
have higher but unofficial/ unverified figures (Wikipedia 'Mawsynram', https://en.wikipedia.org/wiki/Mawsynram; Weather Underground
'The wettest places in the world', https://www.wunderground.com/blog/weatherhistorian/the-wettest-places-in-the-world.html).
MCQ 16 checked: in Bhutan wild cannabis is traditionally fed to pigs (Wikipedia 'Cannabis in Bhutan',
https://en.wikipedia.org/wiki/Cannabis_in_Bhutan), so 'all of above' stands.
Short answer 4 d) True: Bhutan soils are mostly acidic and low in phosphorus (Asian Soil Partnership workshop, Bhutan country
presentation, https://www.slideshare.net/slideshow/bhutan-53109858/53109858). Short answer 4 e) as printed ('Clayey soils are good
for crops during drought') has no clear True/False answer (clay holds most water but holds it tightly and cracks), so it is replaced
by a new statement of the same kind (FLAGGED). Short answer 2 c): N given as the key (FYM about 0.5% N, 0.2% P2O5, 0.5% K2O); K is
close in some analyses - FLAGGED for an agriculture officer.
Fixes: MCQ 13 option 'CO (NH2)2' -> 'CO(NH2)2'; MCQ 16 'Cannavis' -> 'Cannabis'.
Case 1 (WTO): Bhutan applied to join in 1999 and holds observer status; accession talks have been on hold since about 2008 - given in
general terms, FLAGGED for an officer to check. Case 2 model answers describe the ministry's measures in general terms (FLAGGED).
Figures: none.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1"
GROUP_TAG = "agri2013"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "agriculture"
ADDS_TO_PAPER = True  # 2024 is the latest Agriculture paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Agriculture"

MCQ = r"""[
{
"n": 1,
"stem": "All the energy in a food chain originates from",
"opts": [
"The plant",
"The sun",
"The farmer",
"The sea"
]
},
{
"n": 2,
"stem": "Blue sheep are voracious grazers, playing some role in grassland habitat. If their population is reduced greatly through hunting what would happen?",
"opts": [
"There will be more grass for yaks",
"Some important grassland butterfly species would be lost",
"Grassland will be invaded by trees and shrubs",
"All of above"
]
},
{
"n": 3,
"stem": "Weeds compete with crops for resources. They can be controlled by using",
"opts": [
"Herbicide",
"Insecticide",
"Rodenticide",
"Fungicide"
]
},
{
"n": 4,
"stem": "If a pesticide got into a lake which organism would have the highest residue level?",
"opts": [
"Osprey",
"Fish",
"Microscopic animals",
"Microscopic plants"
]
},
{
"n": 5,
"stem": "Fertilisers can get washed into water bodies such as rivers and lakes. This can cause",
"opts": [
"Biodegradation",
"Eutrophication",
"Bioaccumulation",
"None of above"
]
},
{
"n": 6,
"stem": "UG99 is a disease of the",
"opts": [
"Rice",
"Wheat",
"Potato",
"Sugarcane"
]
},
{
"n": 7,
"stem": "Crop rotation helps to",
"opts": [
"Lessen moisture stress",
"Increase yield",
"Produce a greater choice of crop products",
"Lessen parasites which have selective hosts"
]
},
{
"n": 8,
"stem": "All the essential nutrients required by plants are taken up in",
"opts": [
"Organic form",
"Inorganic form",
"Mixture of organic and inorganic form",
"All of above"
]
},
{
"n": 9,
"stem": "Which of the following ‘essential’ nutrients are not essential for some plant species",
"opts": [
"Ca",
"S",
"Na",
"Zn"
]
},
{
"n": 10,
"stem": "Normal application rate of sulphur for most crops is",
"opts": [
"0-9 kg/ha/yr",
"10-50 kg/ha/yr",
"60-100 kg/ha/yr",
"100-150 kg/ha/yr"
]
},
{
"n": 11,
"stem": "Which of the following elements are not essential nutrients for plants, rather can even cause toxicity?",
"opts": [
"Iodine",
"Fluorine",
"Nickel",
"All of above"
]
},
{
"n": 12,
"stem": "Gypsum is a good source of",
"opts": [
"N",
"Ca",
"P",
"K"
]
},
{
"n": 13,
"stem": "The chemical formula for urea is",
"opts": [
"NH4NO3",
"CO (NH2)2",
"(NH4)2SO4",
"NH3"
]
},
{
"n": 14,
"stem": "Swede is a kind of",
"opts": [
"Vegetable crop",
"Fodder crop",
"Brassica species",
"All of above"
]
},
{
"n": 15,
"stem": "Lucerne, a fodder legume is also known as",
"opts": [
"triticale",
"alfalfa",
"leek",
"allium"
]
},
{
"n": 16,
"stem": "Hemp (Cannavis sativa) can be grown to produce",
"opts": [
"fibre",
"drugs",
"pig fodder",
"all of above"
]
},
{
"n": 17,
"stem": "Which of the following is good choice for coppicing",
"opts": [
"Blue pine",
"Willow",
"Walnut",
"Poplar"
]
},
{
"n": 18,
"stem": "Standard error is the standard deviation of",
"opts": [
"The population",
"The sampling distribution",
"The sample",
"None of above"
]
},
{
"n": 19,
"stem": "Jatropha is found aplenty in Bhutan’s sub-tropical areas. It is very good for",
"opts": [
"Fodder production",
"Medicinal properties",
"Biofuel production",
"Making furniture"
]
},
{
"n": 20,
"stem": "A flail is used in the villages for",
"opts": [
"Weeding",
"Drying grains",
"Sieving flour from coarse grains",
"Threshing"
]
},
{
"n": 21,
"stem": "Chili is a native of",
"opts": [
"Europe",
"North America",
"Asia",
"South America"
]
},
{
"n": 22,
"stem": "The metabolizable energy content of maize grain is in the range",
"opts": [
"2-4 MJ/kg DM",
"6-8 MJ/kg DM",
"12-14 MJ/kg DM",
"18-20 MJ/kg DM"
]
},
{
"n": 23,
"stem": "Mushrooms are",
"opts": [
"Plants",
"Fungi",
"Protozoa",
"Animals"
]
},
{
"n": 24,
"stem": "Legumes prefer",
"opts": [
"Neutral soil",
"Alkaline soil",
"Acidic soil",
"All of above"
]
},
{
"n": 25,
"stem": "Soil salinity can be caused by",
"opts": [
"Overuse of urea fertilizer",
"Lack of crop rotation",
"Frequent plowing",
"Deep irrigation"
]
},
{
"n": 26,
"stem": "The wettest place (receiving highest average rainfall) on Earth is",
"opts": [
"Mawsynram, India",
"Cherapunji, India",
"Emai Shan, China",
"Tutunendo, Colombia"
]
},
{
"n": 27,
"stem": "Which of the following term is used by opponents of GM food?",
"opts": [
"Bioengineered food",
"Genetically modified food",
"Nanotechnology food",
"Frankenfood"
]
},
{
"n": 28,
"stem": "Which of the following countries has a complete ban on GM food?",
"opts": [
"Norway",
"Sri Lanka",
"Japan",
"Egypt"
]
},
{
"n": 29,
"stem": "Dolly the sheep was the first cloned animal. In which country did this take place?",
"opts": [
"USA",
"Japan",
"UK",
"Germany"
]
},
{
"n": 30,
"stem": "Crop harvest index is defined as",
"opts": [
"Economic yield ÷ Total biomass",
"Grain yield per unit area",
"(Total biomass X grain yield) ÷ harvested area",
"√Grain yield ÷ (Vegetative yield)2"
]
}
]"""
KEY = {
    1: ("b", "Green plants capture the sun's energy by photosynthesis; every other level of the food chain gets its energy from them, so all energy originates from the sun."),
    3: ("a", "Herbicides kill weeds; insecticides, rodenticides and fungicides act on insects, rodents and fungi."),
    4: ("a", "Biomagnification: persistent pesticide residues concentrate at each step of the food chain, so the top predator (the fish-eating osprey) has the highest level."),
    5: ("b", "Nitrogen and phosphorus washed into water cause algal blooms and oxygen depletion: eutrophication."),
    6: ("b", "Ug99 is a virulent race of wheat stem (black) rust, Puccinia graminis f. sp. tritici, first found in Uganda in 1998-1999."),
    8: ("b", "Plants take up nutrients as inorganic ions from the soil solution (e.g. NO3-, NH4+, H2PO4-, K+); organic forms must first be mineralised."),
    10: ("b", "Typical sulphur applications for most crops are about 10-50 kg S per ha per year (higher only for very demanding crops such as oilseed rape)."),
    12: ("b", "Gypsum is calcium sulphate (CaSO4.2H2O): a source of calcium (and sulphur)."),
    13: ("b", "Urea is CO(NH2)2 (46% N); NH4NO3 is ammonium nitrate, (NH4)2SO4 ammonium sulphate and NH3 ammonia."),
    14: ("d", "Swede (rutabaga, Brassica napus var. napobrassica) is a Brassica grown both as a vegetable and as a fodder (root) crop."),
    15: ("b", "Lucerne (Medicago sativa) is called alfalfa in North America; triticale is a wheat x rye cereal and leek/ Allium are onion relatives."),
    16: ("d", "Hemp gives fibre, the plant contains the drug THC, and in Bhutan wild cannabis is traditionally fed to pigs."),
    18: ("b", "The standard error is the standard deviation of the sampling distribution of a statistic (e.g. of the sample mean, SE = s/ sqrt n)."),
    19: ("c", "Jatropha seeds contain about 30-40% non-edible oil used for biodiesel; the plant is toxic, so not a fodder."),
    20: ("d", "A flail (a hinged pair of sticks) is beaten on harvested grain to thresh it."),
    22: ("c", "Maize grain has a metabolisable energy of about 13-14 MJ/kg DM for ruminants, one of the highest of the cereals."),
    23: ("b", "Mushrooms are the fruiting bodies of fungi; they have no chlorophyll."),
    24: ("a", "Most legumes and their Rhizobium bacteria do best in near-neutral soil (pH about 6-7); acidity reduces nodulation."),
    26: ("a", "Mawsynram in Meghalaya, India holds the official record for the highest average annual rainfall (about 11 870 mm)."),
    27: ("d", "'Frankenfood' (from Frankenstein) is the critical term used by opponents of GM food."),
    29: ("c", "Dolly was cloned at the Roslin Institute, Scotland, UK and born in 1996."),
    30: ("a", "Harvest index = economic (grain) yield / total above-ground biomass."),
}
FIX = {13: {"opts": ["NH4NO3", "CO(NH2)2", "(NH4)2SO4", "NH3"]}, 16: {"stem": "Hemp (Cannabis sativa) can be grown to produce"}}
T = TOPIC
Q = mcqs(MCQ, KEY, T, FIX)
Q += [
    new_mcq(1, T, "In a high-altitude grassland, if snow leopards (the top predator) are removed, what is most likely to happen first?", ["Numbers of grazing animals such as blue sheep rise and grassland is overgrazed", "Grass grows taller because fewer animals graze", "Blue sheep numbers fall", "Nothing changes in the food web"], "a",
            "Without the predator, the herbivore population is no longer kept in check, so it grows and overgrazes the pasture (a trophic cascade)."),
    new_mcq(2, T, "A main reason for rotating crops of different families on the same field is to", ["Break the life cycles of pests and diseases specific to one crop", "Increase soil salinity", "Avoid the use of any fertiliser for ever", "Keep the same crop's roots in the same soil layer"], "a",
            "Pests, diseases and weeds that depend on one host build up under continuous cropping; changing the crop family starves them out (rotation also improves soil fertility and yield)."),
    new_mcq(3, T, "Which of the following is a 'beneficial element', essential only for some plants (e.g. some C4 and salt-tolerant species), rather than for all plants?", ["Sodium", "Nitrogen", "Potassium", "Magnesium"], "a",
            "Sodium is essential only for some C4 and CAM/ halophytic species; N, K and Mg are essential for all plants."),
    new_mcq(4, T, "Which of the following is NOT an essential plant nutrient?", ["Molybdenum", "Boron", "Chlorine", "Lead"], "d",
            "Mo, B and Cl are essential micronutrients; lead has no function in plants and is a toxic heavy metal."),
    new_mcq(5, T, "Coppicing is a tree management system in which", ["Trees are cut near ground level and allowed to regrow shoots from the stump", "Only the side branches are pruned and the main stem is left", "Trees are uprooted and replanted elsewhere", "Seedlings are grown in containers before planting"], "a",
            "In coppicing, broadleaved trees (willow, poplar, alder, many fodder trees) are cut back to a stump that sends up new shoots, harvested in a cycle of a few years."),
    new_mcq(6, T, "Secondary salinisation of irrigated farmland is mainly caused by", ["Irrigation without adequate drainage, which raises the water table so that salts are left at the surface as water evaporates", "Growing legumes", "Adding compost", "Mulching with straw"], "a",
            "Poorly drained irrigation lifts saline groundwater; evaporation then concentrates salts in the topsoil. Good drainage and leaching prevent it."),
    new_mcq(7, T, "The Cartagena Protocol is an international agreement on", ["The safe transfer, handling and use of living modified organisms (biosafety)", "Climate change and greenhouse gas emissions", "Trade in endangered species", "Protection of the ozone layer"], "a",
            "The Cartagena Protocol on Biosafety (2000, under the Convention on Biological Diversity) governs the movement of living modified (GM) organisms between countries."),
]
FYM = ["2 c): N is given as the key (typical FYM about 0.5% N, 0.2% P2O5, 0.5% K2O; K can be close) - an agriculture officer should confirm."]
TF = ["4 e) as printed ('Clayey soils are good for crops during drought') had no clear answer and was replaced by a new statement of the same kind (marked new); 4 d) based on Bhutan soil surveys (low P in most soils) - check."]
Q += [
    saq(1, T, "Write five important features of organic fertilizers.",
        [("Any five, 1 mark each: derived from plant/ animal matter (FYM, compost, green manure, oil cakes); low and variable nutrient content (bulky); release nutrients slowly as they decompose (mineralisation), so less leaching and longer effect; supply several macro- and micronutrients together; add organic matter/ humus that improves soil structure, water-holding capacity, aeration and CEC; feed soil micro-organisms and earthworms; buffer soil pH and reduce erosion; cheap/ available on farm and recycle wastes; safe for organic farming; may carry weed seeds/ pathogens if not composted", 5)],
        """1. Natural origin: they come from plant and animal materials - farmyard manure, compost, green manure, crop residues, oil cakes, bone meal.
2. Low and variable nutrient content: they are bulky (e.g. FYM about 0.5% N, 0.2% P2O5, 0.5% K2O), so large quantities are needed and the content varies with the source.
3. Slow release: nutrients become available gradually as micro-organisms decompose them, so the effect lasts longer, with less loss by leaching and a residual benefit for following crops.
4. Balanced supply: they provide N, P, K together with secondary and micronutrients.
5. Soil improvement: the organic matter (humus) improves soil structure, aggregation, aeration, water-holding capacity and cation exchange capacity, buffers soil pH and reduces erosion, and feeds soil micro-organisms and earthworms.
(Also: cheap and available on the farm, recycle wastes, suitable for organic farming; if not well composted they may carry weed seeds and pathogens.)"""),
    saq(2, T, """In Bhutan farmyard manure (FYM) is an important source of crop nutrients.
a) Mention two factors that determine the nutrient value of FYM. (2 marks)
b) Give two methods to reduce the risk of Salmonella infection due to FYM application on pasture or crops. (2 marks)
c) Which element would be found most in cattle manure - N, P or K? (1 mark)""",
        [("a) Any two, 1 each: kind and age of animal; feed/ diet quality; type and amount of bedding/ litter; whether urine is collected; method and length of storage/ handling (losses by leaching and volatilisation, degree of decomposition)", 2),
         ("b) Any two, 1 each: compost/ store FYM well before use (heat of composting, several months' storage kills Salmonella); leave a long interval between application and grazing/ harvest; incorporate into the soil rather than spread on top; do not apply fresh manure to crops eaten raw or close to harvest; apply in dry, sunny weather", 2),
         ("c) Nitrogen (N)", 1)],
        """a) The nutrient value of FYM depends on (1) the kind, age and feeding of the animals - well-fed animals given concentrates produce richer dung; (2) the bedding used and whether urine is collected - urine holds much of the N and K; (3) how the manure is stored and handled - in open heaps exposed to sun and rain much N is lost by volatilisation and leaching, while covered pits and good composting conserve nutrients.
b) (1) Compost or store the FYM properly for several months before use: the heat of a well-made compost heap (above about 55 C) and time kill Salmonella. (2) Leave a long interval between spreading and grazing or harvest, and incorporate the manure into the soil instead of leaving it on the surface; do not use fresh manure on vegetables eaten raw or near harvest.
c) Nitrogen. Cattle manure contains roughly 0.5% N, 0.2% P2O5 and 0.5% K2O, so N is the largest; phosphorus is the lowest.""",
        issues=FYM),
    saq(3, T, """In agriculture, the term cover crop is quite common. Many farmers employ cover crops in their farming system.
a) What is a cover crop? (1 mark)
b) Give three functions of a cover crop. (3 marks)
c) Give an example of a suitable cover crop. (1 mark)""",
        [("a) A crop grown mainly to cover and protect/ improve the soil (between main crops or under them), not for harvest", 1),
         ("b) Any three, 1 each: protects soil from erosion by rain and wind; adds organic matter and improves soil structure; fixes nitrogen (legumes)/ catches and recycles nutrients, reducing leaching; suppresses weeds; conserves moisture; breaks pest/ disease cycles; supports soil life and biodiversity", 3),
         ("c) Any suitable example: cowpea, soybean, horse gram, clovers, vetch, sunn hemp, Sesbania/ dhaincha, buckwheat, oats, rye, mustard", 1)],
        """a) A cover crop is a crop grown mainly to cover the soil - between main crops or under them - in order to protect and improve the soil, rather than to be harvested for sale.
b) (1) It protects the soil from erosion by rain and wind; (2) it adds organic matter and improves soil structure, and legume cover crops fix nitrogen while others take up leftover nutrients and stop them leaching; (3) it smothers weeds and conserves soil moisture. (Also: breaks pest and disease cycles and supports soil life.)
c) A legume such as cowpea, horse gram, clover, vetch or sunn hemp (or buckwheat, oats or mustard)."""),
    saq(4, T, """The knowledge of soil is of primary importance to farmers and agriculture development workers. Write True or False against each of the following statements.
a) Soil texture relates to the organic component of the soil. (1 mark)
b) Soil texture can be rapidly determined in the field by hand. (1 mark)
c) Applying lime to soil decreases soil pH. (1 mark)
d) Most soils of Bhutanese farms are deficient in phosphorus. (1 mark)
e) Sandy soils hold more plant-available water than loamy soils. (1 mark)""",
        [("a) False: texture is the proportion of the mineral particles sand, silt and clay", 1),
         ("b) True: the feel (hand/ ribbon) method gives the texture class quickly", 1),
         ("c) False: lime (CaCO3) neutralises acidity and raises pH", 1),
         ("d) True: Bhutan soils are mostly acidic and low in available phosphorus", 1),
         ("e) False: sandy soils have large pores and hold little water; loams hold the most plant-available water", 1)],
        """a) False. Soil texture is the relative proportion of the mineral particles - sand, silt and clay - not the organic matter.
b) True. The feel (hand) method - moistening a sample and rubbing it or forming a ribbon between thumb and finger - lets a trained person judge the texture class in a few minutes.
c) False. Lime (calcium carbonate) neutralises soil acidity and raises the pH.
d) True. Most Bhutanese farm soils are acidic and low in available phosphorus (P is also fixed by iron and aluminium in acid soils), so P is a common limiting nutrient.
e) False. Sandy soils have large pores and drain quickly, so they hold little water; loamy soils hold the most water available to plants.""",
        issues=TF),
]
C1 = """Case 1
Bhutan is currently on the fence with regard to joining WTO or not. If you were an advisor to the current government of Bhutan, what will be your recommendation, particularly in the context of agricultural goods? Give justifications for your recommendation."""
C2 = """Case 2
In Bhutan nowadays cases of wild animals like monkeys, wild boars or elephants attacking crops; and leopards and tigers preying on domestic animals are all too common issues in the rural areas. The food security of farmers is threatened."""
WTO = ["Bhutan's WTO status (applied 1999, observer, accession on hold since about 2008) and the rules quoted are given in general terms: an officer should check them. Either recommendation earns full marks if well justified."]
HWC = ["The ministry's measures (fencing, compensation, crop insurance, guarding huts, etc.) are given in general terms: an agriculture officer should check names and dates."]
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("1. If you were an advisor to the current government of Bhutan, what will be your recommendation on joining the WTO, particularly in the context of agricultural goods?", 20,
       [("Background: WTO rules (most-favoured nation, national treatment, tariff binding, Agreement on Agriculture - market access, domestic support, export subsidies; SPS and TRIPS); Bhutan applied in 1999, observer, accession on hold", 6),
        ("A clear recommendation (join, join later/ with conditions, or stay out) stated for agricultural goods", 6),
        ("Conditions/ negotiating position: LDC special and differential treatment, bound tariffs high enough, protection for sensitive products (rice, dairy, meat), SPS standards, GI/ organic branding, transition period, readiness of institutions", 8)],
       """The World Trade Organization (1995) sets binding rules for trade among about 165 members: most-favoured-nation treatment, national treatment, bound (maximum) tariffs and, for farm products, the Agreement on Agriculture (market access, limits on trade-distorting domestic support and export subsidies), plus agreements on sanitary and phytosanitary (SPS) measures and intellectual property (TRIPS). Bhutan applied in 1999 and has been an observer; accession talks have been on hold since about 2008 because of concerns over small farmers, services and culture.
Recommendation (one well-argued view): Bhutan should not rush. It should first strengthen its agriculture and institutions and then join on negotiated terms that suit a small, mountainous least developed country - with high bound tariffs on sensitive food products (rice, maize, dairy, meat, vegetables), freedom to keep input subsidies and support for smallholders allowed to LDCs, a long transition period, and strong SPS and food-safety capacity - while using membership to secure market access for its niche exports (cardamom, potato, apples, mandarins, organic and high-value products).
(An answer recommending immediate accession, or staying out, also earns full marks if it is clear and justified.)"""),
    it("2. Give justifications for your recommendation.", 30,
       [("Benefits of joining: secure rule-based market access and lower tariffs for exports (cardamom, potato, oranges, apples, organic/ niche products), dispute settlement, credibility for investment, technical assistance, cheaper inputs, policy discipline", 10),
        ("Risks for agriculture: smallholders on steep land cannot compete with cheap imports from India/ abroad; limits on subsidies and protection; SPS and TRIPS costs (seed/ plant variety rules); food self-sufficiency and GNH concerns; weak institutions; high cost of accession commitments", 10),
        ("Bhutan context and balance: most trade already duty-free with India under the bilateral agreement; LDC flexibilities; need for capacity, standards, value addition; justified conclusion consistent with the recommendation", 10)],
       """Why join (in time):
1. Market access: WTO membership gives rule-based, non-discriminatory access to many markets and lower tariffs for Bhutan's exportable farm products - cardamom, potato, mandarin, apples, areca, ginger and organic/ niche goods such as red rice and cordyceps.
2. Security and fairness: trade disputes can be taken to the dispute settlement system; small countries are protected from arbitrary restrictions.
3. Investment and inputs: predictable rules attract investment in agro-processing; cheaper imported inputs and technology.
4. Assistance and flexibility: LDCs receive special and differential treatment, longer transition periods and technical help (e.g. for SPS standards).
Why caution:
1. Competition: Bhutanese farms are small, on steep land and with high costs; cheap rice, vegetables, dairy and meat from large producers could undercut farmers and increase fallow land and rural-urban migration.
2. Policy space: WTO rules restrict trade-distorting support and require bound tariffs; Bhutan needs to support farmers (inputs, irrigation, fencing, prices) to pursue food self-sufficiency and GNH.
3. Standards and intellectual property: meeting SPS requirements, plant variety protection and other commitments needs laboratories, laws and skilled staff that are still limited.
4. Limited gain: most of Bhutan's farm trade is with India, already duty-free under the bilateral trade agreement, so extra market access gains are modest compared with the cost of accession.
Balance: because the benefits for agriculture are mainly long-term while the risks fall on small farmers now, Bhutan should first raise productivity, standards (BAFRA, SPS labs), value addition and branding (organic, GI), then join on negotiated terms that keep protection for sensitive products and LDC flexibilities. This protects food security and farmers while opening markets for its niche exports.""")
], issues=WTO)
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("1. What could be the reasons for this surge in human-wildlife conflict?", 15,
       [("Wildlife side: strong conservation laws and protected areas (more than half the country), ban on hunting, forest cover over 70% - wildlife numbers have grown; loss/ degradation of natural food and habitat, corridors cut by roads and settlements; animals learn crop raiding is easy", 7),
        ("Human side: farms next to forests, fields left fallow and villages emptied by migration (forest regrows near fields, fewer people guarding), less herding, free-grazing livestock, crops attractive to wildlife; waste/ garbage", 6),
        ("Climate/ other: changes in food availability, fire, development activities", 2)],
       """1. More wildlife: Bhutan's strong conservation policy - over 70% forest cover, more than half the country in protected areas and biological corridors, a ban on hunting and Buddhist values - has allowed populations of wild boar, monkeys, deer, elephants, tigers and leopards to grow.
2. Habitat change: roads, hydropower, settlements and farm expansion fragment forests and cut migration routes (e.g. of elephants in the south); forest fires, invasive plants and changes in natural food supply drive animals to farms.
3. Farms next to forests: most fields border forests, and crops such as maize, rice, potato and fruit are easy, rich food; animals learn to raid them.
4. Rural-urban migration and fallow land: fewer people stay to guard crops, abandoned fields turn to bush that shelters wild animals right next to the remaining fields (gungtong).
5. Livestock practices: cattle and other animals are free-grazed in forests with little herding, and night corrals are weak, so predators take them; fewer guard dogs or herders.
6. Food waste and garbage attract animals near settlements, and climate change shifts the range and food of some species."""),
    it("2. What are your observations with regard to how the Ministry of Agriculture and Forests is dealing with human-wildlife conflict?", 15,
       [("Measures taken: electric (solar) fencing and later chain-link fencing, guard huts, community-based crop guarding, scaring devices; compensation/ endowment fund and crop/ livestock insurance schemes; predator-proof corrals; relocation of problem animals; awareness; HWC management strategy/ policy", 8),
        ("Assessment: helpful where well maintained (electric fences reduced damage) but coverage limited, maintenance and ownership weak, compensation slow/ low, few data and research, sectors work separately; little attention to landscape-level/ root causes", 7)],
       """Measures taken: the ministry adopted a human-wildlife conflict management strategy and, with conservation partners, supported (1) electric (solar-powered) fencing for villages, which has cut crop losses where it is maintained; (2) guard huts, community crop guarding and scaring devices (sirens, lights, firecrackers); (3) compensation or community-based endowment and insurance schemes for livestock killed by predators, with gewog funds; (4) predator-proof corrals and better herding advice; (5) translocation or removal of problem animals in serious cases, and awareness programmes; (6) research and monitoring of conflict hotspots.
Observations: the approach has helped, especially electric fencing, but (1) coverage is limited and many fences fail because of poor maintenance, power or materials and weak community ownership; (2) compensation is slow, partial and covers only some losses, and crop damage is rarely compensated; (3) data on losses are weak, making planning hard; (4) agriculture, livestock and forestry staff do not always work together, and actions are short-term and reactive rather than addressing habitat and land-use causes; (5) farmers still spend many nights guarding fields and some abandon farming. (Since 2023 the work is under the Ministry of Agriculture and Livestock and the Ministry of Energy and Natural Resources; accept the current set-up.)"""),
    it("3. Give your own practical suggestions or ideas to deal with this issue.", 20,
       [("Crop protection: durable fencing (electric/ chain-link) with community maintenance funds, group/ cluster farming so fences cover more land, guarding and early warning (sirens, bio-fences, chilli/ beehive fences for elephants)", 6),
        ("Livestock protection: predator-proof sheds/ corrals, herding and guard dogs, livestock insurance with fast payment", 4),
        ("Landscape and land use: buffer zones, growing crops less attractive to wildlife near forests, managing fallow land, restoring habitat and food (fruit trees) in forests, corridors, problem-animal management", 5),
        ("Institutions and incentives: crop insurance/ compensation fund, research and data, joint agriculture-forestry plans, community participation, awareness, alternative incomes", 5)],
       """1. Protect crops at cluster level: build solar electric or chain-link fences around whole clusters of fields rather than single plots; form user groups with a maintenance fund and trained caretakers so fences keep working; consolidate scattered fields and encourage group farming inside the fences.
2. Use low-cost deterrents suited to each animal: early-warning alarms and sirens, lights, guard dogs, rotational community guarding; beehive and chilli fences or trenches for elephants; nets and bio-fences (thorny hedges) for monkeys and wild boar.
3. Protect livestock: predator-proof night sheds and corrals, herding and guard dogs, keeping young and weak animals near home, and livestock insurance with quick payment.
4. Change land use near forests: plant crops less liked by wildlife (e.g. chilli, ginger, turmeric, cardamom, tea) at the forest edge; keep a cleared buffer strip; reduce fallow land through leasing or group farming so bush does not grow next to fields.
5. Manage habitat and problem animals: restore food plants and water in forests, keep corridors open, and remove or translocate repeat problem animals within the law.
6. Insurance and compensation: a crop and livestock insurance scheme or endowment fund with simple, fast claims, so farmers do not bear the whole loss.
7. Institutions and knowledge: joint planning by agriculture, livestock and forestry staff with communities; record losses and hotspots with GIS and apps; research on deterrents; awareness for farmers and schools.
8. Alternative incomes: support ecotourism, non-timber forest products and off-farm work in high-conflict areas, so that conservation also benefits the people who live with wildlife."""),
], issues=HWC)
PATTERN = STANDARD

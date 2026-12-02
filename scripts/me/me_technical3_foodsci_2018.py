"""ME Technical Paper III (Subject Specialisation Paper), Food Science, BCSE 2018 - real paper 'Food Technology' (PDF sent by the
founder; the date line of the paper is empty, so no exam date is given). On the site the subject is Food Science.
Re-laid to the 2025 Food Science layout (the latest): 30 MCQs, five short answers x 4, two 50-mark cases (answer one).
The 2018 paper had four short answers x 5 (each 2+3, or 5 for the definitions): each is re-marked to 4 (1+3; the five
definitions are grouped as a) 2 + b) 2) and a fifth short answer (marked new, chilling and freezing) is added. Case marks as
printed: Case I a 1+15+4 = 20, b 6+5+2 = 13, c 12, d 5; Case II a 10+2+3 = 15, b 6+2+10 = 18, c 2+3+2 = 7, d 5+5 = 10;
each case totals 50. Sub-parts in case questions written as (i), (ii). Figures drawn in the exam (flow chart of fresh-cut
processing, canning flow sheet, drying-rate curve) are described in words in the model answers, no figure is needed in
the questions.
Repeats (same question already live for Food Science, recorded as 2018 appearances, NOT loaded and not padded): MCQ 25
(minimum water activity for bacterial growth, same fact as the live 'Most spoilage bacteria cannot grow below a water
activity (aw) of about') and MCQ 28 (hurdle technology - same as the live 'The principle behind the application of several
treatments to prevent bacterial growth is'). So Part I has 28 MCQs here.
Replaced by new MCQs (marked new): 9 (the 'white portions of meat muscle' - fat is only one of several defensible readings),
10 ('sugar free' - the legal limit differs: US 0.5 g per serving, Codex 0.5 g per 100 g; no Bhutan rule confirmed), 14 (sugar
is adulterated with 'all of these' - fat and oil is not a real adulterant of sugar), 24 (amino acids reactive in the
Maillard reaction except - histidine and threonine both rank low in browning studies, Ashoor and Zent 1984, so two options
fit).
Keys checked on the web: MCQ 16 - malty off-flavour is caused by Lactococcus (Streptococcus) lactis var. maltigenes growing
in poorly cooled milk and improperly cleaned equipment (Dairy Practices Council, https://assets.noviams.com/novi-file-uploads/dpc/PDFs_and_Documents/DPC038_202305_Final-dc88754b.pdf ;
Journal of Dairy Science, https://www.journalofdairyscience.org/article/S0022-0302(17)31053-6/fulltext). MCQ 5 (sake is
brewed with the mould Aspergillus oryzae, koji, as the starch-splitting step; yeast then ferments) and MCQ 1 (ethylene
absorbers do not stop enzymatic browning, while MAP, acids and coatings do) are loosely worded but have one intended answer.
Fixes: MCQ 4 and 6 blanks written as '_____'; MCQ 5 'products is an example of fermentation by mould'; MCQ 21 'Which drying
method'; MCQ 24 'Hisitidine' (replaced anyway); MCQ 27 lyophilisation = freeze drying (not a household technique).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food Science): BCSE 2018, batch 1"
GROUP_TAG = "foodsci2018"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
ADDS_TO_PAPER = True  # 2025 is the latest Food Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2018 Main Examination, Technical Paper III, Food Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food Science"

MCQ = r"""[
{
"n": 1,
"stem": "Following are the treatments to control enzymatic browning in fresh-cut fruits and vegetables except;",
"opts": [
"Citric Acid",
"Modified Atmosphere Packaging",
"Ethylene Absorbers",
"Edible Coatings"
]
},
{
"n": 2,
"stem": "Which of the following methods dehydrates microbial cells by plasmolysis thereby killing them?",
"opts": [
"Addition of sugar",
"Smoking",
"Heating",
"Pasteurization"
]
},
{
"n": 3,
"stem": "Optimum temperature required for thermophilic microorganisms grow and develop is;",
"opts": [
"25 °C",
"45 °C",
"35 °C",
"55 °C"
]
},
{
"n": 4,
"stem": "…………………… is the ripening hormone for climacteric fruits.",
"opts": [
"Ethylene",
"Auxin",
"Cytokinin",
"Abscisin"
]
},
{
"n": 5,
"stem": "Which one of the following product is an example of fermentation by mold;",
"opts": [
"Wine",
"Sake",
"Cider",
"Beer"
]
},
{
"n": 6,
"stem": "Canning of fruits and vegetables is a ………………process;",
"opts": [
"Cold",
"Heat",
"Irradiation",
"Microwave"
]
},
{
"n": 7,
"stem": "Low temperature storage of potatoes results in;",
"opts": [
"Sweet",
"Have more sugar",
"Have more starch",
"Both a & b"
]
},
{
"n": 8,
"stem": "Corn syrup is a mixture of;",
"opts": [
"Dextrose and maltose",
"Dextrose and galactose",
"Galactose and maltose",
"Glucose and galactose"
]
},
{
"n": 9,
"stem": "The white portions of meat muscle refers to;",
"opts": [
"Vitamins",
"Minerals",
"Fat",
"Carbohydrates"
]
},
{
"n": 10,
"stem": "If a product is said to be \"Sugar Free\" it contains how much sugar?",
"opts": [
"None",
"Less than 0.5 grams of sugar per serving",
"Less than 10.0 grams",
"Not more than 40 kcal per serving"
]
},
{
"n": 11,
"stem": "The Primary Milk carbohydrate is;",
"opts": [
"Leucine",
"Sucrose",
"Arginine",
"Lactose"
]
},
{
"n": 12,
"stem": "As it comes from a cow, the solids portion of milk contains approximately 3.7 percent fat and ____ percent solids-not-fat.",
"opts": [
"3%",
"6%",
"9%",
"12%"
]
},
{
"n": 13,
"stem": "Gluten is viscous and elastic in nature and is combination of;",
"opts": [
"Gliadin and glutenin",
"Glutenin and starch",
"Albumin and Globulin",
"Globulin and gliadin"
]
},
{
"n": 14,
"stem": "Sugar is adulterated with;",
"opts": [
"Chalk powder",
"Fat and oil",
"Sand",
"All of these"
]
},
{
"n": 15,
"stem": "The most important quality attributes which is responsible for colour of the potato chips is",
"opts": [
"Starch",
"Proteins",
"Reducing sugars",
"Vitamin C"
]
},
{
"n": 16,
"stem": "Milk not properly cooled may encounter this off flavor and is caused by improperly cleaned milking machines or equipment.",
"opts": [
"Malty",
"Foreign",
"Feed",
"Rancid"
]
},
{
"n": 17,
"stem": "Drying rate is influenced by;",
"opts": [
"Surface area",
"Air velocity and RH",
"None of these",
"All of these"
]
},
{
"n": 18,
"stem": "In the anaerobic respiration of yeast and bacteria, which of the following is released",
"opts": [
"Methanol",
"CO2",
"Butanol",
"None"
]
},
{
"n": 19,
"stem": "One of the most common physical tests performed on fats is a determination of the;",
"opts": [
"Boiling point",
"Melting point",
"Cooling point",
"Separating point"
]
},
{
"n": 20,
"stem": "The major ingredient of carbonated soft drinks is;",
"opts": [
"Water",
"Corn Syrup",
"Caffeine",
"Flavoring"
]
},
{
"n": 21,
"stem": "Which one of the drying method is the most used for producing milk powders",
"opts": [
"Wet",
"Spray",
"Heat",
"Air"
]
},
{
"n": 22,
"stem": "The most common sweetener used in candies and chocolates is;",
"opts": [
"Glucose",
"Maltose",
"Lactose",
"Sucrose"
]
},
{
"n": 23,
"stem": "The enzyme which is responsible for softening of several types of fruits is;",
"opts": [
"Polopolysulphonase",
"Catalase",
"Polyhydrase",
"Polygalacturonase"
]
},
{
"n": 24,
"stem": "Following amino acids are very reactive when in contact with sugar to produce Maillard browning except;",
"opts": [
"Hisitidine",
"Glycine",
"Threonine",
"Phenylalanine"
]
},
{
"n": 25,
"stem": "The minimum water activity (aw) required for growth of bacteria is;",
"opts": [
"0.88",
"0.91",
"0.75",
"0.65"
]
},
{
"n": 26,
"stem": "The most important food appearance factor is;",
"opts": [
"Color",
"Shape",
"Size",
"Packaging"
]
},
{
"n": 27,
"stem": "All the following techniques are household preservation technique except;",
"opts": [
"Smoking",
"Lyophilisation",
"Dehydration",
"Salting"
]
},
{
"n": 28,
"stem": "The preservation or reducing pathogens in food products by combining many methods like high temperature during processing, low temperature during storage, increasing the acidity etc. is called;",
"opts": [
"Mixed preservation technology",
"High pressure food preservation",
"Hurdle technology",
"Stumbling technology"
]
},
{
"n": 29,
"stem": "The process of preserving meat by stewing in a covered earthenware jug is called;",
"opts": [
"Jugging",
"Curing",
"Burial",
"All of these"
]
},
{
"n": 30,
"stem": "Who is regarded as the father of canning?",
"opts": [
"Louis Pasteur",
"John Hall",
"Nicolas Appert",
"Bryan Dokin"
]
}
]"""
FIX = {4: {"stem": "_____ is the ripening hormone for climacteric fruits."},
       5: {"stem": "Which one of the following products is an example of fermentation by mould?"},
       6: {"stem": "Canning of fruits and vegetables is a _____ process."},
       21: {"stem": "Which drying method is the most used for producing milk powders?"}}
KEY = {
    1: ("c", "Citric acid, modified atmosphere (low oxygen) packaging and edible coatings reduce enzymatic browning; ethylene absorbers slow ripening and senescence but do not stop browning."),
    2: ("a", "Sugar (or salt) draws water out of microbial cells by osmosis; the cell shrinks (plasmolysis) and cannot grow."),
    3: ("d", "Thermophiles grow best at about 55 °C (range roughly 45-70 °C)."),
    4: ("a", "Ethylene is the gaseous plant hormone that triggers ripening in climacteric fruits such as banana, mango and apple."),
    5: ("b", "Sake (rice wine) is made with koji, the mould Aspergillus oryzae, which turns rice starch into sugar; wine, cider and beer are yeast fermentations."),
    6: ("b", "Canning is a heat preservation process: food sealed in containers is sterilised by heat."),
    7: ("d", "Storing potatoes at low temperature (below about 7 °C) turns starch into sugars (cold-induced sweetening), so they taste sweet and brown too much on frying."),
    8: ("a", "Corn syrup (glucose syrup) is a mixture of dextrose (glucose), maltose and higher sugars made by hydrolysing corn starch."),
    11: ("d", "Lactose (milk sugar) is the main carbohydrate of milk, about 4.8%."),
    12: ("c", "Whole cow milk has about 3.7% fat and about 8.5-9% solids-not-fat (total solids about 12.5%)."),
    13: ("a", "Gluten is formed from the wheat proteins gliadin (viscous, extensible) and glutenin (elastic) when flour is mixed with water."),
    15: ("c", "Reducing sugars react with amino acids (Maillard reaction) during frying; high reducing sugar gives dark chips."),
    16: ("a", "Malty off-flavour comes from Lactococcus lactis var. maltigenes growing in poorly cooled milk and in equipment that is not cleaned properly."),
    17: ("d", "Drying rate depends on surface area, air temperature, velocity and humidity, and on the food itself."),
    18: ("b", "In anaerobic respiration or fermentation, yeast and many bacteria release carbon dioxide (with ethanol or lactic acid)."),
    19: ("b", "The melting point (and the related slip point) is a common physical test of fats and oils."),
    20: ("a", "Water makes up about 90% of a carbonated soft drink."),
    21: ("b", "Spray drying is the usual method for milk powder: concentrated milk is sprayed into hot air and dries in seconds."),
    22: ("d", "Sucrose (ordinary sugar) is the main sweetener in candies and chocolates."),
    23: ("d", "Polygalacturonase breaks down pectin in the cell wall and softens ripening fruit."),
    26: ("a", "Colour is the first and most influential appearance factor in food acceptance."),
    27: ("b", "Lyophilisation (freeze drying) needs special equipment; smoking, drying and salting are traditional household methods."),
    29: ("a", "Jugging is stewing meat (such as hare) in a covered earthenware jug or pot."),
    30: ("c", "Nicolas Appert, a French confectioner, developed canning (about 1804) in response to a prize offered by Napoleon."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Pasta is best made from the semolina of which wheat?",
            ["Durum wheat", "Soft white wheat", "Barley", "Buckwheat"], "a",
            "Durum wheat is very hard and rich in protein; its semolina gives pasta firmness and holds its shape during cooking."),
    new_mcq(2, T, "Chilling injury in tropical fruits such as banana occurs when they are stored",
            ["above 30 °C", "at about 20 °C", "below freezing point only", "at low but non-freezing temperatures (below about 12 °C)"], "d",
            "Tropical and subtropical fruits are damaged by cold well above freezing; the skin darkens and ripening fails."),
    new_mcq(3, T, "The usual HTST (high temperature short time) pasteurisation of milk is done at about",
            ["63 °C for 30 minutes", "72 °C for 15 seconds", "100 °C for 5 minutes", "135 °C for 2 seconds"], "b",
            "HTST pasteurisation uses 72 °C for 15 seconds, then rapid cooling; 63 °C for 30 minutes is the batch (LTLT) method; 135 °C is UHT."),
    new_mcq(4, T, "People with lactose intolerance cannot digest milk sugar because their body lacks the enzyme",
            ["Lactase", "Amylase", "Lipase", "Pepsin"], "a",
            "Lactase splits lactose into glucose and galactose; without it lactose reaches the large intestine and causes gas and diarrhoea."),
]


def _new(x):
    return dict(x, real=False, new=True)


Q += [
    saq(1, T, "Answer the following on fresh-cut fruits and vegetables.\na) Draw a flow chart representing the typical fresh-cut process for fruits, vegetables and root crops. (1 mark)\nb) What are the biochemical changes brought about by fresh-cut processing? (3 marks)",
        [("a) Flow chart in the right order: raw material selection and receiving - pre-cooling/ storage - washing - peeling - cutting/ slicing/ shredding - washing/ sanitising (chlorine, peracetic acid) with anti-browning dip - draining/ drying (spin dryer) - packaging (MAP) - cold storage and distribution at 0-5 °C", 1),
         ("b) Increased respiration and ethylene production (wound response; heat and CO₂ produced; faster senescence) (1); enzymatic browning - PPO oxidises phenolic compounds to brown melanin pigments, also loss of colour and softening (cell wall enzymes, loss of turgor), wound-induced phenolic/ lignin build-up (white blush in carrot) (1); loss of nutrients (vitamin C, carotenoids) and flavour, off-flavour from anaerobic metabolism, higher water loss, microbial growth faster (1)", 3)],
        "a) A typical flow chart for fresh-cut produce: raw material selection and receiving -> pre-cooling and cold storage -> washing -> peeling (hand, knife, abrasion or steam) -> cutting, slicing or shredding with sharp blades -> washing and sanitising (chlorinated water or peracetic acid) with an anti-browning dip (ascorbic acid, citric acid, calcium chloride) -> draining and drying (centrifugal spin dryer) -> packaging (usually modified atmosphere) -> cold storage and distribution at 0-5 °C.\nb) Cutting wounds the tissue, breaks cells and releases enzymes and substrates, so a number of biochemical changes occur: (1) Respiration and ethylene production rise sharply (wound response), so the produce uses up sugar and acids faster, produces heat and ages sooner. (2) Enzymatic browning: polyphenol oxidase (PPO) and phenolic compounds, brought together when cells break, form brown melanin pigments on cut surfaces (apple, potato, banana); in carrot and some roots a white colour (lignin-like deposits) appears. (3) Softening and loss of texture, because cell wall enzymes (pectin-degrading enzymes) become active and water leaks out. (4) Losses of vitamin C and other nutrients, loss of flavour or the development of off-flavours (e.g. ethanol from low-oxygen packs), more water loss, and quicker growth of micro-organisms because nutrient-rich juices are released. These changes are slowed by low temperature, anti-browning dips, sharp knives and modified atmosphere packaging.", marks=4),
    saq(2, T, "Define the following terms.\na) Artificial flavouring and aseptic packaging. (2 marks)\nb) Corned beef, pasteurization and sterilization. (2 marks)",
        [("a) Artificial flavouring: a flavouring substance not found in natural products intended for human consumption, made by chemical synthesis (e.g. vanillin made synthetically, ethyl butyrate) to give or restore a flavour (1); aseptic packaging: filling commercially sterile product into sterilised containers in a sterile environment and sealing hermetically (e.g. UHT milk and juice in cartons) (1)", 2),
         ("b) Corned beef: beef (usually brisket) preserved by curing in salt/ brine with nitrite and spices (and sometimes canned) (0.5); pasteurization: mild heat treatment (e.g. 63 °C/30 min or 72 °C/15 s for milk) that destroys pathogens and reduces spoilage organisms but not all organisms or spores (0.75); sterilization: heat treatment that destroys all viable micro-organisms including spores (commercial sterility, e.g. 121 °C for suitable time or UHT) (0.75)", 2)],
        "a) Artificial flavouring is a flavouring made by chemical synthesis that is not identical to any substance found in natural food, added to give or boost a flavour (for example synthetic ethyl vanillin). Aseptic packaging is the filling of a commercially sterile product into sterile containers under aseptic (germ-free) conditions and sealing them hermetically, so the product keeps without refrigeration (for example UHT milk and fruit juices in cartons).\nb) Corned beef is beef, usually from the brisket, cured with coarse salt (corns of salt) or brine containing nitrite and spices, and often cooked and canned. Pasteurization is a mild heat treatment, for example 63 °C for 30 minutes or 72 °C for 15 seconds for milk, that destroys disease-causing organisms and most spoilage organisms but not heat-resistant spores, so the product still needs cold storage. Sterilization is a severe heat treatment that destroys all living micro-organisms and their spores, for example 121 °C for a suitable time in a retort or UHT at about 135-150 °C for a few seconds, giving a product that is commercially sterile and shelf stable.", marks=4),
    saq(3, T, "Answer the following on wine and vinegar.\na) Differentiate wine and vinegar. (1 mark)\nb) Explain the steps in vinegar processing. (3 marks)",
        [("a) Wine: alcoholic beverage, 8-14% ethanol, from anaerobic yeast fermentation of grape/ fruit juice sugar (0.5); vinegar: sour liquid with 4-8% acetic acid, made from alcohol by a second, aerobic fermentation with Acetobacter (0.5)", 1),
         ("b) Steps: (1) preparation of sugar-containing material/ juice and its alcoholic fermentation by yeast to 8-10% alcohol (1); (2) acetification - alcoholic liquid exposed to air with Acetobacter/ Gluconobacter (mother of vinegar) by surface (Orleans), generator (trickling) or submerged method at 25-30 °C converts ethanol to acetic acid (1.5); (3) clarification/ filtration, ageing, pasteurisation, adjustment to 4% acid, bottling (0.5)", 3)],
        "a) Wine is an alcoholic drink, with about 8-14% ethanol, made when yeast ferments the sugar of fruit juice, usually grape, without air. Vinegar is a sour liquid containing about 4-8% acetic acid, made by a second fermentation in which bacteria of the genus Acetobacter turn alcohol into acetic acid in the presence of air; wine left open to air can turn into vinegar.\nb) Vinegar processing: (1) The raw material - fruit juice, cider, malt, sugarcane or rice - is converted to sugar if necessary and fermented by yeast (Saccharomyces) to give an alcoholic liquid containing about 8-10% alcohol. (2) Acetification: the alcoholic liquid is exposed to air and inoculated with Acetobacter (mother of vinegar) and kept warm at about 25-30 °C. This is done by the slow surface (Orleans) method in barrels, by the quick generator or trickling method in which the liquid trickles over beechwood shavings, or by the submerged fermenter method with forced air; the alcohol is oxidised to acetic acid. (3) The finished vinegar is filtered and clarified, aged to improve flavour, pasteurised (about 60-65 °C), adjusted to about 4% acetic acid with water and bottled.", marks=4),
    saq(4, T, "Answer the following on food packaging and glass.\na) What are the functions of food packaging? (1 mark)\nb) Explain any three properties of glass relating to its use as a packaging material for food products. (3 marks)",
        [("a) Functions: containment, protection (from physical damage, moisture, gases, light, microbes, dust), preservation and shelf-life extension, communication/ information (label), convenience (handling, opening, portion), marketing and presentation, traceability/ tamper evidence", 1),
         ("b) Any three properties, each 1: inert and impermeable to gases, moisture and odour - no reaction or migration, keeps flavour and shelf life; transparent - the product can be seen (but light sensitive foods need coloured glass: amber protects from light); rigid and strong in compression, can withstand internal pressure (carbonated drinks) and vacuum; heat resistant - withstands retorting, hot filling and pasteurisation; reusable, recyclable and hygienic; brittle - breaks by impact or thermal shock (disadvantage), heavy", 3)],
        "a) The functions of food packaging are: containment (holding the food in convenient units); protection from physical damage, moisture, oxygen, light, dust, insects and micro-organisms; preservation, so the food keeps its quality longer; communication through the label (name, ingredients, nutrition, date, instructions); convenience in handling, opening, storing and serving; marketing, since a good pack attracts buyers; and, in some packs, tamper evidence and traceability.\nb) Three properties of glass that suit it to food packaging: (1) It is chemically inert and impermeable to gases, water vapour and odours, so it does not react with the food or add taste and the product keeps its flavour and shelf life for a long time. (2) It is transparent, so the consumer can see the product, and it can be coloured (amber or green) to protect light-sensitive foods such as beer and milk; it is rigid and strong in compression, so it holds shape and can stand the pressure of carbonated drinks, and it can stand heat for hot filling, pasteurisation and retort sterilisation. (3) It is hygienic, easily cleaned and can be reused or recycled many times. Its disadvantages are that it is heavy and brittle and breaks with impact or sudden temperature change.", marks=4),
    _new(saq(5, T, "Answer the following on chilling and freezing of foods.\na) Differentiate chilling and freezing as methods of food preservation. (1 mark)\nb) Explain the main changes that occur in food during freezing and thawing. (3 marks)",
        [("a) Chilling: cooling food to above its freezing point (about 0-5 °C), only slows microbial and chemical changes, short shelf life of days to weeks; freezing: lowers to -18 °C or lower so most water becomes ice and microbial growth and most reactions stop, storage for months", 1),
         ("b) Ice crystal formation: slow freezing makes large crystals that rupture cells, so drip loss, softening and loss of texture on thawing; quick freezing makes small crystals and less damage (1); freezer burn, dehydration and oxidation of fat (rancidity), protein denaturation, and loss of colour and some vitamins (1); concentration of solutes, thawing - drip loss, quick microbial growth and risk of spoilage, so thaw safely and do not refreeze (1)", 3)],
        "a) Chilling means cooling food to just above its freezing point, usually 0-5 °C, which only slows the growth of micro-organisms and chemical changes, so the shelf life is days or weeks. Freezing lowers the food to -18 °C or colder, so most of its water turns to ice, micro-organisms cannot grow and chemical reactions are very slow, so the food can be kept for months.\nb) When food freezes, water changes into ice crystals. In slow freezing large crystals form between the cells, which damage the cell walls; on thawing, the juice (drip) leaks out and fruits and vegetables become soft and meat loses juice. In quick freezing small crystals form inside the cells and the damage is much less. During storage, food that is not well wrapped loses water from its surface (freezer burn), fats may oxidise and become rancid, proteins may denature, and colour and vitamins such as vitamin C are slowly lost; solutes become concentrated in the unfrozen portion and can change taste and texture. During thawing, the drip carries nutrients and provides a good medium for bacteria, which grow quickly once the temperature rises, so food should be thawed in a refrigerator or cooked from frozen and thawed food should not be refrozen.", marks=4)),
]

C1 = ("Since 1804 with the invention of Nicolas Appert's sealing food hermetically in container and sterilizing them by heat, food preservation through canning became very popular. Nowadays throughout the world canning of fruits, vegetables and other consumable products are being done on commercial scale. The same concept and ideas can be applied to set up a canning industry/cannery in the country.")
Q += case("foodsci2018", 1, T, C1, items=[
    ("a. Answer the following on canning of fruits and vegetables.\n(i) What is canning of fruits and vegetables? (1 mark)\n(ii) Draw a canning process flow sheet for fruits and vegetables and explain the steps. (15 marks)\n(iii) Describe different peeling methods used for fruits and vegetables canning. (4 marks)", 20,
     [("(i) Canning: preservation of food by sealing it in hermetically closed containers (cans, jars) and heating it enough to destroy micro-organisms/ enzymes so it keeps at room temperature (commercial sterility)", 1),
      ("(ii) Flow sheet in the correct order: receiving and selection/ sorting - washing - grading - peeling - cutting/ coring/ pitting - blanching - filling into cans - addition of syrup/ brine - exhausting - seaming (sealing) - heat processing (retort) - cooling - labelling, packing, storage", 4),
      ("(ii) Explanation of preparation steps: selection of sound, properly mature raw material; washing; grading by size and ripeness; peeling, cutting, coring, pitting; pre-treatments (anti-browning dip)", 3),
      ("(ii) Blanching (steam/ hot water 85-100 °C for 2-5 minutes: inactivates enzymes, removes air, softens, cleans, fixes colour) and filling (headspace of about 6-9 mm; fill syrup 30-40 °Brix for fruit, brine 2% for vegetables, hot)", 3),
      ("(ii) Exhausting (removes air to form vacuum: heat exhausting/ steam flow/ mechanical; reduces corrosion and oxidation), seaming (double seam by seamer, airtight), heat processing in a retort/ boiling water (high acid pH < 4.5: 100 °C water bath; low acid: 115-121 °C pressure cooker/ retort) and cooling with chlorinated water to about 40 °C, labelling, packing, storage and incubation test", 5),
      ("(iii) Peeling methods: hand/ knife peeling; lye (caustic soda 1-2% boiling) peeling for peach, potato, tomato; steam peeling under pressure; flame/ abrasion (carborundum) peeling; mechanical peelers; freeze/ flash peeling and enzymatic peeling (citrus) - each with a use", 4)],
     "(i) Canning of fruits and vegetables is the preservation of fruits and vegetables by preparing them, packing them in cans or jars that are closed airtight, and heating the sealed containers enough to destroy the micro-organisms and enzymes that would spoil them. The product is then commercially sterile and can be kept at room temperature for a long time.\n(ii) Flow sheet: Receiving and selection of raw material -> washing -> grading -> peeling -> cutting, coring, pitting -> blanching -> filling into cans -> adding hot syrup or brine -> exhausting -> sealing (seaming) -> heat processing (retort) -> cooling -> labelling and packing -> storage.\nSteps: Selection - only sound, fresh produce of the right maturity and variety is used, because poor raw material cannot be corrected later. Washing removes soil, dust and chemical residues, and grading sorts fruit by size and ripeness so that cooking is uniform. Peeling, cutting, coring and stoning remove the inedible parts and make the pieces uniform; cut fruit that browns is held in dilute salt or citric acid solution. Blanching with steam or hot water at 85-100 °C for 2-5 minutes destroys enzymes, removes air from the tissues, softens the product for filling, fixes the colour and cleans it. Filling: the pieces are packed into cans with a head space of about 6-9 mm; syrup (usually 30-40 °Brix for fruit) or brine (about 2% salt for vegetables) is added hot so that air is driven out. Exhausting removes air from the can, by heating the filled cans in steam, by hot filling, or by a mechanical vacuum, so that a vacuum forms after cooling; this reduces corrosion and oxidation and prevents bulging of the can. Seaming: the lid is fixed to the body by a double seam in a seaming machine, to make the can airtight. Heat processing: acid products with pH below 4.5 (most fruits, tomatoes) are processed in boiling water at about 100 °C; low-acid products (most vegetables, with pH above 4.5) must be processed under pressure in a retort at 115-121 °C to destroy spores of Clostridium botulinum; the time depends on can size and product. Cooling quickly with clean chlorinated water to about 40 °C stops overcooking and prevents growth of thermophiles; then cans are dried, labelled, packed and stored, and a sample is incubated to check for spoilage.\n(iii) Peeling methods: (1) hand or knife peeling - simple, little loss for small scale and delicate fruits such as pineapple and mango, but slow and costly; (2) lye (alkali) peeling - the fruit is dipped in boiling 1-2% caustic soda solution so that the skin loosens and is washed off with water jets, followed by a rinse and dip in dilute acid to neutralise; used for peach, apricot, potato, carrot; (3) steam peeling - high pressure steam loosens the skin of tomato, potato and beet; (4) mechanical or abrasive peeling with carborundum rollers - for potato, carrot; (5) flame peeling - for onion, pepper; and (6) enzymatic peeling of citrus segments with pectinase. The choice depends on the product and scale.",),
    ("b. Answer the following on containers and equipment for canning.\n(i) Explain the different types of containers used for canning fruits and vegetables. (6 marks)\n(ii) What is lacquering? Explain in detail 'acid-resistant' and 'sulphur-resistant' lacquers. (5 marks)\n(iii) List the basic equipment and processing machinery required for establishing a cannery. (2 marks)", 13,
     [("(i) Types: metal cans - tinplate (tin-coated steel, plain or lacquered; three-piece, two-piece drawn cans) and aluminium cans; glass jars and bottles (with metal lug/ twist-off caps); flexible retort pouches and semi-rigid plastic/ laminate containers; aseptic cartons; with advantages and limits of each (about 1 mark for each of six well-explained points)", 6),
      ("(ii) Lacquering: coating of the inner (and outer) surface of tin cans with a thin film of lacquer (enamel) to prevent contact between the food and the metal, corrosion, detinning, metallic taste and discolouration", 1.5),
      ("(ii) Acid-resistant lacquer: for highly acid and coloured fruits (berries, plum, cherry, red fruits, beetroot) - stops acids dissolving tin and stops the anthocyanin pigments being bleached; resin type (oleoresinous/ epoxy-phenolic)", 1.75),
      ("(ii) Sulphur-resistant lacquer (C-enamel): contains zinc oxide; for sulphur-rich foods (peas, corn, beans, meat, fish) - the hydrogen sulphide released reacts with zinc oxide to form white zinc sulphide instead of black iron or tin sulphide, so the can does not stain", 1.75),
      ("(iii) Equipment list: weighing scale, washing machine/ tanks, grader, peeler, corer/ pitter/ cutter, blancher, syrup/ brine preparation tank, filling table or machine, exhaust box, seaming machine, retort/ autoclave, cooling tank, boiler, can washer, labelling machine, laboratory (any 8-10)", 2)],
     "(i) Containers for canning: (1) Metal cans are the most common. Tinplate cans are made of thin steel plate coated with tin; they may be plain (the tin protects the steel and helps keep the colour of light fruits) or lacquered inside. Three-piece cans have a body and two ends, two-piece cans are drawn in one piece with a separate lid. They are strong, tolerate heat processing and cooling, are light, can be sealed airtight and are cheap, but they can corrode with acid foods. Aluminium cans are light and resist corrosion but are weaker. (2) Glass jars and bottles are inert, transparent and reusable and do not react with the food, but they are heavy, break easily and cannot stand sudden temperature change; they need a metal lid with a gasket. (3) Flexible retort pouches (laminates of polyester, aluminium foil and polypropylene) and semi-rigid plastic or laminated trays can be heat sterilised, heat up quickly and keep better colour and flavour; they are light but need special equipment and are less strong. (4) Aseptic cartons and paperboard packs are used for juices and pulp filled in a sterile environment.\n(ii) Lacquering is the coating of the inside of a tinplate can with a thin layer of lacquer (enamel, resin film) which separates the food from the metal and prevents corrosion, dissolving of tin and iron, hydrogen swells, loss of colour and metallic taste. Acid-resistant (fruit) lacquers are used for acid and strongly coloured fruits and juices such as cherry, berries, plum, red cabbage and beetroot; the lacquer resists attack by fruit acids and prevents the anthocyanin pigments from being bleached or the tin from dissolving in the food. Sulphur-resistant lacquers (C-enamel) contain zinc oxide and are used for foods rich in sulphur-containing proteins such as peas, corn, beans, meat and fish; during heat processing hydrogen sulphide is released and would react with tin and iron to give black stains of sulphides, but with zinc oxide it forms white zinc sulphide, which does not show, so the food and can remain bright.\n(iii) Basic equipment and machinery: weighing balance, washing tanks or machine, sorting and grading tables or grader, peelers, corers/ pitters/ cutters, blancher, syrup or brine preparation tank with steam jacket, filling table or filler, exhaust box, can seamer (closing machine), retort or autoclave, cooling tank, steam boiler, can washer, labelling machine and a quality control laboratory.",),
    ("c. What are the general considerations in establishing a commercial fruit and vegetable cannery? Explain in detail.", 12,
     [("Market study and product selection: demand, competitors, price, shelf life, export potential; choice of products suited to local fruits/ vegetables (e.g. mango, pineapple, orange, peas, beans, mushrooms, tomato) and plant capacity", 2),
      ("Raw material: availability of enough fruit and vegetables of the right variety and quality in the season, price, collection and transport, contract farming/ farmer groups, length of season (multi-product plant to run longer)", 2),
      ("Location and site: near raw material and market, with road access, adequate clean water, power/ fuel, labour, drainage and waste/ effluent disposal, land cost, room for expansion; away from pollution", 2),
      ("Plant layout, building, machinery and can supply: smooth flow, hygiene and sanitation, sufficient space, suitable machinery, cans/ jars and other packaging material (local supply or import), boiler and utilities", 2),
      ("Manpower and management: skilled technical staff, quality control, trained workers; finance, cost, working capital and economic feasibility", 2),
      ("Legal and quality aspects: licences and clearances (trade licence, environmental clearance, food safety authority BAFRA, Food Act), food standards, hygiene (GMP, HACCP), labelling, by-product use and waste management, marketing and distribution", 2)],
     "The general considerations are as follows.\n(1) Market and product - A market survey should show the demand, price, competition and the kind of canned products that people will buy, at home and for export or tourism. Products should be chosen from fruits and vegetables that grow well locally, such as mango, pineapple, orange, peach, pea, bean, tomato or mushroom, and the capacity of the plant should match the demand and the supply of raw material.\n(2) Raw material - The cannery needs a regular supply of fresh fruits and vegetables of suitable variety, maturity and quality, at a reasonable price. Since many crops are seasonal, a plant should be planned for several products to run for more months, or have contracts with farmers or farmers' groups, and have good collection and transport so that the produce arrives fresh.\n(3) Location and site - The plant should be near the farms and a market, with good roads, an assured supply of clean water (canning uses a lot), electricity and fuel, labour and drainage, with arrangements for the disposal of waste and effluent, and enough land for expansion and away from sources of pollution.\n(4) Building, layout, machinery and packaging - The building and layout must permit a smooth flow of material from receiving to storage without cross contamination, with a hygienic and easily cleaned floor, walls and drains. The machinery must be suitable for the capacity and products, and a regular supply of cans, jars, lacquer and labels must be available, locally or from outside, as cans are the main cost.\n(5) Manpower, management and finance - Trained technical staff, supervisors and quality control staff and workers are needed, and the project must be economically feasible: capital for land, building and machinery, working capital, running costs, expected profit and the pay-back period.\n(6) Legal, quality and environmental requirements - The cannery must have the licences and clearances needed (trade licence, environmental clearance, and registration/ inspection by the food regulatory authority), follow food standards and good manufacturing practice, HACCP and labelling rules, and manage the by-products (peels, seeds, pulp can be made into feed, pectin or compost) and wastewater. Finally, a plan for marketing and distribution should be ready before production begins.",),
    ("d. What are the possible causes of spoilage of canned food? Explain in detail.", 5,
     [("Under-processing (inadequate heat treatment) or contamination before sealing - survival of heat-resistant spores of Bacillus, Clostridium (flat sour, thermophilic anaerobic (TA) spoilage, sulphide stinker, botulism)", 1.5),
      ("Leakage or post-process contamination: defective seams, pin holes, cracks, rough handling, and contaminated (unchlorinated) cooling water allow bacteria to enter after processing", 1.5),
      ("Chemical spoilage: acid attacks the metal with hydrogen release (hydrogen swell), corrosion, detinning, sulphide stain, colour and flavour changes; also enzymes if blanching was poor (1)", 1),
      ("Physical and storage causes: poor exhausting/ overfilling (physical swells), freezing, can damage and high storage temperature (thermophiles); signs such as flipper, springer, soft and hard swell (1)", 1)],
     "The main causes of spoilage of canned foods are as follows. (1) Under-processing: if the heat treatment is too low for the pH, can size and product, or the filled cans were heavily contaminated before sealing, heat-resistant spores survive and grow. Examples are flat-sour spoilage in low-acid foods (Bacillus stearothermophilus, giving acid without gas, so the can stays flat), thermophilic anaerobic (TA) spoilage with gas (Clostridium thermosaccharolyticum, causing swelling), sulphide stinker spoilage (Clostridium nigrificans, blackening and bad smell), and mesophilic Clostridium botulinum, which produces a deadly toxin without always swelling the can. Acid fruit may be spoiled by Bacillus coagulans, yeasts and moulds. (2) Leakage and post-process contamination: faulty double seams, pin holes, dented or rusted cans, rough handling on the line and contaminated cooling water let bacteria be sucked in as the can cools, so cooling water is chlorinated. (3) Chemical spoilage: acid foods attack the metal so that hydrogen gas is produced (hydrogen swell) and tin dissolves (detinning); sulphur compounds blacken the can; unlacquered cans cause colour and flavour changes; enzymes that were not destroyed by blanching cause changes. (4) Physical and storage causes: overfilling, poor exhausting or filling cold causes bulging (physical swell) and loss of vacuum; freezing or heat can swell the can; storing cans at high temperature promotes growth of thermophiles. The condition of the can (flat, flipper, springer, soft swell, hard swell) gives a clue to the type of spoilage, and the food from such cans should not be eaten.",),
])

C2 = ("Production and availability of fresh and nutritious fruits and vegetables is limited to only few months during the season as they are highly perishable in nature. In rural Bhutan during the season farmers produce so much that they cannot consume or store, during the lean season they do not have enough besides accessibility to market is a problem. Integrating simple processing and preservation technologies such as drying/ dehydration in the rural communities would improve rural nutrition and availability of food throughout the year.")
Q += case("foodsci2018", 2, T, C2, items=[
    ("a. Answer the following on drying fruits and vegetables.\n(i) Explain the sequence of operations in dehydrating fruits and vegetables to support the rural community in providing/ making nutritious, locally grown produce available throughout the year. (10 marks)\n(ii) Differentiate sun drying and shade drying. (2 marks)\n(iii) Describe freeze drying technology. (3 marks)", 15,
     [("(i) Selection and sorting of fresh, mature, sound produce; washing (clean water); peeling, trimming, cutting into thin uniform slices or pieces (3)", 3),
      ("(i) Pre-treatments: blanching (steam/ hot water 2-5 min to inactivate enzymes, retain colour/ vitamins, speed up drying); sulphuring or dipping in potassium metabisulphite, ascorbic/ citric acid, salt or sugar syrup (osmotic) to prevent browning and keep colour (3)", 3),
      ("(i) Drying: spread on trays and dry in a solar dryer, cabinet or tray dryer, or in the sun/ shade, at 55-65 °C until safe moisture (about 5-10% for vegetables, 15-20% for fruit); turning and protection from dust and insects (2)", 2),
      ("(i) Post-drying: cooling, conditioning (equalising moisture), sorting, packing in moisture-proof bags/ jars with labelling, storage in a cool dry place and rehydration/ use (2)", 2),
      ("(ii) Sun drying: direct sunshine, 40-60 °C, faster, cheap, but loses colour/ vitamins A and C, exposure to dust, insects, birds and rain; shade drying: in shade with airflow, slower and lower temperature, keeps colour, flavour and nutrients better; used for leafy vegetables, herbs, spices", 2),
      ("(iii) Freeze drying (lyophilisation): food is frozen (-30 to -40 °C), then placed in a vacuum chamber at low pressure and the ice is sublimed directly to vapour (primary drying) and the remaining bound water is removed by gentle heat (secondary drying); the vapour is trapped on a cold condenser; gives porous, light product of excellent quality, shape, colour, flavour and quick rehydration; high cost; used for coffee, fruit, ready meals", 3)],
     "(i) Sequence of operations in drying of fruits and vegetables: (1) Selection and sorting - only fresh, sound produce of correct maturity is used; spoiled and damaged pieces are removed. (2) Washing in clean water to remove soil and dirt. (3) Peeling, trimming and cutting - the produce is peeled if necessary and cut into uniform thin slices, cubes or strips, because thin pieces dry faster and evenly. (4) Pre-treatment - vegetables are blanched in steam or hot water for 2-5 minutes to destroy enzymes, keep the colour and vitamins and shorten drying time; fruits that brown are dipped in a solution of potassium metabisulphite, citric acid or ascorbic acid, or treated with sulphur fumes; sugar or salt may be used for osmotic pre-drying. (5) Drying - the pieces are spread in a thin layer on trays or racks and dried in a solar dryer, cabinet or tray dryer, or in the sun or shade, at about 55-65 °C and with airflow until the moisture is low enough (about 5-10% for vegetables and 15-20% for fruit); the pieces are turned and covered from dust, insects and rain. (6) Cooling and conditioning - dried pieces are cooled and kept together in a bin for a few days so the moisture becomes uniform; (7) Packing and storage - pack in clean moisture-proof and insect-proof bags, jars or tins, label and store in a cool, dry and dark place. The dried products are rehydrated by soaking in water and cooked in the lean season, so nutritious food is available all the year round and the farmers can also sell it.\n(ii) Sun drying: the produce is spread in direct sunlight on mats, trays or roofs; it is cheap and simple and reaches 40-60 °C, but it is uncontrolled, depends on weather, is exposed to dust, birds, insects and rain, and direct light destroys colour and vitamins A and C. Shade drying: the produce is dried in the shade (under a roof or in a ventilated room) with good air flow, at a lower temperature; it is slower but keeps colour, flavour and nutrients better and is suitable for leafy vegetables, herbs and spices.\n(iii) Freeze drying (lyophilisation): the food is first frozen at about -30 to -40 °C, then put in a vacuum chamber at very low pressure. Heat is gently supplied so the ice sublimes directly into water vapour without melting (primary drying), and then the remaining bound water is removed at higher temperature (secondary drying); the vapour is trapped by a cold condenser and pump. The product retains its original shape, colour, aroma and nutrients, is light and porous, and rehydrates very fast, but the equipment and energy cost is high, so it is used for high-value foods such as coffee, fruits, herbs and ready meals.",),
    ("b. Answer the following on drying rate and dryers.\n(i) Draw a drying rate curve and explain the different phases. (6 marks)\n(ii) List the factors affecting the rate of drying of horticultural produce. (2 marks)\n(iii) Explain any five types of dryers used for drying agricultural produce. (10 marks)", 18,
     [("(i) Curve (drawn: drying rate on the vertical axis against moisture content (or time) - rate rises in a short initial period, stays flat, then falls) with labelled points: initial adjustment period (A-B), constant rate period (B-C), critical moisture content (C), falling rate periods (C-D, D-E) and equilibrium moisture content (E)", 2),
      ("(i) Explanation: warming-up period; constant rate - free moisture at the surface evaporates, rate controlled by external conditions (air temperature, velocity, humidity), surface at wet-bulb temperature; falling rate - after the critical moisture content, internal movement of water (diffusion) controls, the surface dries, temperature rises; ends at equilibrium moisture content", 4),
      ("(ii) Factors: temperature, humidity and velocity of drying air; surface area/ size and thickness of pieces; nature and composition of the produce (sugar, structure, skin); initial moisture; pre-treatments; loading density; pressure/ vacuum", 2),
      ("(iii) Any five dryers, each with working principle and use (2 marks each): sun/ solar dryer, cabinet or tray dryer, tunnel dryer, fluidised bed dryer, spray dryer, drum (roller) dryer, vacuum dryer, freeze dryer, heat pump dryer", 10)],
     "(i) The drying rate curve is a graph of drying rate (the water removed per unit time and area) plotted against moisture content (or against time). It has these phases: A-B, the initial or warming-up period, in which the produce is heated to the drying temperature and the rate rises quickly to a maximum; B-C, the constant rate period, where the surface of the produce is covered with free water, which evaporates at a constant rate; the rate depends only on the conditions outside (air temperature, velocity and humidity) and the surface stays at about the wet-bulb temperature; C, the critical moisture content, at which free water at the surface is no longer enough; C-D and D-E, the falling rate periods, when the surface becomes dry and the rate is controlled by the movement of water from the inside to the surface by diffusion, so the drying rate falls steadily and the produce temperature rises. At E the produce reaches the equilibrium moisture content with the surrounding air and drying stops. Most of the drying time of fruits and vegetables is spent in the falling rate period.\n(ii) The factors affecting the rate of drying are the temperature, relative humidity and velocity of the air; the size, thickness and surface area of the pieces; the nature and composition of the produce (sugar, skin, tissue structure); its initial moisture content; pre-treatments such as blanching and sulphiting; the loading density on the trays; and the pressure (vacuum).\n(iii) Dryers: (1) Solar dryer - uses solar energy collected in a collector and a drying chamber, with natural or forced airflow; cheap and suited to villages; protects from dust and rain. (2) Cabinet (tray) dryer - an insulated cabinet with trays, a heater and fan circulating hot air; used for small batches of fruits and vegetables. (3) Tunnel dryer - trays on trolleys move through a long tunnel with hot air flowing parallel or opposite to them; continuous, for large quantities. (4) Fluidised bed dryer - hot air blown upwards through a bed of small particles (peas, grains) makes them float and dry quickly and evenly. (5) Spray dryer - a liquid or paste (milk, fruit juice) is sprayed into a stream of hot air and dries into powder in seconds; (6) Drum or roller dryer - a thin film of puree is dried on a heated rotating drum and scraped off as flakes (potato flakes, banana). Any five of these, each with its principle and use, are required.",),
    ("c. Answer the following on moisture content.\n(i) What is moisture content on dry basis and wet basis? (2 marks)\n(ii) Establish a relationship between moisture content on wet basis and moisture content on dry basis. (3 marks)\n(iii) If the moisture content on wet basis is 60% or 0.6, what would be the moisture content on dry basis? (2 marks)", 7,
     [("(i) Wet basis: mass of water divided by total mass of the material (water + dry solids), Mwb = W/(W+S); dry basis: mass of water divided by the mass of bone-dry solids, Mdb = W/S (can exceed 100%)", 2),
      ("(ii) Relationship: from Mwb = W/(W+S) and Mdb = W/S: Mwb = Mdb/(1 + Mdb) and Mdb = Mwb/(1 - Mwb) (derivation with the steps shown)", 3),
      ("(iii) Mdb = 0.6/(1 - 0.6) = 1.5, i.e. 150% on dry basis", 2)],
     "(i) Moisture content on wet basis (Mwb) is the mass of water in the material divided by the total mass of the wet material (water plus dry solids): Mwb = W/(W + S). Moisture content on dry basis (Mdb) is the mass of water divided by the mass of the dry solids only: Mdb = W/S. The wet basis value can never be above 100%, but the dry basis value can be.\n(ii) Relationship: Let W be the mass of water and S the mass of dry solids. Mwb = W/(W + S) and Mdb = W/S. Dividing the numerator and denominator of Mwb by S gives Mwb = (W/S)/(1 + W/S) = Mdb/(1 + Mdb). Rearranging, Mwb(1 + Mdb) = Mdb, so Mwb = Mdb(1 - Mwb), giving Mdb = Mwb/(1 - Mwb).\n(iii) With Mwb = 0.6, Mdb = 0.6/(1 - 0.6) = 0.6/0.4 = 1.5, that is 150% on dry basis (1.5 kg of water for each kg of dry solids). Check: 100 g of material has 60 g water and 40 g solids, 60/40 = 1.5.",),
    ("d. Answer the following on dried products.\n(i) Develop a reconstitution test for dried/ dehydrated products. (5 marks)\n(ii) What are the possible spoilage of dried products and how can they be prevented? (5 marks)", 10,
     [("(i) Sample: weigh a known mass of dried product (e.g. 10-20 g); soak in water (e.g. 10 times its mass) at a stated temperature (room temperature or boiling water) for a fixed time (e.g. 30 min or until fully soft)", 1.5),
      ("(i) Drain for a fixed time (e.g. 2-5 minutes) and weigh the rehydrated sample; calculate rehydration (reconstitution) ratio = mass after rehydration / mass of dry sample; also volume ratio and water absorbed, and the percentage of solids lost to the soaking water", 1.5),
      ("(i) Quality assessment: sensory/ visual comparison of colour, texture, flavour and shape with fresh/ standard product; cooking time; higher ratio and better restoration of original appearance indicate better dried product; compare batches/ drying methods", 2),
      ("(ii) Spoilage: moisture re-absorption leading to mould and yeast growth; insect and pest damage (weevils, moths) and rodents; fat oxidation (rancidity) and off-flavour; non-enzymatic browning and discolouration, loss of vitamins (light); case hardening, caking and lumping", 2.5),
      ("(ii) Prevention: dry to the safe moisture level and cool; moisture-proof, airtight, light-proof packaging (polyethylene/ foil laminate, glass), oxygen absorbers/ nitrogen flushing; storage in cool dry hygienic place; sulphiting, fumigation and good house-keeping against insects; antioxidants; correct pre-treatment and uniform drying", 2.5)],
     "(i) Reconstitution (rehydration) test: The purpose is to find out how well a dried product regains its original condition when water is added. Method: weigh a fixed quantity of the dried product (for example 10 g). Put it in a beaker with a fixed amount of water, say ten times its weight, at a fixed temperature (room temperature for fruits or boiling water for vegetables) for a fixed time, for instance 30 minutes, or until it is fully soft. Drain the water through a sieve for a fixed time (2-5 minutes) and weigh the rehydrated product. Reconstitution (rehydration) ratio = mass of rehydrated sample / mass of dried sample (the higher the better); the volume increase and the amount of solids lost into the soaking water can also be measured. Judge the colour, shape, texture, flavour and the cooking time against a standard or fresh product with a score sheet, and repeat 3 times to get the average. A dried product that rehydrates quickly and completely and returns near to its original appearance and taste is of good quality; poor ratio indicates case hardening, damage by too high temperature or an unsuitable drying method.\n(ii) Possible spoilage of dried products: absorption of moisture from the air, which causes mould and yeast growth and caking; attack by insects (weevils, moths) and rodents; rancidity (oxidation of fat) and off-flavours; browning and fading of colour and loss of vitamin C and carotene during storage in light and heat; and hardening or lumps. Prevention: dry to the correct moisture content and cool before packing; pack in moisture-proof, airtight and, where needed, light-proof packages (polyethylene or laminated pouches, glass jars, tins) with oxygen absorbers or nitrogen; store in a cool, dry, clean place off the floor; treat with sulphur dioxide or antioxidants where permitted; control insects by hygiene, fumigation or sealing; and use proper blanching and uniform drying.",),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]

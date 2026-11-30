"""ME Technical Paper III (Subject Specialisation Paper), Food Science, BCSE 2022 - real paper (PDF sent by the founder, 30 Nov 2026).
Re-laid to the 2025 Food Science layout (the latest): 30 MCQs, five short answers x 4, two 50-mark cases (answer one).
The 2022 paper had four short answers x 5: each kept short answer is re-marked to 4 (short answer 1: 3+2 -> 2+2;
short answer 3: 1+4 -> 1+3; short answer 4: 3+2 -> 2+2) and a fifth short answer (marked new) is added. Case question
marks are as printed (20, 20, 10 in each case).
Short answer 1 keeps the paper's figure (half lamb carcass with numbered cuts), cropped to
public/papers/me/tech3-foodsci-2022-lamb-cuts.png; 'lamp' in the paper is read as 'lamb'.
Fixed: MCQ 2 stem has the same wording as 2023 MCQ 2 but different options - 'chemicals' added to the stem so the two
stay separate questions; sub-parts in case questions written as (i), (ii).
Repeats (already in the bank; recorded as 2022 appearances, not loaded and not replaced): MCQ 7 (hypobaric storage =
2023 MCQ 7); short answer 2 (packaging + four criteria for selecting packaging materials = 2023 Case II Q2).
Replaced by new MCQs (marked new): 1 ('Prunasin acid' is not a real acid - prunasin is a cyanogenic glycoside; no
option is correctly named), 30 (nitrite both improves colour and prevents microbial spoilage - two correct options).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food Science): BCSE 2022, batch 1"
GROUP_TAG = "foodsci2022"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
ADDS_TO_PAPER = True  # 2025 is the latest Food Science paper: its layout stays
MIN_WORDS = 0
SOURCE = {"title": "BCSE 2022 Main Examination, Technical Paper III, Food Science", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food Science"

MCQ = r"""[
{
"n": 1,
"stem": "Bitterness in peach is due to:",
"opts": [
"Malic acid",
"Tartric acid",
"Prunasin acid",
"Tannic acid"
]
},
{
"n": 2,
"stem": "Which of the following is NOT a food preservative?",
"opts": [
"Potassium metabisulphite",
"Sodium Benzoate",
"Sodium Chloride",
"Chloroethylene"
]
},
{
"n": 3,
"stem": "Which of the following is NOT a fat-soluble vitamin?",
"opts": [
"Vitamin A",
"Vitamin D",
"Vitamin C",
"Vitamin E"
]
},
{
"n": 4,
"stem": "Hedonic rating test is used to measure:",
"opts": [
"Sensitivity",
"Preference",
"Difference",
"Quality"
]
},
{
"n": 5,
"stem": "Non-alcoholic beverage which contains 25% fruit juice/pulp, 40-50% TSS and 1.0% acid commercially is known as:",
"opts": [
"Squash",
"Cordial",
"Nectar",
"Syrup"
]
},
{
"n": 6,
"stem": "After maturing, tomatoes are usually red in colour. What is the pigment responsible for red colour in tomatoes?",
"opts": [
"Lycopene",
"Anthocyanin",
"Chlorophyll",
"Carotene"
]
},
{
"n": 7,
"stem": "Storage of food materials at reduced atmospheric pressure is called as_____________ storage.",
"opts": [
"controlled atmospheric",
"modified atmospheric",
"hypobaric",
"None of the above"
]
},
{
"n": 8,
"stem": "_______________ is a food that has extra nutrient added to it or has nutrients added that are not normally there.",
"opts": [
"Fortified food",
"Reinforced food",
"Consolidated food",
"Special food"
]
},
{
"n": 9,
"stem": "Type of fat which is in liquid form at room temperature is:",
"opts": [
"Saturated fats",
"Unsaturated fats",
"Triglycerides",
"Trans fats"
]
},
{
"n": 10,
"stem": "Mycotoxins are produced as secondary metabolites of fungi. Which one of the following is the type of mycotoxins?",
"opts": [
"Aflatoxin",
"Patulin",
"Penicillic acid",
"All of the above"
]
},
{
"n": 11,
"stem": "Which one of the following bacteria can grow in alkaline pH?",
"opts": [
"Salmonella",
"Lactobacilli",
"Vibrio Cholera",
"Staphylococcus"
]
},
{
"n": 12,
"stem": "Natural peanut butter often has a little liquid oil on top after storing it for few days. In order to prevent the oil from separating out from the butter, which food additive should we add?",
"opts": [
"Coagulant",
"Anti-oxidants",
"Emulsifiers",
"Thickening agents"
]
},
{
"n": 13,
"stem": "Oil/Lemon/Vinegar + Spices applied to meat is called __________________.",
"opts": [
"marinating",
"emulsifying",
"fermenting",
"coating"
]
},
{
"n": 14,
"stem": "Coated meat products require _______________.",
"opts": [
"breading",
"pre-dusting",
"battering",
"all three are methods of making coated meat products"
]
},
{
"n": 15,
"stem": "The enzyme used in wine and beer industry to avoid haze formation is _______________.",
"opts": [
"Protease",
"Amylase",
"Raffinase",
"Isomerase"
]
},
{
"n": 16,
"stem": "The product of enzymatic browning is____________________.",
"opts": [
"Melanoidins",
"Caramel",
"Melanin",
"All of the above"
]
},
{
"n": 17,
"stem": "Which of the given reason is NOT a valid reason for packaging of food items?",
"opts": [
"Security and portion control",
"Marketing and convenience",
"Protection and information transmission",
"None of the mentioned"
]
},
{
"n": 18,
"stem": "Which of the following is a food adulteration?",
"opts": [
"Iodine in salt",
"Vitamin D in milk",
"Iron filings in tea",
"Vitamin B in grains"
]
},
{
"n": 19,
"stem": "State true or false for the two statements. Statement 1: the governing principle in jams and jellies are high acidity and high sugar content. Both these points are used to preserve them longer. Statement 2: Ginger is sometimes added to marmalade",
"opts": [
"True, false",
"True, true",
"False, false",
"False, true"
]
},
{
"n": 20,
"stem": "Coagulation of milk proteins by heat consists of:",
"opts": [
"Denaturation",
"Agglutination",
"Denaturation and agglutination",
"None"
]
},
{
"n": 21,
"stem": "Fresh foods have water activity (aw) of ___________________.",
"opts": [
"0.99",
"1.0",
"1.6",
"2.0"
]
},
{
"n": 22,
"stem": "BHA and BHT are examples of:",
"opts": [
"Anti-sprouting",
"Anti-ripening agent",
"Antioxidants",
"Antimicrobial"
]
},
{
"n": 23,
"stem": "Churning is a process of phase reversal in which",
"opts": [
"water-in-oil type emulsion is changed to oil-in-water type emulsion type.",
"oil-in-water type emulsion is changed to water-in-oil type emulsion.",
"oil-in-water type emulsion is changed to colloidal suspension.",
"None of the above"
]
},
{
"n": 24,
"stem": "Which of the following instrument is used in food technology to measure food colour?",
"opts": [
"Spectrophotometer",
"Nanometer",
"Sphygmomanometer",
"Refractometer"
]
},
{
"n": 25,
"stem": "Which of the following is an example of a climacteric fruit?",
"opts": [
"Grapes",
"Avocado",
"Watermelon",
"Orange"
]
},
{
"n": 26,
"stem": "In general, there is an inverse relationship between respiration rate and postharvest life of fresh vegetables. From the given vegetables, which one has the highest respiration rate?",
"opts": [
"Carrot",
"Cabbage",
"Radish",
"Asparagus"
]
},
{
"n": 27,
"stem": "_________________ is the oldest form of food preservation.",
"opts": [
"Canning",
"Drying",
"Irradiation",
"Freezing"
]
},
{
"n": 28,
"stem": "While packaging chips, the package is filled with nitrogen gas and reduces oxygen content to 3% or less. This type of packaging is known as",
"opts": [
"air fill packaging.",
"controlled atmospheric packaging.",
"modified atmospheric packaging.",
"atmospheric packaging."
]
},
{
"n": 29,
"stem": "Peeling of fruits and vegetable using alkaline solution is known as____________.",
"opts": [
"abrasive peeling",
"lye peeling",
"brine peeling",
"oil peeling"
]
},
{
"n": 30,
"stem": "Nitrate and nitrite are helpful in meat processing as it",
"opts": [
"increases tenderness.",
"increases juiciness.",
"improves colour.",
"prevent from microbial deterioration."
]
}
]"""
FIX = {2: {"stem": "Which of the following chemicals is NOT a food preservative?"},
       16: {"stem": "The product of enzymatic browning is ______."},
       29: {"stem": "Peeling of fruits and vegetables using an alkaline solution is known as ______."}}
KEY = {
    2: ("d", "Chloroethylene (vinyl chloride) is an industrial chemical, not a food preservative; the others are preservatives."),
    3: ("c", "Vitamin C is water-soluble; A, D, E and K are fat-soluble."), 4: ("b", "Hedonic (like/ dislike) rating tests measure preference or acceptance."),
    5: ("a", "Squash: at least 25% juice, about 40-50% TSS and about 1% acid (cordial is a clear product with about 30% TSS)."),
    6: ("a", "Lycopene gives tomatoes their red colour."), 8: ("a", "Fortified food has nutrients added."), 9: ("b", "Unsaturated fats are liquid (oils) at room temperature."),
    10: ("d", "Aflatoxin, patulin and penicillic acid are all mycotoxins."), 11: ("c", "Vibrio cholerae grows well at alkaline pH (about 8.5-9.5)."),
    12: ("c", "Emulsifiers/ stabilisers (e.g. mono- and diglycerides) keep the oil from separating."), 13: ("a", "Marinating."),
    14: ("d", "Coated meats are made by pre-dusting, battering and breading."), 15: ("a", "Proteases (e.g. papain) prevent chill haze (chill-proofing)."),
    16: ("c", "Polyphenol oxidase produces quinones that polymerise to melanins; melanoidins come from the Maillard reaction."),
    17: ("d", "All the reasons listed are valid reasons for packaging."), 18: ("c", "Iron filings in tea are an adulterant; the others are fortification."),
    19: ("b", "Jams and jellies keep because of high sugar (low water activity) and high acidity; ginger is sometimes added to marmalade."),
    20: ("c", "Heat coagulation of proteins = denaturation followed by agglutination (aggregation)."), 21: ("a", "Fresh foods have aw of about 0.98-0.99."),
    22: ("c", "BHA and BHT are synthetic antioxidants."), 23: ("b", "Churning changes cream (oil-in-water) into butter (water-in-oil)."),
    24: ("a", "A spectrophotometer (colorimeter) measures colour."), 25: ("b", "Avocado is climacteric; grapes, watermelon and orange are non-climacteric."),
    26: ("d", "Asparagus has a very high respiration rate and a short storage life."), 27: ("b", "Drying (sun drying) is the oldest preservation method."),
    28: ("c", "Replacing air with nitrogen is modified atmosphere packaging (MAP)."), 29: ("b", "Lye peeling uses hot sodium hydroxide solution."),
}
T = TOPIC


def _new(x):
    return dict(x, real=False, new=True)


Q = mcqs(MCQ, KEY, T, fix=FIX) + [
    new_mcq(1, T, "Amygdalin, a cyanogenic glycoside that tastes bitter and can release hydrogen cyanide, is found mainly in",
            ["kernels of bitter almond, apricot and peach", "the flesh of ripe banana", "polished rice", "cow's milk"], "a",
            "Kernels (stones) of Prunus fruits contain amygdalin/ prunasin."),
    new_mcq(2, T, "In cured meats, nitrite reacts with myoglobin to form the stable pink pigment called",
            ["nitrosylmyoglobin (nitric oxide myoglobin)", "metmyoglobin", "oxymyoglobin", "sulfmyoglobin"], "a",
            "Nitric oxide from nitrite binds myoglobin; on cooking it becomes pink nitrosyl haemochrome."),
    saq(1, T, """The diagram shows a half lamb carcass with the individual cuts numbered 1 to 8.
a) Explain the lamb cutting method. (2 marks)
b) Name the numbered parts correctly. (2 marks)""",
        [("a) Chilled carcass split along the backbone into two sides; each side divided into primal cuts by cuts between set ribs/ joints: shoulder (cut between 5th and 6th rib), rack (ribs 6-13), loin (13th rib to hip), leg; neck, breast, fore shank and flank removed; then trimmed into retail cuts (chops, roasts)", 2),
         ("b) 1 neck, 2 shoulder, 3 rack (rib), 4 loin, 5 leg, 6 fore shank, 7 breast, 8 flank (0.25 each)", 2)],
        """a) The lamb carcass is chilled after slaughter and split along the backbone into two sides. Each side is divided into primal (wholesale) cuts by straight cuts at set ribs and joints: the forequarter is separated from the hindquarter; the shoulder is removed between the 5th and 6th ribs (with the neck taken off it); the rack (rib) covers ribs 6 to 13; the loin runs from the 13th rib to the hip bone; and the leg is the hind part. The lower parts - fore shank, breast and flank - are taken off with a cut parallel to the backbone. Primals are then trimmed and cut into retail cuts such as chops, cutlets, roasts and stewing meat.
b) 1 neck; 2 shoulder; 3 rack (rib); 4 loin; 5 leg; 6 fore shank; 7 breast; 8 flank.""", marks=4, image="/papers/me/tech3-foodsci-2022-lamb-cuts.png"),
    saq(3, T, "What are food additives? Describe antioxidants and flavour enhancers with an example each. (1+3 = 4 marks)",
        [("Food additives: substances not normally eaten as food, added intentionally in small amounts for a technological purpose (preservation, colour, flavour, texture)", 1),
         ("Antioxidants: delay oxidation/ rancidity of fats and browning; e.g. BHA, BHT, tocopherols (vitamin E), ascorbic acid", 1.5),
         ("Flavour enhancers: have little taste themselves but intensify existing flavours (umami); e.g. monosodium glutamate (MSG), disodium inosinate/ guanylate", 1.5)],
        "Food additives are substances not normally eaten as foods by themselves that are added intentionally in small amounts to food for a technological purpose - to preserve it or improve its colour, flavour, texture or stability. Antioxidants delay oxidation of fats and oils (rancidity, off-flavours) and some browning, extending shelf life; examples are BHA, BHT, tocopherols (vitamin E) and ascorbic acid (vitamin C). Flavour enhancers have little taste of their own but strengthen the existing flavour of a food (savoury/ umami); examples are monosodium glutamate (MSG, E621) and disodium inosinate and guanylate.", marks=4),
    saq(4, T, "Explain product life cycle with a diagram and its 4 stages. (2+2 = 4 marks)",
        [("Product life cycle: the stages a product passes through from launch to withdrawal; diagram of sales (and profit) against time - S-shaped curve rising, levelling, falling", 2),
         ("Four stages: introduction (low sales, high cost), growth (sales rise fast, profit), maturity (sales peak, competition), decline (sales fall; withdraw or relaunch) (0.5 each)", 2)],
        "The product life cycle describes the stages a product passes through from its launch until it is withdrawn from the market. Diagram (drawn): sales and profit (y-axis) against time (x-axis) - the sales curve rises slowly, then steeply, levels off and falls. Stages: (1) introduction - the product is launched, sales are low and promotion costs high, so profits are low or negative; (2) growth - consumers accept the product, sales rise quickly and profits increase, competitors enter; (3) maturity - sales peak and level off, competition is strong, prices fall and firms diversify or improve the product; (4) decline - sales and profits fall as tastes change or better products appear, and the product is withdrawn or relaunched.", marks=4),
    _new(saq(5, T, "Differentiate between pasteurisation and sterilisation of foods. Give one example of each. (2+2 = 4 marks)",
        [("Pasteurisation: mild heat (e.g. 63 °C/ 30 min or 72 °C/ 15 s for milk) kills pathogens and most vegetative cells, not spores; short shelf life, needs refrigeration; example: pasteurised milk/ juice", 2),
         ("Sterilisation: severe heat (e.g. 121 °C for about 15 min, or UHT 135-150 °C for 2-5 s) destroys all microorganisms including spores (commercial sterility); shelf-stable at room temperature; example: canned food, UHT milk", 2)],
        "Pasteurisation is a mild heat treatment (e.g. milk at 63 °C for 30 minutes or 72 °C for 15 seconds) that kills pathogenic and most spoilage vegetative microorganisms and inactivates some enzymes but does not destroy spores, so the product keeps only a short time and must be refrigerated - example: pasteurised milk or fruit juice. Sterilisation is a severe heat treatment (e.g. 121 °C for about 15 minutes in a retort, or UHT at 135-150 °C for 2-5 seconds) that destroys all microorganisms including spores to give commercial sterility, so the sealed product keeps for months at room temperature - example: canned vegetables or meat, UHT milk. Sterilisation causes more change in flavour, colour and nutrients than pasteurisation.", marks=4)),
]
C1 = """CASE I
"Food processing requires a knowledge of the chemistry, microbiology, and physical composition of foods. Early types of food processing included cooking, smoking, fermentation, and drying. These methods have been refined but are still in use today. New technologies have been developed, including irradiation, high-pressure, extrusion, and freeze-drying, that have generated new products and enhanced food safety and quality.\""""
C2 = """CASE II
Plant design is an integral part of food technology when it comes to establishing your own enterprise. Plant design refers to the overall design of a manufacturing enterprise/facility. It moves through several stages before it is completed. The stages involved are: identification and selection of the product to be manufactured, feasibility analysis and appraisal, design, economic evaluation, design report preparation, procurement of materials including plant and machinery construction, installation and commissioning."""
Q += case(GROUP_TAG, 1, T, C1, items=[
    ("1. Explain the general juice processing procedure with all the steps involved. Draw a flow chart for processing of an apple juice. What is a juice concentrate and list the advantages of juice concentrate? (10+5+5)", 20,
     [("General procedure: selection/ sorting of ripe sound fruit, washing, peeling/ coring if needed, crushing/ pulping, extraction (pressing), straining/ clarification (enzymes, filtration, centrifugation), deaeration, blending/ standardisation (TSS, acid, sugar), pasteurisation/ heat treatment, filling and sealing (hot fill or aseptic), cooling, labelling and storage", 10),
      ("Apple juice flow chart: apples → sorting → washing → milling/ crushing → (pectinase) → pressing → screening → clarification (enzyme, fining, filtration) → standardisation → pasteurisation (e.g. 85-90 °C) → hot filling/ aseptic filling → sealing → cooling → labelling → storage", 5),
      ("Concentrate: juice with much of the water removed (evaporation, freeze concentration or membrane) to about 65-70 °Brix; advantages: lower volume and weight - cheaper storage and transport, longer shelf life (low aw), year-round supply/ reconstitution, raw material for other products", 5)],
     "General procedure: select ripe, sound fruit and sort out damaged pieces; wash thoroughly; peel, core or destone if needed; crush or pulp the fruit; extract the juice by pressing or pulping; strain and clarify it (pectinase enzymes, fining, filtration or centrifugation) for clear juices; deaerate to reduce oxidation; standardise by adjusting TSS, acidity and sugar; heat-treat (pasteurise, e.g. 85-95 °C for a short time) to destroy microorganisms and enzymes; fill hot into clean bottles or aseptically into cartons and seal; cool, label and store. Apple juice flow chart (drawn): apples → sorting → washing → milling/ crushing → enzyme treatment (pectinase) → pressing → screening → clarification (fining, filtration) → standardisation → pasteurisation → hot/ aseptic filling → sealing → cooling → labelling → storage. A juice concentrate is juice from which much of the water has been removed (by vacuum evaporation with aroma recovery, freeze concentration or membrane processes) to about 65-70 °Brix. Advantages: much lower volume and weight, so cheaper packing, storage and transport; longer shelf life because of low water activity; juice can be supplied year-round and reconstituted when needed; it is a raw material for beverages, jams and confectionery."),
    ("2. What is pickling and explain in detail how lactic acid forming bacteria ferments the pickle. Describe 4 methods of pickling, also describe problems associated with pickling. (10+5+5)", 20,
     [("Pickling: preserving food in salt (brine) and/ or vinegar/ acid, with or without fermentation, often with oil and spices", 2),
      ("Fermentation: salt draws out juice/ sugars and suppresses spoilage organisms; lactic acid bacteria (Leuconostoc mesenteroides first - acid + CO₂, then Lactobacillus plantarum/ brevis, Pediococcus) ferment sugars to lactic acid; pH falls below about 4, anaerobic conditions; stages of initiation, primary fermentation and completion; acid preserves and flavours", 8),
      ("Four methods: salt (dry salting) pickling, brine (fermented) pickling, vinegar (acid) pickling, oil pickling; also sweet pickling/ mixed", 5),
      ("Problems: softening (pectinolytic enzymes/ low salt), shrivelling (too strong salt/ sugar/ vinegar), hollowness, darkening/ discolouration (iron, overcooking), scum/ mould/ yeast growth on surface, slipperiness/ ropiness, off-flavours, gas pockets/ bloaters", 5)],
     "Pickling is the preservation of food (vegetables, fruits, meat or fish) in common salt, brine or vinegar (acid), with or without lactic fermentation, often with spices and oil. Fermentation: the vegetables are placed in salt or brine (about 2-10% salt); salt draws out water and sugars and suppresses spoilage and pathogenic bacteria while salt-tolerant lactic acid bacteria naturally present on the vegetables grow under anaerobic conditions. Leuconostoc mesenteroides starts the fermentation, producing lactic acid, acetic acid, CO₂ and flavour compounds; as acidity rises, more acid-tolerant Lactobacillus plantarum, L. brevis and Pediococcus take over and convert the remaining sugars to lactic acid until the acidity reaches about 1-1.5% (pH about 3.5-4). The acid, salt and lack of oxygen preserve the pickle and give its typical sour flavour and texture. Methods: (1) salt (dry salt) pickling - layers of vegetable and dry salt; (2) brine pickling - fermentation in salt solution, e.g. cucumber, cabbage; (3) vinegar (acid) pickling - in vinegar with spices, no fermentation; (4) oil pickling - in edible oil with salt and spices, common for mango, chilli and lime pickles; (sweet pickles use sugar and vinegar). Problems: softening and slipperiness from pectinolytic enzymes or low salt; shrivelling from too strong salt, sugar or vinegar; hollow or bloated pickles from gas; darkening or discolouration from iron, hard water or exposure to air; scum, yeasts and moulds on the surface; cloudiness and off-flavours from too little acid or salt."),
    ("3. While processing potato into value added products, it is said that peeling was the most labor-intensive activity but now it has become very easy with improvement in technology. Describe different methods of peeling potatoes in modern food technology. Draw a flow chart for processing frozen French fries. (6+4)", 10,
     [("Peeling methods (any 3 described): abrasion peeling (carborundum rollers/ discs with water spray), steam (flash) peeling under pressure then sudden release, lye (hot NaOH) peeling then washing, knife/ mechanical peeling; also flame peeling", 6),
      ("Frozen French fries flow chart: potatoes → washing → peeling → trimming/ inspection → cutting into strips → washing → blanching → drying/ surface dewatering → par-frying → cooling → freezing (IQF) → packaging → frozen storage (-18 °C)", 4)],
     "Peeling methods: (1) abrasion peeling - potatoes are rubbed against rotating carborundum rollers or discs and the peel is washed away with water; simple but higher losses for irregular tubers; (2) steam (flash) peeling - batches are exposed to high-pressure steam for a few seconds, the pressure is released suddenly so the skin flashes off and is removed by brushes and water sprays; low losses and widely used industrially; (3) lye (caustic) peeling - tubers are dipped in hot sodium hydroxide solution which softens the skin, which is then removed by rubbing and washing; needs thorough rinsing and creates effluent; (4) mechanical knife peeling for uniform shapes; flame peeling is also used. Frozen French fries flow chart (drawn): potatoes → washing → peeling → trimming and inspection → cutting into strips → washing (remove surface starch) → blanching (to inactivate enzymes, give even colour and reduce sugars) → surface drying → par-frying (e.g. 170-180 °C, about 1 min) → cooling and de-oiling → freezing (IQF) → packaging → frozen storage at -18 °C or below."),
])
Q += case(GROUP_TAG, 2, T, C2, items=[
    ("1. Explain what feasibility study is and its importance? Describe and discuss the stages involved while conducting a feasibility study in detail. Also draw a flow chart to the steps involved in designing a processing plant. (5+10+5)", 20,
     [("Feasibility study: systematic assessment of whether a proposed project is technically, economically, financially, legally and socially viable before investment; importance - reduces risk, guides go/ no-go decision, helps get finance/ approval, identifies problems early", 5),
      ("Stages: preliminary/ project idea screening; market study (demand, supply, prices, competitors); technical study (product, process, technology, capacity, raw materials, location, utilities); financial study (investment, operating costs, revenue, cash flow, break-even, NPV/ IRR/ payback); legal, environmental and social assessment; organisation and manpower; risk/ sensitivity analysis; report and decision", 10),
      ("Plant design flow chart: product identification/ selection → feasibility study and appraisal → process design (flow sheet, mass/ energy balance) → equipment selection and plant layout → economic evaluation → design report → procurement → construction/ installation → commissioning → production", 5)],
     "A feasibility study is a systematic assessment of whether a proposed project - here a food processing plant - is technically, commercially, financially, legally and socially viable before money is invested. It is important because it reduces the risk of failure, gives a clear go or no-go decision, identifies problems and alternatives early, and is needed by banks and authorities for financing and approval. Stages: (1) preliminary screening of the project idea; (2) market study - demand, supply, consumers, prices, competitors and marketing channels; (3) technical study - product specification, process and technology, plant capacity, raw material availability, location, utilities (water, power), equipment and buildings; (4) financial and economic study - capital investment, operating costs, sales revenue, cash flow, break-even point, payback period, NPV and IRR; (5) legal, environmental and social assessment - licences, food safety rules, waste and effluent, impact on the community; (6) organisation and human resources; (7) risk and sensitivity analysis; (8) feasibility report with recommendations and decision. Plant design flow chart (drawn): identification and selection of product → feasibility analysis and appraisal → process design (flow sheet, mass and energy balances) → equipment selection and plant layout → economic evaluation → design report → procurement of materials, plant and machinery → construction and installation → commissioning → production."),
    ("2. What are the factors involved in a plant location decision? What is plant layout? Describe and explain the basic types of plant layout with diagram. (8+2+10)", 20,
     [("Location factors (any 8): nearness to raw materials, nearness to market, transport/ road access, water supply (quantity, quality), power supply, labour availability and cost, land cost and availability, waste disposal/ environmental clearance, climate, government policy/ incentives, community attitude and services, safety from floods/ landslides, future expansion", 8),
      ("Plant layout: arrangement of machines, equipment, work areas, storage and services within the plant for smooth, hygienic, efficient flow of materials and people", 2),
      ("Types with diagrams: product (line) layout - machines in sequence of operations, mass production; process (functional) layout - similar machines grouped, job/ batch production; fixed position layout - product stays, workers/ equipment move; combination (hybrid)/ cellular layout - advantages/ disadvantages", 10)],
     "Location factors: nearness to raw materials (perishable produce); nearness to markets; transport and road access; adequate safe water supply; reliable power; availability and cost of labour; land cost and space for expansion; facilities for waste and effluent disposal and environmental clearance; climate; government policies, incentives and zoning; community acceptance and services (housing, health, schools); safety from floods and landslides. Plant layout is the planned physical arrangement of equipment, work areas, storage, services and movement routes inside the plant so that materials and people flow smoothly, hygienically and economically, raw to finished product, without cross-contamination. Types (each with a diagram): (1) product or line layout - machines are arranged in the sequence of operations (e.g. a juice or biscuit line); suits continuous mass production of one product, with low handling cost, but is inflexible and a breakdown stops the line; (2) process or functional layout - similar machines or operations are grouped in departments (mixing, baking, packing); flexible for many products and batch work, but material handling is longer and planning more complex; (3) fixed position layout - the product stays in place and workers and equipment come to it, used for very large items (e.g. installing a large tank or boiler); (4) combination (hybrid) or cellular layout - mixes the above, e.g. process layout for preparation with a product line for packing, giving both flexibility and efficiency."),
    ("3. After commissioning a processing plant, you start your production. While in production we use HACCP as the quality assurance tool. What is HACCP? What is hazard? What are three categories of hazard? Explain the principles of HACCP. (1+1+3+5)", 10,
     [("HACCP: Hazard Analysis and Critical Control Point - a preventive, science-based system to identify, evaluate and control hazards significant for food safety", 1),
      ("Hazard: a biological, chemical or physical agent in food (or condition of food) with the potential to cause harm to health", 1),
      ("Three categories with examples: biological (bacteria, viruses, parasites - Salmonella), chemical (pesticides, toxins, allergens, cleaning chemicals), physical (glass, metal, stones)", 3),
      ("Seven principles: hazard analysis; determine CCPs; establish critical limits; monitoring; corrective actions; verification; documentation and record keeping (5 marks)", 5)],
     "HACCP (Hazard Analysis and Critical Control Point) is a preventive, science-based system that identifies, evaluates and controls hazards that are significant for food safety, instead of relying only on testing the final product. A hazard is a biological, chemical or physical agent in food, or a condition of food, with the potential to cause an adverse health effect. Categories: biological - pathogenic bacteria, viruses, parasites and their toxins (e.g. Salmonella, Clostridium botulinum); chemical - pesticide residues, mycotoxins, excess additives, allergens, cleaning chemicals; physical - foreign bodies such as glass, metal, stones, wood or plastic. The seven principles: (1) conduct a hazard analysis; (2) determine the critical control points (CCPs); (3) establish critical limits for each CCP (e.g. pasteurisation at 72 °C for 15 s); (4) establish a monitoring system for each CCP; (5) establish corrective actions when a CCP is not under control; (6) establish verification procedures to confirm the system works; (7) establish documentation and record keeping."),
])
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]

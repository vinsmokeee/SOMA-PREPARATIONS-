"""ME Technical Paper III (Subject Specialisation Paper), Food and Nutrition, BCSE 2010 - real paper (RCSC PDF; exam held 24
November 2010; the cover prints 'CIVIL SERVICE COMMON EXAMINATION (CSCE) 2010 ... PAPER III: SUBJECT SPECILIZATION PAPER
FOR FOOD AND NUTRITION' - it is the BCSE 2010 paper). The PDF has a text layer; the cover states 10 pages and all 10 are
present (instructions, MCQs on pages 2-5, one short answer per page on pages 6-9, Section B on page 10). The page images
were checked for the sample-size formula (1.96 squared x p(1-p)/d squared x design effect). No figures.
Pattern: STANDARD, copied from me_technical3_foodnut_2012.py (the only other Food and Nutrition module, which set this
specialisation's blueprint); this module ADDS to it (ADDS_TO_PAPER = True). The printed layout already matches (30 MCQ
x 1, four short answers x 5, Section B one of two 50-mark questions).
Repeats: none. The live Food and Nutrition bank is the 2012 paper only; kept although similar: MCQ 14 (beriberi is a
deficiency of which vitamin) beside the live 2012 MCQ 'A deficiency of thiamine (vitamin B1) causes' (the reverse
question); short answer 3 a (sources and importance of omega-3 fatty acids) beside the live 2012 part 'Give two benefits
of consuming omega-3 fatty acids' (2010 also asks the sources).
Replaced by new MCQs (marked new):
- 4 (enzyme secreted in an inactive form: trypsin and rennin are both secreted as inactive precursors - trypsinogen and
  prorennin/ prochymosin - two right options) -> N1;
- 10 (underweight prevalence in the Ministry of Health 2009 anthropometric survey) - a Bhutan figure that could not be
  confirmed (the 2008 National Nutrition Survey reported 10.4% underweight; the 2015 survey about 9%) -> N2;
- 17 (Bhutan 'the first country in the South-East Asia Region' to achieve sustainable elimination of IDD) - Bhutan is
  reported to have eliminated iodine deficiency in 2003, but 'first in the region' could not be confirmed; the options
  were also ungrammatical -> N3;
- 22 (number of essential amino acids: options 20, 7, 8) - out of date: nine are now recognised as essential for adults
  (histidine included; FAO/WHO/UNU 2007) -> N4;
- 23 (soya and sunflower oil contain saturated, unsaturated or both) - they contain both, mostly unsaturated; 'unsaturated'
  and 'both' are both defended -> N5;
- 24 (part of the egg rich in protein: white or yolk) - per 100 g the yolk has more protein (about 16 g against 11 g), but
  the white supplies more of the egg's total protein - ambiguous -> N6;
- 27 (the body's primary source of energy) - printed twice in the paper (same as MCQ 7) -> N7;
- 29 ('if the desired confidence interval is 95 percent, the precision should be 0.05') - confuses the significance level
  with precision; no correct option -> N8.
Fourth options added (the paper printed only two or three options; one plausible wrong option added as the last option
so each MCQ has four): 8 (Nucleic acids), 11 (35 kg/m2), 12 (Twelve months), 13 (Thiamine), 14 (Vitamin D), 15 (9 kcals),
16 (Paracetamol tablets), 18 (BMI for age), 19 (Serum TSH level), 20 (Less than 3000 grams at birth), 21 (Dietary fibre),
25 (Fructose). Option 21 c 'Poly saturated fat' -> 'Polyunsaturated fat'; 18 c 'Height for weight' kept as printed (a
wrong option).
Keys noted: MCQ 9 'sugar free' keyed less than 0.5 g per serving - the US FDA labelling rule (Codex: not more than 0.5 g
per 100 g or 100 ml); the stem now says 'under US FDA labelling rules'. MCQ 11 keyed 25 (WHO: overweight BMI 25 or more).
MCQ 28 keyed 20-35% (US Institute of Medicine acceptable macronutrient distribution range; WHO advises no more than 30%).
MCQ 30 (what CNN stands for) is general knowledge, kept as printed.
Short answers: 1 kept as one 5-mark question; 2 a/b 2.5 each as printed; 3 printed '(5 marks)' - set a 2.5, b 2.5; 4 set a
2, b 3. Section B as printed: Question 1 = a 10, b 5, c 10, d 25; Question II = a 10, b 20, c 20.
FLAGGED for an expert: Question 1 a (current prevalence) - answered from the National Nutrition Survey 2015 (stunting 21.2%,
wasting 2.6%, underweight 7.4% in Kang et al., Maternal & Child Nutrition 2018, https://pmc.ncbi.nlm.nih.gov/articles/
PMC6587444 ; WFP 'Overview of nutrition activities in Bhutan' gives 21%, 4%, 9%: https://docs.wfp.org/api/documents/
WFP-0000109859/download) and the 2008 survey (34.9% stunted, 10.4% underweight: https://www.ncbi.nlm.nih.gov/pmc/articles/
PMC3507860/); newer surveys may exist. IDD elimination 2003: Swedish-Bhutan Society article on Gomchen Wangchuk
(https://swedish-bhutan-society.org/?p=514). Question 1 d diet plan (energy, exchanges and local foods are typical values).
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy, json as _json
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, mcqs, new_mcq, saq, case = _c["RUBRIC"], _c["STANDARD"], _c["mcqs"], _c["new_mcq"], _c["saq"], _c["case"]

BATCH = "ME Paper III (Technical, Food & Nutrition): BCSE 2010, batch 1"
GROUP_TAG = "foodnut2010"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-and-nutrition"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # 2012 set this specialisation's Paper III pattern (STANDARD): this batch only adds questions
SOURCE = {"title": "BCSE 2010 Main Examination, Technical Paper III, Food and Nutrition", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}
TOPIC = "Food & Nutrition"

_M = [  # replaced 4, 10, 17, 22, 23, 24, 27, 29 are not listed (new N1-N8)
    (1, "Tick the odd one:", ["Sucrose", "Lactose", "Glucose", "Maltose"]),
    (2, "Absorption is maximum in the small intestine because of ___________.", ["the presence of villi", "its length", "its thin walls", "all the above"]),
    (3, "Bile juice is _______________.", ["alkaline", "acidic", "neutral", "near acidic"]),
    (5, "Photosynthesis is _______________.", ["a catabolic reaction", "an anabolic reaction", "an energy releasing reaction", "none of the above"]),
    (6, "The part of the digestive system where no digestion takes place is ______________.", ["mouth", "oesophagus", "ileum", "stomach"]),
    (7, "_________ is the body’s primary source of energy", ["Fructose", "Glycogen", "Glucose", "Galactose"]),
    (8, "Salivary gland secretes ptyalin which acts on:", ["Protein", "Starch", "Fat", "Nucleic acids"]),
    (9, "Under US FDA labelling rules, if a product is said to be \"Sugar Free\" it contains how much sugar?", ["none.", "less than 0.5 grams of sugar per serving.", "no more than 40 kcal per serving.", "less than 10.0 grams."]),
    (11, "A person is said to be overweight if his/her Body Mass Index (BMI) is above:-", ["18 kg/m2", "25 kg/m2", "30 kg/m2", "35 kg/m2"]),
    (12, "World Health Organization recommends exclusive breastfeeding for a duration of:", ["Four to six months", "Six months", "Four months", "Twelve months"]),
    (13, "Another name for Vitamin- C is", ["Ascorbic Acid", "Niacin", "Riboflavin", "Thiamine"]),
    (14, "Beriberi is a deficiency of which vitamin:", ["Vitamin C", "Vitamin B1", "Vitamin B12", "Vitamin D"]),
    (15, "One gram of carbohydrate is equal to………. of energy.", ["3 kcals", "4 kcals", "6 kcals", "9 kcals"]),
    (16, "Drinking tea is to be avoided after an oral administration of:-", ["Iron tablets", "Calcium tablets", "Vitamin A capsule", "Paracetamol tablets"]),
    (18, "During the regular growth monitoring programme in a health centre, which of the following indicator is used to monitor the child’s nutritional well being", ["Height for age", "Weight for age", "Height for weight", "BMI for age"]),
    (19, "Clinical signs for Iodine deficiency disorders is:", ["Urinary iodine content", "Iodine content in salt at household level", "Goiter", "Serum TSH level"]),
    (20, "World Health Organization defines low birth weight as a child with less than:", ["Less than 1000 grams at birth", "Less than 1500grams at birth", "Less than 2500grams at birth", "Less than 3000 grams at birth"]),
    (21, "Main dietary cause of high blood cholesterol level is", ["Saturated fat", "Unsaturated fat", "Polyunsaturated fat", "Dietary fibre"]),
    (25, "Table sugar that you use every day to make tea is actually:", ["Sucrose", "Lactose", "Maltose", "Fructose"]),
    (26, "Hardest substance in the body is:-", ["Hip bone", "Enamel", "Dentine", "Cement"]),
    (28, "Total fat intake should be:-", ["45 – 65% of total calories", "20-35% of total calories", "30-45% of total calories", "10 – 25% of total calories"]),
    (30, "Every day, you must have been watching CNN news channel. What does CNN stand for?", ["Cable News Network", "Commercial News Network", "Corporation News Network", "Channel News Network"]),
]
MCQ = _json.dumps([{"n": n, "stem": s, "opts": o} for n, s, o in _M], ensure_ascii=False)

KEY = {
    1: ("c", "Glucose is a monosaccharide; sucrose, lactose and maltose are disaccharides."),
    2: ("d", "The small intestine is long, its folds, villi and microvilli give a huge surface area, and its lining is thin with a rich blood and lymph supply."),
    3: ("a", "Bile is alkaline (about pH 7.5-8) because of bicarbonate; with pancreatic juice it neutralises acid chyme from the stomach."),
    5: ("b", "Photosynthesis builds glucose from carbon dioxide and water using light energy - an energy-storing, anabolic process."),
    6: ("b", "The oesophagus only carries food to the stomach by peristalsis; it secretes mucus but no digestive enzymes."),
    7: ("c", "Glucose is the main fuel used by body cells, and the brain and red blood cells depend on it; glycogen is the storage form."),
    8: ("b", "Ptyalin (salivary alpha-amylase) starts the digestion of starch into maltose and dextrins."),
    9: ("b", "Under US FDA rules 'sugar free' means less than 0.5 g of sugars per labelled serving (Codex: not more than 0.5 g per 100 g or 100 ml)."),
    11: ("b", "WHO classes adults with BMI 25 or more as overweight and 30 or more as obese."),
    12: ("b", "WHO recommends exclusive breastfeeding for the first six months, then complementary foods with continued breastfeeding up to two years or beyond."),
    13: ("a", "Vitamin C is ascorbic acid; niacin is B3, riboflavin B2, thiamine B1."),
    14: ("b", "Beriberi is caused by thiamine (vitamin B1) deficiency, common where polished rice is the staple."),
    15: ("b", "Carbohydrate and protein give about 4 kcal per gram, fat 9 kcal and alcohol 7 kcal."),
    16: ("a", "Tannins (polyphenols) in tea bind non-haem iron and reduce its absorption, so tea is avoided for about an hour around iron tablets."),
    18: ("b", "Growth monitoring in clinics plots weight-for-age on the growth chart at each visit to see whether the child is gaining weight."),
    19: ("c", "Goitre (an enlarged thyroid) is the clinical sign; urinary iodine and household salt iodine are biochemical and programme indicators."),
    20: ("c", "WHO defines low birth weight as a birth weight below 2500 g."),
    21: ("a", "Saturated fats (and trans fats) raise blood LDL cholesterol more than dietary cholesterol does; unsaturated fats lower it."),
    25: ("a", "Table sugar is sucrose, a disaccharide of glucose and fructose, made from sugar cane or sugar beet."),
    26: ("b", "Tooth enamel, about 96% mineral (hydroxyapatite), is the hardest substance in the body."),
    28: ("b", "The acceptable range for adults is about 20-35% of energy from fat (US Institute of Medicine); WHO advises total fat no more than 30%."),
    30: ("a", "CNN is the Cable News Network, a US television news channel founded in 1980."),
}
T = TOPIC
Q = mcqs(MCQ, KEY, T) + [
    new_mcq(1, T, "Pepsin is secreted by the chief cells of the stomach as an inactive precursor called", ["pepsinogen", "trypsinogen", "chymotrypsinogen", "procarboxypeptidase"], "a",
            "Chief cells secrete pepsinogen, which hydrochloric acid (and pepsin itself) converts to active pepsin; trypsinogen, chymotrypsinogen and procarboxypeptidase come from the pancreas."),
    new_mcq(2, T, "In the WHO Child Growth Standards, a child under five is classified as stunted when the height-for-age is", ["below -2 standard deviations (Z-score) of the median", "below -1 standard deviation of the median", "below the 50th percentile", "above +2 standard deviations of the median"], "a",
            "Stunting = height (length)-for-age below -2 SD; severe stunting below -3 SD. Wasting uses weight-for-height and underweight uses weight-for-age with the same cut-offs."),
    new_mcq(3, T, "According to WHO, a median urinary iodine concentration in school-age children that shows adequate iodine intake is", ["100-199 micrograms per litre", "20-49 micrograms per litre", "50-99 micrograms per litre", "300 micrograms per litre or more"], "a",
            "WHO/UNICEF/ICCIDD: median urinary iodine 100-199 ug/L = adequate; below 100 = insufficient (mild, moderate, severe deficiency); 300 or more = excessive."),
    new_mcq(4, T, "How many amino acids are now classed as essential (indispensable) for adults and must come from the diet?", ["9", "8", "12", "20"], "a",
            "Nine: histidine, isoleucine, leucine, lysine, methionine, phenylalanine, threonine, tryptophan and valine (FAO/WHO/UNU); older texts listed eight, leaving out histidine."),
    new_mcq(5, T, "Which of the following cooking fats is richest in saturated fatty acids?", ["Coconut oil", "Sunflower oil", "Mustard oil", "Soybean oil"], "a",
            "Coconut oil is about 85-90% saturated fat (mostly lauric and myristic acids); sunflower, mustard and soybean oils are mostly unsaturated."),
    new_mcq(6, T, "Which of the following nutrients is NOT naturally present in a hen's egg in useful amounts?", ["Vitamin C", "Vitamin B12", "Vitamin A", "Vitamin D"], "a",
            "Eggs supply high-quality protein, vitamins A, D, B12, riboflavin, choline and iron, but contain virtually no vitamin C."),
    new_mcq(7, T, "On the glycaemic index (GI) scale, the reference food pure glucose is given a value of", ["100", "50", "70", "55"], "a",
            "GI compares the blood glucose rise after 50 g of available carbohydrate from a food with that after 50 g of glucose (= 100); low GI is 55 or less, high GI 70 or more."),
    new_mcq(8, T, "In planning a nutrition survey, if the desired precision (margin of error, d) is made smaller, the required sample size will", ["increase", "decrease", "stay the same", "become zero"], "a",
            "Sample size n = z squared x p(1-p) / d squared x design effect, so halving d makes n about four times larger."),
    saq(1, T, """Suppose a good friend of yours comes to you for career counselling. Of the following three options, which one would you advise and why? (a) BSc (Nutrition); (b) BSc (Dietetics); (c) BSc (Home Science).""",
        [("Explains each: Nutrition - science of food and nutrients, public health/ community nutrition, research, programmes; Dietetics - applying nutrition to individuals' health and disease (therapeutic diets, hospitals, clinical practice; often leads to registered dietitian); Home Science - broad (food, textiles, child development, family resource management, extension)", 2),
         ("Clear advice with reasons linked to the friend's interests/ strengths and job market (e.g. in Bhutan - MoH nutrition programmes, hospitals (dietitians), schools/ school feeding, agriculture/ food safety (BFDA), NGOs/ UN agencies; few home science posts)", 2),
         ("Mentions further study/ licensing, personal suitability; balanced, well-argued answer", 1)],
        """Any well-argued advice earns marks; one example:
First I would explain the three courses. BSc Nutrition studies the science of food, nutrients and their role in health, with community and public health nutrition, food science and research - it prepares for work in nutrition programmes, surveys, policy, research and food industry. BSc Dietetics applies nutrition to individuals in health and disease - medical nutrition therapy, therapeutic diets for diabetes, kidney and heart disease, hospital food services and counselling - and usually leads, with an internship, to registration as a dietitian. BSc Home Science is broad: food and nutrition, textiles, child development, family resource management and extension education - good for teaching and extension, but less specialised.
My advice: if my friend is interested in health care and working with patients, I would advise BSc Dietetics (or Nutrition and Dietetics), because hospitals in Bhutan (national and regional referral hospitals) increasingly need dietitians for non-communicable diseases such as diabetes, hypertension and kidney disease. If my friend prefers programmes, research and policy, I would advise BSc Nutrition, which suits work with the Ministry of Health's nutrition programmes, the school feeding programme, food safety (BFDA), and agencies such as WFP and UNICEF. Home Science is useful but has fewer specialised jobs in Bhutan. The final choice should match my friend's interests and strengths, the course's recognition, and the chance of further study (a master's degree) later."""),
    saq(2, T, """Explain the following.
a) 24-hour dietary recall (2.5 marks)
b) Recommended Daily Allowance (RDA) (2.5 marks)""",
        [("a) Interview method: respondent recalls all foods and drinks consumed in the previous 24 hours (time, amounts using household measures/ models, preparation); nutrient intake calculated with food composition tables", 1.5),
         ("a) Advantages: quick, cheap, low burden, does not change diet, good for group means; limits: memory, one day not usual intake (repeat recalls), portion estimation errors, under-reporting", 1),
         ("b) RDA: average daily intake of a nutrient sufficient to meet the requirement of nearly all (97-98%) healthy individuals of a given age, sex and physiological state; set at EAR + 2 SD", 1.5),
         ("b) Used for planning diets and assessing groups/ food programmes; not for individual diagnosis; examples (ICMR/ US values); energy is given as average requirement", 1)],
        """a) 24-hour dietary recall: a dietary assessment method in which a trained interviewer asks the person to recall everything eaten and drunk during the previous 24 hours (or the previous day), meal by meal - the time, the food, how it was prepared and how much, using household measures, food models or pictures. The nutrient intake is then calculated from food composition tables. It is quick, cheap, needs no literacy and does not alter the diet, and is good for estimating the average intake of a group. Its limits: it depends on memory, one day may not be typical (repeated recalls on different days are needed for an individual's usual intake), portion sizes are hard to estimate and people tend to under-report.
b) Recommended Dietary (Daily) Allowance (RDA): the average daily intake of a nutrient that is sufficient to meet the nutrient requirement of nearly all (97-98%) healthy people of a particular age, sex and physiological state (pregnancy, lactation). It is set at the Estimated Average Requirement plus two standard deviations, so it is a generous target. RDAs are used to plan diets and food programmes (such as school meals) and to judge the adequacy of group intakes; an intake below the RDA does not by itself mean an individual is deficient. For energy, the recommendation is the average requirement (not +2 SD), to avoid overweight."""),
    saq(3, T, """Explain the source and importance of the following nutrients.
a) Omega-3 fatty acids (2.5 marks)
b) Fibre (2.5 marks)""",
        [("a) Sources: oily fish (salmon, mackerel, sardines, tuna), fish oil (EPA, DHA); plant ALA - flaxseed (linseed), walnuts, mustard/ canola and soybean oil, chia, green leafy vegetables", 1),
         ("a) Importance: essential fatty acid (ALA); EPA/DHA - brain and retina development (pregnancy, infancy), lower triglycerides, anti-inflammatory, anti-thrombotic, reduce risk of heart disease", 1.5),
         ("b) Sources: whole grains (brown/ red rice, buckwheat, maize, wheat bran), pulses/ beans, vegetables, fruits, nuts and seeds; soluble (oats, pulses, fruit pectin) and insoluble (bran, cellulose)", 1),
         ("b) Importance: prevents constipation, diverticular disease; soluble fibre lowers cholesterol and slows glucose absorption (diabetes control); satiety/ weight control; feeds gut bacteria; lowers colorectal cancer risk; recommended about 25-30 g/day", 1.5)],
        """a) Omega-3 fatty acids - sources: oily fish (salmon, mackerel, sardines, trout, tuna) and fish oils, which supply EPA and DHA; plant sources of alpha-linolenic acid (ALA) - flaxseed (linseed), walnuts, chia seeds, mustard (rapeseed/ canola) and soybean oils, and green leafy vegetables. Importance: ALA is an essential fatty acid that the body cannot make; DHA is a structural part of the brain and retina and is important for the baby's brain and eye development in pregnancy and infancy; EPA and DHA lower blood triglycerides, reduce inflammation and blood clotting and help regulate heart rhythm, so they lower the risk of heart disease.
b) Fibre (dietary fibre) - sources: whole grains and their bran (red and brown rice, buckwheat, maize, whole wheat, oats), pulses and beans, vegetables, fruits (especially with skins), nuts and seeds. It is soluble (pectins, gums, beta-glucan - oats, pulses, fruits) or insoluble (cellulose, lignin - bran, vegetables). Importance: insoluble fibre adds bulk and prevents constipation, haemorrhoids and diverticular disease; soluble fibre lowers blood cholesterol and slows sugar absorption, helping diabetes control; fibre gives fullness and helps weight control; it is fermented by gut bacteria into short-chain fatty acids that keep the colon healthy and lowers the risk of colorectal cancer. Adults need about 25-30 g a day."""),
    saq(4, T, """Answer the following two questions briefly.
a) Explain the difference in the nutritional value of 100 grams of skim milk and 100 grams of whole milk. (2 marks)
b) What does UHT stand for? What are the advantages and disadvantages of UHT packaging? (3 marks)""",
        [("a) Whole milk about 3.5-4% fat, about 60-65 kcal/100 g; skim milk under 0.5% fat (about 0.1-0.2 g), about 35 kcal - fewer calories, less saturated fat and cholesterol", 1),
         ("a) Protein, lactose, calcium, B vitamins about the same (slightly higher in skim); fat-soluble vitamins A and D removed with fat unless fortified; skim not suitable for young children", 1),
         ("b) UHT = Ultra High Temperature (about 135-150 degrees C for 2-5 seconds), aseptic packaging in multilayer cartons (Tetra Pak)", 1),
         ("b) Advantages: commercially sterile, long shelf life (6-9 months) without refrigeration, safe, convenient transport/ storage to remote areas, less waste", 1),
         ("b) Disadvantages: cooked flavour, some loss of heat-sensitive vitamins (B1, B12, C, folate), costlier, multilayer cartons hard to recycle (waste), once opened must be refrigerated", 1)],
        """a) 100 g of whole milk contains about 3.5-4 g of fat and gives about 60-65 kcal, while 100 g of skim milk contains less than 0.5 g (usually about 0.1-0.2 g) of fat and gives about 35 kcal. Skim milk therefore has fewer calories and much less saturated fat and cholesterol, which suits people with overweight, heart disease or high cholesterol. Protein (about 3.3-3.5 g), lactose, calcium and the water-soluble B vitamins are about the same - slightly higher in skim milk per 100 g. The fat-soluble vitamins A and D are removed with the fat unless the skim milk is fortified; skim milk is not suitable for infants and young children, who need the energy and fat.
b) UHT stands for Ultra High Temperature (or ultra-heat treatment): milk is heated to about 135-150 degrees C for 2-5 seconds, cooled rapidly and filled under aseptic conditions into sterile, multilayer cartons (paper, polyethylene and aluminium foil, e.g. Tetra Pak).
Advantages: the milk is commercially sterile and keeps for about 6-9 months unopened without refrigeration; it is safe, easy to transport and store (useful for remote areas, schools and emergencies), the light- and air-proof packaging protects quality, and there is less spoilage and waste.
Disadvantages: a slightly cooked or caramel flavour and colour; some loss of heat-sensitive vitamins (thiamine, B12, folate, vitamin C) and some protein changes; higher cost for processing and packaging; multilayer cartons are difficult to recycle and add to waste; once opened, the milk must be refrigerated and used within a few days."""),
]

C1 = """QUESTION 1: Nutrition situation of Bhutan
As a graduate of nutrition you must have referred to the nutrition situation of Bhutan. In this context, answer the following questions."""
C2 = """QUESTION II: Anthropometric indices and survey sample size
Answer the following questions on anthropometry and the sample size of nutrition surveys."""
def it(q, m, kp, mod): return (q, m, kp, mod)
Q += case(GROUP_TAG, 1, T, C1, items=[
    it("a. What is the current prevalence of malnutrition in children under five?", 10,
       [("Uses the latest national survey: National Nutrition Survey (NNS) 2015 - stunting about 21%, underweight about 7-9%, wasting about 3-4%, overweight about 3% (WHO Child Growth Standards, Z-score below -2)", 4),
        ("Trend: stunting fell from about 35% (2008 NNS) to about 21% (2015 NNS); underweight about 10% to about 9%; wasting low; regional/ rural-urban differences, higher in poorer/ rural children", 3),
        ("Micronutrient malnutrition: anaemia remains common in young children and women; vitamin A, iodine programmes; emerging overweight - double burden", 3)],
       """Answer from the latest national survey available (figures to be updated when a newer survey is published):
1. According to the National Nutrition Survey (NNS) 2015 (Ministry of Health), using the WHO Child Growth Standards (below -2 Z-scores), about 21% of children under five were stunted (low height-for-age - chronic undernutrition), about 7-9% were underweight (low weight-for-age) and about 3-4% were wasted (low weight-for-height - acute undernutrition); about 3% were overweight.
2. Trend: stunting has fallen steadily - from about 35% in the 2008 National Nutrition Survey to about 21% in 2015 - and underweight from about 10% to below 10%. Stunting is still a public health problem (20-30% is 'high' on the WHO/UNICEF 2018 prevalence thresholds), higher among rural, poorer families and in some dzongkhags, and it starts in the first two years of life.
3. Micronutrient malnutrition ('hidden hunger'): anaemia is still common among young children, adolescent girls and pregnant women; iodine deficiency has been eliminated through iodised salt; vitamin A supplementation continues.
4. Overweight and obesity are rising in children and adults - Bhutan faces a 'double burden' of malnutrition."""),
    it("b. What are the major public health nutritional problems of Bhutan?", 5,
       [("Undernutrition in children - stunting (chronic), underweight, wasting; low birth weight; poor infant and young child feeding (exclusive breastfeeding, complementary feeding)", 2),
        ("Micronutrient deficiencies - iron deficiency anaemia (children, women, adolescents), vitamin A, thiamine (beriberi outbreaks in boarding schools/ monasteries), zinc; (iodine controlled)", 1.5),
        ("Overnutrition and diet-related NCDs - overweight/ obesity, diabetes, hypertension (high salt - suja, cheese, ema datshi), alcohol; food safety/ hygiene and diarrhoea", 1.5)],
       """Major public health nutrition problems:
1. Child undernutrition - stunting (still about one in five children under five), underweight and some wasting; low birth weight; poor infant and young child feeding practices (early introduction of other foods, poor-quality complementary feeding).
2. Micronutrient deficiencies - iron deficiency anaemia in young children, adolescent girls and pregnant women; vitamin A deficiency (controlled by supplementation); thiamine (vitamin B1) deficiency causing beriberi outbreaks in boarding schools and monastic institutions that rely on polished rice; zinc and folate. Iodine deficiency disorders have been controlled by iodised salt.
3. Overweight, obesity and diet-related non-communicable diseases - diabetes, hypertension (very high salt intake from salt, suja and processed foods), heart disease, and alcohol-related liver disease.
4. Food safety and hygiene problems causing diarrhoeal disease, which worsens malnutrition; food insecurity in some remote areas."""),
    it("c. What strategies are in place to address these nutritional problems?", 10,
       [("Maternal and child: promotion of exclusive breastfeeding (6 months), IYCF counselling, growth monitoring and promotion, ANC with iron-folic acid, MCH handbook, 1000-day focus, maternal cash incentive/ nutrition supplements; Baby-friendly hospitals, breast milk substitutes regulation", 3),
        ("Micronutrients: universal salt iodisation (since 1980s) and monitoring; vitamin A supplementation for children; iron-folic acid (pregnant women, adolescents - weekly IFA in schools); deworming; micronutrient powders; food fortification (fortified rice in school feeding, fortified oil/ flour); thiamine supplementation in schools/ monasteries", 3),
        ("School feeding programme (WFP to government), school agriculture, nutrition education; food-based dietary guidelines; national food and nutrition security policy; NCD action plan - salt reduction, physical activity, health screening (HealthHelp, community health workers), alcohol policy", 3),
        ("Multisectoral coordination (health, agriculture, education), surveys/ surveillance, IEC/ behaviour change communication, agriculture for food security (kitchen gardens, livestock)", 1)],
       """Strategies in place (Ministry of Health with Education, Agriculture and partners such as UNICEF, WFP and WHO):
1. Maternal, infant and young child nutrition: promotion of early initiation and exclusive breastfeeding for six months and good complementary feeding (IYCF counselling); growth monitoring and promotion at health centres; antenatal care with iron-folic acid supplements; focus on the first 1,000 days; Baby-Friendly Hospital practices and control of breast-milk substitute marketing; support for pregnant and lactating mothers.
2. Micronutrient programmes: universal salt iodisation (since the 1980s) with salt and urinary iodine monitoring; vitamin A supplementation for children; iron-folic acid supplements for pregnant women and weekly iron-folic acid for adolescents in schools; regular deworming of children; micronutrient powders for young children; food fortification - fortified rice in school meals and fortified oil; thiamine supplementation and diet improvement in schools and monastic institutions.
3. School-based programmes: the school feeding programme (taken over by the government from WFP), school agriculture and nutrition education; school health programme.
4. Non-communicable disease prevention: national NCD policy and action plan - salt reduction, healthy diets, physical activity, screening for diabetes and hypertension, community health workers and health promotion campaigns; alcohol control.
5. Food security and policy: the Food and Nutrition Security Policy, food-based dietary guidelines, support to agriculture and kitchen gardens, food safety regulation (BFDA); national nutrition surveys for surveillance; behaviour change communication through media, health workers and religious leaders; multisectoral coordination."""),
    it("d. The Ministry of Health has a project funded by the World Diabetes Foundation (WDF). Suppose you are working for the MoH and posted at Mongar Regional Referral Hospital. You are asked to develop a diet plan for diabetes patients from the eastern region. Present your diet plan and explain it.", 25,
       [("Assessment and principles: individualise (age, weight/ BMI, activity, medication/ insulin, blood glucose, kidney/ BP); energy to reach/ keep healthy weight (about 25-30 kcal/kg IBW; e.g. 1600-1800 kcal for a moderately active adult, less if overweight)", 5),
        ("Macronutrients: carbohydrate about 50-55% from complex, high-fibre, low-GI local staples (red rice, maize/ kharang, buckwheat, millet, wheat) in controlled portions spread evenly; protein 15-20% (pulses, eggs, fish, lean meat, low-fat milk/ cheese); fat under 30%, less saturated (less butter, fatty pork/ sikam); fibre 25-40 g; salt under 5 g (less suja, ema datshi salt)", 6),
        ("Meal pattern: 3 meals + 1-2 small snacks at regular times, matching medication; sample day's menu with local foods and portions (e.g. breakfast kharang/ red rice + egg + vegetable; lunch red rice 1 cup + dal + vegetable curry + small meat/ fish; evening snack fruit/ roasted soybean; dinner similar, smaller)", 6),
        ("Foods to avoid/ limit: sugar, sweets, sweetened tea/ suja with sugar, soft drinks, juice, white bread/ biscuits, fried snacks, ara/ alcohol, large rice portions; foods to encourage: green leafy vegetables, beans, local fruits in moderation (guava, orange, apple)", 4),
        ("Explanation and education: why each part (glucose control, weight, heart and kidney protection), hypoglycaemia prevention, physical activity 150 min/week, foot care, monitoring HbA1c, family involvement, culturally acceptable, affordable; follow-up", 4)],
       """Diet plan for adults with type 2 diabetes from eastern Bhutan (Mongar Regional Referral Hospital):
1. Assessment first: age, sex, height, weight and BMI, waist, activity (farm work or office), usual diet, medication (oral drugs or insulin), blood glucose/ HbA1c, blood pressure, kidney function and lipids. The plan is individualised; below is a model plan for a moderately active adult of normal weight (about 1,800 kcal) - reduced to about 1,400-1,600 kcal (deficit of about 500 kcal a day) for overweight patients.
2. Nutrient targets: energy about 25-30 kcal/kg ideal body weight; carbohydrate about 50-55% of energy, mainly complex, high-fibre, lower-glycaemic local staples - red rice, maize (kharang), buckwheat (kule), millet, whole wheat - in measured portions; protein 15-20% (pulses/ dal, beans, eggs, fish, chicken, lean meat, low-fat milk, datshi in moderation); fat less than 30%, with less saturated fat (butter, fatty pork and sikam, ghee) and use of vegetable oils in small amounts; fibre 25-40 g a day from vegetables, pulses and whole grains; salt less than 5 g a day (less salt in ema datshi and suja, avoid dried salty meat and instant noodles); no added sugar.
3. Meal pattern: three regular meals and one or two small snacks, at the same times every day and matched to medication, so blood sugar is steady and hypoglycaemia is avoided.
Sample day:
- Early morning: suja or tea without sugar (little butter and salt) or plain tea; or warm water.
- Breakfast (about 7-8 am): kharang (maize grits) or red rice 3/4 cup cooked, or 2 slices of whole-wheat bread/ one buckwheat pancake (khuli) without sugar; one boiled egg; a vegetable dish (e.g. spinach, beans).
- Mid-morning: one medium fruit (orange, guava, apple, pear) or a handful of roasted soybeans/ peanuts.
- Lunch (about 1 pm): red rice 1 cup cooked (about 2/3 of the usual portion), dal 1 bowl, vegetable curry (half the plate vegetables - green leafy vegetables, beans, cabbage, radish, pumpkin leaves), a small piece of fish or chicken or lean meat (30-60 g) or datshi made with less cheese and salt, salad.
- Evening snack: low-fat milk or curd 1 cup, or roasted maize/ soybean, or a fruit.
- Dinner (by 7-8 pm): like lunch but smaller - red rice or buckwheat noodles (puta) 3/4 cup, dal or beans, vegetables, small portion of protein.
Foods to avoid or limit: sugar, honey, jaggery, sweets, biscuits, cakes, sweetened tea and soft drinks, packaged juice, fried snacks (zaw with sugar, chips), white bread and refined flour, large portions of white rice, fatty pork, too much butter and cheese, ara and other alcohol, salty processed foods.
4. Explanation: spreading measured amounts of high-fibre carbohydrate through the day prevents high peaks of blood glucose; using red rice, maize and buckwheat and plenty of vegetables and pulses gives fibre and slows absorption; limiting saturated fat and salt protects against heart disease and hypertension, which are common in diabetes; weight loss of 5-10% in overweight patients improves glucose control; regular meals with medication avoid hypoglycaemia; local, affordable foods make the plan acceptable to eastern Bhutanese families.
5. Supporting advice: at least 150 minutes of brisk activity a week (walking, farm work), stop smoking and chewing doma with sugar, limit alcohol, carry sugar sweets for hypoglycaemia if on insulin or sulfonylurea, check blood glucose and HbA1c regularly, foot care, involve the family who cooks, and follow up at the diabetes clinic for review and counselling."""),
], issues=["Bhutan prevalence figures from NNS 2015 (newer surveys may exist) and the diet plan are typical values: an expert should check them."])
Q += case(GROUP_TAG, 2, T, C2, items=[
    it("a. Anthropometric indices can be expressed in relation to the reference population in two statistical terms. Define: (i) standard deviation from the median (Z-score); (ii) percentage of median.", 10,
       [("(i) Z-score (SD score): (observed value - median of reference population) / standard deviation of the reference population; expresses how many SDs a child is above or below the median", 3),
        ("(i) Cut-offs: below -2 = moderate malnutrition (stunting/ wasting/ underweight), below -3 = severe; advantages - same meaning across indices and ages, can compute mean and SD of a population, preferred by WHO", 2),
        ("(ii) Percentage of median: (observed value / median of reference) x 100", 3),
        ("(ii) Cut-offs e.g. weight-for-height below 80% (moderate), below 70% (severe); simple, used in feeding programmes; but same % means different SDs for different indices/ ages - less precise", 2)],
       """(i) Standard deviation from the median (Z-score or SD score): the difference between the child's measurement and the median value of the reference population for the same age (or length) and sex, divided by the standard deviation of the reference population:
Z-score = (observed value - reference median) / reference standard deviation.
It shows how many standard deviations the child lies above or below the median. Cut-offs (WHO): below -2 Z-scores = moderate (stunting, underweight or wasting), below -3 = severe; above +2 weight-for-height = overweight. Z-scores have the same statistical meaning for every index and age, so they can be compared, and population means and SDs can be calculated; WHO recommends them.
(ii) Percentage of median: the child's measurement expressed as a percentage of the median value of the reference population for the same age (or length) and sex:
% of median = (observed value / reference median) x 100.
Cut-offs commonly used: weight-for-height 80% or below = moderate wasting, 70% or below = severe; weight-for-age below 60% = severe underweight (Gomez classification used percentages too). It is simple to understand and was used in feeding programmes, but a given percentage does not mean the same degree of deviation for different indices and ages, so it is less exact than the Z-score."""),
    it("b. A little boy measures 84 cm in length and weighs 9.9 kg. (The reference median weight for boys of 84 cm is 11.7 kg and the standard deviation of the reference distribution for boys is 0.908.) Calculate the weight-for-length Z-score for this child.", 20,
       [("Formula: Z = (observed weight - reference median weight) / reference SD", 5),
        ("Substitution: (9.9 - 11.7) / 0.908 = -1.8 / 0.908", 5),
        ("Result: Z = -1.98 (about -2.0)", 5),
        ("Interpretation: just above the -2 SD cut-off - not (yet) classified as wasted but at the borderline/ mild wasting (between -1 and -2 SD), at risk; needs nutrition counselling and follow-up; (% of median = 9.9/11.7 = 84.6%)", 5)],
       """Weight-for-length Z-score = (observed weight - reference median weight for that length) / standard deviation of the reference
= (9.9 kg - 11.7 kg) / 0.908
= -1.8 / 0.908
= -1.98 (about -2.0).
Interpretation: the boy's weight is about 1.98 standard deviations below the median weight of reference boys of the same length. This is just above the -2 SD cut-off, so by the strict definition he is not classed as wasted (moderate wasting is below -2), but he is at the borderline - mildly wasted (between -1 and -2 SD) and at high risk. He needs assessment for illness, counselling of the mother on feeding (energy-dense, frequent meals, continued breastfeeding), and follow-up weighing. (For comparison, percentage of median = 9.9/11.7 x 100 = 84.6%.)"""),
    it("c. The formula used to calculate the sample size for simple random or systematic sampling is: n = 1.96 squared x p x (1 - p) / d squared x design effect. (i) Explain what 'p' and 'd' stand for in this formula and their significance. (ii) What is the design effect? Explain its importance. (iii) What are the normal expected values for 'p' and 'd'?", 20,
       [("1.96 = z value for 95% confidence; n = required sample size", 2),
        ("(i) p = expected (estimated) prevalence of the condition (e.g. stunting) in the population, from previous surveys/ pilot; p(1-p) is the variance - largest at p = 0.5, so sample is largest when p is near 50%", 4),
        ("(i) d = desired precision (absolute margin of error) of the estimate, e.g. +/- 5 percentage points; smaller d -> much larger sample (n proportional to 1/d squared)", 4),
        ("(ii) Design effect: ratio of the variance under cluster (complex) sampling to that under simple random sampling; accounts for similarity of people within clusters (intra-cluster correlation); usually 1.5-2 for nutrition surveys (2 often used); n multiplied by it - without it the cluster survey would be too small and the estimate less precise than intended; = 1 for simple random sampling", 5),
        ("(iii) Expected values: p from previous survey; if unknown use 0.5 (50%) for the largest/ safest sample; d usually 0.05 (5%) (or 0.03-0.10 depending on p - for low prevalence use smaller d, e.g. half of p); plus allowance for non-response (about 10%)", 5)],
       """In the formula n = (1.96)squared x p(1 - p) / d squared x design effect, n is the required sample size and 1.96 is the standard normal value for 95% confidence.
(i) p is the expected (estimated) prevalence or proportion of the indicator in the population - for example the expected prevalence of stunting or anaemia - taken from a previous survey, a similar population or a pilot study. Significance: p(1 - p) is the variance of a proportion; it is greatest when p = 0.5, so the sample needed is largest when the prevalence is near 50% and smaller when it is very low or very high.
d is the desired precision - the absolute margin of error (half the width of the 95% confidence interval) that is acceptable around the estimate, e.g. 0.05 means the true value is expected to lie within +/- 5 percentage points. Significance: n is inversely proportional to d squared, so halving d makes the sample about four times larger; d is chosen to balance precision against cost.
(ii) The design effect (DEFF) is the ratio of the variance of an estimate obtained with a complex (cluster or multistage) sampling design to the variance that a simple random sample of the same size would give. It arises because people in the same cluster (village, household) tend to be similar (intra-cluster correlation). Importance: in cluster surveys the sample from the simple random formula is multiplied by the design effect (often about 1.5-2 for nutrition indicators; 2 is commonly used), otherwise the survey would be too small and the results less precise than planned. For simple random or systematic sampling the design effect is 1.
(iii) Normal expected values: p is taken from the most recent survey of the same indicator; if nothing is known, p = 0.5 (50%) is used because it gives the largest, safest sample. d is usually 0.05 (5%) - often between 0.03 and 0.10; for low prevalences a smaller d (e.g. about half of p) is chosen. With p = 0.5, d = 0.05 and design effect 2: n = 3.8416 x 0.25 / 0.0025 x 2 = about 768, then increased by about 10% for non-response."""),
], issues=["Standard survey-methods content: an expert should check it."])

PATTERN = STANDARD

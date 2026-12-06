"""ME Technical Paper III (Subject Specialisation Paper), Food Science: NEW questions, batch 1 (non-MCQ).
Written by Claude (not from a real paper). 4 short-answer questions of 4 marks (2 + 2 marks, the layout of the 2025 paper) on
topics the existing Food Science questions cover least: pasteurisation and its verification, blanching, the Food Act of Bhutan
2005 and Maillard browning against caramelisation. Facts checked on the web (search summaries only): EFSA/ IDFA pasteurisation
time-temperature combinations and the alkaline phosphatase test, extension-service/ research summaries on blanching and indicator
enzymes, Food Act of Bhutan 2005 structure. Everything is in Claude's own words. Every item is marked new and flagged for editors.
Answer keys: please check.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["saq_new"]

BATCH = "ME Paper III (Technical, Food Science): new questions, batch 1"
GROUP_TAG = "foodscinew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Food Science"
T = TOPIC

S_PAST = "Source: EFSA scientific opinion on pasteurisation of raw milk and dairy products (at least 72 C for 15 s or 63 C for 30 min or equivalent; alkaline phosphatase negative) https://pmc.ncbi.nlm.nih.gov/articles/PMC8085980 ; IDFA, Pasteurization https://www.idfa.org/news-views/media-kits/milk/pasteurization (search summaries only)"
S_BLANCH = "Source: University of Illinois Extension, Blanching and freezing vegetables https://extension.illinois.edu/food/blanching-and-freezing-vegetables ; blanching adequacy tested with peroxidase (guaiacol/ hydrogen peroxide) as summarised in a classroom protocol https://edu.rsc.org/download?ac=17534 (search summaries only; best indicator enzyme differs between vegetables)"
S_FOOD = "Source: Food Act of Bhutan 2005 (National Food Quality and Safety Commission, Bhutan Agriculture and Food Regulatory Authority, National Codex Committee) https://www.wipo.int/wipolex/en/legislation/details/10972 ; https://faolex.fao.org/docs/pdf/bhu62978.pdf (search summary only; wording of BAFRA functions in sections 20-21 not retrieved)"

Q = []
def sa(n, stem, kp, model, issues=()):
    assert abs(sum(x for _, x in kp)-4) < 1e-9, (n, sum(x for _, x in kp))
    Q.append(saq_new(n, T, stem, kp, model, marks=4, issues=issues))

sa(1, "State the two common time-temperature combinations for pasteurising milk. Name the enzyme test used to check that milk has been properly pasteurised and explain how the result is read. (2+2 = 4 marks)",
  [("Combinations: low-temperature long-time (batch/ vat) about 63 C for 30 minutes; high-temperature short-time (HTST) about 72 C for 15 seconds (1 mark each)", 2),
   ("Alkaline phosphatase test: this enzyme is destroyed at about the same heat as proper pasteurisation; a negative (no blue colour/ no activity) result means milk was properly pasteurised; a positive result means under-heating or raw milk added (2 marks)", 2)],
  "The two usual combinations are the low-temperature long-time (LTLT or vat) method, about 63 C for 30 minutes, and the high-temperature short-time (HTST) method, about 72 C for 15 seconds in a plate heat exchanger; other combinations of equal effect may be used. The alkaline phosphatase test checks the heat treatment: phosphatase naturally present in raw milk is inactivated by heat at about the same level that destroys the pathogens, so in properly pasteurised milk the enzyme cannot release a coloured product from the test substrate (a negative test). Colour (activity) in the test means that the heating was inadequate or that raw milk was mixed with the pasteurised milk.", [S_PAST])
sa(2, "What is blanching? Give two purposes in the preparation of vegetables for freezing and explain how the adequacy of blanching is checked. (2+2 = 4 marks)",
  [("Blanching: brief heat treatment of vegetables/ fruits in boiling water or steam (followed by rapid cooling) before freezing, drying or canning (1 mark); purposes (any two with 0.5 mark... total 1 mark): inactivate enzymes that cause off-flavour, colour and texture changes in storage, expel air, soften, clean, set colour", 2),
   ("Check: test for residual peroxidase (or catalase), the most heat-resistant common enzymes - a brown/ colour reaction with guaiacol and hydrogen peroxide shows blanching was not enough; also correct time counted from boil, cooling at once (2 marks)", 2)],
  "Blanching is a short treatment of vegetables in boiling water or steam, followed by rapid cooling, applied before freezing, drying or canning. Its purposes include inactivating enzymes (such as peroxidase, catalase and lipoxygenase) that would otherwise cause off-flavours, loss of colour and texture changes during frozen storage, expelling air from the tissues, softening and cleaning the product and setting the green colour. Freezing alone does not stop these enzymes. The adequacy of blanching is checked by a peroxidase (or catalase) test, because peroxidase is among the most heat-resistant enzymes: a small sample is treated with guaiacol and hydrogen peroxide, and a brown colour shows that active enzyme remains, so the blanching time must be increased. The time is counted from the return to boiling and the product is cooled at once; over-blanching must be avoided because it softens the vegetable and loses nutrients.", [S_BLANCH])
sa(3, "Name the three bodies created or provided for by the Food Act of Bhutan 2005 and state the role of each. What is the Codex Alimentarius and why is it important for Bhutan's food trade? (2+2 = 4 marks)",
  [("Bodies: National Food Quality and Safety Commission (formulates policy: food industry development, consumer protection, trade, food control); Bhutan Agriculture and Food Regulatory Authority, BAFRA (implements the Act, inspection and certification); National Codex Committee (links national standards to Codex) (2 marks)", 2),
   ("Codex Alimentarius: international collection of food standards, guidelines and codes of practice by FAO/ WHO; important - basis for national standards, protects consumer health, facilitates trade and acceptance of Bhutan's exports/ imports (2 marks)", 2)],
  "The Food Act of Bhutan 2005 provides for the National Food Quality and Safety Commission, which formulates the policy on food industry development, consumer protection, trade and food control; the Bhutan Agriculture and Food Regulatory Authority (BAFRA), which implements the Act and is responsible for food inspection; and the National Codex Committee, which links the country to the Codex work (with a Codex contact point). The Codex Alimentarius is the collection of international food standards, guidelines and codes of practice prepared by the FAO and WHO Codex Alimentarius Commission. It guides national food standards, protects consumers' health and fair practice in the food trade, and since food safety standards recognised internationally make it easier for exports and imports to be accepted, it is important for Bhutan's trade.", [S_FOOD])
sa(4, "Differentiate between Maillard browning and caramelisation with respect to the reactants, the conditions and one example of each in foods. State one desirable and one undesirable effect of Maillard browning. (2+2 = 4 marks)",
  [("Maillard: reducing sugar + amino group (amino acid/ protein), about 120-165 C or slower at lower temperature, alkaline/ neutral pH favours, produces melanoidins, flavours; examples: baked bread crust, roasted meat, roasted coffee (1 mark); caramelisation: heating of sugars alone (no amino group) at high temperature (above about 120-150 C depending on the sugar), examples: caramel, toffee, burnt sugar (1 mark)", 2),
   ("Desirable: colour and flavour of crust, roasted products; undesirable: browning and off-flavour in milk powder/ dried fruit/ juice during storage, loss of lysine (nutritive value), formation of acrylamide in fried/ baked potato and cereal products (2 marks)", 2)],
  "Maillard browning is a non-enzymatic reaction between a reducing sugar (such as glucose or lactose) and a free amino group of an amino acid or protein; it takes place at ordinary cooking temperatures and also slowly during storage, it is favoured by neutral to alkaline pH and low-to-intermediate water activity, and it produces brown melanoidin pigments and many flavour compounds, as in bread crust, roasted meat and roasted coffee. Caramelisation is the thermal breakdown of sugars alone, with no amino compound, at higher temperatures (above roughly 120-150 C depending on the sugar), producing caramel colour and flavour, as in caramel, toffee and burnt sugar. A desirable effect of the Maillard reaction is the attractive colour and flavour of baked and roasted foods; undesirable effects are unwanted browning and off-flavours during storage of milk powder and dried foods, loss of available lysine, and the formation of acrylamide in fried and baked starchy foods.")
PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]

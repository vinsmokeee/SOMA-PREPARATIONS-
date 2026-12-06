"""ME Technical Paper III (Subject Specialisation Paper), Food Science: NEW questions, batch 2.
Written by Claude (not from a real paper) to close the last gap of fresh Food Science mocks: 11 MCQs on dairy, oils and fats,
preservation, food chemistry, HACCP and food microbiology. Standard textbook facts only (no Bhutan-specific figures).
Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is None).
Everything is in Claude's own words. Textbooks could not be opened. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Food Science): new questions, batch 2"
GROUP_TAG = "foodscinew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "food-science"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Food Science"
T = TOPIC

# (stem, [correct option first, then three wrong], explanation, issues)
_M = [

 ("Pasteurisation of milk by the HTST method heats it to about:", ["72 C for 15 seconds", "121 C for 15 minutes", "100 C for 1 hour", "45 C for 30 seconds"],
  "High-temperature short-time pasteurisation uses about 72 C for 15 s, enough to destroy pathogens such as Mycobacterium and Coxiella without sterilising the milk.", []),
 ("The enzyme test commonly used to confirm that milk has been properly pasteurised is the:", ["alkaline phosphatase test", "catalase test only", "Gerber test", "lactometer test"],
  "Alkaline phosphatase is destroyed at pasteurisation temperatures, so its absence shows adequate heating; Gerber measures fat.", []),
 ("Which fatty acid change is the main chemical cause of rancidity in stored oils exposed to air?", ["oxidation of unsaturated fatty acids", "hydrolysis of starch", "denaturation of casein", "caramelisation of sugar"],
  "Oxygen attacks double bonds, forming peroxides and then aldehydes and ketones that give off-flavours.", []),
 ("Which of the following is a natural antioxidant commonly added to edible oils?", ["tocopherol (vitamin E)", "sodium benzoate", "nisin", "sorbic acid"],
  "Tocopherols stop lipid oxidation; benzoate and sorbic acid are preservatives against microbes.", []),
 ("Water activity (aw) of a food is defined as:", ["the vapour pressure of the food divided by that of pure water at the same temperature", "the total water content of the food in per cent", "the pH of the water in the food", "the amount of bound water in grams"],
  "aw = p/p0; most bacteria need aw above about 0.90, which is why drying and salting preserve food.", []),
 ("The preservative nisin is mainly effective against:", ["Gram-positive bacteria", "viruses", "moulds only", "protozoa"],
  "Nisin is a bacteriocin produced by Lactococcus lactis and acts on Gram-positive bacteria, including spore-formers.", []),
 ("The Maillard reaction that browns baked bread crust is a reaction between:", ["reducing sugars and amino groups", "fats and oxygen", "starch and iodine", "proteins and calcium"],
  "Reducing sugars react with amino acids or proteins on heating, producing brown pigments and flavour compounds.", []),
 ("In HACCP, a point, step or procedure at which control can be applied to prevent, eliminate or reduce a food safety hazard to an acceptable level is called a:", ["critical control point", "corrective action", "verification", "prerequisite programme"],
  "That is the definition of a critical control point (CCP) in the Codex HACCP system.", []),
 ("Wheat flour with a high protein content is preferred for bread because its gluten:", ["forms an elastic network that traps gas", "dissolves in water and drains away", "gives sweetness to the dough", "prevents the yeast from growing"],
  "Glutenin and gliadin form gluten, which gives dough strength and gas retention for a good loaf.", []),
 ("Which of the following bacteria is the main cause of botulism associated with improperly canned low-acid foods?", ["Clostridium botulinum", "Lactobacillus acidophilus", "Bacillus subtilis only", "Escherichia coli K12"],
  "C. botulinum spores survive boiling, germinate in the anaerobic low-acid can and produce a powerful neurotoxin.", []),
 ("Blanching vegetables before freezing is done mainly to:", ["inactivate enzymes that cause off-flavour and colour loss", "increase the water content", "add salt to the cells", "ferment the sugars"],
  "A brief heat treatment inactivates peroxidase and other enzymes, which would otherwise spoil quality during frozen storage.", []),
]
assert len(_M) == 11, len(_M)


def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 5, "marks_each": 4, "answer_any": None},
    {"title": "Section B: Case study (answer either Case I or Case II)", "type": "passage", "count": 2, "marks_each": 50, "answer_any": 1},
]

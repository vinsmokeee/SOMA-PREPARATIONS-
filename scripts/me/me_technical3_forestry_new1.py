"""ME Technical Paper III (Subject Specialisation Paper), Forestry: NEW questions, batch 1.
Written by Claude (not from a real paper) to close the last gap of fresh Forestry mocks: 17 MCQs on topics the existing
questions cover least (wood science and seasoning, mensuration formulas, silviculture, nursery practice, forest soils and
hydrology, wildlife and agroforestry methods, remote sensing). One Bhutan law fact was checked on the web (source in
ai_review.issues). Every item is marked new, flagged for editors, and records no past-paper appearance (SOURCE year is None).
Everything is in Claude's own words. Textbooks could not be opened. Answer keys: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"]

BATCH = "ME Paper III (Technical, Forestry): new questions, batch 1"
GROUP_TAG = "forestnew1"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "forestry"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Forestry"
T = TOPIC
S_FNCA = "Source: Forest and Nature Conservation Act of Bhutan 2023, FAOLEX (in force 24 July 2023; repeals the 1995 Act) https://faolex.fao.org/docs/pdf/BHU224230.pdf ; UNEP LEAP https://leap.unep.org/en/countries/bt/national-legislation/forest-and-nature-conservation-act-bhutan-2023"

# (stem, [correct option first, then three wrong], explanation, issues)
_M = [
 ("Smalian's formula estimates the volume of a log from:", ["the cross-sectional areas at both ends and the length", "the mid-point diameter only", "the top diameter and the form factor only", "the breast-height girth and the crown width"],
  "Smalian: V = (A1 + A2)/2 x L, the mean of the two end areas multiplied by the length; Huber uses the mid-section area.", []),
 ("A log is 10 m long with end cross-sectional areas of 0.30 m2 and 0.10 m2. Its volume by Smalian's formula is:", ["2.0 m3", "4.0 m3", "1.0 m3", "3.0 m3"],
  "(0.30 + 0.10)/2 x 10 = 0.20 x 10 = 2.0 m3.", []),
 ("The process of reducing the moisture content of sawn timber before use is called:", ["seasoning", "scarification", "stratification", "coppicing"],
  "Seasoning dries timber to a moisture level suited to its use, reducing shrinkage, warping and decay.", []),
 ("The moisture content of wood at which the cell walls are fully saturated but the cell cavities hold no free water is the:", ["fibre saturation point", "equilibrium point", "wilting point", "flash point"],
  "At the fibre saturation point (about 25-30% moisture) shrinkage begins on further drying.", []),
 ("Which of the following is the main purpose of treating timber with preservatives such as copper-chrome-arsenic or creosote?", ["to protect it from fungi and insects", "to increase its elasticity", "to make it float", "to remove its resin"],
  "Preservatives poison decay fungi and wood-boring insects and so lengthen service life.", []),
 ("In wood, the darker, non-living central part of the stem that often has greater natural durability is the:", ["heartwood", "sapwood", "cambium", "phloem"],
  "Heartwood no longer conducts water and is often impregnated with extractives that make it more durable than sapwood.", []),
 ("The layer of dividing cells between wood and bark that adds new xylem inward and phloem outward is the:", ["vascular cambium", "cork cambium", "pith", "medullary ray"],
  "The vascular cambium produces secondary xylem and secondary phloem, giving a tree its girth growth.", []),
 ("In a shelterwood system the final felling (removal felling) is carried out:", ["after the new crop has established under the seed trees", "before any seed has been produced", "only in the first year of the rotation", "only on very steep slopes"],
  "The last overwood is removed only when regeneration is established, so the young stand is not left without shelter too early.", []),
 ("Which operation is carried out to remove inferior or competing trees from a young stand before it reaches the pole stage, mainly to favour the best stems?", ["cleaning (weeding of unwanted growth)", "final felling", "pollarding", "girdling for resin"],
  "Cleaning frees the desired young crop from climbers, weeds and unwanted species.", []),
 ("Pre-sowing treatment of hard-coated seeds by nicking or scratching the seed coat is called:", ["scarification", "stratification", "vernalisation", "pelleting"],
  "Scarification weakens the seed coat so water can enter; stratification is chilling moist seed to break dormancy.", []),
 ("The viability of a seed lot is commonly estimated rapidly by the:", ["tetrazolium test", "Kjeldahl test", "litmus test", "Benedict test"],
  "Living embryo tissue turns red in tetrazolium chloride, giving a quick estimate of viability.", []),
 ("Which of the following soil layers of a forest profile is mainly made of fresh and partly decomposed litter?", ["O horizon", "B horizon", "C horizon", "R horizon"],
  "The O (organic) horizon lies on top of the mineral soil; B is the accumulation layer and C the weathered parent material.", []),
 ("Which of the following remote-sensing products is most often used to judge the greenness (vigour) of forest vegetation?", ["NDVI", "pH", "BOD", "SAR of soil"],
  "The Normalised Difference Vegetation Index uses red and near-infrared reflectance; healthy leaves absorb red and reflect near-infrared.", []),
 ("A transect count walking along a line and recording animals seen on both sides is a method used to:", ["estimate wildlife abundance", "measure soil erosion", "grade timber", "measure tree height"],
  "Line transects give counts and distances from which density estimates of wildlife are obtained.", []),
 ("In an alley-cropping agroforestry system, the trees are mainly planted:", ["in hedgerows with food crops grown in the alleys between them", "as a dense block with no crops", "around a pond only", "as a single tree in the middle of the field"],
  "Hedgerow trees provide mulch, nitrogen (if leguminous) and fodder, while crops grow in the alleys.", []),
 ("Which crown class of a tree in an even-aged stand receives full light from above and from the sides and rises above the general canopy?", ["dominant", "suppressed", "co-dominant only on the edge", "dead"],
  "Dominant trees have crowns that extend above the general level of the canopy and are well lit.", []),
 ("The Forest and Nature Conservation Act of Bhutan that came into force in 2023 replaced the Act of which year?", ["1995", "1969", "2006", "1979"],
  "The 2023 Act (in force 24 July 2023) repealed the Forest and Nature Conservation Act of Bhutan 1995.", [S_FNCA]),
]
assert len(_M) == 17, len(_M)


def _rot(i, o):
    k = (i * 3 + i // 4) % 4
    ok = o[0]; rest = o[1:]
    return rest[:k] + [ok] + rest[k:], "abcd"[k]


Q = []
for i, (s, o, e, iss) in enumerate(_M):
    o2, l2 = _rot(i, list(o))
    Q.append(new_mcq(i + 1, T, s, o2, l2, e, issues=iss))

PATTERN = STANDARD

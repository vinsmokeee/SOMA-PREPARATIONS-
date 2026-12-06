"""ME Technical Paper III (Horticulture): NEW questions, batch 3 (closing the last single-question gap).
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). Textbook-level facts in Claude's
own words; answer keys: please check before publishing. Flagged for the subject editor; no past-paper appearance recorded.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"], _c["saq_new"]

BATCH = "ME Paper III (Technical, Horticulture): new questions, batch 3"
GROUP_TAG = "hortnew3"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "horticulture"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Horticulture"
T = TOPIC
PATTERN = STANDARD
ISS = ["Written by Claude from standard textbook knowledge; for the subject editor to check."]
Q = []

Q.append(saq_new(1, T,
 "a) What is grafting? (1 mark)\nb) State two advantages of propagating fruit trees by grafting instead of seed. (2 marks)\nc) Name two conditions needed for a graft union to succeed. (2 marks)",
 [("a) Joining a piece of one plant (scion) onto the root-bearing part of another (rootstock) so they grow as one plant", 1),
  ("b) Two advantages, e.g. true to type and early bearing; combines a good variety with a hardy or disease-resistant rootstock; uniform trees", 2),
  ("c) Two conditions, e.g. compatible rootstock and scion; cambium layers in contact; right season and healthy material; clean tools; the joint kept covered and protected", 2)],
 """a) Grafting is joining a shoot or bud (the scion) of a chosen variety to the root part of another plant (the rootstock) so that the two grow together as one plant.
b) Grafted trees are true to the parent variety, which seedlings often are not, and they usually start to bear fruit earlier. A hardy or disease-resistant rootstock can also be used, and the trees are more uniform.
c) The scion and rootstock must be closely related (compatible), and their cambium layers must touch. Healthy material, a suitable season, clean sharp tools and a tightly tied and protected joint are also needed.""",
 marks=5, issues=ISS))

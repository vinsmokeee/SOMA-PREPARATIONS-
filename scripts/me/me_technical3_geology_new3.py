"""ME Technical Paper III (Geology): NEW questions, batch 3 (closing the last single-question gap).
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). Textbook-level facts in Claude's
own words; answer keys: please check before publishing. Flagged for the subject editor; no past-paper appearance recorded.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"], _c["saq_new"]

BATCH = "ME Paper III (Technical, Geology): new questions, batch 3"
GROUP_TAG = "geonew3"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "geology"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Geology"
T = TOPIC
PATTERN = STANDARD
ISS = ["Written by Claude from standard textbook knowledge; for the subject editor to check."]
Q = []

Q.append(saq_new(1, T,
 "a) Distinguish between a mineral and a rock, giving one example of each. (2 marks)\nb) Name the three main groups of rocks according to the way they were formed and give one example of each group. (3 marks)",
 [("a) Mineral: naturally occurring, inorganic solid with a definite chemical composition and crystal structure (quartz); rock: aggregate of one or more minerals (granite)", 2),
  ("b) Igneous (granite/basalt), sedimentary (sandstone/limestone) and metamorphic (marble/gneiss/slate), with the way each forms", 3)],
 """a) A mineral is a naturally formed, solid, inorganic substance with a definite chemical composition and an orderly crystal structure, for example quartz. A rock is a natural mass made of one or more minerals, for example granite, which contains quartz, feldspar and mica.
b) Igneous rocks form when molten rock (magma or lava) cools and hardens, for example granite or basalt. Sedimentary rocks form when sediments are laid down, compacted and cemented, for example sandstone or limestone. Metamorphic rocks form when existing rocks are changed by heat and pressure without melting, for example marble from limestone or slate from shale.""",
 marks=5, issues=ISS))

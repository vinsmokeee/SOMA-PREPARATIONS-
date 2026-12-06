"""ME Technical Paper III (GIS): NEW questions, batch 3 (closing the last single-question gap).
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). Textbook-level facts in Claude's
own words; answer keys: please check before publishing. Flagged for the subject editor; no past-paper appearance recorded.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"], _c["saq_new"]

BATCH = "ME Paper III (Technical, GIS): new questions, batch 3"
GROUP_TAG = "gisnew3"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "gis"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Geographic Information System (GIS)"
T = TOPIC
PATTERN = STANDARD
ISS = ["Written by Claude from standard textbook knowledge; for the subject editor to check."]
Q = []
for i, (s, o, l, e) in enumerate([
 ("In a raster dataset, a cell value of NoData is used to show that:", ["no valid measurement or information exists for that cell","the cell has the value zero","the cell is the highest value in the layer","the cell must be deleted from the file"], "a", "NoData marks cells with no valid value (for example outside the study area or under cloud); it is not the same as zero, and it is ignored in calculations."),
 ("Which operation in a GIS cuts out the part of an input layer that falls inside the boundary of another polygon layer, without changing the attributes of the features?", ["Clip","Union","Dissolve","Merge"], "a", "Clip works like a cookie cutter: only the part of the input layer inside the clip polygon is kept, with its own attributes unchanged."),
]):
    Q.append(new_mcq(i + 1, T, s, o, l, e, issues=ISS))

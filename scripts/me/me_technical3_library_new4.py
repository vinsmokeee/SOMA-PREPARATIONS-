"""ME Technical Paper III (Library Science): NEW questions, batch 4 (closing the last single-question gap).
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). Textbook-level facts in Claude's
own words; answer keys: please check before publishing. Flagged for the subject editor; no past-paper appearance recorded.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"], _c["saq_new"]

BATCH = "ME Paper III (Technical, Library Science): new questions, batch 4"
GROUP_TAG = "libnew4"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "library-science"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Library Science"
T = TOPIC
PATTERN = STANDARD
ISS = ["Written by Claude from standard textbook knowledge; for the subject editor to check."]
Q = []
for i, (s, o, l, e) in enumerate([
 ("In library classification, a 'call number' on the spine of a book is mainly used to:", ["show the shelf position of the book and keep books on the same subject together","record the price of the book","show how many times the book was borrowed","give the ISBN of the book"], "a", "A call number (class number plus book number) gives each item its place on the shelf so that books on the same subject stand together and can be found again."),
 ("Weeding (deselection) of a library collection is done in order to:", ["remove outdated, damaged or little-used items so the collection stays useful","increase the number of duplicate copies","raise the number of books on the shelves","avoid keeping any records of withdrawals"], "a", "Weeding keeps the collection current and attractive by withdrawing worn, outdated or unused items according to a written policy; records of withdrawals are kept."),
]):
    Q.append(new_mcq(i + 1, T, s, o, l, e, issues=ISS))

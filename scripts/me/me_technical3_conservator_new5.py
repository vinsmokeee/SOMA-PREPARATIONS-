"""ME Technical Paper III (Conservator): NEW questions, batch 5 (closing the last single-question gap).
Written by Claude (not from a real paper) for the fresh-mock target (founder, 5 Dec 2026). Textbook-level facts in Claude's
own words; answer keys: please check before publishing. Flagged for the subject editor; no past-paper appearance recorded.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD, new_mcq, saq_new = _c["RUBRIC"], _c["STANDARD"], _c["new_mcq"], _c["saq_new"]

BATCH = "ME Paper III (Technical, Conservator): new questions, batch 5"
GROUP_TAG = "consnew5"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "conservator"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Conservator"
T = TOPIC
PATTERN = STANDARD
ISS = ["Written by Claude from standard textbook knowledge; for the subject editor to check."]
Q = []
for i, (s, o, l, e) in enumerate([
 ("Which of these is a preventive conservation measure?", ["Keeping objects in stable temperature and humidity, away from strong light","Re-painting a damaged mural","Replacing a broken beam in a temple","Filling a crack in a statue with new material"], "a", "Preventive conservation slows deterioration by controlling the environment (humidity, light, pests, handling); painting, replacing and filling are interventions on the object."),
 ("Why should a conservator use reversible materials wherever possible when treating an object?", ["So that the treatment can be undone or improved later without harming the original","So that the treatment looks more modern","So that the object becomes heavier","So that no records need to be kept"], "a", "The principle of reversibility (or retreatability) allows future conservators to remove or improve a treatment without damaging the original material."),
]):
    Q.append(new_mcq(i + 1, T, s, o, l, e, issues=ISS))

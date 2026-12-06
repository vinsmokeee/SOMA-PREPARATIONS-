"""ME Technical Paper II (General Subject Knowledge), CONSERVATOR group: NEW questions, batch 4 (two MCQs closing the last gap).
Written by Claude in own words from standard conservation knowledge; for a conservator to check.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC, build_q = _c["RUBRIC"], _c["build_q"]

BATCH = "ME Paper II (Technical, Conservator): new questions, batch 4"
GROUP_TAG = "consnew4"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "conservator"
MIN_WORDS = 0
ADDS_TO_PAPER = True
GROUP_TIMING = {"duration": 90, "reading": 15, "max_marks": 100}
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
PATTERN = [
    {"title": "Part I: Multiple choice questions", "type": "mcq", "count": 70, "marks_each": 1, "answer_any": None},
    {"title": "Part II: Short answer questions", "type": "short_answer", "count": 9, "marks_each": 5, "answer_any": 6},
]
TOPIC = "Conservator: general subject knowledge"


Q = build_q("[]", {}, TOPIC, [
 ("Which agent of deterioration is controlled by keeping relative humidity in a steady, moderate range?", ["Incorrect relative humidity (damp, mould, cracking)","Theft","Fire","Dissociation"], "a", "Too high humidity causes mould and corrosion, too low or swinging humidity causes cracking and warping, so a steady moderate range protects most collections."),
 ("A museum records the exact place where each object is kept so that it can be found quickly. This record is called the:", ["location register","condition report","loan agreement","exhibition label"], "a", "A location register (or location record) shows where every object is in the galleries, stores or on loan; it supports inventory checks and security."),
], ())

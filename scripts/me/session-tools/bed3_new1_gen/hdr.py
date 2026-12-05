"""ME B.Ed. Paper III (Teacher Aptitude Test): NEW questions, batch 1. Written by Claude (not from a real paper) to
fill the bank for paper me-bed-3. 250 MCQs of 1 mark: 125 for Section A (logical reasoning: number and letter series,
analogies, coding-decoding, syllogisms, blood relations, direction sense, ranking, seating, statement-conclusion,
odd one out, calendar/clock/age) and 125 for Section B (basic data interpretation: tables, pie and bar charts and
trends written into each stem as text, with education-flavoured data). All figures in Section B are illustrative
(invented) data and each stem says so. Every answer was computed with python3 (series, directions, seating by
brute force, data questions by formula). Every item is marked new and flagged for editors; no past-paper appearance
is recorded (SOURCE year is None). No images. No outside facts are used, so no web sources are needed.
"""
BATCH = "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 1"
GROUP_TAG = "bed3new1"
PAPER = "me-bed-3"
SUBJECT = "teacher-aptitude"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # the pattern was set by the real papers; this batch only adds questions
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
LR, DI = "Logical reasoning", "Basic data interpretation"
PATTERN = [
    {"title": "Section A: Logical reasoning", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "logical-reasoning"},
    {"title": "Section B: Basic data interpretation", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "basic-data-interpretation"},
    {"title": "Section C: Problem solving", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "problem-solving"},
    {"title": "Section D: General awareness", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "general-awareness"},
]
RUBRIC = [("Correct answer", "One mark for the correct option.", 20)]
CHECK = ["Answer key written by Claude: please check before publishing."]

def m(key, topic, stem, opts, ans, exp):
    return dict(key=key, real=False, new=True, type="mcq", topic=topic, stem=stem, opts=opts, ans="ABCD".index(ans), exp=exp, issues=CHECK)

Q = [
# ---------------- Section A

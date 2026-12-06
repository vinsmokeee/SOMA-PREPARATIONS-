"""ME B.Ed. Paper III (Teacher Aptitude Test): NEW questions, batch 3 (two MCQs closing the last whole-paper gap).
Written by Claude; answers worked out and checked; please check before publishing.
"""
BATCH = "ME B.Ed. Paper III (Teacher Aptitude): new questions, batch 3"
GROUP_TAG = "bed3new3"
PAPER = "me-bed-3"
SUBJECT = "teacher-aptitude"
MIN_WORDS = 0
ADDS_TO_PAPER = True  # the pattern was set by the 2025 batch; this batch only adds questions
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
LR, DI, PS, GA = "Logical reasoning", "Basic data interpretation", "Problem solving", "General awareness"
PATTERN = [
    {"title": "Section A: Logical reasoning", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "logical-reasoning"},
    {"title": "Section B: Basic data interpretation", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "basic-data-interpretation"},
    {"title": "Section C: Problem solving", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "problem-solving"},
    {"title": "Section D: General awareness", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "general-awareness"},
]
RUBRIC = [("Correct answer", "One mark for the correct option.", 20)]
CKC = ["Answer worked out by Claude and re-checked with python3; answer key: please check before publishing."]

def m(key, topic, stem, opts, ans, exp, issues):
    return dict(key=key, real=False, new=True, type="mcq", topic=topic, stem=stem, opts=opts, ans="ABCD".index(ans), exp=exp, issues=issues)

Q = [
    m("C901", PS, 'A shopkeeper buys a bag of rice for Nu 1,200 and sells it for Nu 1,380. What is the profit percentage?', ['12%', '15%', '18%', '10%'], 'B', 'Profit 180; 180/1200 = 15%.', CKC),
    m("C902", PS, 'The average of five numbers is 24. When one number is removed, the average of the remaining four numbers is 22. What number was removed?', ['30', '28', '32', '26'], 'C', 'Total of five numbers 120; total of the remaining four 88; removed number = 120 - 88 = 32.', CKC),
]

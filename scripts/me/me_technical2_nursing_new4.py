"""ME Technical Paper II (General Subject Knowledge), NURSING group: NEW questions, batch 4 (written by Claude, not from a real paper).
Six MCQs to close the last gap of fresh Nursing mocks: 4 for Section A (general health sciences: fundamentals, anatomy and
physiology, pharmacology, community health) and 2 for Section B (problem solving, with simple arithmetic worked out by hand).
Standard textbook facts only. Every item is marked new and flagged for editors. Everything is in Claude's own words.
"""
import os, runpy

_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical2_common.py"))
RUBRIC = _c["RUBRIC"]

BATCH = "ME Paper II (Technical, Nursing): new questions, batch 4"
GROUP_TAG = "nursenew4"
PAPER = "me-technical-2"
SUBJECT = "general-subject-knowledge"
SUBJECT_GROUP = "nursing"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TA, TB = "Nursing: general health sciences", "Nursing: problem solving"
PATTERN = [
    {"title": "Section A: General health sciences", "type": "mcq", "count": 50, "marks_each": 1, "answer_any": None, "topic": "nursing-general-health-sciences"},
    {"title": "Section B: Problem solving", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "nursing-problem-solving"},
    {"title": "Section C: Data interpretation", "type": "mcq", "count": 25, "marks_each": 1, "answer_any": None, "topic": "nursing-data-interpretation"},
]

A_ITEMS = [
    ('Which blood vessel carries oxygenated blood from the lungs to the left atrium?', ['Pulmonary vein', 'Pulmonary artery', 'Superior vena cava', 'Coronary sinus'], 'a', 'The pulmonary veins return oxygen-rich blood to the left atrium; the pulmonary artery carries deoxygenated blood to the lungs.'),
    ('The correct angle for an intramuscular injection into the deltoid or gluteal muscle is:', ['90 degrees', '15 degrees', '45 degrees', '10 degrees'], 'a', 'Intramuscular injections go in at 90 degrees; subcutaneous at 45 to 90 degrees and intradermal at about 15 degrees.'),
    ('Which vitamin deficiency causes night blindness?', ['Vitamin A', 'Vitamin C', 'Vitamin D', 'Vitamin K'], 'a', 'Vitamin A is needed to make rhodopsin in the retina; its lack causes night blindness and xerophthalmia.'),
    ('Which of the following is a primary level of disease prevention?', ['Immunisation of infants', 'Screening for hypertension', 'Rehabilitation after stroke', 'Surgery for a tumour'], 'a', 'Primary prevention stops disease before it starts (vaccination); screening is secondary and rehabilitation is tertiary.'),
]
B_ITEMS = [
    ('A nurse takes vital signs every 4 hours for 3 patients, every 2 hours for 2 patients and every hour for 1 patient during a 12-hour shift, with no set counted twice. How many sets of vital signs does she take in the shift?', ['33', '27', '36', '24'], 'a', 'Per patient: 12 / 4 = 3 sets, 12 / 2 = 6 sets and 12 / 1 = 12 sets. Total = 3 x 3 + 2 x 6 + 1 x 12 = 9 + 12 + 12 = 33.'),
    ('Which patient should the nurse see first?', ['A post-operative patient with sudden shortness of breath and a falling oxygen saturation', 'A patient due for a routine dressing change', 'A patient asking for a discharge summary', 'A patient with mild constipation for two days'], 'a', 'Airway, breathing and circulation come first: acute breathing difficulty with falling oxygen saturation is the most urgent.'),
]


def mk():
    out = []
    for topic, tag, items in ((TA, "A", A_ITEMS), (TB, "B", B_ITEMS)):
        for i, it in enumerate(items):
            stem, opts, letter, exp = it[:4]
            out.append(dict(key=f"N{tag}{i + 1}", new=True, type="mcq", topic=topic, stem=stem, opts=list(opts),
                            ans="abcd".index(letter), exp=exp, issues=[]))
    return out


Q = mk()

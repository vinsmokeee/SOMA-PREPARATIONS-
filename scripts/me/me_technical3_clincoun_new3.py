"""ME Technical Paper III (Subject Specialisation Paper), Clinical Counselling: NEW questions, batch 3.
Written by Claude (not from a real paper), 14 Dec 2026, so that Section B (5 long answers of exactly 10 marks, the 2024/2025 layout)
has enough questions for 10 fresh mocks now that mocks take only questions with the exact RCSC marks. Two cases with parts a-d on
topics the earlier papers do not cover: postpartum depression and caring for a person with dementia. Standard textbook content
(DSM-5 / WHO mhGAP level), no Bhutan-specific figures or laws. Marked new and flagged for the Clinical Counselling expert.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD = _c["RUBRIC"], _c["STANDARD"]

BATCH = "ME Paper III (Technical, Clinical Counselling): new questions, batch 3"
GROUP_TAG = "clincounew3"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "clinical-counselling"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Clinical Counselling"
T = TOPIC
Q = []
ISS = ["New question written by Claude from standard textbook knowledge (DSM-5, WHO mhGAP Intervention Guide https://www.who.int/publications/i/item/9789241549790); the Clinical Counselling expert should check before publishing."]
B = [
 ("""A 27-year-old mother is brought by her husband six weeks after the birth of her first baby. She cries most days, sleeps poorly even when the baby sleeps, has lost interest in the baby and says "I am a bad mother; my family would be better without me".
a) What is the most probable diagnosis? Give two features that separate it from "baby blues". (2 marks)
b) How would you assess her risk to herself and to the baby? (3 marks)
c) Describe the counselling and psychosocial support you would give. (3 marks)
d) When would you refer her urgently to a psychiatrist? (2 marks)""",
  [("a) Postpartum (perinatal) depression; lasts beyond two weeks, more severe, affects functioning and bonding, guilt/worthlessness (baby blues are mild, start in the first days and settle within about two weeks)", 2),
   ("b) Ask directly about suicidal thoughts, plans and means; thoughts of harming the baby; psychotic symptoms; ability to care for baby; support at home; past or family history", 3),
   ("c) Empathy and normalising without minimising; psychoeducation for her and husband; behavioural activation and problem solving/CBT or interpersonal therapy; sleep and rest by sharing night feeds; involve family; mother-baby bonding; follow-up", 3),
   ("d) Active suicidal plan or attempt, thoughts of harming the baby, psychotic symptoms (postpartum psychosis), not eating or unable to care for baby, no improvement", 2)],
  """a) Postpartum (perinatal) depression. Unlike the "baby blues", which are mild, begin in the first few days after delivery and settle within about two weeks, her symptoms have lasted for weeks, are severe, stop her caring for and bonding with the baby, and include guilt, worthlessness and thoughts that her family would be better off without her.
b) Ask her directly and calmly about thoughts of death, suicidal plans, means and past attempts, and whether she has had any thoughts of harming the baby. Look for psychotic symptoms such as hearing voices or strange beliefs about the baby. Assess whether she can feed and care for the baby, who supports her at home, and any past or family history of depression or bipolar disorder. A screening tool such as the Edinburgh Postnatal Depression Scale can help.
c) Listen with empathy and explain that this is a common, treatable illness and not a sign of being a bad mother. Give psychoeducation to her and her husband. Use structured approaches such as behavioural activation, problem solving, cognitive behavioural therapy or interpersonal therapy. Plan rest and sleep by sharing night feeds, involve the family in practical help, support mother-baby bonding, and arrange regular follow-up with the health worker.
d) Refer urgently if she has a suicidal plan or attempt, thoughts of harming the baby, signs of postpartum psychosis (confusion, hallucinations, delusions), if she stops eating or cannot care for the baby, or if she does not improve with counselling and may need medicine."""),
 ("""A 52-year-old daughter looks after her 78-year-old father, who has had worsening memory for three years. He gets lost near home, repeats questions, sometimes does not recognise her and becomes angry in the evenings. She is exhausted and feels guilty when she shouts at him.
a) What is the most probable diagnosis? List four of its common features. (2 marks)
b) Suggest practical ways to manage his evening agitation and wandering. (3 marks)
c) How would you support the daughter as a caregiver? (3 marks)
d) Name two conditions that can cause memory problems and must be ruled out because they are treatable. (2 marks)""",
  [("a) Dementia (likely Alzheimer type); memory loss, disorientation/getting lost, difficulty with daily tasks, language problems, behaviour and personality change, not recognising people", 2),
   ("b) Regular routine; calm, simple communication; good lighting in evening (sundowning); check pain, hunger, toilet, infection; reduce noise; safe environment, ID bracelet, locks/alarms, accompanied walks; avoid arguing", 3),
   ("c) Acknowledge burden and guilt; psychoeducation on illness; respite and sharing care with family; caregiver support groups; teach coping and stress management; screen for her depression; plan for future (legal, financial)", 3),
   ("d) Depression (pseudodementia), hypothyroidism, vitamin B12 deficiency, delirium from infection or medicines, normal pressure hydrocephalus (any two)", 2)],
  """a) Dementia, most likely of the Alzheimer type, because the memory loss has slowly worsened over years in an older person. Common features are loss of recent memory, disorientation and getting lost, difficulty with daily tasks, problems with language, changes in behaviour and personality, and later failure to recognise family members.
b) Keep a regular daily routine and speak calmly in short, simple sentences without arguing. Evening agitation ("sundowning") improves with good lighting, a quiet room and avoiding long daytime naps. Check for causes such as pain, hunger, a full bladder, infection or new medicines. For wandering, make the home safe, use door locks or alarms, give him an identity card or bracelet with a phone number, and take him for accompanied walks.
c) Acknowledge her exhaustion and normalise her guilt. Explain the illness so that she understands his behaviour is not deliberate. Encourage other family members to share the care and arrange respite breaks, link her with a caregiver support group, and teach her stress-management and coping skills. Screen her for depression and offer counselling, and help her plan ahead for legal, financial and future care decisions.
d) Treatable causes include depression (pseudodementia), an underactive thyroid, vitamin B12 deficiency, delirium caused by infection or medicines, and normal pressure hydrocephalus. These are ruled out by a medical review and blood tests."""),
]
for i, (s, kp, mod) in enumerate(B):
    Q.append(dict(key=f"NC{i + 1}", new=True, type="long_answer", marks=10, topic=T, stem=f"Section B. " + s, key_points=kp, model=mod, issues=ISS))

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Five compulsory questions", "type": "long_answer", "count": 5, "marks_each": 10, "answer_any": None},
]

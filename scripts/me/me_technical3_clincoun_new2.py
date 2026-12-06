"""ME Technical Paper III (Subject Specialisation Paper), Clinical Counselling: NEW questions, batch 2.
Written by Claude (not from a real paper) to close the last gap of fresh Clinical Counselling mocks: 5 Section B long answers
(10 marks each, same layout as the 2024 and 2025 papers: a case or topic with parts a-d) and 3 Part II short-answer sets
(20 marks each, parts of 2 to 5 marks, the same layout as the 2025 paper). Topics the earlier papers cover least:
suicide in adolescents, alcohol dependence, PTSD after a disaster, schizophrenia relapse prevention, ethics and confidentiality;
Part II sets on counselling skills, assessment and risk, and group/brief therapies. Standard textbook content, no Bhutan-specific
figures or laws (nothing needed a web check). Every item is marked new, flagged for editors, and records no past-paper appearance
(SOURCE year is None). Everything is in Claude's own words. Textbooks could not be opened.
Answer keys and model answers were written by Claude: please check before publishing.
"""
import os, runpy
_c = runpy.run_path(os.path.join(os.path.dirname(__file__), "technical3_common.py"))
RUBRIC, STANDARD = _c["RUBRIC"], _c["STANDARD"]

BATCH = "ME Paper III (Technical, Clinical Counselling): new questions, batch 2"
GROUP_TAG = "clincounew2"
PAPER = "me-technical-3"
SUBJECT = "subject-specialisation"
SPECIALISATION = "clinical-counselling"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "Merit Guide new questions", "year": None, "url": None}
TOPIC = "Clinical Counselling"
T = TOPIC
Q = []

# ---------------------------------------------------------------- Part II short-answer sets (20 marks each, one group = one set)
SETS = [
 [("Part II 1(i). List four warning signs that a young person may be thinking of suicide.", 2,
   "Talking about death or being a burden; giving away belongings; sudden withdrawal or mood change; searching for means; farewell messages; increased alcohol or drug use; reckless behaviour; hopelessness."),
  ("Part II 1(ii). Name the steps of a safety plan agreed with a person at risk of suicide.", 3,
   "Own warning signs; internal coping strategies; people and places for distraction; people to ask for help; professionals and helplines to contact; making the environment safe (removing means); a reason for living."),
  ("Part II 2. Differentiate reflection of feeling from paraphrasing, with one example each.", 4,
   "Paraphrase restates the content in the counsellor's words (\"You are saying your manager gave you extra work\"); reflection of feeling names the emotion behind it (\"You feel overwhelmed and unappreciated\"). Both show understanding and check accuracy."),
  ("Part II 3. Describe the stages of change of the transtheoretical model.", 5,
   "Precontemplation (not thinking of change); contemplation (ambivalent, weighing); preparation (planning, small steps); action (making changes); maintenance (sustaining, preventing relapse); relapse may occur and is part of the cycle; match the approach to the stage."),
  ("Part II 4. Explain the term 'confidentiality' and state three situations in which it may have to be broken.", 3,
   "Confidentiality: not sharing what a client says without consent. Exceptions: serious risk of harm to self or others; child or vulnerable-adult abuse (mandatory reporting); court order or legal requirement; client's written consent; with supervision (anonymised). Explain limits at the start."),
  ("Part II 5. Write the full meaning of CBT and give a simple example of a thought record.", 3,
   "Cognitive behavioural therapy. Thought record: situation (friend did not reply); automatic thought (\"he dislikes me\"); feeling and intensity (sad 70%); evidence for and against; balanced thought (\"he may be busy\"); new feeling (sad 30%)." )],
 [("Part II 1. State four goals of the first counselling session.", 4,
   "Build rapport and trust; explain role, confidentiality and its limits; understand the presenting problem; assess risk; agree goals and the number and length of sessions; obtain informed consent."),
  ("Part II 2(i). Explain what is meant by the \"therapeutic alliance\".", 2,
   "The working partnership between client and counsellor: trust, agreement on goals and tasks, and an emotional bond; it is one of the strongest predictors of good outcome in any therapy."),
  ("Part II 2(ii). Mention two ways a counsellor can manage burnout.", 2,
   "Regular supervision and peer support; limits on caseload; breaks and leave; exercise, sleep, hobbies; own therapy or counselling when needed; boundaries between work and home."),
  ("Part II 3. List the components of a mental state examination.", 4,
   "Appearance and behaviour; speech; mood and affect; thought form and content; perception (hallucinations); cognition (orientation, attention, memory); insight; judgement."),
  ("Part II 4. Explain the ABC model of Albert Ellis with an example.", 4,
   "A = activating event; B = beliefs (rational or irrational); C = emotional and behavioural consequence. Example: A - failing an exam; B - \"I am a total failure\"; C - despair and avoiding study. Therapy disputes B (D) to reach a new effect (E)."),
  ("Part II 5. Name four non-verbal skills of an effective counsellor.", 4,
   "Appropriate eye contact; open posture; leaning forward slightly; nodding and facial expression matching the content; comfortable distance; calm tone; silence used well.")],
 [("Part II 1. State the four stages of the process of grief described by Worden (tasks of mourning).", 4,
   "Accept the reality of the loss; process the pain of grief; adjust to a world without the deceased; find an enduring connection with the deceased while embarking on a new life."),
  ("Part II 2. Describe the principles of solution-focused brief therapy.", 5,
   "Focus on solutions and strengths rather than problems; client is the expert; small change leads to bigger change; exceptions to the problem are explored; the miracle question; scaling questions; goals are specific and positive; therapy is short."),
  ("Part II 3(i). What is the purpose of a genogram in family counselling?", 2,
   "A diagram of family members and relationships across generations that shows patterns, illnesses, losses and conflicts to help understanding and planning."),
  ("Part II 3(ii). List three rules for running a counselling group.", 3,
   "Confidentiality within the group; respect and no judgement; one person speaks at a time; attend regularly and on time; voluntary sharing; no violence or threats."),
  ("Part II 4. Differentiate anxiety disorder from a normal fear response, with two points.", 3,
   "Normal fear: proportionate to a real threat, short-lived, does not impair life. Disorder: excessive or out of proportion, persists for weeks or months, causes distress and avoidance, and impairs work, study or relationships."),
  ("Part II 5. Outline three techniques taught in relaxation training.", 3,
   "Diaphragmatic (slow) breathing; progressive muscle relaxation (tense and release groups of muscles); guided imagery or mindfulness; grounding (5-4-3-2-1 senses).")],
]
for g, items in enumerate(SETS):
    for i, (s, mk, mod) in enumerate(items):
        Q.append(dict(key=f"NP{g + 1}S{i + 1}", new=True, type="short_answer", marks=mk, topic=T, group=f"me-technical-3-clincounew2-part2-set{g + 1}", pos=i + 1,
                      stem=f"{s} ({mk} marks)", key_points=[(mod, mk)], model=mod, issues=[]))
    assert sum(mk for _, mk, _ in items) == 20, (g, sum(mk for _, mk, _ in items))

# ---------------------------------------------------------------- Section B long answers (10 marks each)
B = [
 ("""A 16-year-old girl is brought by her teacher to your clinic after a classmate found a note in which she wrote that she is "tired of everything". Her marks have fallen, she has stopped eating with friends and her parents are separated.
a) List four risk factors for adolescent suicide that are present or should be asked about. (2 marks)
b) Describe how you would assess her suicide risk during the interview. (3 marks)
c) Outline the immediate management and safety plan. (3 marks)
d) How would you involve the school and the family? (2 marks)""",
  [("a) Family breakdown, depression/hopelessness, school decline and social withdrawal, previous attempts, access to means, substance use, bullying, abuse", 2),
   ("b) Calm, private, non-judgemental; ask directly about thoughts, plan, means, intent, timing, previous attempts, protective factors; assess depression, substance use and psychosis", 3),
   ("c) Do not leave her alone if high risk; remove means; safety plan; refer to psychiatrist/hospital if plan or intent; schedule frequent follow-up", 3),
   ("d) Obtain consent or inform parents when risk is high; psychoeducation for parents; teacher support, reduce stressors, monitor at school; confidentiality limits explained", 2)],
  """a) Likely risk factors: separated parents and family conflict; low mood or hopelessness (\"tired of everything\"); fall in marks and withdrawal from friends; other factors to ask about are a previous attempt or self-harm, bullying, abuse, alcohol or drug use and access to medicines, pesticides or other means.
b) Interview her privately in a calm, non-judgemental way and ask directly and kindly about suicidal thoughts. Asking does not plant the idea. Find out whether she has a plan, the means, an intent to act and a time, whether she has tried before, and what keeps her going (family, friends, hopes). Screen for depression, substance use, trauma and psychotic symptoms, and rate the risk as low, moderate or high.
c) If the risk is high (plan, means, intent) she must not be left alone, the means are removed, and she is referred urgently to the psychiatrist or hospital. At any level of risk write a safety plan with her: warning signs, coping steps, people to contact, helpline numbers and a safe environment. Offer counselling for depression and problem-solving, and arrange close follow-up (within days).
d) Explain the limits of confidentiality: when her life is at risk the parents and school must be told. Educate the parents on warning signs, supervision and removing means, and encourage warm communication despite the separation. Ask the teacher for support, to reduce academic pressure, to watch for bullying and to inform the counsellor of changes."""),
 ("""A 42-year-old driver has been drinking about half a bottle of spirits a day for 10 years. His wife brings him to the clinic: he has lost two jobs, has morning tremors and says "I can stop whenever I want".
a) What are the features of alcohol dependence syndrome that you will look for? (3 marks)
b) Explain how you would use motivational interviewing with him. (4 marks)
c) State the complications of alcohol misuse that you will explain to him and his wife. (3 marks)""",
  [("a) Craving, loss of control, tolerance, withdrawal symptoms (tremor), neglect of other interests, continued use despite harm, narrowing of drinking pattern (any 3-4)", 3),
   ("b) Express empathy, develop discrepancy, roll with resistance, support self-efficacy; OARS; explore ambivalence; elicit change talk; agree a small step", 4),
   ("c) Liver disease, gastritis, pancreatitis, cardiomyopathy, accidents, depression/suicide, Wernicke-Korsakoff, family violence and job loss", 3)],
  """a) I would look for: strong craving or compulsion to drink; difficulty controlling the amount or time of drinking; tolerance (needing more for the same effect); withdrawal symptoms such as morning tremor, sweating or anxiety, relieved by drinking; neglect of work, family and other interests; and persistence despite clear harm. Three or more of these together, in the past year, indicate dependence.
b) Motivational interviewing is a collaborative, non-confrontational style. I would express empathy and listen using open questions, affirmations, reflections and summaries (OARS), rather than arguing about the label. Because he says he can stop whenever he wants, I would roll with the resistance and explore his own view of drinking: the good things it gives him and the costs (two lost jobs, his wife's worry). I would help him see the gap between his values (his job, family) and his behaviour, notice and reinforce change talk, build his confidence by recalling earlier successes, and finish by agreeing on a small, self-chosen step such as a medical check-up or a drinking diary. Medical review for safe detoxification is needed because of withdrawal risk.
c) Liver damage (fatty liver, hepatitis, cirrhosis), gastritis and ulcers, pancreatitis, heart muscle disease and high blood pressure, nerve and brain damage (Wernicke-Korsakoff), depression and suicide, road accidents, domestic violence, loss of work and money problems."""),
 ("""Three weeks after a landslide destroyed her home, a 30-year-old woman has nightmares, jumps at loud sounds, avoids the place and feels numb. She cannot concentrate at work and says "I should have saved my neighbour".
a) What is the most probable diagnosis and which facts support it? (2 marks)
b) List the symptom clusters of this disorder. (3 marks)
c) Describe the stages of trauma-focused counselling you would use. (3 marks)
d) Name two things you would avoid doing in the first days after a disaster. (2 marks)""",
  [("a) Acute stress disorder if under one month (PTSD if it persists beyond one month); nightmares, hyperarousal, avoidance, numbness, guilt", 2),
   ("b) Intrusion, avoidance, negative changes in mood and thinking, arousal and reactivity", 3),
   ("c) Safety and stabilisation; psychoeducation and grounding; processing the trauma (trauma-focused CBT/ exposure/ EMDR); reconnection and relapse prevention", 3),
   ("d) Forcing her to talk (single-session debriefing); false reassurance; blaming; separating from family; diagnosing too early", 2)],
  """a) Acute stress disorder, because the symptoms began after a major traumatic event and are three weeks old; if they last beyond one month the diagnosis becomes post-traumatic stress disorder (PTSD). Supporting facts: nightmares, startle response, avoidance of the place, numbness, poor concentration and survivor guilt.
b) Intrusion (nightmares, flashbacks, distressing memories); avoidance of reminders; negative changes in mood and thinking (numbness, guilt, detachment); and increased arousal and reactivity (startle, poor sleep, poor concentration, irritability).
c) First, safety and stabilisation: basic needs, shelter, sleep, and linking with family and community. Second, psychoeducation that her reactions are normal responses to an abnormal event, and grounding and breathing skills. Third, once stable, trauma-focused therapy such as trauma-focused CBT, prolonged exposure or EMDR, working on memories and on guilt thoughts (\"I should have saved my neighbour\"). Finally, reconnection with daily life and a relapse-prevention plan, with follow-up and referral if she develops depression or is at risk.
d) Avoid forcing her to retell the event, such as compulsory single-session psychological debriefing, and avoid false reassurance (\"don't worry, it will pass\") or blaming her. Also avoid separating her from her family and labelling her as ill too early."""),
 ("""A 25-year-old man with schizophrenia has relapsed twice in the last year after stopping his medicine because "it makes me sleepy and I feel fine". His mother is the main caregiver and is exhausted.
a) List the factors that commonly lead to relapse in schizophrenia. (2 marks)
b) Describe the content of family psychoeducation for this family. (4 marks)
c) How would you improve his adherence to medication? (2 marks)
d) How would you support the caregiver? (2 marks)""",
  [("a) Stopping medicine, stress, substance use, high expressed emotion, poor follow-up, lack of insight", 2),
   ("b) Nature and course of illness, symptoms, medicines and side effects, early warning signs and relapse plan, communication/low expressed emotion, crisis plan, where to get help", 4),
   ("c) Explore beliefs; discuss side effects with doctor, simplify regimen/long-acting injection, reminders, link with daily routine, involve family, motivational approach", 2),
   ("d) Respite, caregiver support groups, share tasks, recognise burden, counselling, link to services", 2)],
  """a) Stopping medicine is the commonest cause; others are stress or major life events, alcohol and drug use, a critical or over-involved family atmosphere (high expressed emotion), missed follow-up and poor insight.
b) The sessions explain in simple words what schizophrenia is, that it is a brain illness and nobody's fault, and its usual course with relapses; the main symptoms; why medicines are needed even when he feels well, how long to take them, and common side effects and what to do; the early warning signs (poor sleep, withdrawal, suspiciousness) and a written relapse plan with whom to call; how to communicate in a calm, low-criticism way and set routines; avoiding alcohol and drugs; a crisis plan for emergencies; and where help is available.
c) Listen to his reasons, link the medicine to his own goals (work, staying out of hospital), tell the doctor about the sleepiness so that the dose, timing or drug can be changed, consider a simpler regimen or long-acting injection, use reminders and daily routines, and involve his mother in supervising without nagging.
d) Acknowledge her burden, share tasks with other relatives, link her to a caregiver support group, encourage respite breaks, offer her own counselling and teach her coping skills."""),
 ("""A counsellor in a district hospital is asked by a colleague to share the file of a client, a married woman who told her that her husband beats her. The husband, a local official, also telephones to ask what his wife has said in counselling.
a) State the ethical principles involved. (3 marks)
b) How should the counsellor respond to the colleague and to the husband? (3 marks)
c) Explain how the counsellor would help the client with safety planning. (4 marks)""",
  [("a) Confidentiality, client autonomy and consent, non-maleficence/safety, professional boundaries and limits of confidentiality", 3),
   ("b) Politely refuse to share without the client's consent; share only what is needed within the team; do not give any information to the husband; document", 3),
   ("c) Assess danger, safe place and contacts, important documents/money, children, helplines, legal/medical/social service referral, respect her decisions", 4)],
  """a) The main principles are confidentiality (what the client says belongs to her), autonomy and informed consent (she decides who may see her file), non-maleficence (sharing could put her in danger) and professional boundaries. Confidentiality has limits, such as a serious risk of harm or a legal duty, which should be explained to her at the start.
b) With the colleague, the counsellor shares only what is necessary for the client's care within the treating team and with her consent, and does not hand over the file for other reasons. With the husband, the counsellor politely says that information about any client cannot be shared and does not even confirm that she is a client, then records the call and tells her supervisor. If the client is at risk of serious harm, the counsellor follows the hospital's protocol and the law.
c) Assess the current danger (frequency and severity of violence, threats, weapons, injuries to children). Help her think of a safe place to go and people she can trust, keep money, documents, medicines and a phone ready, plan how to leave quickly and how to protect the children, and give helpline and shelter details. Link her to medical care, police and legal and social services, and respect her decisions about her own pace, while offering ongoing counselling and follow-up."""),
]
for i, (s, kp, mod) in enumerate(B):
    Q.append(dict(key=f"NB{i + 1}", new=True, type="long_answer", marks=10, topic=T, stem=f"Section B. " + s, key_points=kp, model=mod, issues=[]))

PATTERN = [
    {"title": "Section A Part I: Multiple choice questions", "type": "mcq", "count": 30, "marks_each": 1, "answer_any": None},
    {"title": "Section A Part II: Short answer questions", "type": "short_answer", "count": 1, "marks_each": 20, "answer_any": None},
    {"title": "Section B: Five compulsory questions", "type": "long_answer", "count": 5, "marks_each": 10, "answer_any": None},
]
